<!-- deskcrew-header:start -->
<p align="center">
  <a href="https://deskcrew.io"><img src="https://deskcrew.io/logo.png" alt="DeskCrew" width="96" height="96"></a>
</p>

<h1 align="center">jekyll-deskcrew</h1>

<p align="center"><b>Jekyll plugin that adds the DeskCrew support widget to every page and post</b></p>

<p align="center">AI live chat, tickets and a help center, configured from _config.yml.</p>

<p align="center">
  <a href="https://deskcrew.io"><b>Website</b></a> •
  <a href="https://deskcrew.io/integrations"><b>Integrations</b></a> •
  <a href="https://deskcrew.io/agents"><b>For agents</b></a> •
  <a href="https://deskcrew.io/signup"><b>Sign up</b></a>
</p>

<p align="center">
  <a href="https://github.com/deskcrew-io/jekyll-deskcrew/stargazers"><img src="https://img.shields.io/github/stars/deskcrew-io/jekyll-deskcrew?style=flat&logo=github&label=Stars&color=ffd33d" alt="GitHub stars"></a>
  <a href="https://github.com/deskcrew-io/jekyll-deskcrew"><img src="https://img.shields.io/github/license/deskcrew-io/jekyll-deskcrew?style=flat&label=License&color=e3a82b" alt="License"></a>
</p>

<p align="center">
  <a href="https://deskcrew.io"><img src="https://img.shields.io/badge/Visit_our_website-6366F1?style=for-the-badge&logoColor=white" alt="Visit our website"></a>
  <a href="https://discord.gg/hdWZgrYDqB"><img src="https://img.shields.io/badge/Join_our_Discord-5865F2?style=for-the-badge&logoColor=white&logo=discord" alt="Join our Discord"></a>
  <a href="https://x.com/getdeskcrew"><img src="https://img.shields.io/badge/Follow_%40getdeskcrew-000000?style=for-the-badge&logoColor=white&logo=x" alt="Follow @getdeskcrew"></a>
  <a href="https://whop.com/deskcrew/"><img src="https://img.shields.io/badge/Join_us_on_Whop-FF6243?style=for-the-badge&logoColor=white" alt="Join us on Whop"></a>
  <a href="https://www.tiktok.com/@deskcrew"><img src="https://img.shields.io/badge/Follow_on_TikTok-111111?style=for-the-badge&logoColor=white&logo=tiktok" alt="Follow on TikTok"></a>
  <a href="https://www.instagram.com/costnerner/"><img src="https://img.shields.io/badge/Follow_on_Instagram-E4405F?style=for-the-badge&logoColor=white&logo=instagram" alt="Follow on Instagram"></a>
  <a href="https://www.youtube.com/channel/UCW7g7TLiUbnK8zWF513ckFA"><img src="https://img.shields.io/badge/Watch_on_YouTube-FF0000?style=for-the-badge&logoColor=white&logo=youtube" alt="Watch on YouTube"></a>
</p>

<p align="center">
  <a href="https://github.com/deskcrew-io/jekyll-deskcrew"><img src="https://deskcrew.io/packages/deskcrew-star.gif" alt="Find DeskCrew useful? Star this repository. One click helps other small teams find us." width="640"></a>
</p>
<!-- deskcrew-header:end -->

![DeskCrew widget on every Jekyll page](https://deskcrew.io/packages/deskcrew-jekyll.gif)

**Live chat, an AI support chatbot and a help center for Jekyll, from one line in `_config.yml`.** jekyll-deskcrew adds the [DeskCrew](https://deskcrew.io) support widget to every page and post of a Jekyll site: visitors chat with an AI that answers from your knowledge base, anything it cannot answer becomes a ticket, and a human approves every reply before it sends. No layout edits, no `_includes` changes, no JavaScript to write.

Works with any theme (Minima, Just the Docs, Chirpy, al-folio, Beautiful Jekyll) and any host that runs plugins (Netlify, Cloudflare Pages, Vercel, GitHub Actions). Free plan, no credit card: https://deskcrew.io/signup

## Use it for

- **Live chat on a Jekyll blog or documentation site** without touching the theme.
- **An AI chatbot for docs**: it answers from the help articles you publish and hands off to a person when it is unsure.
- **A contact form replacement**: visitors ask in the widget, you get a ticket, no form backend or serverless function to host.
- **A help center for a static product site** that stays on your domain.
- **Replacing a paid chat widget** (Tawk.to, Crisp, Intercom, Zendesk) with one that starts free and never sends a reply you did not approve.

## Install

```ruby
# Gemfile
group :jekyll_plugins do
  gem "jekyll-deskcrew"
end
```

```yaml
# _config.yml
plugins:
  - jekyll-deskcrew

deskcrew:
  key: pub_your_widget_key # from your DeskCrew dashboard, Install page
  board: your-board # optional
  # color: "#4f46e5"        # optional, 6-digit hex
  # position: right         # optional, or left
  # greeting: "Hi! How can we help?"
  # enabled: false          # keep the plugin installed but switch the widget off
```

Build the site. The launcher appears on every generated HTML page. GitHub Pages does not run custom plugins; build with GitHub Actions or another host instead.

## How it works

A `post_render` hook injects one `<script>` tag before `</body>` on every page and document with an `.html` output. Every value from `_config.yml` is validated and HTML-escaped first; a missing or malformed key means nothing is injected, and a page that already carries the tag is never given a second one.

## FAQ

### How do I add live chat to a Jekyll site?

Add `jekyll-deskcrew` to the `:jekyll_plugins` group in your Gemfile, list it under `plugins:` in `_config.yml`, and put your widget key under `deskcrew:`. Build the site. Every generated page and post carries the chat bubble.

### Does it work on GitHub Pages?

GitHub Pages' built-in build only runs an allowlist of plugins, and this one is not on it. Two options: build with a GitHub Actions workflow (the standard `actions/jekyll-build-pages` or your own `jekyll build`) and deploy the output, or skip the plugin and paste the one-line widget snippet into `_includes/head.html` as described at https://deskcrew.io/integrations/jekyll. Netlify, Cloudflare Pages and Vercel run plugins as normal.

### Does it change my theme or layouts?

No. A `post_render` hook inserts one script tag before `</body>` on every HTML page and document. Your layouts, includes and CSS are untouched, and the widget renders inside a Shadow DOM so your styles and its styles never collide.

### Can I turn it off for some pages or in development?

Set `enabled: false` under `deskcrew:` in `_config.yml` to keep the plugin installed with the widget off. For per-environment control, keep a `_config.dev.yml` with `enabled: false` and pass it with `--config _config.yml,_config.dev.yml` when serving locally.

### Is the AI chatbot going to make things up?

It answers only from the knowledge base you publish on DeskCrew and says so when it does not know. Anything it cannot answer becomes a ticket, and a person approves every outbound reply.

### Is there a free plan?

Yes. The free plan includes the chat widget, ticketing, a public help center and a monthly AI answer allowance, with no credit card: https://deskcrew.io/pricing

### Which Jekyll versions are supported?

Jekyll 3.9 and 4.x on Ruby 2.7 or newer.

## What the plugin adds to your site

One script tag loading `https://deskcrew.io/desk.js` with your public widget key. The widget runs inside a Shadow DOM and does not touch your styles. Terms: https://deskcrew.io/terms. Privacy: https://deskcrew.io/privacy.

## License

MIT
