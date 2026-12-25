function loadYouTubeVideo()
{
   videoHolder._alpha = 0;
   videoHolder.loadMovie("http://www.youtube.com/apiplayer");
   createEmptyMovieClip("videoWait", getNextHighestDepth());
   videoWait.onEnterFrame = function()
   {
      if(videoHolder.isPlayerLoaded())
      {
         delete this.onEnterFrame;
         videoHolder.loadVideoByUrl("05p-T9hr1GM");
         videoHolder.setSize(400, 225);
         videoHolder.addEventListener("onStateChange", onPlayerStateChange);
      }
   };
   videoHit.isPaused = false;
   videoHit.onRollOver = _root.useArrow;
   videoHit.onRelease = function()
   {
      if(this.isPaused)
      {
         videoHolder.playVideo();
      }
      else
      {
         videoHolder.pauseVideo();
      }
      this.isPaused = !this.isPaused;
      this.gotoAndStop(this.isPaused + 1);
   };
}
function onPlayerStateChange(newState)
{
   if(newState == 0)
   {
      if(!finishedVideo)
      {
         _root.trackCampaign(gCampaignName, "VideoComplete", scene.currentTitle);
         finishedVideo = true;
      }
      videoHit.isPaused = true;
      videoHit.gotoAndStop(2);
      this.seekTo(0);
   }
   videoHolder._alpha = 100;
}
_root.trackCampaign(gCampaignName, "VideoImpressions", scene.currentTitle);
System.security.allowDomain("youtube.com");
loadYouTubeVideo();
_root.popupClose.btnClose.onRelease = function()
{
   videoHolder.pauseVideo();
   _root.closePopup();
};
