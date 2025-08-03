// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "./shared_struct.sol";
contract manage_ownership is shared_struct
{
    shared_struct public shared;
    uint256 his;
     constructor(address sharedAddress) {
        shared = shared_struct(sharedAddress);
    }
 //Function to transfer ownerships.
 //If id entered incorrectly or tryig to transfer owner from diff acount throw error msg
    function transferOwnership(string memory _id,address newOwner, string memory _date_of_register, string memory _name, string memory _location) public {
        shared_struct.Register_new_ip memory ip_details =shared.get_ip_details(_id);
        require (keccak256(abi.encodePacked(ip_details.id)) == keccak256(abi.encodePacked(_id)), "No IP/Copyright/Trademark found with this ID");
        require(msg.sender == ip_details.owners_address, "You are not the owner");
        his = ip_details.History_id+1;
        shared.Central_ip_registeration( his, _id, ip_details.Type, ip_details.Description, _name, _location, _date_of_register,Verify_Type.approved, user_type.Ownership_transfered, newOwner );
        shared.Central_Audit_history( his, _id, ip_details.Type, _date_of_register, _name,_location, Verify_Type.approved, user_type.Ownership_transfered, newOwner);
    }
}