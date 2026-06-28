#wordpress 
- [x] move notes from org file to here. 
- [ ] try [ploogins](https://ploogins.com/) for describing usecase and finding plugins
    + recreate functionality yourself? meh not much money to be made, too much time but idk
    + could do sponsored obv. but idk
    + tech details: https://nitter.net/altari01/status/1987923180023914905#m
- [ ] try to publish using [[Obsidian-notes-todos#Publishing|different free methods]]
- [ ] tag plugins w/ 'essential', 'elementor', ...
    'host-provided' i.e. if host provides this, can just use this one since its good enough. examples: siteSEO, loginizer
- [ ] structure this similar to fmhy.net? i.e. headings for categories, list items for plugins
- [ ] go thru old sites & list plugins used
	- [ ] wwtl
	- [ ] sklshm
	- [ ] distinct
## Caching / Optimization
- LiteSpeed: requires litespeed hosting server (Babal host ones already have this) + plugin. Caches site files for faster load speeds. Also has autuo img optimization built-in
- [ ] WP Rocket (yet to try)
- Smush: img optimization. had issues with using cached file if you upload new/edited img w/ same old filename. not sure if fixed
- Misc: use [squoosh](squoosh.app) for compressing imgs, [[Handbrake]] for videos before uploading to wp
## Popups  (notice / dialog box)
- for elementor, just use [elementor popups](https://elementor.com/help/how-do-i-create-my-first-popup/)
- else, https://wordpress.org/plugins/popup-maker/
	- pro tip: set popup theme to lightbox

## Search & replace
- for searching in database tables: [Better Search Replace](https://wordpress.org/plugins/better-search-replace/)
- for searching in files: [String Locator](https://wordpress.org/plugins/string-locator/)
- Elementor has built in string replacer in `Dashboard > Elementor > Tools > Replace URL`

> [!INFO] Use-cases
> -  Useful when migrating domains, from local to live site. Most backup plugins should automatically set the correct domain when importing
> - If you upload custom fonts to #elementor and migrate between domains, the font url may still point to the old one. 
> 	- To fix, just use Elementor's built-in replace tool mentioned above. 
> 	- Can also be prevented by setting relative url instead of absolute as [mentioned here](https://wordpress.org/support/topic/font-downloaded-from-incorrect-url-after-migrating-site/#post-17308581)?

## Annasta filters     #woocommerce
-   really great free woocommerce product filter

> [!NOTE]- pro tip: make elementor searchbar open shop page with applied filters
> add custom html widget with this to header having elementor search bar widget:
> ```html
> 		<script>
> 				document.addEventListener("DOMContentLoaded", function() {
> 				const form = document.getElementById('headerSearch').querySelector('form');
> 				const hiddenInput = document.createElement('input');
> 				hiddenInput.type = 'hidden';
> 				hiddenInput.name = 'post_type';
> 				hiddenInput.value = 'product';
> 				form.appendChild(hiddenInput);
> 		});
> 		</script>
> ```

## wps hide login
## Woocommerce
### catalog mode
❌ [yith](https://yithemes.com/themes/plugins/yith-woocommerce-catalog-mode/) has only few features on free, 
❌ "ultimate ..." stores products separately from woo (in separate db)
❌ advanced plugin is not free
- [ ] not sure if i tried this: https://wordpress.org/plugins/woocommerce-catalog-enquiry/
- last resort: code snippets. hard for clients to remove later tho: https://quadlayers.com/enable-catalog-mode-in-woocommerce/
### [Request for Quote](https://wordpress.org/plugins/woo-rfq-for-woocommerce/)
replaces buy buttons w/ request for quote ones, also hides prices
i gave it a [5-star review](https://wordpress.org/support/topic/great-plugin-to-turn-store-to-catalogue-manually-set-quote-prices/)
also serves as "catalogue mode" plugin
	most catalogue mode plugins have few features, way too freemium
	else, can just do catalogue stuff [manuallly](https://quadlayers.com/enable-catalog-mode-in-woocommerce/). but hard for clients to remove later, and might miss some things. need to keep up w/ woo updates too
## proElements     #elementor
## GTranslate
%% used for ez translating to different languages for sasto nordic %%
might have to look into wp & internationalization stuff
- [ ] wpml seems to be popular for this
- [ ] add others used in glohmed, wwtl, sastonordic
## SEO
- the seo framework
- SiteSEO #host-provided
	- good enough
	- pro version provided for free nowadays on Babal Host
- [[#^8b4d0f|Yoast]] #not-recommended	
- [ ] RankMath (seen a lot of people mention this)
### tips
- [ ] enable indexing after site is in a finished / polished state
- [ ] disable indexing, sitemap for pages you don't want users to visit (archives by author, category etc.)
- [ ] set favicons using favicon.io or realfavicongenerator.net
- [ ] set og images, titles, descriptions
	- [ ] [test, generate required html code here](https://www.opengraph.xyz)
Recommended image sizes	
%% move these to separate notes/ todos regarding SEO  %%
	Facebook: 1200x630 px
	Twitter: 1200x675 pixels
## tawk.to or facebook messenger for live chat bubble
-   can't do similar with whatsapp
## [google reviews](https://www.trustindex.io/google-reviews-widget/)
-   test out the ones listed here? trustindex one seems good (used on tarakeshwor)
    -   trustindex allows filtering to reviews w/ specific no. of stars
## google maps
-   just embed using link from google maps
    -   elementor widget can be used w/o api key but sometimes inaccurate location shown
        just use name of place & plus codes shown in map location (e.g: Q73V+J8)
-   or embed
## [post-types-order](https://wordpress.org/plugins/post-types-order/) for ordering posts (works w/ custom post types too)

after ordering posts,
set Elementor query widget's `order` setting to "Menu order"
## [required taxonomies](https://wordpress.org/plugins/required-taxonomies/)
doesn't work with post types created using metabox?
works with Pods tho
## Email SMTP 
*emails from cPanel created email accounts aren't sent to custom domains, google / MS pro emails by default. Setting up SMTP fixes it*
In general, it's best to just enable it to prevent any delivery issues
-   elementor forms should work fine w/ free email accounts, cPanel webmail
	-   had issues with google workspace so need to setup SMTP
	- [ ] always test sending email (thru smtp plugin's test mail feature) after setting up smtp 

- <https://wordpress.org/plugins/wp-mail-smtp/>
	- [guide](https://wpmailsmtp.com/docs/a-complete-guide-to-wp-mail-smtp-mailers/). free version is good enough
	- use w/ [brevo](https://brevo.com)
- Babal Host / Softaculous may also provide a pro plugin for SMTP, which is good enough	
## Custom post types, taxonomies
- [CPT Editor](https://wordpress.org/plugins/cpt-editor/). Shows all post types registered from anywhere
	- [ ] could be useful for glohmed cause not all custom post types are shown in metabox
- CPT UI is decent too. Might be better to just declare types in theme's functions file to easily modify later without needing plugins

> [!NOTE]  Registering too many custom post types can have performance impacts
This is because the custom post type registration process is executed on every site request, even if the custom post type is not being used on that page.

### Pods 
-   remember to enable Elementor editor for custom post types (in Dashboard > Elementor > Settings)
-   Panda pods for repeating fields (doesn't support nested repeating? forgot. look into better ways)
- these are called pods,not CPTs? Huna ta kaam ustai garcha
## coming soon page
### [nifty](https://wordpress.org/plugins/nifty-coming-soon-and-under-construction-page/)
use this with wps hide login
### [elementor method](https://elementor.com/help/coming-soon-elementor/)
## backups
- all in 1 wp migrate
	- [old version](https://github.com/jewelhuq/All-in-One-migration-6.7-version) w/ unlimited size & restore backup functionality:
	- [ ] look for better alternative
- Babal Host may provide Backuply pro for free, which is good enough too. Pro version allows saving backups to cloud storage (google drive, dropbox) instead of just downloading
- Server's cPanel will prob also come w/ backup (jetBackup, immunify?), which can help
-  [wPVivid](https://wpvivid.com/pricing/backup-migration) for backups. don't remember how this was. i added this to this list long ago
- [WayBackPress](https://github.com/stardothosting/shift8-waybackpress) recover WP site from wayback archive 
### forms (contact forms, signup, ...)
*for contact forms, it's best to setup [[#Email SMTP]] & also save submissions in case of email delivery issues*
- [ ] write or link to best practices here? like from email should be set to email that has own website's domain (for preventing delivery issues). User's email should be set for reply-to
1. If using Elementor pro, Elementor's forms should be more than enough
2. ws forms lite
	no date, file upload fields on free. has multi-step forms, captcha, turnstile
3. forminator. has more free fields than ws, multi-step (using page breaks), captcha, allows [saving incomplete forms](https://wpmudev.com/blog/save-continue-forminator/)
4.  <del>wp forms lite</del>
    no tel input type, doesn't save submissions on free? 
5.  <del>contact form 7</del> #not-recommended 
    redditors have -ve opinions on this. doesn't store submissions (on free tier? seems there's [extra plugin](https://wordpress.org/plugins/contact-form-cfdb7/))
- [ ]  Maybe formspree and other services can be used instead of smtp, form plguins?
### gallery, lightbox
-   <https://elementor.com/blog/best-wordpress-image-gallery-plugins/?utm_source=google&utm_medium=cpc&utm_campaign=10759652828&utm_term=&lang>=
    -   none of these offer both video & img in the same gallery? might have to look for other
    -   select one that has lightbox, masonry layout in free tier
## non-plugin stuff
### make guide on manual newsletter (i.e. w/o using dedicated newsletter platforms)
maybe look into free newsletter platforms?
1.  simple newsletter form on website (just sends email address to site owner)
2.  [Blocks](https://app.useblocks.io) (drag n drop html designer)
    -   export html file, then open in browser and copy all elements, then paste in email
3.  use outlook groups to maintain mailing list
    -   set group email in bcc field, not in To / recipient
    groups are possible in gmail too?
4.  handling unsubscribing
    -   can just set unsubscribe link to be mailto & specify body asking to unsub
    -   then remove that email from mailing list group
## Misc. plugins
- [Really Simple Featured Video](https://wordpress.org/plugins/really-simple-featured-video/) - Set a featured video instead of featured image for posts
## non-recommended 
%% similar to https://fmhy.net/unsafe. prob should take more inspo from FMHY regarding page organization n stuff %%
this can be used to quickly search for a plugin and see if i recommend it or not
### plugins
- Yoast SEO ^8b4d0f
	- redditors said it doesn't do much / only provides suggestions regarding SEO
	- anyhoo, they were recommending The SEO Framework instead
### Misc
- Hostinger: Raises hosting renewal prices by a lot after 1st year
- GoDaddy: Known to perform Domain squatting (If you search for domain through them, they'll claim the domain and ask for exorbitant prices). Also other negative experiences
