// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "./shared_struct.sol";
contract audit_histroy_details is shared_struct
{
     shared_struct public shared;
     constructor(address sharedAddress) {
        shared = shared_struct(sharedAddress);
    }
    //Display the history of transfer which is stored already.
function audit_history(string memory _id) external view returns (Audit_history[]  memory) {
    return shared.get_Audit_history_details(_id);
}
}