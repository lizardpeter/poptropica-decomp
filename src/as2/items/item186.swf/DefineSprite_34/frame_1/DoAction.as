btnExamine.onRelease = function()
{
   _root.popup("Trade/mapArchipelago.swf", true, true);
};
haveAll = true;
for(i = 1; i <= 5; i++)
{
   eventName = "trade_gotPiece" + i;
   if(!_root.avatar.checkEvent(eventName))
   {
      backVector["p" + i]._visible = false;
      haveAll = false;
   }
}
if(haveAll)
{
   _root.avatar.completeEvent("trade_gotPieces");
}
interactive = true;
