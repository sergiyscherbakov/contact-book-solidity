// SPDX-License-Identifier: MIT
pragma solidity ^0.8.23;

contract Contact {
    string private _name;

    constructor(string memory name) {
        _name = name;
    }

    function getName() public view returns (string memory) {
        return _name;
    }

    function reply() public view returns (string memory) {
        return string(abi.encodePacked(getName(), " on call!"));
    }
}

contract ContactBook {
    Contact[] public _contacts; // Зробіть цей масив публічним

    function addContact(string memory name) public {
        Contact newContact = new Contact(name);
        _contacts.push(newContact);
    }

    function callContact(uint index) public view returns (string memory) {
        require(index < _contacts.length, "Contact does not exist");
        return _contacts[index].reply();
    }
}
