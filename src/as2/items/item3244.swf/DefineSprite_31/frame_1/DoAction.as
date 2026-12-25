btnUse.onRelease = function()
{
   _root.trackCampaign("", "EnteredIsland", "LegendarySwords");
   if(_root.island == "LegendarySwords")
   {
      _root.manualSay(_root.char, "I'm already here.");
      _root.unPauseGame();
      _root.popupBack._visible = false;
      _root.popupClip.removeMovieClip();
   }
   else
   {
      delete this.onRelease;
      if(_root.globalScene)
      {
         _root.char.avatar.FunBrain_so.data.lastRoom = _root.islandMain;
      }
      else
      {
         _root.char.avatar.FunBrain_so.data.lastRoom = _root.desc;
      }
      _root.char.avatar.FunBrain_so.data.lastIsland = _root.island;
      _root.char.avatar.FunBrain_so.flush();
      _root.char.loadScene("Landing", 728, 2219, "LegendarySwords");
   }
};
interactive = true;
