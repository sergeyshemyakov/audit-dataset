pragma solidity ^0.5.8;

import "./CErc20.sol";
import "./PriceOracle.sol";

contract SimplePriceOracle is PriceOracle {
    mapping(address => uint256) prices;
    bool public constant isPriceOracle = true;

    function getUnderlyingPrice(CToken cToken) public view returns (uint256) {
        return prices[address(CErc20(address(cToken)).underlying())];
    }

    function setUnderlyingPrice(CToken cToken, uint256 underlyingPriceMantissa) public {
        prices[address(CErc20(address(cToken)).underlying())] = underlyingPriceMantissa;
    }

    // v1 price oracle interface for use as backing of proxy
    function assetPrices(address asset) external view returns (uint256) {
        return prices[asset];
    }
}
