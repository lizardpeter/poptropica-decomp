function waitDrink()
{
   if(this.char.avatar.finishedDrinkFlag == true)
   {
      this.char.avatar.finishedDrinkFlag = false;
      if(this.char.currentHit != null)
      {
         this.char.platformOff();
      }
      this.char._y -= 10;
      this.char.vSpeed -= 2;
      this.char.avatar.loadPart("item",this.saveItem);
      _root.takeClick._visible = false;
      this.onEnterFrame = this.doLift;
   }
   else
   {
      _root.takeClick._visible = true;
   }
}
function doLift()
{
   if(this.timer++ >= 90)
   {
      delete _root.camera.scene.fizzyLifting;
      _root.camera.scene.fizzyDone();
      this.circle.removeMovieClip();
      this.removeMovieClip();
      return undefined;
   }
   var _loc4_;
   var _loc3_;
   if(this.timer % 4 == 0)
   {
      _loc4_ = this.char.getNextHighestDepth();
      _loc3_ = this.circle.duplicateMovieClip("fizzyCircle" + _loc4_,_loc4_);
      _loc3_._x = (- this.char._width) / 2 + this.char._width * Math.random();
      _loc3_._y = (- this.maxHeight) * Math.random();
      _loc3_.vy = 0;
      _loc3_.onEnterFrame = this.moveCircle;
   }
   if(this.char.vSpeed > -12)
   {
      this.char.vSpeed = -3;
   }
}
function moveCircle()
{
   this._y -= this.vy;
   this.vy -= 0.2;
   if(--this._alpha < 20)
   {
      this.removeMovieClip();
   }
}
function drawCircle(mc, radius, color)
{
   var _loc4_;
   var _loc3_;
   var _loc6_ = 0;
   var _loc7_ = 0;
   var _loc8_;
   var _loc9_;
   var _loc5_ = 1.5707963267948966;
   var _loc1_ = _loc5_;
   mc.lineStyle(1,color);
   mc.moveTo(radius,0);
   while(_loc1_ <= 6.283185307179586)
   {
      _loc4_ = radius * Math.cos(_loc1_);
      _loc3_ = radius * Math.sin(_loc1_);
      _loc8_ = radius * Math.cos(_loc1_ - _loc5_ / 2);
      _loc9_ = radius * Math.sin(_loc1_ - _loc5_ / 2);
      mc.curveTo(2 * _loc8_ - 0.5 * (_loc4_ + _loc6_),2 * _loc9_ - 0.5 * (_loc3_ + _loc7_),_loc4_,_loc3_);
      _loc6_ = _loc4_;
      _loc7_ = _loc3_;
      _loc1_ += _loc5_;
   }
}
interactive = true;
btnUse.onRelease = function()
{
   if(_root.island != "Charlie")
   {
      _root.manualSay(_root.camera.scene.char,"I\'m not very thirsty.");
      _root.closePopup();
      return undefined;
   }
   var _loc3_ = _root.camera.scene.char;
   if(_loc3_.currentHit == null && _loc3_._y != _loc3_.ground || _loc3_.charState != "stand")
   {
      _root.manualSay(_loc3_,"I need to be standing\nto drink this.");
      _root.closePopup();
      return undefined;
   }
   var _loc2_ = _root.camera.createEmptyMovieClip("fizzyLift",_root.camera.getNextHighestDepth());
   _loc2_.char = _loc3_;
   _loc2_.timer = 0;
   _loc2_.doLift = doLift;
   _loc2_.onEnterFrame = waitDrink;
   _root.camera.scene.fizzyLifting = true;
   _loc2_.saveItem = _loc2_.char.itemFrame;
   _loc3_.avatar.loadPart("item","fizzy");
   _loc2_.circle = _loc3_.createEmptyMovieClip("fizzyCircle",_loc3_.getNextHighestDepth());
   drawCircle(_loc2_.circle,3,16777215);
   _loc2_.circle._visible = false;
   _loc2_.circle._alpha = 80;
   _loc2_.moveCircle = moveCircle;
   _loc2_.maxHeight = _loc3_._height;
   _loc3_.avatar.gotoAndPlay("drink2");
   _root.closePopup();
   _root.takeClick._visible = true;
};
