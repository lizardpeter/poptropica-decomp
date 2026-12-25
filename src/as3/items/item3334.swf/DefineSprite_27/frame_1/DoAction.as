function goDemo()
{
   _root.trackCampaign(gCampaignName, "Clicked", "Use Nano-Combat Training Card");
   _root.popup("nanoCombatTraining.swf", true, true);
}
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
         _root.avatar.FunBrain_so.data.lastRoom = _root.islandMain;
      }
      else
      {
         _root.avatar.FunBrain_so.data.lastRoom = _root.desc;
      }
   }
   goDemo();
};
interactive = true;
