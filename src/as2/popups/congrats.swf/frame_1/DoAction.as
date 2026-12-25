stop();
if(_root.island == "Reality")
{
   creditMessaging.fldCredits.text = "200";
}
if(_root.island == "Wimpy")
{
   creditMessaging.fldCredits.text = "300";
}
if(_root.island == "Boardwalk")
{
   creditMessaging.fldCredits.text = "300";
}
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
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
popupBack.btnClose.onPress = function()
{
   _root.unPauseGame();
   _root.camera.scene.char.action("celebrate");
   _root.pickedItem = null;
   _root.popupClip.removeMovieClip();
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
if(_root.island == "Early")
{
   creditMessaging.fldCredits.text = "150";
   btnFindRank.onRollOver = _root.useArrow;
   btnFindRank.onRollOut = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   btnFindRank.onRelease = function()
   {
      _root.trackCampaign(campaignName, "ClickFindRank", "Medallion Screen");
      getURL("player-maps/early-poptropica.html", "_blank");
   };
}
else
{
   btnFindRank._visible = false;
}
