// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.0;

interface IOracleMaster {
    function addLedger(address ledger) external;

    function removeLedger(address ledger) external;

    function getOracle(address ledger) external view returns (address);

    function eraId() external view returns (uint64);

    function setRelayParams(uint64 relayGenesisTs, uint64 relaySecondsPerEra) external;

    function setLido(address lido) external;
}
