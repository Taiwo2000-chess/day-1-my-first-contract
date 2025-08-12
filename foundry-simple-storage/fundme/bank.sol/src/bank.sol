// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract hotelbooking{
    address public owner ;
    enum status{booked,unbooked};
    struct room{
        uint roomno;
        status stat;
        uint price;
    }
    mapping(uint => room) public rooms;
    mapping(address => uint) public bookings;   

    constructor() {
        owner = msg.sender;
        rooms[1] = room(1, status.unbooked, 100);
        rooms[2] = room(2, status.unbooked, 150);
        rooms[3] = room(3, status.unbooked, 200);
    }
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }
    modifier roomAvailable(uint roomNo) {
        require(rooms[roomNo].stat == status.unbooked, "Room is already booked");
        _;                  
        
        recieve() external payable {
            require(msg.value > 0, "Payment must be greater than zero");
            uint roomNo = bookings[msg.sender];
            require(roomNo != 0, "No room booked for this address");
            rooms[roomNo].stat = status.booked;
            bookings[msg.sender] = roomNo;  

            function bookRoom(uint roomNo) public payable roomAvailable(roomNo) {
                require(msg.value == rooms[roomNo].price, "Incorrect payment amount");
                rooms[roomNo].stat = status.booked;
                  

}