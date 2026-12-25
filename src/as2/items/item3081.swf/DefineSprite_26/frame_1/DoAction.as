btnUse.onRelease = function()
{
   _root.trackCampaign("", "EnteredIsland", "Haunted");
   if(_root.island == "Haunted")
   {
      _root.manualSay(_root.char, "I'm already here.");
      _root.unPauseGame();
      _root.popupBack._visible = false;
      _root.popupClip.removeMovieClip();
   }
   else
   {
      delete this.onRelease;
      _root.char.loadScene("Haunted1", 2437, 1226, "Haunted");
   }
};
interactive = true;
