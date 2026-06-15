// SPDX-License-Identifier: GPL-2.0-or-later
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import {SymTest} from "@halmos-cheatcodes/SymTest.sol";
import "../src/KeyValueList.sol";

contract HalmosTest is SymTest, Test {
    using KeyValueList for KeyValueList.List;

    uint256 internal constant _KEY_BITS = 32;
    uint256 internal constant _VALUE_BITS = 224;
    uint256 internal constant _MAX_KEY = (1 << _KEY_BITS) - 1;
    uint256 internal constant _MAX_VALUE = (1 << _VALUE_BITS) - 1;
    uint256 internal constant _KEY_SHIFT = 256 - _KEY_BITS;
    
    function check_KeyValueList_init_3() public {
        uint256 _size = 3;
        KeyValueList.List memory after___KeyValueList = KeyValueList.init(_size);

        assertEq(after___KeyValueList._inner.length, _size, "init wrong size");
    }

    function check_KeyValueList_add_3(uint256 idx, uint256 key, uint256 value) public {
        uint256 _size = 3;
        vm.assume(key < _MAX_KEY);
        vm.assume(value < _MAX_VALUE);
        vm.assume(idx < _size);

        //@follow-up it err `NotConcreteError` for doing the dynamic array, 
        //> when I try to create dynamic array using the input size, or access array with input index
        KeyValueList.List memory list = KeyValueList.init(_size);
        //🚧 list.add(idx, key, value);

        if (idx == 0) {
            list.add(0, key, value);
            _assertGet(list, 0, key, value);
        } else if (idx == 1) {
            list.add(1, key, value);
            _assertGet(list, 1, key, value);
        } else if (idx == 2) {
            list.add(2, key, value);
            _assertGet(list, 2, key, value);
        }
    }

    function _assertGet(KeyValueList.List memory list, uint256 idx, uint256 key, uint256 value) internal {
        (uint256 getKey, uint256 getValue) = list.get(idx);
        assertEq(getKey, key, "getKey not match");
        assertEq(getValue, value, "getValue not match");
    } 

    function check_KeyValueList_sortByKey_3() public {
        uint256 _size = 3;
        KeyValueList.List memory list = KeyValueList.init(_size);
        
        for (uint i = 0; i < _size; i++) {
            uint256 key = svm.createUint256('element');
            vm.assume(key < _MAX_KEY);
            list.add(i, key, 0);
        }

        list.sortByKey();

        for (uint i = 0; i < _size-1; i++) {
            (uint256 sortedKey_current, ) = list.get(i);
            (uint256 sortedKey_next, ) = list.get(i+1);
            assertLe(sortedKey_current, sortedKey_next, "key current > key next");
        }
    }

    function check_KeyValueList_sortByKey_40() public {
        uint256 _size = 40;
        KeyValueList.List memory list = KeyValueList.init(_size);
        
        for (uint i = 0; i < _size; i++) {
            uint256 key = svm.createUint256('element');
            vm.assume(key < _MAX_KEY);
            list.add(i, key, 0);
        }

        list.sortByKey();

        for (uint i = 0; i < _size-1; i++) {
            (uint256 sortedKey_current, ) = list.get(i);
            (uint256 sortedKey_next, ) = list.get(i+1);
            assertLe(sortedKey_current, sortedKey_next, "key current > key next");
        }
    }

    // function check_KeyValueList_sortByKey_256(uint256 index_check, uint256 _size) public {
    //     //🚧 @note this seems not worked if we do dynamic array?
    //     vm.assume(_size > 1);
    //     vm.assume(_size <= 256); // size bound
    //     vm.assume(index_check < _size-1);
    //     KeyValueList.List memory list = KeyValueList.init(_size);
        
    //     uint256[] memory keys = new uint256[](256);
    //     for (uint i = 0; i < _size; i++) {
    //         uint256 key = svm.createUint256('element');
    //         vm.assume(key < _MAX_KEY);
    //         list.add(i, key, 0);
    //     }

    //     (uint256 unpackKey_current, ) = list.get(index_check);
    //     (uint256 unpackKey_next, ) = list.get(index_check + 1);
    //     assertLe(unpackKey_current, unpackKey_next, "key not sorted");
    // }
}