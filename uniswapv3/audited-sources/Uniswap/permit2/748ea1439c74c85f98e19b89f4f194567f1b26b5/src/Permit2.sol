// SPDX-License-Identifier: MIT
pragma solidity 0.8.17;

import {AllowanceTransfer} from "./AllowanceTransfer.sol";
import {SignatureTransfer} from "./SignatureTransfer.sol";

contract Permit2 is SignatureTransfer, AllowanceTransfer {}
