# doveide/homebrew-tap

```sh
brew install --cask doveide/tap/dove
```

`Casks/dove.rb` keeps itself at the latest stable release of [doveide/dove](https://github.com/doveide/dove): every ten minutes [a workflow here](.github/workflows/update-cask.yml) writes that release's version and the checksum of its `.dmg`. Everything else in the cask is edited here by hand.
