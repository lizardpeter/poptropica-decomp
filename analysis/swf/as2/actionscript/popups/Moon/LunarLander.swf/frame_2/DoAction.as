function init()
{
   initBg();
   initObjects();
   dialog.btnStart.onRollOver = _root.useArrow;
   dialog.btnStart.onRelease = dialogDone;
   shuttle.door._rotation = -90;
}
function dialogDone()
{
   dialog._visible = false;
   shuttle.doStart();
}
function initObjects()
{
   objects = [pad,beam];
   var _loc1_;
   var _loc2_ = objects.length - 1;
   while(_loc2_ >= 0)
   {
      _loc1_ = objects[_loc2_];
      _loc1_.x = _loc1_._x - bg._x;
      _loc1_.y = _loc1_._y - bg._y;
      _loc1_.vx = _loc1_.vy = 0;
      _loc2_ = _loc2_ - 1;
   }
}
function introDone()
{
   this.onEnterFrame = doUpdate;
   lander.doResume();
   lander.x = lander._x - bg._x;
   lander.y = lander._y - bg._y;
   speedMeter._visible = true;
}
function beamDone()
{
   var _loc1_ = objects.length - 1;
   while(_loc1_ >= 0)
   {
      if(objects[_loc1_] == beam)
      {
         objects[_loc1_] = objects[objects.length - 1];
         objects.length -= 1;
         break;
      }
      _loc1_ = _loc1_ - 1;
   }
}
function doUpdate()
{
   lander.x += lander.vx;
   lander.y += lander.vy;
   if(lander.y > landY)
   {
      tryLand();
   }
   scrollBg();
   moveObjs();
}
function moveObjs()
{
   var _loc1_ = objects.length - 1;
   while(_loc1_ >= 0)
   {
      mc = objects[_loc1_];
      mc.x += mc.vx;
      mc.y += mc.vy;
      mc._x = bg._x + mc.x;
      mc._y = bg._y + mc.y;
      _loc1_ = _loc1_ - 1;
   }
}
function scrollBg()
{
   var _loc1_ = lander.x;
   var _loc2_ = lander.y;
   var _loc4_;
   if(_loc1_ < 400)
   {
      if(_loc1_ <= 0)
      {
         bg._x = 0;
         lander._x = bg._x + _loc1_;
      }
      else
      {
         lander._x = 320 * _loc1_ / 400;
         bg._x = lander._x - _loc1_;
      }
   }
   else if(X_MAX - _loc1_ < 400)
   {
      if(_loc1_ >= X_MAX)
      {
         bg._x = 640 - X_MAX;
         lander._x = bg._x + _loc1_;
      }
      else
      {
         lander._x = 640 - 320 * (X_MAX - _loc1_) / 400;
         bg._x = lander._x - _loc1_;
      }
   }
   else
   {
      _loc4_ = 320 - lander._x;
      if(_loc4_ > 0 && lander.vx > 0)
      {
         if(_loc4_ > lander.vx)
         {
            lander._x += lander.vx;
         }
         else
         {
            lander._x = 320;
         }
      }
      else if(_loc4_ < 0 && lander.vx < 0)
      {
         if(_loc4_ < lander.vx)
         {
            lander._x += lander.vx;
         }
         else
         {
            lander._x = 320;
         }
      }
      bg._x = lander._x - _loc1_;
   }
   var _loc3_;
   if(_loc2_ - Y_MIN <= 240)
   {
      bg._y = - Y_MIN;
      lander._y = bg._y + _loc2_;
   }
   else if(Y_MAX - _loc2_ < 340)
   {
      if(_loc2_ >= Y_MAX)
      {
         bg._y = 480 - Y_MAX;
         lander._y = bg._y + _loc2_;
      }
      else
      {
         lander._y = 480 - 240 * (Y_MAX - _loc2_) / 340;
         bg._y = lander._y - _loc2_;
      }
   }
   else
   {
      _loc3_ = 240 - lander._y;
      if(_loc3_ > 0 && lander.vy > 0)
      {
         if(_loc3_ > lander.vy)
         {
            lander._y += lander.vy;
         }
         else
         {
            lander._y = 240;
         }
      }
      else if(_loc3_ < 0 && lander.vy < 0)
      {
         if(_loc3_ < lander.vy)
         {
            lander._y += lander.vy;
         }
         else
         {
            lander._y = 240;
         }
      }
      bg._y = lander._y - _loc2_;
   }
}
function tryLand()
{
   delete this.onEnterFrame;
   var _loc2_ = lander.x - pad.x;
   lander.vx = lander.vy = 0;
   lander.doPause();
   if(speedMeter.inDanger() == true)
   {
      lander.doExplode();
   }
   else if(Math.abs(_loc2_) > pad._width / 2)
   {
      lander.doExplode();
   }
   else if(Math.abs(lander._rotation) > 16)
   {
      lander.doExplode();
   }
   else
   {
      this.timer = 0;
      this.onEnterFrame = waitWin;
   }
}
function waitWin()
{
   if(this.timer++ >= 30)
   {
      delete this.onEnterFrame;
      _root.camera.scene.char.loadScene("LandingSite",1016,1052);
   }
}
function explodeDone()
{
   _root.popup("Moon/LunarLander.swf",false,true);
}
function initBg()
{
   Y_MAX = bgVector._height;
   var _loc2_ = new flash.display.BitmapData(X_MAX,Y_MAX,false,0);
   _loc2_.draw(bgVector);
   bg = this.createEmptyMovieClip("bg",this.getNextHighestDepth());
   bg.attachBitmap(_loc2_,1,null,true);
   bg.swapDepths(bgVector);
   bg._x = bgVector._x;
   bg._y = bgVector._y;
   bgVector.removeMovieClip();
}
var X_MAX = 1605;
var Y_MIN = - bgVector._y;
var Y_MAX;
var landY = 2279 - bgVector._y;
var bg;
var objects;
init();
