stop();
_root.pointer.gotoAndStop("arrow");
if(_root.camera.scene.campaignName)
{
   campaignName = _root.camera.scene.campaignName;
}
else
{
   campaignName = "IslandPromo";
}
var loader = new MovieClipLoader();
this.onLoadInit = function()
{
   play();
};
if(_root.pickedItem == undefined)
{
   _root.unPauseGame();
   this.removeMovieClip();
}
loader.addListener(this);
loader.loadClip("items/item" + _root.pickedItem + ".swf", card);
_root.closePopupFunction = function()
{
   delete _root.closePopupFunction;
   _root.pickedItem = null;
   _root.camera.scene.startBonusQuest();
};
trace("completions: " + _root.avatar.getIslandCompletions(_root.island));
if(_root.avatar.getIslandCompletions(_root.island) == 1)
{
   noCreditsText._visible = false;
}
else
{
   creditMessaging._visible = false;
   creditsText._visible = false;
}
btnBonusQuest.onRollOver = _root.useArrow;
btnBonusQuest.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
if(_root.isActiveMember())
{
   btnBonusQuest.onRelease = function()
   {
      _root.closePopup();
   };
}
else
{
   btnBonusQuest.onRelease = function()
   {
      _root.trackCampaign(campaignName, "ClickToSponsor", "Medallion Screen");
      getURL("about/membership-tour.html", "_blank");
   };
}
btnExploreMore.onRollOver = _root.useArrow;
btnExploreMore.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnExploreMore.onRelease = function()
{
   _root.trackCampaign(campaignName, "ClickExploreMore", "Medallion Screen");
   _root.popup("travelmap.swf", false);
};
btnVisitStore.onRollOver = _root.useArrow;
btnVisitStore.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnVisitStore.onRelease = function()
{
   _root.trackCampaign(campaignName, "ClickVisitStore", "Medallion Screen");
   _root.popup("stats.swf", true);
};
fldAvatarName.text = _root.avatar.loadName() + "!";
