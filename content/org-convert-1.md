%% this is just directly converted from org to markdown. need to clean up, organize, link properly %%
- [ ] maybe ask ai to go thru and organize?

# host / share this publicly
## maybe use org-roam to manage knowledge base, then publish?

Maybe there's no need to create an entire wiki style thing. Just do individiual blogs? Based on this [article](https://www.devas.life/why-a-linear-notes-app-is-sufficient/?ref=takuyas-newsletter) "don't waste time organizing notes"

would be nice to easily include links whenever a concept is mentioned (like how i did in remnote).emphasis on would be. Not necessary


## **move this to google docs for sharing info to others?**

-   or just use markdown or org file + git repo
-   Move to astro starlight if google docs starts limiting us

Need to move fast for now than be cool, technical

-   though, benefits of astro:
    -   can use org mode files / syntax
    -   any local text editor, vim binds
    -   sitewide search. huna ta google docs can also search across document tabs
    -   cleaner, memorable urls

## share in wp nepal group?



# Mention settings, tips to use for wp plugins too in docs site?

Like for annasta search, skillshm (swiffy slider,  responsive lightbox)



- [ ] write tips doc for same height image carousel (from glmd)



# content to put



## initial installation

-   set admin username to something other than adimn
-   set strong password (use password manager like bitwarden)
    -   advise to use bitwarden for saving passwords, sharing
-   set proper permalinks and timezone
-   if needed, rename default uncategorized category to Blog
-   set site name, description and favicon

-   pathways for elementor or blocks? (mark blocks as comings soon)
-   required stuff:  (maybe create wp-starter template w/ this setup?)  
    -   elementor (plus proelements)
    -   Hello elementor & then set new homepage as default homepage
    -   all in one wp migrate
-   local dev environment(local, laragon but setup latest php, apache & mariadb instead of mysql)
    -   optional: phpmyadmin instead of built-in program
