## How to run this (Additional By P'Pan)
ไงครับทุกคน, พี่จะเอาวิธีที่จะรัน lab นี้ง่ายๆมาฝาก พร้อมวิธีแก้ปัญหา

### 1. Install NVM
ให้ทุกคนไปลง `nvm` หรือ node version manager มากันก่อน หาทางกันเอาเองเด้อ
ไม่ก็มีลิงค์นี้ : [nvm install link click here](https://www.nvmnode.com/guide/download.html)

### 2. Install node 20 and use it
ขก. พิมพ์ไทยละ 
this lab is very old, such that we have to revert our node version

to get node 20 run this command after intalling `nvm`
```bash
nvm install 20
```

this command will install node:20 in your machine

> [!WARNING]
> Noted : Don't worry you can install multiple node in your machine using `nvm`

after installing node 20 successfully, run following command to activate it

```bash
nvm use 20
```

this command will change your currnet nodejs to the specify version (node:20)

### 3. .env management
you have to specify environment like this 
` ALCHE_API=https://eth-mainnet.g.alchemy.com/v2/API_KEY`
so you have to somehow manage it 

1. first, create `.env` file
2. add your api key to `.env` file
3. run `npm add dotenv`

after you complete the process above, you don't have to worry about your environment anymore

### 4. Fixing something
in your `hardhat.config.js`

replace the module section with this code
```js
module.exports = {
  defaultNetwork: "hardhat",
  networks: {
    hardhat: {
      chainId: 1,
      forking: {
        url: process.env.ALCHE_API,
      },  
      mining: {
        auto: true,
      },
      gasPrice: 0,
      initialBaseFeePerGas: 0,
      accounts: {
        mnemonic: "swap swap swap swap swap swap swap swap swap swap swap swap"
      },
    },
  },
  solidity: {
    version: "0.8.7",
    settings: {
      optimizer: {
        enabled: true,
        runs: 200
      }
    }
  },
  mocha: {
    timeout: 600000
  },
};
```

### 5. install dependencies

just run `npm install`

### 6. run the project
run `npm test`, just that


### Notice
If you have anything to ask, you can directly contact me

and if you want to install and use latest version of node run this
```bash
nvm install --lts
```

and 

```bash
nvm use --lts
```

