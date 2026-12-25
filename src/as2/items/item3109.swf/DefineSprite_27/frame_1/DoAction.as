var gCampaignName = "EarthDay";
btnUse.onRelease = function()
{
   trace("_root.desc[0]: " + _root.desc[0] + " ::: " + _root.desc);
   if(_root.desc == "" || _root.desc == "GlobalEarthDay_Exterior" || _root.desc == "GlobalEarthDay_Interior")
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
      _root.char.loadScene("GlobalEarthDay_Exterior", 468, 920);
   }
};
interactive = true;