-   import methods
    -   ai1wm
        
        -   remember to save permalinks structure (twice for old plugin?)
        optional: link to [this article](https://shameem.me/increase-upload-limit-for-all-in-one-wp-migration-plugin/) for file limit
			need to edit [diffrent file](https://community.localwp.com/t/how-do-i-increase-upload-size-limit/22250/2) for Local



## tips and tricks

## downloading specific plugin version
- go to plugin's wordpress.org plugin page
- add `/advanced` to url or go to  `Development` tab, then  `Advanced View`
- there should be dropdown at bottom of page to download a specific version

### img auto scroll carousel
#### For elementor (uses swiper.js):
- [ ] link to ddai elementor snippets github repo. code in that one doesn't have latest changes from distinct site
- write down settings, css here? tho i think there's already blog posts for that
- limitation: need to explicitly set no. of slides. smaller imgs may have gaps cuz autoSlides for different width imgs was buggy as of 2025-11-27 Thu.
#### For custom theme:
- use splide? minimal code example: 
	```js
  import Splide from "@splidejs/splide"
  import { AutoScroll } from "@splidejs/splide-extension-auto-scroll"
  import "@splidejs/splide/css/core"

  new Splide(".splide", {
    height: "clamp(50px, 9svh, 110px)",
    autoWidth: true,
    type: "loop",
    gap: "30px",
    pagination: false,
    arrows: false,
    breakpoints: {
      // for max 1023px i.e. till desktops
      1023: {
        height: "clamp(40px, 6svh, 80px)",
        gap: "20px",
      },
    },
  }).mount({ AutoScroll })
	```
- shadow / fade gradients on sides (only looks good on black bgs)
	```css
	.side-fade-gradient {
  --blur-width: 50px;
  position: relative;

  /* blur edges */
  &:before,
  &:after {
    content: "";
    position: absolute;
    z-index: 10;
    width: var(--blur-width);
    top: 0;
    height: 100%;
    pointer-events: none;
  }
  &:before {
    left: 0;
    background: linear-gradient(
    to right,
    rgba(0, 0, 0, 1) 20%,
    rgba(0, 0, 0, 0)
    );
  }
  &:after {
    right: 0;
    background: linear-gradient(
    to left,
    rgba(0, 0, 0, 1) 20%,
    rgba(0, 0, 0, 0)
    );
  }
}
@media (max-width: 767px) {
  .side-fade-gradient {
    --blur-width: 25px;
  }
}


	```

### enable elementor for custom post types

<https://elementor.com/help/does-elementor-work-with-posts-and-custom-post-types/>
NOTE: you must create a single post template for this post time if you want to edit a specific post with elementor



### force reload (to refresh css cache)

haven't had to deal with this in a while



### use Hello Elementor & default elementor widgets, post types, loops instead of fancy theme



### use hover effects on buttons to make it feel interactive

possible choices:

-   make brighter or darker using filters, opacity
-   swap background & border color with foreground
-   underline or highlight for links



### always [check contrast](https://color.adobe.com/create/color-contrast-analyzer) between background & foreground (text, buttons)



### get full-res image from figma (using view-only account)

look up better way



### note on auto-updating plugins

plugins can break at times so take care
better to just regularly manually update (locally first, then update plugins on site after ensuring nothing broken )

also, check security vulnerabilities in cpanel regularly

-   NOTE: if plugin needs to be deleted, delete it on live site, not locally
    -   since plugin will still remain after importing local backup



### elementor Container full width vs boxed



### use preview and inspect styles using dev tools, modify css, use custom css as last resort



### adding custom css

using selector, !importants (last resort), inspecting elements to get selector, specifying id, class 



### adding custom js

using html widget, `DOMContentLoaded` listener, making widget absolutely positioned



### adding custom code to all pages (e.g: analytics, js library CDN)

<https://elementor.com/help/custom-code-pro/?utm_source=custom-code>

-   instead of adding HTML widget to header, footer that may get deleted



### editing a template shows '[The content area was not found](https://elementor.com/help/the-content-area-was-not-found-error/?utm_source=editor-panel&utm_medium=wp-dash&utm_campaign=learn)'

solution: if above solutions don't work, might be that you accidentally changed theme 



### save GSAP scrollTrigger animated services from distinct to git repo



### save distinct client logo carousel as advanced infinite carousel in git repo

-   uses "carousel" widget instead of "image carousel"
    -   allows using any widgets inside carousel
    -   more control over individual image sizing



### save distinct custom cursor code in git repo

-   save as js, css script instead of elementor element for simplicity
    -   put comments of where to place & how to enqueu



### save custom cursor from distinct to git repo

-   useful since it has some logic for detecting if pointer device connected or not



### if elementor doesn't load css

-   might be version mismatch w/ elementor & proelements
    :p prob don't mention
-   might happen if you edit an elementor page /w wordpress gutenberg editor instead
    -   to fix, just open "Edit with Elemntor", make some change & publish it
-   else look up other methods online
-   just restore backup as last resort



## best practices

-   use semantic html
    -   proper heading level
-   recommend page building 101?
-   proper image size for Image widget depending on how large it will be



### responsive design best practices

1.  12-8-4 column layout

    <https://freedium.cfd/https://medium.com/design-bootcamp/12-8-4-column-system-for-responsive-grids-df207a58ebc>
    <https://m2.material.io/design/layout/responsive-layout-grid.html#columns-gutters-and-margins>

2.  ideal font sizes

    <https://www.learnui.design/blog/mobile-desktop-website-font-size-guidelines.html>



### contact forms

-   set from field to email w/ own website's domain
    i.e. from & to will prob be same
    -   then, set reply-to field to user submitted email
    -   setup SPF,DKIM,DMARC records, smtp to ensure deliverability
-   NOTE: when developing locally, emails may not be sent due to being intercepted by
    Local, whatever you use for hosting site
    -   test on staging / live site



# put author for pages as well (for clout hehe)



# make docs site for other things too

%% could just put these as extra stuff / misc pages in the docs site.  %%

## custom email
## free hosting for static / code sites
### free DNS services (for managing DNS records)
- Cloudflare (provides DDoS protection, blocking AI bots, caching & more on free tier)
- [ ] duckdns is free too now (haven't looked into it but could be an option)
#### not recommended
-   namecheap free dns. used this for newheaven. dashboard wouldn't load for some reason. thankfully I had setup everything during the initial account creation
-   freedns.afraid.org. On free tier, other people are allowed to create subdomains on your domain w/o your permission. High chances of scam sites running there. https://freedns.afraid.org/queue/explanation.php
### netlify, no vercel or cloudflare?

# recommended plugins & other info from [extra-learning.org](file:///home/sujal/org/notes/extra-learning.md)