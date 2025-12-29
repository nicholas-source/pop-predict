import { StacksMainnet } from '@stacks/network';

// Network Configuration
export const NETWORK = new StacksMainnet();

// Deployed Contract Addresses (Mainnet)
export const CONTRACTS = {
  ACHIEVEMENT_NFT: 'SPR54P37AA27XHMMTCDEW4YZFPFJX69162JR5CT4.achievement-nft',
  POPPREDICT: 'SPR54P37AA27XHMMTCDEW4YZFPFJX69162JR5CT4.pop-predict',
};

// Deployer/Contract Owner Address
export const DEPLOYER_ADDRESS = 'SPR54P37AA27XHMMTCDEW4YZFPFJX69162JR5CT4';

// Network Details
export const NETWORK_CONFIG = {
  name: 'mainnet',
  chainId: 1,
  coreApiUrl: 'https://api.hiro.so',
  explorerUrl: 'https://explorer.hiro.so',
};

// Contract URLs for Explorer
export const EXPLORER_LINKS = {
  achievementNft: `${NETWORK_CONFIG.explorerUrl}/address/${CONTRACTS.ACHIEVEMENT_NFT}?chain=mainnet`,
  popPredict: `${NETWORK_CONFIG.explorerUrl}/address/${CONTRACTS.POPPREDICT}?chain=mainnet`,
  deployer: `${NETWORK_CONFIG.explorerUrl}/address/${DEPLOYER_ADDRESS}?chain=mainnet`,
};
