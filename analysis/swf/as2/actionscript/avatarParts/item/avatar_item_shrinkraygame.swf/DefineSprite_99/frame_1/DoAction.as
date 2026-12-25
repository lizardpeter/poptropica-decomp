function action()
{
   _parent._parent._parent.action("sword");
}
function fire()
{
   fireLaser.gotoAndPlay("shoot");
}
function checkHits(lazer)
{
   trace("root gCharList : " + _root.gCharList + " lazer : " + lazer);
   var _loc3_;
   var _loc2_ = 0;
   while(_loc2_ <= _root.gCharList.length)
   {
      _loc3_ = _root.gCharList[_loc2_];
      if(_loc3_ != _root.char)
      {
         if(_loc3_.hitTest(lazer))
         {
            _loc3_.shrink();
         }
      }
      _loc2_ = _loc2_ + 1;
   }
}
