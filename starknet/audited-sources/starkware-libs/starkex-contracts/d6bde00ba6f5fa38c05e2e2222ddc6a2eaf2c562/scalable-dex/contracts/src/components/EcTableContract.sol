pragma solidity ^0.5.2;

contract EcTableContract {
    /*
      Given n 512 bit words, performs n lookups.
      The lookups are done for the first byte of each 512 bit word in the input.

      The result of each lookup is 512 bits so the input and the output are of the same size.

      This function assumes that the deployment script appends an 0x4000 bytes lookup table to the
      end of the code in the contract.
    */
    function() external;
    // solium-disable-next-line security/no-inline-assembly
    /* table size */

    // The lookup loop is unrolled 33 times as it saves ~90k gas in the expected use case.
    // The first lookup index is at byte offset shl(6, shr(0xf8, calldataload(0x0))
    // into the lookup table.
    // codecopy(...) copies the 64 bytes at that offset into the output array.

    // If the calldatasize > 0x40 * 33, do the remaining lookups using a loop.

}
