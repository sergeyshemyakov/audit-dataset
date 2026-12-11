// SPDX-License-Identifier: MIT
pragma solidity ^0.8.7;

import "../interfaces/IFxStateChildTunnel.sol";
import "../interfaces/IRateProvider.sol";

/**
 * @title RateProvider
 */
contract RateProvider is IRateProvider {
    IFxStateChildTunnel public fxChild;

    constructor(IFxStateChildTunnel _fxChild) {
        fxChild = _fxChild;
    }

    function getRate() external view override returns (uint256) {
        (uint256 stMatic, uint256 matic) = fxChild.getReserves();
        return matic * 1 ether / stMatic;
    }
}
