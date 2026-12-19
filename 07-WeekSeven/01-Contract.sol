// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DataStorageManager {
    // ===========================
    // Declare state variables (all private)
    // Ex: string private yourVariable;
    // ===========================
    uint256 myNumber;
    address myAddr;
    bool myBool;
    string myString;
    mapping(address=>bool) userStatus;
    mapping(address=>uint256) userBal;
    uint256 creationDate;

    modifier onlyOwner(){
        _;
    }

    // ===========================
    // Getter Functions
    // Ex: return yourVariable
    // ===========================
    function getStoredUint() public view returns (uint256) {
        return myNumber;
    }
    function getStoredAddress() public view returns (address) {
        return myAddr;
    }
    function getStoredBool() public view returns (bool) {
        return myBool;
    }
    function getStoredString() public view returns (string memory) {
        return myString;
    }
    function getAddressMapping(address _addr) public view returns (bool) {
        return userStatus[_addr];
    }
    function getCreateDate() public view returns (uint256) {
        return creationDate;
    }

    function getAllData(
        address _addr
    )
        public
        view
        returns (uint256, address, bool, string memory, bool, uint256)
    {
        return (
            myNumber,
            myAddr,
            myBool,
            myString,
            userStatus[_addr],
            creationDate
        );
    }

    // ===========================
    // Balances - Getter Functions (Others)
    // ===========================
    function getUserBalance(address _user) public view returns (uint256) {
        // Do something here
    }

    function getContractBalance() public view returns (uint256) {
        // Do something here
    }

    // ===========================
    // Setter Functions
    // Ex: yourVariable = _yourParameterVariable;
    // ===========================
    function setStoredUint(uint256 _newUint) public onlyOwner {
        myNumber = _newUint;
    }

    function setStoredAddress(address _newAddress) public onlyOwner {
        // Do something here
    }

    function setStoredBool(bool _newBool) public onlyOwner {
        // Do something here
    }

    function setStoredString(string memory _newString) public onlyOwner {
        // Do something here
    }

    function setAddressMapping(address _addr, bool _value) public onlyOwner {
        // Do something here
    }

    function setAllData(
        uint256 _newUint,
        address _newAddress,
        bool _newBool,
        string memory _newString,
        address _addr,
        bool _value
    ) public onlyOwner {
        // storedUint = _newUint;
        // storedAddress = _newAddress;
        // storedBool = _newBool;
        // storedString = _newString;
        // addressMapping[_addr] = _value;
    }

    // ===========================
    // Receive Funds
    // ===========================
    // Function to receive Ether
    receive() external payable {
        // Do something here
    }

    function receiveFunds() public payable {
        // Do something here
    }

    // Fallback function to reject any calls with data or invalid function signatures
    fallback() external payable {
        revert("Invalid call: Reverting due to data or unmatched function.");
    }

    // ===========================
    // Withdrawal Function
    // ===========================
    function withdraw(uint256 _amount) public {
        // Ensure the user has enough funds
        // Update the user balance before transferring
        // Transfer the requested amount to the user
    }
}