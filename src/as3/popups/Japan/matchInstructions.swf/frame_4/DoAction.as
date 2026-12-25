function advanceRank(itemNum)
{
   rank = _root.camera.scene.ranks[wins / 5];
   fldWinText.text = "Congratulations! You've been promoted to the Sumo rank of\n" + rank + "!";
   cardLoaderListener.onLoadInit = function()
   {
      card._xscale = card._yscale = 40;
      card._x += card._width * 0.5;
      card._y += card._height * 0.5;
   };
   cardLoader.addListener(cardLoaderListener);
   cardLoader.loadClip("items/item" + itemNum + ".swf", card);
   if(!_root.avatar.checkItem(itemNum, "Store"))
   {
      _root.avatar.getItem(itemNum, "Store");
   }
}
var cardLoader = new MovieClipLoader();
var cardLoaderListener = new Object();
wins = Number(_root.FunBrain_so.data.SumoWins);
btnContinue.onRelease = function()
{
   _root.FunBrain_so.data.dir = -1;
   _root.char.loadScene(_root.desc, 2070, 1375, _root.island);
};
btnLearnMore.onRelease = function()
{
   _root.trackCampaign("RedDragonPromo", "ClickToSponsor", "Win Screen");
   _root.openStoreMemRenewAgain = true;
   _root.popup("stats.swf", true);
};
_root.trackCampaign("RedDragonPromo", "Won", "Sumo Match", wins);
if(wins == 5)
{
   advanceRank(3185);
}
else if(wins == 10)
{
   advanceRank(3186);
}
else if(wins == 15)
{
   advanceRank(3187);
}
else if(wins == 20)
{
   advanceRank(3188);
}
else if(wins > 20)
{
   fldWinText.text = "You've already reached the highest sumo rank, but let's see how many wins you can get!";
   card._visible = reward._visible = false;
}
else
{
   moreWinsNeeded = 5 - wins % 5;
   if(moreWinsNeeded > 1)
   {
      suffix = "s";
   }
   else
   {
      suffix = "";
   }
   fldWinText.text = "Congratulations! " + moreWinsNeeded + " more win" + suffix + " and you'll advance to the next rank!";
   card._visible = reward._visible = false;
}
