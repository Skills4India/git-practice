# Discount check practice

A small shop gives a discount of 10 on a price of 100. `checks/verify.sh` confirms that the discounted price is 90.

## Try it on your computer

Open Git Bash in this folder and run:

```bash
bash checks/verify.sh
```

The check passes here. The same check fails when GitHub runs it on a pull request.

## Your task

1. Put `README.md`, `.gitattributes` and the `checks` folder on the `main` branch of your own public practice repository.
2. Create a branch, add `.github/workflows/check.yml` and open one pull request.
3. Wait for the failed check. Read the log and find the first error that explains the failure.
4. Correct one line in the workflow and push to the same branch.
5. Confirm that the same check now passes in the same pull request.

Leave the price, the discount and the expected value as they are.
