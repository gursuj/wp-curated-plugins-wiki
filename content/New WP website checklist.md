# new site best practices
- [ ] organize this
- [ ] also set alll points to checklist. tick off when creating new site, then untick when creating another site

- [ ]   use unique username (that isn't admin, root)
- [ ]   disable search engine indexing (dashboard settings > reading > "discourage search engines)
- [x]   set permalink strutcture & timezone
- [x]   disable comments / discussions, pingbacks in Settings > Writing?
- [ ] disanle xml-rpc (using security plugins like wordfence or in cpalenl wp manager security)
-   set homepage to single page instead of posts archive

1) set uncommon username, strong password
	1) do this especially if using blueprint in Local 
	2) hmm username can be exposed thru rest, rss & other ways. not considered private info (just add `wp-json/wp/v2/users` to end of a wp site)
	3) use loginizer, 2fa instead. hide login page too? tho not recommended by WordFence guys?
	- [ ] create local blueprint or shell script w/ all these?
2) change db prefix? babal host will automatically do this
3) delete Akismet, hello dolly, other plugins
4) just use default theme or Hello (for Elementor) 
	1) make child theme
	2) delete other themes
5) in Settings,
	1) set timezone
	2) set permalink structure (category/post)
	3) Discussion (disable avatars, close comments, turn off link back/pings, etc.) 
		1) comments disabled not just cause you don't use them, but people can inject malicious code to harm other users
	4) require users to have account in order to post, select close comments 1 day, 
	5) deselect email each time a comment is made but select the email me for approval) 
	6) disable Search Engine Indexing if needed
	7) set 2FA for admin login?
6) In Dashboard > Updates, click on `Switch to automatic updates for maintenance and security releases only.` Prevent issues w/ auto-updates to new WP versions 
7) change wp login url
8) disable xmlrpc
9) Install plugins:
	1) WordFence, SEO (link to plugins page), Custom post types (link), Form builder, backup, SMTP?
10) Setup LiteSpeed Cache & Image Optimization if using LiteSpeed server
11) Backup after all these steps completed
12) Check  SSL for non-existent pages
- [ ]  Test in firefox if yoursite.com/404 loads over HTTPS or not. Chromium browsers will redirect tot HTTPS so they are not reliable. You can use curl -I `domain.com/404` to see if it redirects. 
Force HTTPS. There should be a setting for this in your hosting / domain provider
	 --or-- if can't set there, use this in `.htaccess`:
     *chances are your hosting'setting will apply similar rules in .htaccess*. I was told by my host's tech support that using .htaccess for forcing HTTPS is more reliable than from within the host's settings? 
     
```
# redirect http to https
RewriteEngine On
RewriteCond %{HTTPS} off
RewriteRule (.*) https://%{HTTP_HOST}%{REQUEST_URI} [R,L]
``` 

## Choose theme, builder
%% create separate pages for each option? %%
- 2025
- underscorestw? (currently hassle to deploy changes)
- windpress for using tailwind w/ almost any way to build wp theme
- Elementor + ProElements (trying to move away due to potential risk of proElements)