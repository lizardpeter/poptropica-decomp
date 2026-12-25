var gCampaignName = "DrHare";
btnUse.onRelease = function()
{
   trace("_root.desc[0]: " + _root.desc[0] + " ::: " + _root.desc);
   if(_root.desc == "" || _root.desc == "GlobalDrHare_Maze" || _root.desc == "GlobalDrHare_Exterior" || _root.desc == "GlobalDrHare_Interior")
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
      _root.char.loadScene("GlobalDrHare_Exterior", 409, 1108);
   }
};
interactive = true;
