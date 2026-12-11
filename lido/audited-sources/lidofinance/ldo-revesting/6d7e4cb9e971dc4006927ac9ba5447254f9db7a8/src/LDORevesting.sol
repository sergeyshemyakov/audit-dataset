// SPDX-FileCopyrightText: 2025 Lido <info@lido.fi>
// SPDX-License-Identifier: MIT

pragma solidity 0.8.26;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

import {Math} from "@openzeppelin/contracts/utils/math/Math.sol";
import {SafeCast} from "@openzeppelin/contracts/utils/math/SafeCast.sol";
import {EnumerableSet} from "@openzeppelin/contracts/utils/structs/EnumerableSet.sol";

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

interface ITokenManager {
    function burn(address _holder, uint256 _amount) external;
    function issue(uint256 _amount) external;
    function assignVested(
        address _receiver,
        uint256 _amount,
        uint64 _start,
        uint64 _cliff,
        uint64 _vested,
        bool _revokable
    ) external;
    function spendableBalanceOf(address _holder) external view returns (uint256);
}

/// @title LDO Revesting Contract
/// @author Lido Finance
/// @notice Allows converting spendable LDO tokens into new vesting schedules with extended cliff and vesting periods
/// @dev This contract burns spendable LDO from holders and re-issues them with new vesting parameters:
///      - 1 year cliff period
///      - 2 year total vesting period
///      - Revokable vesting grants
///      The contract has a 90-day operational lifetime and a 50M LDO processing limit
contract LDORevesting is Ownable {
    using EnumerableSet for EnumerableSet.AddressSet;

    // ---
    // Errors
    // ---

    /// @notice Thrown when attempting to revest after the contract has expired
    error Expired();

    /// @notice Thrown when a zero address is provided where a valid address is required
    error ZeroAccount();

    /// @notice Thrown when the total revesting limit of 50M LDO has been reached
    error RevestingLimitExceeded();

    /// @notice Thrown when attempting to add an account to the disallowed list that already exists
    /// @param account The account that is already in the disallowed list
    error AlreadyDisallowed(address account);

    /// @notice Thrown when attempting to revest tokens for a disallowed account
    /// @param account The disallowed account
    error AccountDisallowed(address account);

    // ---
    // Events
    // ---

    /// @notice Emitted when the contract is manually expired before its natural lifetime
    event ExpiredEarly();

    /// @notice Emitted when an account is skipped during revesting (e.g., allowedAmount is zero)
    /// @param account The account that was skipped
    event AccountSkipped(address indexed account);

    /// @notice Emitted when an account is added to the disallowed list
    /// @param account The account added to the disallowed list
    event DisallowedAccountAdded(address indexed account);

    /// @notice Emitted when tokens are successfully revested for an account
    /// @param account The account whose tokens were revested
    /// @param amount The amount of tokens revested in this operation
    /// @param totalRevested The cumulative total of all tokens revested through this contract
    event Revested(address indexed account, uint256 amount, uint256 totalRevested);

    // ---
    // Storage
    // ---

    /// @notice LDO token contract address
    IERC20 public constant LDO = IERC20(0x5A98FcBEA516Cf06857215779Fd812CA3beF1B32);

    /// @notice Aragon TokenManager contract that handles vesting
    ITokenManager public constant TOKEN_MANAGER = ITokenManager(0xf73a1260d222f447210581DDf212D915c09a3249);

    /// @notice Maximum total amount of LDO that can be revested through this contract
    /// @dev Set to 50 million LDO tokens (with 18 decimals)
    uint256 public constant REVESTING_LIMIT = 50_000_000 * 10 ** 18; // 50_000_000 LDO

    /// @notice Duration of the cliff period before vesting begins
    /// @dev Set to 1 year (365 days)
    uint256 public constant CLIFF_DURATION = 365 days;

    /// @notice Total duration of the vesting period
    /// @dev Set to 2 years (730 days)
    uint256 public constant VESTED_DURATION = 730 days;

    /// @notice Whether the vesting grants are revokable
    /// @dev Set to true - grants can be revoked by TokenManager
    bool public constant IS_REVOKABLE = true;

    /// @notice Operational lifetime of the contract from deployment
    /// @dev Set to 90 days
    uint256 public constant LIFETIME = 90 days;

    /// @notice Total amount of LDO tokens that have been revested so far
    /// @dev Incremented with each successful revesting operation
    uint256 public totalRevested;

    /// @notice Timestamp when the contract expires and no longer accepts revesting operations
    /// @dev Initially set to block.timestamp + LIFETIME, can be set earlier via expireEarly()
    uint256 public expirationDate;

    /// @dev Set of accounts that are not allowed to participate in revesting
    EnumerableSet.AddressSet internal _disallowedAccounts;

    /// @notice Initializes the contract with owner and disallowed accounts list
    /// @dev Sets expiration date to current timestamp + LIFETIME (90 days)
    /// @param owner Address that will own the contract and have admin privileges
    /// @param disallowedAccounts Array of addresses that should not be allowed to revest
    constructor(address owner, address[] memory disallowedAccounts) Ownable(owner) {
        expirationDate = block.timestamp + LIFETIME;

        for (uint256 i = 0; i < disallowedAccounts.length; ++i) {
            address account = disallowedAccounts[i];

            if (account == address(0)) {
                revert ZeroAccount();
            }

            if (!_disallowedAccounts.add(account)) {
                revert AlreadyDisallowed(account);
            }

            emit DisallowedAccountAdded(account);
        }
    }

    /// @notice Returns the list of all disallowed accounts
    /// @return accounts Array of addresses that are not allowed to revest
    function getDisallowedAccounts() external view returns (address[] memory accounts) {
        accounts = _disallowedAccounts.values();
    }

    /// @notice Checks if the contract has expired
    /// @return True if current timestamp is greater than or equal to expiration date
    function isExpired() public view returns (bool) {
        return block.timestamp >= expirationDate;
    }

    /// @notice Manually expires the contract before its natural lifetime ends
    /// @dev Can only be called by the owner. Reverts if already expired.
    ///      Sets expiration date to current timestamp, preventing any future revesting operations.
    function expireEarly() external onlyOwner {
        if (isExpired()) {
            revert Expired();
        }

        expirationDate = block.timestamp;
        emit ExpiredEarly();
    }

    /// @notice Revests the entire spendable balance of an account
    /// @dev Can only be called by the owner (checked in revestAmount); uses account's current spendable balance from TokenManager.
    /// @param account The address whose spendable balance should be revested
    /// @return success True if revesting was successful, false if account was skipped
    function revestSpendableBalance(address account) external returns (bool) {
        return revestAmount(account, TOKEN_MANAGER.spendableBalanceOf(account));
    }

    /// @notice Revests a specific amount of tokens for an account
    /// @dev Can only be called by the owner; burns the specified amount from account's spendable balance and re-issues with new vesting schedule.
    ///      Amount may be reduced if it would exceed the REVESTING_LIMIT.
    /// @param account The address whose tokens should be revested (cannot be zero address or disallowed)
    /// @param amount The amount of tokens to revest (may be reduced to respect REVESTING_LIMIT)
    /// @return success True if revesting was successful, false if account was skipped (allowedAmount = 0)
    function revestAmount(address account, uint256 amount) public onlyOwner returns (bool) {
        if (account == address(0)) {
            revert ZeroAccount();
        }

        if (isExpired()) {
            revert Expired();
        }

        if (totalRevested >= REVESTING_LIMIT) {
            revert RevestingLimitExceeded();
        }

        if (_disallowedAccounts.contains(account)) {
            revert AccountDisallowed(account);
        }

        uint256 allowedAmount = Math.min(amount, REVESTING_LIMIT - totalRevested);

        if (allowedAmount == 0) {
            emit AccountSkipped(account);
            return false;
        }

        _revest(account, allowedAmount);

        totalRevested += allowedAmount;
        emit Revested(account, allowedAmount, totalRevested);

        return true;
    }

    /// @notice Internal function that performs the actual revesting operation
    /// @dev Executes the following steps:
    ///      1. Burns tokens from account's spendable balance
    ///      2. Issues new tokens to TokenManager
    ///      3. Assigns new vesting grant with CLIFF_DURATION and VESTED_DURATION
    ///      4. Verifies invariants: total supply unchanged, account balance unchanged, spendable reduced
    /// @param account The address to revest tokens for
    /// @param amount The amount of tokens to revest
    function _revest(address account, uint256 amount) internal {
        uint256 totalSupplyBefore = LDO.totalSupply();
        uint256 ldoBalanceBefore = LDO.balanceOf(account);
        uint256 spendableBalanceBefore = TOKEN_MANAGER.spendableBalanceOf(account);

        TOKEN_MANAGER.burn(account, amount);
        TOKEN_MANAGER.issue(amount);
        TOKEN_MANAGER.assignVested({
            _receiver: account,
            _amount: amount,
            _start: SafeCast.toUint64(block.timestamp),
            _cliff: SafeCast.toUint64(block.timestamp + CLIFF_DURATION),
            _vested: SafeCast.toUint64(block.timestamp + VESTED_DURATION),
            _revokable: IS_REVOKABLE
        });

        uint256 totalSupplyAfter = LDO.totalSupply();
        uint256 ldoBalanceAfter = LDO.balanceOf(account);
        uint256 spendableBalanceAfter = TOKEN_MANAGER.spendableBalanceOf(account);

        assert(ldoBalanceBefore == ldoBalanceAfter);
        assert(totalSupplyBefore == totalSupplyAfter);
        assert(spendableBalanceAfter == spendableBalanceBefore - amount);
    }
}
