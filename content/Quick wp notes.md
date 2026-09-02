%% use this as sort of quick capture/ brain dump to organize later %%

- also check plugins listed on https://www.searchenginejournal.com/wordpress-plugins/478143/

After enabling search engine indexing, use Google search console to check if page is actually indexed or not, any issues. Can just register domain property under own / company's google account and migrate to client's account later 
use wp functions for images whenever possible since they automatically add important attributes like width, height, srcset

For contact forms, always use:
- Honeypot fields
- Some captcha service
	1) Cloudflare Turnstile is good, also blocks AI bots (requires pointing nameservers to cloudflare for AI blocking). [Useful plugin](https://wordpress.org/plugins/simple-cloudflare-turnstile/)
		- [ ] move that plugin link to [[Recommended Plugins]] after organizing that file
> [!NOTE]- For turnstile plugin
> If site's nameservers aren't pointed to cloudflare (i.e. traffic not routed thru cloudflare), should set `Wdiget Type` to `Managed` to prevent errors

	1) Recaptcha v3 is good & doesn't require user interaction, but requires a [legal notice](https://github.com/Digital-Dai/elementor-templates/blob/main/sections/recaptcha-legal-notice.json), and can slow down site due to multiple requests, downloading fonts

- upon form submission, send email as well as save submissions (in case email send fails. can happen, don't skip)

## Security
1. Force HTTPS redirection in cPanel > Domains.
2. Then enable security measures in cPanel > Softaculous wordpress management.
> [!NOTE]
> you should enable these measures *after forcing HTTPS*, otherwise you will need to manually edit `.htaccess`
> Note that one of the settings changes the wp admin username. You may or may not want to do that.

- Babal host seems to provide Imunify360 which has real-time malware scans. also has setting to stop malicious script (needs to be enabled)
## Plugins
> [!TIP] Hosting-provided plugins
> Your host may also provide plugins. Softaculous is an example
> - [ ] mention the related tag here

### Installing Plugins
%% should prob put this in a page about plugins %%
- Always install plugins from within wordpress. It's best not to download zips, premium versions from random sites, excluding the official [plugin repository](https://wordpress.org/plugins/) or the plugin developers' website (though, caution is needed)

> [!TIP] Can't find plugin in search results
> If the plugin doesn't appear in plugin search results, try to find the plugin repository link for it and use the slug after `plugins/` as the search term
> E.g: for `https://wordpress.org/plugins/litespeed-cache/`, search for `lightspeed-cache`

- Always look up reviews of plugins (especially on reddit)
- Check ratings, number of active installs (common advice is to only install plugins with 100,000+ active installs)
- Ensure plugin has been updated recently, at least updated to work with your wordpress version

## Caching
> [!NOTE]
> Multiple caching, compression mechanisms can cause issues
### LiteSpeed
Check if your host uses a lightspeed server. In cPanel, search for lightspeed, and if there are options for it, just use Lightspeed for caching.

- [ ] try out wp-rocket, wp-optimize, cache enabler. people recommend that if not lightspeed server

To increase maximum upload filesize, eduting .htaccess should be enough. Check servmask "increase maximum upload filesize" article for exact code 

## Domains
- Use **porkbun** for international clients. Has simple pricing structure compared to [Namecheap](https://www.namecheap.com/domains/registration/gtld/com/), provides 1st year discounts on multiple domains (Namecheap only provides on one per user). 
	- No need to get extra web hosting, email services during checkout. Can use email provided by host or Zoho mail (5 gb free/user upto 5 users)
- Use babal host for nepalis (easier payment)
- [useful info](https://www.reddit.com/r/Domains/comments/1lcc4iq/porkbun_cashing_in_now/) on why domain prices may increase (due to being premium domains)
	- just get domain ending in .com, .org or .net as these aren't premium and won't have drastic price increases
	- Cloudflare [doesn't sell premium domains](https://www.reddit.com/r/webdev/comments/18v5d6r/comment/kfooztu/) so domains bought from them won't increase drastically in price. Note: you can't change nameservers on cloudflare domains though you should be able to point to your site using just ip addresses
	- additionally, can pay for multiple years in advance to lock in that price for those years
- can easily transfer domains to cheaper provider. Some will provide free 1 year for doing so
	
> [!warn] Shady registrars (GoDaddy)
> Some domain registrars like GoDaddy are known to increase the price after you search for a domain on their site.

## SEO
- [ ] disable site indexing in wp settings, general when developing.  Enable when site launched
Use an seo plugin (insert reference to seo section in plugins page), generate sitemap, og images, other best practices (write here as you learn)
Submit site to Google search console to speed up indexing, find issues (& fixes) regarding indexing

- Elementor editor performance depends on hosting server's specs. So, on low-end server, the editor will lag even on high-end user devices
- submit [google de-index requests](https://support.google.com/webmasters/answer/9689846) for removed pages still being shown on google search

## Useful links
- Browse [codebases / SVN repos for wp plugns](https://plugins.svn.wordpress.org/) *useful for checking changelogs  of softaculous plugins. changelogs are located in trunk/readme*
	- tbh svn repo for the plugin should be linked to in the `Development` tab of the plugin's wordpress.org plugin page

## Version control / tracking 
- currently, I've been initializing the active theme's folder as a git repo
	- someone was saying you can just track the `/wp-content/` folder and ignore non-custom plugins?
	- [ ] look up best practices / what others recommend
## Domain registrars
- Porkbun - Simple pricing (compared to NameCheap); Also doesn't raise prices & other problems like w/ NameCheap (according to redditors)

## Force redirect HTTP to HTTPS #security
in `.htaccess`, set these rules at the top of the file:
According to Babal Host support, using rules like this is more reliable than the force HTTPS setting in cPanel
```apacheconf
RewriteEngine On
# Detect HTTPS correctly (even behind proxies)
RewriteCond %{HTTPS} !on
RewriteCond %{HTTP:X-Forwarded-Proto} !https

# Allow SSL/domain validation files over HTTP
RewriteCond %{REQUEST_URI} !^/[0-9]+\..+\.cpaneldcv$ 
RewriteCond %{REQUEST_URI} !^/\.well-known/pki-validation/[A-F0-9]{32}\.txt(?:\ Comodo\ DCV)?$ 

# Redirect HTTP → HTTPS
RewriteRule (.*) https://%{HTTP_HOST}%{REQUEST_URI} [L,R=301]
```

## adding videos to site #tips
- whenever possible, upload vids to youtube, then embed
	- [benefits of using yt](https://www.reddit.com/r/SEO/comments/s8tv4c/is_it_better_for_seo_to_host_your_own_video_files/htiut4s/)
	- this is because youtube will optimize the video for streaming so you don't have to
	- bandwidth for video will also go through yt. If you add a video directly to your site, it may increase load times, and can even cost more due to bandwidth, depending on your host
	- can set video to unlisted so it doesn't show on search results, your profile page

## Managed hosting #maintenance
- "managed hosting" refers to server-side software (apache, php) being manged by host, contrast to a VPS
	All Babal Host plans are considered managed hosting. just marketing term in this case
- "managed **WordPress**" Hosting means wordpress itself & plugins are managed. Host may just leave auto-updates on so be careful w/ that
Thus, take care which type of hosting you're getting out of these two. Otherwise, typically, you'd be the one handling wordpress updates, maintenance

- [ ] move to somewhere that lists steps on migrating wp site manually (w/o) plugins
- after migrating, check wp-config.php (search for `password`) to ensure db isn't using default db login details (root, root)
## Gutenberg vs FSE
- gutenberg refers to using blocks
- FSE means using gutenberg-esque `Site Editor`(new black UI) for editing templates
- Classic themes like GeneratePress use the `Customizer`(old white+blue UI) for customizing site
	- Customizer would usually be used for Site Identity on vanilla site
- can reach both using Appearance > Themes > Customize (on current active theme)	

## separate accounts for admin, editor ??
use editor account for publishing pages, posts
	or assign created pages, posts to editor account
	this because admin username can get leaked as author of posts. tho username not considered private info by wp devs?
	also helps ensure clients don't break site

## document root #domain
When adding a domain in shared hosting, it will ask where to set the Document root
This just means what files to load when using the domain. Set it to an existing folder to point to it (helpful for redirecting a domain to somewhere), or create a root (outside public_html if a site already exists there) then install wp in that folder.

- shortcodes are just ways to call php functions from the site editor / frontend
    + pass attribs too
  - for reused content, use template parts, blocks

## if block editor is slow on local by flywheel
- try turning off xdebug (& ensuring it's off) using these steps: https://community.localwp.com/t/how-can-i-disable-the-xdebug-php-extension/18120
- it might stay enabled even if you disable in local dashboard, so use above steps

## thoughts on:
###  Ollie wp
only ok ish, barebones for free tier. can use to get modern base styles, pre made common patterns

## media library organizer plugin recommendation
- filebird. Unlimited folders on free version. Large install count plus actively audited on wordfence. Doesn't force premium version ads. Doesn't actually move files so no risk of breaking.
- otherwise folders by premio also looks decent, has media replace features

## wp search regex 
my recommendation for searc-replace plugins
tip: in options, select start in Advanced mode
