// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";
import {MockV3Aggregator} from "./mocks/MockV3Aggregatot.sol";

contract FundMeTest is Test {
    FundMe public fundMe;
    MockV3Aggregator public mockPriceFeed;

    function setUp() public {
        mockPriceFeed = new MockV3Aggregator(8, 2000e8);
        fundMe = new FundMe(address(mockPriceFeed));
    }

    function testMinimumUSD() public view {
       assertEq(fundMe.MINIMUM_USD(), 5 * 10 ** 18);
    }

    /* function testFund() public payable {
        vm.deal(address(this), 10 ether);
        fundMe.fund{value: 1 ether}();
        console.log("addressToAmountFunded", fundMe.addressToAmountFunded(address(this)));
        assertEq(fundMe.addressToAmountFunded(address(this)), 1 ether);
    }*/

   function testOwner() public view {
        assertEq(fundMe.I_OWNER(), address(this));
    }

    function testVersionNumber() public view {
        uint256 version = fundMe.getVersion();
        console.log(version);
        assertEq(version, mockPriceFeed.version());
        //console.log("Version number is correct");
    }

/*
    function testWithdraw() public payable {
        vm.deal(address(this), 10 ether);
        fundMe.fund{value: 1 ether}();
        //console.log("Before withdraw, addressToAmountFunded", fundMe.addressToAmountFunded(address(this)));
        fundMe.withdraw();
        //console.log("After withdraw, addressToAmountFunded", fundMe.addressToAmountFunded(address(this)));
        assertEq(fundMe.addressToAmountFunded(address(this)), 0);
    }

    */



}