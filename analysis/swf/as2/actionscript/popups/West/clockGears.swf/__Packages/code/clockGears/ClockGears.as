class code.clockGears.ClockGears extends MovieClip
{
   var correctPath;
   var game;
   var gauge;
   var hasOil;
   var oil;
   var oilCan;
   var oilTimer;
   var onEnterFrame;
   var paths;
   var remove;
   var velX;
   var velY;
   var view;
   var winning;
   var pressed = false;
   var OIL_TIMER = 5;
   var OIL_INCREMENT = 1;
   var damp = 0.7;
   var overBoard = false;
   function ClockGears(_view)
   {
      super();
      this.view = _view;
      _root.trc(_level0.gameplay_container_mc._x + " " + _level0.gameplay_container_mc._y);
      this.oilCan = this.view.oilCan;
      this.oil = 55;
      this.gauge = new code.clockGears.OilGauge(this.view,this.oil);
      _root.pointer._visible = false;
      this.view.mouseHit.onPress = function()
      {
         this._parent.game.press();
      };
      this.view.mouseHit.onRelease = function()
      {
         this._parent.game.release();
      };
      this.view.mouseHit.onRollOver = function()
      {
         this._parent.game.showOilCan(true);
      };
      this.view.mouseHit.onRollOut = function()
      {
         this._parent.game.showOilCan(false);
      };
      this.view.startBtn.onPress = function()
      {
         this._parent.game.startGears();
      };
      this.view.onEnterFrame = function()
      {
         this.game.enterFrame();
      };
      this.oilCan.swapDepths(this.view.getNextHighestDepth());
      this.view.startButton;
      this.oilTimer = 0;
      this.hasOil = true;
      this.correctPath = 1;
      this.setPaths();
      this.winning = false;
   }
   function setPaths()
   {
      this.paths = new Array();
      this.paths.push(new code.clockGears.Path(0,65,this.view));
      this.paths.push(new code.clockGears.Path(1,55,this.view));
      this.paths.push(new code.clockGears.Path(2,62,this.view));
   }
   function win()
   {
      _global.setTimeout(mx.utils.Delegate.create(this,_root.camera.scene.winGears),3000);
      this.startFollower();
      this.gameEnd();
   }
   function lose()
   {
      _global.setTimeout(mx.utils.Delegate.create(this,_root.camera.scene.loseGears),3000);
      this.gameEnd();
   }
   function startGears()
   {
      this.rotateDriver();
      this.validatePath();
   }
   function startFollower()
   {
      caurina.transitions.Tweener.addTween(this.view.follower,{_rotation:-360,time:3,transition:"linear",onComplete:function()
      {
         this._parent.game.startFollower();
      }});
   }
   function validatePath()
   {
      if(this.paths[this.correctPath].complete)
      {
         this.win();
      }
      else
      {
         this.lose();
      }
   }
   function rotateDriver()
   {
      caurina.transitions.Tweener.addTween(this.view.driver,{_rotation:360,time:3,transition:"linear",onComplete:function()
      {
         this._parent.game.rotateDriver();
      },onUpdate:function()
      {
         this._parent.game.setRotation(this._rotation);
      }});
   }
   function setRotation(_rot)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.paths.length)
      {
         this.paths[_loc2_].rotateGears(_rot);
         _loc2_ = _loc2_ + 1;
      }
   }
   function gameEnd()
   {
      _root.takeClick._visible = true;
      this.onEnterFrame = null;
      this.showOilCan(false);
      this.view.mouseHit.enabled = false;
      this.oilCan._x = -300;
   }
   function press()
   {
      if(this.oil > 0)
      {
         this.pressed = true;
         this.oilCan._rotation += 15;
      }
      else
      {
         this.showOutOfOil();
      }
   }
   function showOilCan(show)
   {
      this.overBoard = show;
      _root.pointer._visible = !show;
   }
   function showOutOfOil()
   {
      trace("Out Of Oil");
   }
   function release()
   {
      if(this.oil > 0)
      {
         this.pressed = false;
         this.oilCan._rotation -= 15;
      }
   }
   function enterFrame()
   {
      if(this.pressed && this.hasOil)
      {
         this.detectGear();
      }
      if(this.overBoard)
      {
         this.oilCan._x = _root._xmouse;
         this.oilCan._y = _root._ymouse;
      }
   }
   function detectGear()
   {
      var _loc4_ = new flash.geom.Point(_root._xmouse + 186,_root._ymouse + 102);
      var _loc3_;
      for(var _loc5_ in this.view)
      {
         _loc3_ = this.view[_loc5_];
         if(_loc3_.isGear)
         {
            if(_loc3_.hitTest(_loc4_.x,_loc4_.y,true) && code.clockGears.Gear(_loc3_).rust != 0)
            {
               if(this.oil > 0)
               {
                  this.dispenseOil(_loc3_);
               }
               else
               {
                  this.hasOil = false;
                  this.showOutOfOil();
               }
            }
         }
      }
   }
   function dispenseOil(mc)
   {
      this.oilTimer = this.oilTimer - 1;
      if(this.oilTimer < 1)
      {
         this.oilTimer = this.OIL_TIMER;
         mc.removeRust();
         this.oil -= this.OIL_INCREMENT;
         this.showOilAmount();
         this.showOilParticles();
      }
   }
   function showOilParticles()
   {
      var _loc4_ = 1;
      var _loc3_;
      while(_loc4_ <= 10)
      {
         _loc3_ = this.view.attachMovie("oil","oil" + this.view.getNextHighestDepth(),this.view.getNextHighestDepth());
         this.oilCan.swapDepths(_loc3_);
         _loc3_._rotation = Math.random() * 360;
         _loc3_._xscale = _loc3_._yscale = Math.random() * 40 + 80;
         _loc3_.velX = Math.random() * 40 - 20;
         _loc3_.velY = Math.random() * 40 - 20;
         _loc3_._x = _root._xmouse + random(22) - 11;
         _loc3_._y = _root._ymouse + random(22) - 11;
         _loc3_.onEnterFrame = function()
         {
            if(!this.remove)
            {
               this.velX *= this.damp;
               this.velY *= this.damp;
               this._x += this.velX;
               this._y += this.velY;
               this._xscale = this._yscale += 15;
               this._alpha -= 10;
               if(this._xscale >= 220)
               {
                  this.remove = true;
               }
            }
            else
            {
               this._xscale = this._yscale -= 15;
               this._y += 0.5;
               if(this._xscale <= 15)
               {
                  this.removeMovieClip();
               }
            }
         };
         _loc4_ = _loc4_ + 1;
      }
   }
   function showOilAmount()
   {
      this.gauge.drainOil(this.OIL_INCREMENT);
   }
}
