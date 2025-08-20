# Game-Theoretic Analysis of MEV

This repository contains the code and simulation scripts for the paper **"Game-Theoretic Analysis of MEV Attacks and Mitigation Strategies in Decentralized Finance"**.

It provides tools for data collection, analysis, and simulation of Maximal Extractable Value (MEV) dynamics on the Ethereum blockchain.

## Repository

The public GitHub repository can be found at:
[https://github.com/dcommey/mev](https://github.com/dcommey/mev)

## File Structure

-   `mev_data_collector.py`: A standalone Python script to collect MEV-related data from various sources, including Flashbots and DEXs.
-   `mev.py`: The main Python script for running the empirical analysis.
-   `mev.m`: A MATLAB script for simulating the game-theoretic models (Multi-Searcher Competition and Commit-Reveal Effectiveness) and generating the corresponding figures.
-   `requirements.txt`: A list of the necessary Python packages to run the scripts.
-   `.env`: A configuration file for API keys.

## Setup

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/dcommey/mev.git
    cd mev
    ```

2.  **Create a Python virtual environment and install dependencies:**
    ```bash
    python3 -m venv .venv
    source .venv/bin/activate
    pip install -r requirements.txt
    ```

3.  **Set up your API key:**
    Create a `.env` file in the root of the project and add your Dune Analytics API key. The scripts will not run without it.
    ```env
    DUNE_API_KEY="YOUR_DUNE_API_KEY"
    ```

## Usage

-   **To run the full empirical analysis and generate visualizations:**
    ```bash
    python mev.py
    ```
    This will produce a `mev_empirical_results.json` file.

-   **To run the MATLAB simulations:**
    Open `mev.m` in MATLAB and run the script. This will generate several figures, including `MEV_Analysis_Combined.pdf`.

## Citation

If you use this code in your research, please consider citing our paper.

```bibtex
@article{appiah2025game,
  title={Game-Theoretic Analysis of MEV Attacks and Mitigation Strategies in Decentralized Finance},
  author={Appiah, Benjamin and Commey, Daniel and Bagyl-Bac, Winful and Adjei, Laurene and Owusu, Ebenezer},
  journal={MDPI Analytics},
  year={2025},
  note={Preprint}
}
```
