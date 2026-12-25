btnExamine.onRelease = function()
{
   _root.popup("Trade/mapArchipelago.swf",true,true);
};
haveAll = true;
i = 1;
while(i <= 5)
{
   eventName = "trade_gotPiece" + i;
   if(!_root.avatar.checkEvent(eventName))
   {
      backVector["p" + i]._visible = false;
      haveAll = false;
   }
   i++;
}
if(haveAll)
{
   _root.avatar.completeEvent("trade_gotPieces");
}
interactive = true;
