function Toggle()
{
   var _loc3_ = this["t" + (random(8) + 1)];
   if(_loc3_._currentframe == 1)
   {
      _loc3_.gotoAndStop(2);
   }
   else
   {
      _loc3_.gotoAndStop(1);
   }
   _root.camera.scene.toggled++;
   if(_root.camera.scene.toggled >= 5)
   {
      _root.camera.scene.toggled = 0;
      _root.camera.scene.ShutterShip();
   }
}
for(var c = 1; c <= 8; c++)
{
   this["t" + c].gotoAndStop(random(2) + 1);
}
