# MEV Research Project

This project contains the code and data for the paper "Game-Theoretic Analysis of MEV Attacks and Mitigation Strategies in Decentralized Finance".

## Structure

- `mev_data_collector.py`: A Python script to collect MEV-related data from various sources.
- `mev.py`: Python script for simulations.
- `mev.m`: MATLAB script for simulations.
- `.env`: Configuration file for API keys. Please add your Etherscan API key here.
- `README.md`: This file.

## Setup

1. Install Python dependencies:

   ```bash
   pip install -r requirements.txt
   ```

2. Create a `.env` file and add your Etherscan API key:

   ```env
   ETHERSCAN_API_KEY="YOUR_API_KEY"
   ```

## Usage

To run the data collector:

```bash
python mev_data_collector.py
```
   ETHERSCAN_API_KEY="YOUR_API_KEY"
   ```

## Usage

To run the data collector:

```bash
python mev_data_collector.py
```

The simulation scripts can be run using Python or MATLAB.
