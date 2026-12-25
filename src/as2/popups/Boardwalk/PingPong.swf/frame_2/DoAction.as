function init()
{
   if(_root.camera.scene.char.avatar.checkItem(_root.camera.scene.rabbitFootNum))
   {
      hasRabbitFoot = true;
   }
   instructions.startBtn.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   };
   instructions.startBtn.onPress = function()
   {
      runArm();
      this._parent._visible = false;
      delete this.onRollOver;
      delete this.onPress;
   };
   setArrow();
}
function runArm()
{
   setPointer();
   var armEase = 0.2;
   this.onMouseDown = function()
   {
      setArrow();
      arm.play();
      delete this.onMouseDown;
      delete arm.onEnterFrame;
   };
   arm.onEnterFrame = function()
   {
      arm._x += (_xmouse - arm._x) * armEase;
   };
}
function setArrow()
{
   _root.pointer.gotoAndStop("arrow");
   bgGame.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("arrow");
   };
}
function setPointer()
{
   _root.pointer.gotoAndStop("pointer");
   bgGame.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   };
}
function throwBall()
{
   makeWorld();
   makeObjects();
   world.doRun();
}
function onWallHit(obj, whichWalls)
{
   if(whichWalls == 2)
   {
      _loc6_ = ball.vel.y;
      if(_loc6_ < -50)
      {
         _loc6_ = -50;
      }
      if(_loc6_ > -10)
      {
         world.doStop();
         _loc4_ = undefined;
         _loc3_ = undefined;
         _loc5_ = undefined;
         dropper.dist = 3000;
         if(hasRabbitFoot)
         {
            dropper = d26;
         }
         else
         {
            for(_loc1_ = 0; _loc1_ < drops.length; _loc1_++)
            {
               _loc2_ = drops[_loc1_];
               _loc4_ = _loc2_._x - ball._x;
               _loc3_ = _loc2_._y - ball._y;
               _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
               if(_loc5_ < dropper.dist)
               {
                  dropper = drops[_loc1_];
                  dropper.dist = _loc5_;
               }
            }
            if(dropper == d26)
            {
               dropper = d27;
            }
         }
         ball.onEnterFrame = easeTo;
      }
      if(hasRabbitFoot)
      {
         _loc7_ = randRange(0 - _loc6_ / 2, _loc6_ / 2);
         _loc8_ = randRange(0 - _loc6_ / 2, _loc6_ / 2);
         if(ball.z < 1400 && _loc8_ < 0)
         {
            _loc8_ *= -1;
         }
         else if(ball.z > 1400 && _loc8_ > 0)
         {
            _loc8_ *= -1;
         }
         if(ball.x < -90 && _loc7_ < 0)
         {
            _loc7_ *= -1;
         }
         else if(ball.x > -90 && _loc7_ > 0)
         {
            _loc7_ *= -1;
         }
         ball.setVel(_loc7_, _loc6_, _loc8_);
      }
      else
      {
         _loc7_ = randRange(0 - _loc6_ / 2, _loc6_ / 2);
         _loc8_ = randRange(0 - _loc6_ / 2, _loc6_ / 2);
         if(ball._x < 0)
         {
            if(_loc7_ < 0)
            {
               _loc7_ *= 1;
            }
         }
         if(ball._x > 640)
         {
            if(_loc7_ > 0)
            {
               _loc7_ *= 1;
            }
         }
         ball.setVel(_loc7_, _loc6_, _loc8_);
      }
   }
}
function easeTo()
{
   var _loc3_ = dropper._x + dropper.ball._x;
   var _loc2_ = dropper._y + dropper.ball._y;
   ball._x += (_loc3_ - ball._x) * 0.5;
   ball._y += (_loc2_ - ball._y) * 0.5;
   ball._xscale += (dropper.ball._xscale - ball._xscale) * 0.5;
   ball._yscale += (dropper.ball._yscale - ball._yscale) * 0.5;
   if(Math.abs(_loc3_ - ball._x) < 1 && Math.abs(_loc2_ - ball._y) < 1)
   {
      ball._visible = 0;
      dropper._alpha = 100;
      dropper.gotoAndPlay(2);
      endGame();
      delete this.onEnterFrame;
   }
}
function endGame()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         if(hasRabbitFoot)
         {
            _root.camera.scene.winGame();
         }
         else
         {
            _root.camera.scene.loseGame();
         }
         delete this.onEnterFrame;
      }
   };
}
function makeWorld()
{
   var _loc3_ = this.createEmptyMovieClip("world", this.getNextHighestDepth());
   game3d.World.Create(_loc3_, this, -700, 700, -400, 400, 600, 1650);
   var _loc2_ = world.getView();
   _loc2_.setAngle(0.165);
   _loc2_.setFocus(-1600);
}
function onCollide(e1, e2)
{
}
function doRotate()
{
   var _loc3_ = (ly - this._ymouse) / 480;
   ly = this._ymouse;
   curAngle += _loc3_;
   if(Math.abs(curAngle) > 1.5707963267948966)
   {
      if(curAngle > 0)
      {
         curAngle = 1.5707963267948966;
      }
      else
      {
         curAngle = -1.5707963267948966;
      }
   }
   var _loc2_ = world.getView();
   _loc2_.setAngle(curAngle);
   _loc2_.setFocus(-1600);
   _loc2_.sample(sample, -1000, 1000, -400, 400, 2200);
}
function makeObjects()
{
   var mc = this.attachMovie("Ball", "ball", 1);
   world.addClip(mc, 8);
   mc.setPos(arm._x - 350, 130, 200);
   mc.setVel(15, 4, randRange(50, 100));
   mc.mass = 5;
   mc.autoCollide = true;
   mc._visible = false;
   var wait = 0;
   mc.onEnterFrame = function()
   {
      mc.spring -= 0.001;
      if(wait > 0)
      {
         if(mc._visible == false)
         {
            mc._visible = true;
         }
      }
      wait++;
   };
   bumper.swapDepths(11000);
}
function sampleView()
{
   var _loc2_ = world.getView();
   _loc2_.setPos(0, 0);
   var _loc3_ = this.createEmptyMovieClip("sample", this.getNextHighestDepth());
   _loc3_.swapDepths(world);
   _loc2_.sample(sample, -700, 700, -400, 400, 1650);
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
stop();
var curAngle = 0;
var ly;
var drops = [d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12, d13, d14, d15, d16, d17, d18, d19, d20, d21, d22, d23, d24, d25, d26, d27, d28, d29, d30, d31, d32, d33, d34, d35, d36, d37, d38, d39, d40, d41, d42, d43, d44, d45, d46, d47, d48, d49, d50, d51, d52, d53, d54, d55, d56, d57, d58, d59, d60, d61, d62, d63, d64, d65, d66, d67, d68, d69, d70, d71, d72, d73, d74, d75, d76, d77, d78, d79, d80, d181, d182, d183, d184, d185, d186, d187, d188, d189, d90, d91, d92, d93, d94, d95, d96, d97];
var dropper = d97;
var hasRabbitFoot = false;
init();
