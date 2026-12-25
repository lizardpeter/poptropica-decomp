var gCampaignName = "ShrinkPromo";
btnUse.onRelease = function()
{
   if(_root.desc == "" || _root.desc == "Promo")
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
      _root.char.loadScene("Promo", 266, 2210, "Shrink");
   }
};
interactive = true;
