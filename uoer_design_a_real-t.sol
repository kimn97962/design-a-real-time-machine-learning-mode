pragma solidity ^0.8.0;

import "https://github.com/OpenZeppelin/openzeppelin-solidity/contracts/math/SafeMath.sol";

contract RealTimeMLDashboard {
    using SafeMath for uint256;

    // Mapping of model names to their respective data
    mapping (string => ModelData) public models;

    // Struct to hold model data
    struct ModelData {
        uint256[] predictions;
        uint256[] actuals;
        uint256 accuracy;
        uint256 updatedAt;
    }

    // Event emitted when a new prediction is made
    event NewPrediction(string modelName, uint256 prediction, uint256 actual);

    // Function to add a new model
    function addModel(string memory _modelName) public {
        models[_modelName] = ModelData(new uint256[](0), new uint256[](0), 0, block.timestamp);
    }

    // Function to make a new prediction
    function makePrediction(string memory _modelName, uint256 _prediction) public {
        ModelData storage model = models[_modelName];
        model.predictions.push(_prediction);
        emit NewPrediction(_modelName, _prediction, 0);
    }

    // Function to update actual values
    function updateActual(string memory _modelName, uint256 _actual) public {
        ModelData storage model = models[_modelName];
        model.actuals.push(_actual);
        uint256 correctPredictions = 0;
        for (uint256 i = 0; i < model.predictions.length; i++) {
            if (model.predictions[i] == model.actuals[i]) {
                correctPredictions++;
            }
        }
        model.accuracy = correctPredictions.mul(100).div(model.predictions.length);
        model.updatedAt = block.timestamp;
    }

    // Function to get the accuracy of a model
    function getAccuracy(string memory _modelName) public view returns (uint256) {
        return models[_modelName].accuracy;
    }

    // Function to get the latest prediction of a model
    function getLatestPrediction(string memory _modelName) public view returns (uint256) {
        return models[_modelName].predictions[models[_modelName].predictions.length - 1];
    }

    // Function to get the latest actual value of a model
    function getLatestActual(string memory _modelName) public view returns (uint256) {
        return models[_modelName].actuals[models[_modelName].actuals.length - 1];
    }
}