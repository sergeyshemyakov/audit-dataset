pragma solidity ^0.4.8;

import "../SafeMath.sol";
import "./ERC20Basic.sol";

/*
 * Basic token
 * Basic version of StandardToken, with no allowances
 */
contract BasicToken is ERC20Basic, SafeMath {
    mapping(address => uint256) balances;

    function transfer(address _to, uint256 _value) {
        balances[msg.sender] = safeSub(balances[msg.sender], _value);
        balances[_to] = safeAdd(balances[_to], _value);
        Transfer(msg.sender, _to, _value);
    }

    function balanceOf(address _owner) view returns (uint256 balance) {
        return balances[_owner];
    }
}
