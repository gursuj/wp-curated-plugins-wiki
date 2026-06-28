i.e. pushing from dev / local to live site
## Using backup plugins
## Manual
### if having SSH access
- use rsync? yet to try
### if no SSH
- [ ] below notes are old, incomplete
-   manual FTP
		-   tutorial [blog](https://www.multidots.com/blog/wordpress-import-database/)
				laragon [tutorial](https://www.youtube.com/playlist?list=PLCahTT8zgak39hHC_1FJnsJgSyo-GYHIV) (doesn't have search and replace for files)
				jetpack [tutorial](https://jetpack.com/blog/how-to-move-a-wordpress-site-from-localhost-to-a-live-site/#:~:text=How%20to%20manually%20migrate%20your%20WordPress%20website%20from%20localhost%20to%20a%20live%C2%A0server)
		-   [ ] try doing this on a random local site first & searching, replacing properly
		-   client (cyberduck)
		-   "better search and replace" plugin? only searches db, not files
				else cli commands
### Skills Home			
currently:
- export theme zip using `npm`
- upload zip as theme to live site
- backup local site (excluding theme)
- import backup in live site