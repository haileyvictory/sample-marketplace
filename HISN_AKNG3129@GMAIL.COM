HISN 
# Sample Marketplace

A sample GitHub Copilot plugin marketplace with two test plugins:

| Plugin | Description |
| --- | --- |
| `test1` | A sample plugin for checking skill installation. Includes the `test1-check` skill. |
| `test2` | A second sample plugin for checking skill installation. Includes the `test2-check` skill. |

## Install with the Copilot CLI

```sh
copilot plugin marketplace add houghj16/sample-marketplace
copilot plugin install test1@sample-marketplace
copilot plugin install test2@sample-marketplace
```

Then ask Copilot to run the `test1-check` or `test2-check` skill to confirm the install.

## Install in VS Code

Add the marketplace to your settings:

```json
"chat.plugins.marketplaces": ["houghj16/sample-marketplace"]
```

Then run **Chat: Open Customizations** and install `test1` or `test2`.

## Publishing an update

Bump the version in both places, then commit and push:

1. `plugins/<name>/plugin.json`
2. The matching entry in `.github/plugin/marketplace.json`
