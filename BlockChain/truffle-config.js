require('dotenv').config({ path: '../.env' });
const HDWalletProvider = require('@truffle/hdwallet-provider');

module.exports = {
  networks: {
    development: {
     host: "127.0.0.1",     
     port: 8545,            
     network_id: "*",       
    },
    sepolia: {
      provider: () => new HDWalletProvider(process.env.M_PRIVATE_KEY, process.env.RPC_URL),
      network_id: 11155111,       // Sepolia's id
      confirmations: 2,           // # of confirmations to wait between deployments
      timeoutBlocks: 200,         // # of blocks before a deployment times out
      skipDryRun: true            // Skip dry run before migrations
    }
  },
  compilers: {
    solc: {
      version: "0.8.20",      
    }
  }
};
