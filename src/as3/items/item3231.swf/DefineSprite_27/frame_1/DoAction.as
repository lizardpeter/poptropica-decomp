var gCampaignName = "JapanPromo";
btnUse.onRelease = function()
{
   if(_root.desc == "" || _root.desc == "JapanPromo")
   {
      _root.unPauseGame();
      _root.popupBack._visible = false;
      _root.popupClip.removeMovieClip();
   }
   else
   {
      _root.trackCampaign(gCampaignName, "Clicked", "Use Quest Card");
      if(_root.globalScene)
      {
         _root.char.avatar.FunBrain_so.data.lastRoom = _root.islandMain;
      }
      else
      {
         _root.char.avatar.FunBrain_so.data.lastRoom = _root.desc;
      }
      _root.char.loadScene("JapanPromo", 1410, 705, "Japan");
   }
};
interactive = true;
