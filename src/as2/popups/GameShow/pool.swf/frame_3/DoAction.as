for(var p in this)
{
   this[p].removeMovieClip();
}
_root.pointer._visible = true;
delete bgHit.onRollOver;
delete bgHit.onRollOut;
btnPlayAgain.onPress = function()
{
   gotoAndStop(1);
};
if(_root.camera.scene.char.avatar.checkItem(2001) || haveSuit)
{
   btnSuit._visible = false;
}
btnSuit.onPress = function()
{
   _root.trackCampaign("YogosBits2008", "CollectedSuit");
   _root.popupBack._visible = false;
   _root.unPauseGame();
   haveSuit = true;
   item = 2001;
   _root.camera.scene.char.avatar.getItem(item);
   _root.pickedItem = item;
   _root.popup("getcard.swf");
   this._visible = false;
};
btnVisit.onPress = function()
{
   _root.trackCampaign("YogosBits2008", "ClickToSponsor");
   getURL("http://www.kelloggsyogos.com", "_blank");
};
_root.trackCampaign("YogosBits2008", "WonArcadeGame");
