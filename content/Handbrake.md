https://handbrake.fr/
Great software for compressing, encoding videos. 

> [!NOTE]- If uploading videos to YouTube
>  *If you're uploading to YouTube, they will most probably optimize the video themselves, I think? Handbrake might be more so useful if you're self-hosting the video or for manual control over video settings.* 

For videos to put in websites, these settings should help:
- Set preset to one of the Web presets
- Check `Web Optimized`
- In the `Dimensions` tab, limit resolution to around how large the video dimensions will be on the actual site (as long as you don't expect visitors to play it in fullscreen). Or just set to 720p, 1080p
- The `Video` tab can greatly influence the final video. You'll probably want to [[#Extra Resources|research]] and experiment with different settings to get a decent combination of video quality & file size. Hovering over settings will show their description.
- Here's an example of settings I used for compressing an ~250mb 4k video to ~6mb on [Distinct Studios' site](https://distinctstudios.com.np/):

![[handbrake-video-settings.png]]
- For the `Audio` tab, I haven't tried the settings there. But, if you have an auto-playing video, you might as well go and remove the audio since the video will need to be muted to autoplay in browsers.

## Extra Resources
- https://fanedit.org/forums/threads/how-to-encode-well-in-handbrake-guide.26929/
- https://mattgadient.com/a-best-settings-guide-for-handbrake-0-9-9/