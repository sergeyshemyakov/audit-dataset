pragma solidity ^0.4.8;

/*
 * ERC20Basic
 * Simpler version of ERC20 interface
 * see https://github.com/ethereum/EIPs/issues/20
 */
contract ERC20Basic {
    uint256 public totalSupply;

    function balanceOf(address who) view returns (uint256);
    function transfer(address to, uint256 value);

    event Transfer(address indexed from, address indexed to, uint256 value);
}
