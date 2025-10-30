# Crystal Example with Shards

This is a simple Crystal project that demonstrates basic Crystal syntax and how to use the Shards package manager.

## Files Included

- `shard.yml` - The dependency configuration file for Shards
- `src/main.cr` - The main Crystal source file
- `example_7f3b1a.cr` - A randomly named Crystal file as requested

## How to Use

1. Install Crystal: https://crystal-lang.org/install/
2. Install Shards (usually comes with Crystal installation)
3. To run the program directly:
   ```
   crystal src/main.cr
   ```
4. To build and run:
   ```
   crystal build src/main.cr
   ./main
   ```
5. To work with dependencies:
   ```
   shards install
   ```

## About Shards

Shards is Crystal's package manager. It allows you to:
- Define dependencies in `shard.yml`
- Install dependencies with `shards install`
- Update dependencies with `shards update`
- Build packages with `shards build`

The `shard.yml` file in this project shows the basic structure for defining dependencies and build targets.