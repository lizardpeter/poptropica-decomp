class MobileSpaceGame
{
   var _asset;
   var _dx;
   var _dy;
   var _game;
   var _numBombs;
   var _obstacles;
   var _pouchDx;
   var _pouchDy;
   var _state;
   var _numAliens = 2;
   function MobileSpaceGame(pTarget)
   {
      super(pTarget);
      mx.events.EventDispatcher.initialize(this._asset);
      this._asset = pTarget;
      this._asset.onEnterFrame = com.poptropica.util.EventDelegate.create(this,this.checkLoaded);
   }
   function dispatchEvent()
   {
   }
   function addEventListener()
   {
   }
   function removeEventListener()
   {
   }
   function checkLoaded()
   {
      if(this._asset._framesloaded >= this._asset._totalframes)
      {
         delete this._asset.onEnterFrame;
         this._asset.play();
         this._asset.onEnterFrame = com.poptropica.util.EventDelegate.create(this,this.update);
      }
   }
   function setBtnInteractions(mc)
   {
      mc.onRollOver = com.poptropica.util.EventDelegate.create(this,this.onBtnRollOver,mc);
      mc.onRollOut = mc.onReleaseOutside = com.poptropica.util.EventDelegate.create(this,this.onBtnRollOut,mc);
      mc.onPress = com.poptropica.util.EventDelegate.create(this,this.onBtnPress,mc);
   }
   function clearBtnInteractions(mc)
   {
      delete mc.onRollOver;
      delete mc.onRollOut;
      delete mc.onPress;
   }
   function init()
   {
      this._asset.title.start.btnStart.onRelease = com.poptropica.util.EventDelegate.create(this,this.onBtnStartPress);
      this._asset.title.start._alpha = 0;
      this._asset.btnClose.onRelease = com.poptropica.util.EventDelegate.create(this,this.onCloseBtnPress);
      com.greensock.TweenMax.delayedCall(0.75,this.showStartScreen,null,this);
      this._game = this._asset.game;
      this._game.earth.onPress = com.poptropica.util.EventDelegate.create(this,this.onSlingPress);
      this._game.earth.onRelease = this._game.earth.onReleaseOutside = com.poptropica.util.EventDelegate.create(this,this.onSlingRelease);
      this._game.bomb.origX = this._game.bomb._x;
      this._game.bomb.origY = this._game.bomb._y;
      this._game.bomb.origRot = this._game.bomb._rotation;
      this._game.pouch.origX = this._game.pouch._x;
      this._game.pouch.origY = this._game.pouch._y;
      this._game.pouch.origRot = this._game.pouch._rotation;
      this._game.bg.onRelease = com.poptropica.util.EventDelegate.create(this,this.onBgClick);
      this._asset.screenLose.onRelease = com.poptropica.util.EventDelegate.create(this,this.onLoseAgainClick);
      this._asset.screenWin.onRelease = com.poptropica.util.EventDelegate.create(this,this.onWinAgainClick);
      this._obstacles = [];
      var _loc2_;
      _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this._numAliens)
      {
         _loc3_ = this._game["alien" + _loc2_];
         this._obstacles.push(_loc3_);
         _loc3_.hit = false;
         _loc2_ = _loc2_ + 1;
      }
      var _loc4_ = 3;
      _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         this._obstacles.push(this._game["meteor" + _loc2_]);
         this._game["meteor" + _loc2_].hit = false;
         _loc2_ = _loc2_ + 1;
      }
      com.greensock.TweenMax.to(this._game.earth.moon,999,{_rotation:10000,repeat:999});
      com.greensock.TweenMax.to(this._game.earth.moon.elem,300,{_rotation:-10000,repeat:999});
   }
   function showStartScreen()
   {
      com.greensock.TweenMax.to(this._asset.title.start,1.5,{_alpha:100,ease:com.greensock.easing.Sine.easeInOut});
   }
   function startGame()
   {
      this._state = "idle";
      this._numBombs = 2;
      this._game.lives.gotoAndStop(1);
      this.initShot();
      this._game._x = -408;
      com.greensock.TweenMax.delayedCall(0.5,this.panToSlingshot,null,this);
      var _loc2_ = 0;
      while(_loc2_ < this._obstacles.length)
      {
         this._obstacles[_loc2_].hit = false;
         this._obstacles[_loc2_].gotoAndStop(1);
         _loc2_ = _loc2_ + 1;
      }
   }
   function panToSlingshot()
   {
      com.greensock.TweenMax.to(this._game,1,{_x:0});
   }
   function onSlingRelease()
   {
      this._dx = (this._game.earth._x - this._game.bomb._x) / 6;
      this._dy = (this._game.earth._y - this._game.bomb._y) / 6;
      this._pouchDx = this._dx;
      this._pouchDy = this._dy;
      this._game.cord0.elem.play();
      this._game.cord1.elem.play();
      this._state = "firing";
      this._game.lives.nextFrame();
      this._game.prevShot._x = this._game.bomb._x;
      this._game.prevShot._y = this._game.bomb._y;
   }
   function update()
   {
      var _loc7_;
      var _loc5_;
      var _loc3_;
      var _loc6_;
      switch(this._state)
      {
         case "aim":
            this._game.pouch._x = this._game._xmouse;
            this._game.pouch._y = this._game._ymouse;
            _loc7_ = this.degreesBetween(this._game.earth._x,this._game.earth._y,this._game._xmouse,this._game._ymouse);
            this._game.pouch._rotation = _loc7_;
            this._game.bomb._x = this._game.pouch._x;
            this._game.bomb._y = this._game.pouch._y;
            this._game.bomb._rotation = this._game.pouch._rotation;
            break;
         case "firing":
            this._game.bomb._x += this._dx;
            this._game.bomb._y += this._dy;
            this._game.bomb._rotation = this.degreesBetween(this._dx,this._dy,0,0);
            this._dy += 0.8;
            if(this._game.bomb._x > 300)
            {
               this._game._x = Math.max(300 - this._game.bomb._x,-450);
            }
            if(this._pouchDx > 0)
            {
               this._game.pouch._x += this._pouchDx;
               this._game.pouch._y += this._pouchDy;
               this._pouchDx -= 1;
               this._pouchDy += 1;
            }
            if(this._game.bomb._x > 1100 || this._game.bomb._y > 600)
            {
               this.shotComplete();
            }
            if(this._game.bomb._visible)
            {
               _loc5_ = 0;
               while(_loc5_ < this._obstacles.length)
               {
                  _loc3_ = this._obstacles[_loc5_];
                  _loc6_ = flash.geom.Point.distance(new flash.geom.Point(_loc3_._x,_loc3_._y),new flash.geom.Point(this._game.bomb._x,this._game.bomb._y));
                  if(_loc3_.hit == false)
                  {
                     if(_loc6_ < _loc3_.collision._width / 2 + 10)
                     {
                        _loc3_.hit = true;
                        this._game.bomb._visible = false;
                        _loc3_.gotoAndPlay("hit");
                     }
                  }
                  _loc5_ = _loc5_ + 1;
               }
            }
      }
      var _loc4_;
      _loc5_ = 0;
      var _loc2_;
      while(_loc5_ < 2)
      {
         _loc4_ = new flash.geom.Point(-8,_loc5_ * 44 - 21);
         this._game.pouch.localToGlobal(_loc4_);
         this._game.globalToLocal(_loc4_);
         _loc2_ = this._game["cord" + _loc5_];
         _loc6_ = flash.geom.Point.distance(new flash.geom.Point(_loc2_._x,_loc2_._y),_loc4_);
         _loc2_.elem._width = _loc6_;
         if(this._state != "firing")
         {
            _loc2_.elem._height = (200 - Math.min(_loc6_,150)) / 20;
         }
         _loc2_._rotation = this.degreesBetween(_loc2_._x,_loc2_._y,_loc4_.x,_loc4_.y);
         _loc5_ = _loc5_ + 1;
      }
   }
   function shotComplete()
   {
      var _loc2_;
      if(this.checkGameWon())
      {
         _loc2_ = this._asset.screenWin;
      }
      else if(this._numBombs > 0)
      {
         this._numBombs--;
         this.resetShot();
      }
      else
      {
         _loc2_ = this._asset.screenLose;
      }
      if(_loc2_)
      {
         this._asset.screenLose._x = 500;
         this._asset.screenWin._x = 500;
         com.greensock.TweenMax.to(_loc2_,1.5,{_x:0,ease:com.greensock.easing.Elastic.easeInOut});
         this._state = "complete";
      }
   }
   function resetShot()
   {
      com.greensock.TweenMax.to(this._game,1,{_x:0});
      this.initShot();
   }
   function checkGameWon()
   {
      var _loc4_ = true;
      var _loc2_;
      _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this._numAliens)
      {
         _loc3_ = this._game["alien" + _loc2_];
         if(_loc3_.hit == false)
         {
            _loc4_ = false;
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc4_;
   }
   function initShot()
   {
      this._game.bomb._visible = true;
      this._state = "idle";
      this._game.bomb._x = this._game.bomb.origX;
      this._game.bomb._y = this._game.bomb.origY;
      this._game.bomb._rotation = this._game.bomb.origRot;
      this._game.pouch._x = this._game.pouch.origX;
      this._game.pouch._y = this._game.pouch.origY;
      this._game.pouch._rotation = this._game.pouch.origRot;
      this._game.cord0.elem.gotoAndStop(1);
      this._game.cord1.elem.gotoAndStop(1);
   }
   function onSlingPress()
   {
      this._state = "aim";
   }
   function onBgClick()
   {
      if(this._state == "firing")
      {
         this.shotComplete();
      }
   }
   function onLoseAgainClick()
   {
      com.greensock.TweenMax.to(this._asset.screenLose,1.5,{_x:-500,ease:com.greensock.easing.Elastic.easeInOut});
      this.startGame();
   }
   function onWinAgainClick()
   {
      com.greensock.TweenMax.to(this._asset.screenWin,1.5,{_x:-500,ease:com.greensock.easing.Elastic.easeInOut});
      this.startGame();
   }
   function onBtnRollOver(mc)
   {
      mc.gotoAndStop(2);
   }
   function onBtnRollOut(mc)
   {
      mc.gotoAndStop(1);
   }
   function onBtnPress(mc)
   {
      mc.gotoAndStop(3);
   }
   function onBtnStartPress()
   {
      var _loc2_ = 1.4;
      com.greensock.TweenMax.to(this._asset.title,_loc2_,{_x:this._asset.title._x - 500 - 408,ease:com.greensock.easing.Back.easeOut});
      com.greensock.TweenMax.to(this._asset.game,_loc2_,{_x:-408,ease:com.greensock.easing.Back.easeOut,onComplete:this.startGame,onCompleteScope:this});
   }
   function getMouseAngleFromTarget(mc)
   {
      var _loc2_ = Math.atan2(this._asset._ymouse - mc._y,this._asset._xmouse - mc._x);
      var _loc3_ = Math.round(_loc2_ * 180 / 3.141592653589793);
      return _loc3_;
   }
   function degreesBetween(x1, y1, x2, y2)
   {
      var _loc2_ = x1 - x2;
      var _loc3_ = y1 - y2;
      var _loc1_ = 180 * Math.atan(_loc3_ / _loc2_) / 3.141592653589793;
      if(_loc2_ >= 0)
      {
         _loc1_ += 180;
      }
      return _loc1_;
   }
   function onCloseBtnPress()
   {
   }
}
