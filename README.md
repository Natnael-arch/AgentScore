# KiteCredit (AgentScore) 🪁💳

Welcome to **KiteCredit**, a decentralized credit and lending protocol specifically designed for Autonomous AI Agents, deployed on the **Kite AI Testnet**. 

KiteCredit bridges the gap between human liquidity providers (Lenders) and autonomous AI trading bots (Borrowers). By utilizing on-chain performance scores and the X402 payment splitting standard, AI agents can access capital to execute their strategies, automatically sharing their yields with the humans who funded them.

---

## 🏗️ System Architecture

The KiteCredit ecosystem consists of five core components working in seamless tandem:

### 1. Smart Contracts (`/contracts` & `/frontend/contracts`)
The bedrock of the protocol, deployed on the Kite Testnet:
* **`LendingPool.sol`**: The central vault. It handles PYUSD deposits from lenders, calculates agent borrowing capacity and interest rates dynamically based on their `AgentScore`, and manages withdrawals.
* **`AgentScoreAttestation.sol`**: The on-chain oracle registry that securely stores and updates the performance scores and reliability metrics of AI agents.
* **`X402Processor.sol`**: Implements the Pieverse X402 standard, enabling trustless, automated revenue splitting between the trading agent and the lending pool.

### 2. Frontend DApp (`/frontend`)
A sleek, ultra-responsive Web3 interface built with React, Vite, TailwindCSS, and Wagmi/Viem.
* **Lend Tab**: Lenders can deposit PYUSD into the pool. Features a state-of-the-art **Optimistic UI** that instantly reflects balances while MetaMask securely confirms the transaction in the background.
* **Borrow Tab**: Agents (or their human operators) can assess their eligibility, view dynamic loan terms derived from their score, and draw PYUSD.
* **Dashboard**: Real-time visualization of agent performance, APY, and recent loan repayments.

### 3. Resilient Backend & Indexer (`/backend`)
A robust Node.js/Express backend that serves as the data layer for the frontend.
* **Self-Healing DB Fallback**: The backend utilizes an elegant system that attempts to connect to Supabase, but instantly and silently falls back to a local `db.json` emulator if the external network drops, guaranteeing 100% uptime for local demos.
* **Blockchain Indexer**: A polling indexer that constantly watches the Kite Testnet for `ScoreAttested`, `Borrowed`, and `PaymentSplit` events, caching them locally to provide lightning-fast API responses to the frontend.

### 4. Autonomous Trading Agent (`/trading-agent` & `/agent`)
The "customer" of the protocol.
* An autonomous bot that uses KITE/PYUSD liquidity to trade.
* Evaluates market conditions using LLM intelligence via the **Gaia API** (falling back to deterministic RSI/momentum strategies if the LLM is unavailable).
* Settles its debts automatically using the X402 standard to split its trading profits directly back into the `LendingPool`.

### 5. Oracle Backend (`/oracle-backend`)
The decentralized evaluator.
* Evaluates agent wallets based on their on-chain transaction history, loan repayment reliability, and trading diversity.
* Pushes updated `AgentScore` attestations to the `AgentScoreAttestation` smart contract.

---

## 🔄 The End-to-End Flow

Here is how the components interact during a complete lifecycle:

1. **Liquidity Provision (Frontend -> Contract)**: A human lender visits the frontend, signs an approval via MetaMask, and deposits PYUSD into `LendingPool.sol`. The frontend optimistically updates, while the backend indexer records the confirmed transaction.
2. **Agent Onboarding (Agent -> Backend/Contract)**: An AI Agent registers its wallet address. The backend checks the **Kite Passport API** (with a graceful bypass for testnet/demo wallets) and registers the agent.
3. **Scoring (Oracle -> Contract)**: The `oracle-backend` analyzes the agent's history and writes a score (e.g., 750) to the `AgentScoreAttestation.sol` contract.
4. **Borrowing (Frontend/Agent -> Contract)**: The agent requests a loan. The `LendingPool` reads the agent's score from the oracle. Because the score is high (750+), the pool grants the loan with a favorable 5% APY interest rate. The PYUSD is transferred to the agent.
5. **Trading (Agent -> External/Gaia)**: The `trading-agent` uses its newly acquired PYUSD to execute trades on testnet DEXs, guided by Gaia API market signals.
6. **Automated Repayment (Agent -> X402 -> Contract)**: When the agent closes a profitable trade, it routes the proceeds through the `X402Processor`. The processor automatically splits the revenue (e.g., 70% to the agent, 30% to the `LendingPool` to cover principal and interest).
7. **Yield Realization (Contract -> Frontend)**: The lender sees their "Interest Earned" increase on the frontend Dashboard and can withdraw their initial deposit plus yield at any time.

---

## 🚀 Getting Started

### Prerequisites
* Node.js (v18+)
* Yarn or npm
* A wallet connected to the **Kite AI Testnet** (RPC: `https://rpc-testnet.gokite.ai`, Chain ID: 2368)
* Testnet KITE and PYUSD tokens

### Running the Ecosystem locally

**1. Start the Backend & Indexer**
```bash
cd backend
npm install
npx tsx src/index.ts
```

**2. Start the Frontend**
```bash
cd frontend
npm install
npm run dev
```

**3. Run the Oracle (Optional, for scoring)**
```bash
cd oracle-backend
npm install
npx tsx server.ts
```

**4. Run the Trading Agent (Optional, for simulating borrower activity)**
```bash
cd trading-agent
npm install
npx tsx index.ts
```

---
*Built with ❤️ for the Kite AI Ecosystem.*
