- https://wordpress.org/plugins/ai-alt-text-builder/ (easily generate alt  text w/ AI. provdes free tokens)
- [ ] fail2ban. loginizer might be alternative to this?
- [ ] [unused media](https://www.youtube.com/watch?v=9TKtirziqAE). use this for glohmed? search for other similar plugins too
## misc
- [ ] [GeneratePress](https://generatepress.com) . Theme w/ bunch of useful blocks. Recommended by many
## plugins
### [[Recommended Plugins#Custom post types, taxonomies]]
-  [ ] try out ACF. seems to be most popular.
1.  try out [carbon fields](https://carbonfields.net/) as pods alternative (need to code though)
    -   allows nested repeaters so that's a plus
    -   use in a template site or practice website
    -   not maintained? might not matter if it works well tho
2.  try out ACF?
3.  [CMB2](https://github.com/CMB2/CMB2) (code)
4.  [create-content-model](https://github.com/Automattic/create-content-model)
    only for wordpress.com? idk
5.  CPT or something used by dalla for tarakeshwor
6.  <https://metabox.io/lite/>

- [ ] [windpress](https://wind.press/). use tailwind w/ different page builders (includes custom theme) + bunch of other related features
- [ ] [mega forms](https://wordpress.org/plugins/mega-forms/). form plugin made fully free by dev
### breadcrumbs
3 choices found. there might be other better ones
last 2 are useful if using code instead of elementor?
1.  elementor widget available if yoast seo installed
    <https://wpwax.com/how-to-add-elementor-breadcrumbs/#How_to_Add_Elementor_Breadcrumbs_to_Your_Website>
2.  [NavXT](https://mtekk.us/code/breadcrumb-navxt/)
    weird docs
    need to use sidebar
3.  [Breadcrumb](https://pickplugins.com/documentation/breadcrumb/)
    need to place in header.php file
- [ ] https://www.wpbeginner.com/wordpress-security
	If wordfence too heavy / impacts perf, use ASE
		tho can set wordfence to use low-resource scanning in settings that distributes scans over time (different from the low-end settings preset, "limited scan")
		Dashboard > Wordfence > Scan > Performance Options > "Use low resource scanning"
		- wordfence functions can be completed by other plugins / means too. (e.g: loginizer for blocking login attempts, code snippet or softaculous security measure for blocking author scans etc.)
		- WordFence > All Options > **Email Alert Preferences** > set `Alert me with scan results of this severity level or greater:` to `High`
### Security
- <https://wordpress.org/plugins/loginizer/> block brute force attempts #host-provided 
	Also allows login with other services (google, github, Twitter, wordpress)
- [Safe SVG](https://wordpress.org/plugins/safe-svg/)
- [imunify360](https://www.reddit.com/r/sysadmin/comments/1mx381f/anyone_running_imunify360_without_csf_on/). #host-provided no need for something like WordFence w/ this?
### Custom roles
%% best to just define custom roles in custom plugin if you are using proper workflow (push code, pull db). these plugins will store roles in db so can be troublesome having to keep db in sync %%
- [ ] Admin Menu Editor
- [ ] https://wordpress.org/plugins/user-role-editor/
- [ ] https://wordpress.org/plugins/advanced-access-manager/. has more granular controls?
## Block editor
- [LazyBlocks](https://www.lazyblocks.com/). Simplified way to create custom blocks using handlebars, GUI
- CarbonFields. custom post types, also for [custom blocks](https://docs.carbonfields.net/learn/containers/gutenberg-blocks.html#config-methods)