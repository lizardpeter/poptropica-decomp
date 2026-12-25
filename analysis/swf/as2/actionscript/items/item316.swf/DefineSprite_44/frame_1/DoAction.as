function updatePieces()
{
   var _loc2_;
   i = 1;
   while(i <= 3)
   {
      _loc2_ = "japan_gotHaiku" + i;
      if(!_root.avatar.checkEvent(_loc2_,"Japan"))
      {
         backVector["haiku" + i]._visible = false;
      }
      i++;
   }
}
_root.avatar.updateIslandData("Japan",Delegate.create(this,updatePieces));
btnExamine.onRelease = function()
{
   _root.popup("Japan/haiku.swf",true);
};
interactive = true;
