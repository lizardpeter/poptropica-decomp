function rotateArm()
{
   var _loc3_;
   if(_parent._parent.inMech)
   {
      dx = _parent._xmouse - this._x;
      dy = _parent._ymouse - this._y;
      if(dx < 0)
      {
         _loc3_ = Math.atan(dy / dx);
         tr = 180 * _loc3_ / 3.141592653589793;
         if(tr > 60)
         {
            tr = 60;
         }
         else if(tr < -60)
         {
            tr = -60;
         }
      }
      this._rotation += (tr - this._rotation) / 4;
   }
}
function extendArm()
{
   hand.onEnterFrame = moveHandOut;
}
function moveHandOut()
{
   this._x += -50;
   rod._width = this.bx - this._x;
   if(this._x < -200)
   {
      this._x = -200;
      _parent._parent.shakeScene(2);
      this.onEnterFrame = moveHandIn;
   }
   var _loc4_;
   for(var _loc5_ in scene.enemies)
   {
      _loc4_ = scene[_loc5_];
      if(this.hit.hitTest(_loc4_.hit))
      {
         if(_loc4_ == _root.camera.scene.boss && _loc4_.head._currentframe != 4)
         {
            _root.camera.scene.char.hitChar(0,-10,10);
         }
         else
         {
            splashToxin(_loc4_._x,_loc4_._y,5);
            _loc4_.whackFunction();
         }
      }
   }
}
function moveHandIn()
{
   this._x += 10;
   rod._width = this.bx - this._x;
   if(this._x >= this.bx)
   {
      delete this.onEnterFrame;
      this._x = this.bx;
   }
}
stop();
rod._xscale = 0;
hand.claw2._yscale = -100;
hand.bx = hand._x;
hand.onKeyUp = function()
{
   var _loc3_ = Key.getCode();
   if(!_root.camera.scene.char.hurting && _parent._parent.inMech && _loc3_ == 32)
   {
      extendArm();
   }
};
Key.addListener(hand);
onEnterFrame = rotateArm;
