// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EnergyTrade {

    struct Trade {
        address seller;
        address buyer;
        uint units;
        uint price;
        uint timestamp;
    }

    Trade[] public trades;

    event TradeExecuted(
        address seller,
        address buyer,
        uint units,
        uint price,
        uint timestamp
    );

    function recordTrade(
        address _seller,
        address _buyer,
        uint _units,
        uint _price
    ) public {

        trades.push(Trade(
            _seller,
            _buyer,
            _units,
            _price,
            block.timestamp
        ));

        emit TradeExecuted(
            _seller,
            _buyer,
            _units,
            _price,
            block.timestamp
        );
    }

    function getTrades() public view returns (Trade[] memory) {
        return trades;
    }
}
