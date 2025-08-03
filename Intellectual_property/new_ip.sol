// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "./shared_struct.sol";
contract new_ip is shared_struct
{
     shared_struct public shared;
     constructor(address sharedAddress) {
        shared = shared_struct(sharedAddress);
    }

    //Get the details from user to create a new IP
    //Append P/C/T --> Patent, Copy_right, Trademarkv tpo distinguish btw them
   function New_ip_registeration(string memory _id,Register_Type _type,string memory _Description, string memory _name,
       string memory _location, string memory _date_of_register ) public 
    { 
        if(_type == Register_Type.Patent)
        _id = string(abi.encodePacked("P", _id));
        else if (_type == Register_Type.Copy_right)
        _id = string(abi.encodePacked("C", _id));
        else if (_type == Register_Type.Trademark)
        _id = string(abi.encodePacked("T", _id));
        shared.Central_ip_registeration( 0, _id, _type, _Description, _name, _location, _date_of_register, Verify_Type.Submitted, user_type.Author, msg.sender );
    }
}