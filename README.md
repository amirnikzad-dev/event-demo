# Solidity Event Demo

A minimal smart contract built while learning Foundry and the EVM.

## What it does

`EventDemo.sol` demonstrates how smart contracts communicate with the outside world using Events.

- The `setValue` function updates a state variable.
- When it updates, it emits a `ValueChanged` event.
- The event parameters are marked `indexed`, which allows off-chain applications (like frontends) to efficiently filter and search for specific logs.

## What I learned

- How `event` and `emit` work in Solidity.
- The difference between state variables (which live in storage) and events (which live in transaction logs).
- How the `indexed` keyword affects how data is stored in a transaction receipt.
- How to use Foundry's `vm.expectEmit` cheatcode to test that an event was emitted with the correct values.
- How to inspect the raw JSON logs of a transaction using `cast send --json`.

## How to run

Compile and test:

    forge build
    forge test -vv