// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "./shared_struct.sol";
contract view_ip_details is shared_struct
{
     shared_struct public shared;
     constructor(address sharedAddress) {
        shared = shared_struct(sharedAddress);
    }
    //Function to view all the sumbitted IPs using the id of IP
    function View_ip(string memory _id) external view returns (Register_new_ip memory) {
    shared_struct.Register_new_ip memory ip_details =shared.get_ip_details(_id);
    require (keccak256(abi.encodePacked(ip_details.id)) == keccak256(abi.encodePacked(_id)), "No IP/Copyright/Trademark found with this ID");
    return shared.get_ip_details(_id);
}


}