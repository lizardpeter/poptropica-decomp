class FilmEditor
{
   var _activeStrip;
   var _asset;
   var _cutZoneNum;
   var _origRazorRot;
   var _razorCutMarks;
   var _razorCutting;
   var _state;
   var _strips;
   var NUM_FRAMES = 4;
   var FRAME_HEIGHT = 90;
   var FRAMES_TO_BE_CUT = [2,2,2];
   function FilmEditor(pTarget)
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
      trace("init");
      this._asset.title.btnStart.onRelease = com.poptropica.util.EventDelegate.create(this,this.onBtnStartPress);
      trace("_asset.title.start.btnStart:" + this._asset.title.btnStart);
      this._asset.btnClose.onRelease = com.poptropica.util.EventDelegate.create(this,this.onCloseBtnPress);
      this._strips = new Array();
      var _loc2_;
      var _loc5_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc5_ < 3)
      {
         _loc2_ = this._asset["strip" + _loc5_];
         this._strips.push(_loc2_);
         _loc2_.num = _loc5_;
         _loc2_.scrubbing = false;
         _loc2_.btn.onPress = com.poptropica.util.EventDelegate.create(this,this.onScrubberPress,_loc2_);
         _loc2_.btn.onRelease = com.poptropica.util.EventDelegate.create(this,this.onScrubberRelease,_loc2_);
         _loc2_.btn.onRollOver = com.poptropica.util.EventDelegate.create(this,this.onScrubberRollOver,_loc2_);
         _loc2_.btn.onRollOut = com.poptropica.util.EventDelegate.create(this,this.onScrubberRollOut,_loc2_);
         _loc2_.origBtnX = _loc2_.btn._x;
         _loc2_.editComplete = false;
         _loc2_.cutCompleteMark._visible = false;
         _loc3_ = 0;
         while(_loc3_ < this.NUM_FRAMES)
         {
            _loc4_ = _loc2_.frameContainer.attachMovie("frames_" + _loc5_,"frame" + _loc3_,_loc2_.frameContainer.getNextHighestDepth());
            _loc4_.gotoAndStop(_loc3_ + 1);
            _loc4_._y = _loc3_ * this.FRAME_HEIGHT;
            _loc4_.num = _loc3_;
            _loc4_.raggedEdgeBottom._visible = false;
            _loc4_.raggedEdgeTop._visible = false;
            _loc3_ = _loc3_ + 1;
         }
         _loc5_ = _loc5_ + 1;
      }
      this._asset.razor.origX = this._asset.razor._x;
      this._asset.razor.origY = this._asset.razor._y;
      this.setBtnInteractions(this._asset.razor);
      this._asset.razor.onRelease = com.poptropica.util.EventDelegate.create(this,this.onRazorButtonRelease);
      this._asset.cover.onPress = com.poptropica.util.EventDelegate.create(this,this.onCoverPress);
      this._asset.cover.onRelease = com.poptropica.util.EventDelegate.create(this,this.onCoverRelease);
      this._state = "initAnim";
      this._asset.cover._visible = false;
      this._razorCutMarks = this._asset.razorCutMarks;
      this._origRazorRot = this._asset.razor._rotation;
      this._activeStrip = this._strips[1];
      this._asset.onEnterFrame = com.poptropica.util.EventDelegate.create(this,this.update);
   }
   function onRazorButtonRelease()
   {
      this._state = "cut";
      this._razorCutting = false;
      this._activeStrip.cutZones._alpha = 100;
      this._activeStrip.cutZones.zone0._visible = true;
      this._activeStrip.cutZones.zone1._visible = false;
      this._asset.cover._visible = true;
      this._cutZoneNum = 0;
      this._asset.razorInstructions._alpha = 0;
   }
   function onCoverPress()
   {
      if(this._asset._xmouse > 500)
      {
         this._state = "scrub";
         this._razorCutting = false;
         this.returnRazor();
         trace("_activeStrip.cutZones:" + this._activeStrip.cutZones);
         if(this._activeStrip)
         {
            com.greensock.TweenMax.to(this._activeStrip.cutZones,0.5,{_alpha:0});
         }
      }
      else if(this._state == "cut")
      {
         this._razorCutting = true;
      }
   }
   function onCoverRelease()
   {
      if(this._state == "cut")
      {
         this._razorCutting = false;
      }
   }
   function onScrubberRollOver(strip)
   {
      strip.btn.gotoAndStop(2);
   }
   function onScrubberRollOut(strip)
   {
      strip.btn.gotoAndStop(1);
   }
   function onScrubberPress(strip)
   {
      strip.btn.gotoAndStop(3);
      strip.scrubbing = true;
      this._activeStrip = strip;
   }
   function onScrubberRelease(strip)
   {
      strip.btn.gotoAndStop(1);
      strip.btn._x = strip.origBtnX;
      this.snapToNearestFrame(strip);
      strip.scrubbing = false;
      this.setFilmNotchBlur(strip,false);
   }
   function showStartScreen()
   {
      com.greensock.TweenMax.to(this._asset.title.start,1.5,{_alpha:100,ease:com.greensock.easing.Sine.easeInOut});
   }
   function startGame()
   {
      trace("startGame");
      this._state = "scrub";
      trace("onBtnStartPress");
      var _loc6_ = 1.4;
      com.greensock.TweenMax.to(this._asset.title,_loc6_,{_x:this._asset.title._x - 900,ease:com.greensock.easing.Back.easeOut});
      this._asset.gotoAndPlay("play");
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < 3)
      {
         _loc3_ = this._asset["strip" + _loc2_];
         com.greensock.TweenMax.to(_loc3_.scrubberHilite,0.3,{delay:_loc2_ * 0.2,_alpha:50,repeat:1,yoyo:true});
         this.snapToNearestFrame(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      com.greensock.TweenMax.to(this._asset.razorInstructions,0.8,{delay:1,_alpha:100});
      this.setScoreTf();
   }
   function setScoreTf()
   {
      var _loc4_ = 0;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < 3)
      {
         _loc3_ = this._asset["strip" + _loc2_];
         if(_loc3_.editComplete)
         {
            _loc4_ = _loc4_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      this._asset.tfScore.text = _loc4_ + "/3";
   }
   function setFilmNotchBlur(strip, b)
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.NUM_FRAMES)
      {
         _loc3_ = strip.frameContainer["frame" + _loc2_];
         if(b)
         {
            _loc3_.bg.gotoAndStop(2);
         }
         else
         {
            _loc3_.bg.gotoAndStop(1);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function update()
   {
      var _loc2_;
      var _loc3_;
      var _loc6_;
      var _loc9_;
      var _loc8_;
      var _loc5_;
      var _loc7_;
      var _loc4_;
      var _loc10_;
      switch(this._state)
      {
         case "initAnim":
            _loc3_ = 0;
            while(_loc3_ < 3)
            {
               _loc2_ = 10 + 3 * (_loc3_ + 1);
               strip = this._strips[_loc3_];
               strip.frameContainer._y += _loc2_;
               this.checkScrolling(strip,Math.abs(_loc2_) / _loc2_);
               this.setFilmNotchBlur(strip,Math.abs(_loc2_) > 10);
               _loc3_ = _loc3_ + 1;
            }
            break;
         case "scrub":
            var strip;
            _loc3_ = 0;
            while(_loc3_ < 3)
            {
               strip = this._strips[_loc3_];
               if(strip.scrubbing == true)
               {
                  _loc6_ = strip._xmouse;
                  _loc6_ = Math.min(_loc6_,strip.backing._x + strip.backing._width / 2);
                  _loc6_ = Math.max(_loc6_,strip.backing._x - strip.backing._width / 2);
                  _loc2_ = _loc6_ - strip.origBtnX;
                  strip.btn._x = _loc6_;
                  strip.frameContainer._y += _loc2_;
                  this.checkScrolling(strip,Math.abs(_loc2_) / _loc2_);
                  this.setFilmNotchBlur(strip,Math.abs(_loc2_) > 10);
               }
               _loc3_ = _loc3_ + 1;
            }
            break;
         case "cut":
            _loc9_ = this._asset.razor._x;
            _loc8_ = this._asset.razor._y;
            _loc6_ = this._asset._xmouse;
            _loc5_ = this._asset._ymouse;
            this._asset.razor._x = _loc6_;
            this._asset.razor._y = _loc5_;
            this._asset.razor._rotation = this._origRazorRot;
            if(this._razorCutting)
            {
               this._asset.razor._rotation += 10;
               this._razorCutMarks.lineStyle(5,16711680,100,true,"none","round","miter",0.51);
               this._razorCutMarks.moveTo(_loc9_,_loc8_);
               this._razorCutMarks.lineTo(_loc6_,_loc5_);
               _loc7_ = this._activeStrip.cutZones["zone" + this._cutZoneNum].zone;
               _loc4_ = this.rectInAssetSpace(_loc7_);
               _loc10_ = this.rectInAssetSpace(this._razorCutMarks);
               if(_loc6_ > _loc4_.left && _loc6_ < _loc4_.right)
               {
                  if(_loc5_ < _loc4_.top || _loc5_ > _loc4_.bottom)
                  {
                     this.gameLost("BadCut");
                  }
               }
               else
               {
                  this.checkCutComplete();
               }
            }
         default:
            return;
      }
   }
   function rectInAssetSpace(mc)
   {
      var _loc3_ = mc.getBounds(this._asset);
      var _loc2_ = new flash.geom.Rectangle();
      _loc2_.left = _loc3_.xMin;
      _loc2_.right = _loc3_.xMax;
      _loc2_.top = _loc3_.yMin;
      _loc2_.bottom = _loc3_.yMax;
      return _loc2_;
   }
   function gameLost(how)
   {
      this._state = "idle";
      this._razorCutting = false;
      this._asset.gotoAndPlay("gameLost" + how);
   }
   function initGameLostFrame()
   {
      this.setBtnInteractions(this._asset.mcGameWon.btnOk);
      this._asset.mcGameLost.btnOk.onRelease = com.poptropica.util.EventDelegate.create(this,this.onPlayAgainRelease);
   }
   function initGameWonFrame()
   {
      this.setBtnInteractions(this._asset.mcGameWon.btnOk);
      this._asset.mcGameWon.btnOk.onRelease = com.poptropica.util.EventDelegate.create(this,this.onGameWonOkRelease);
   }
   function gameWon()
   {
      this._asset.gotoAndPlay("gameWon");
      _root.camera.scene.char.avatar.completeEvent("backlot_completedEditing");
   }
   function returnRazor()
   {
      this._state = "scrub";
      this._asset.cover._visible = false;
      this._asset.razor._x = this._asset.razor.origX;
      this._asset.razor._y = this._asset.razor.origY;
   }
   function cutComplete()
   {
      trace("cutComplete");
      this._razorCutMarks.clear();
      this._razorCutting = false;
      var _loc10_ = this.findClosestFrameToCenter(this._activeStrip);
      var _loc12_ = _loc10_.mc.num - 1;
      if(_loc12_ < 0)
      {
         _loc12_ = this.NUM_FRAMES - 1;
      }
      var _loc11_ = this._activeStrip.frameContainer["frame" + _loc12_];
      var _loc13_;
      var _loc9_;
      var _loc2_;
      var _loc3_;
      var _loc6_;
      var _loc5_;
      var _loc4_;
      if(this._cutZoneNum == 0)
      {
         this._cutZoneNum = 1;
         this._activeStrip.cutZones.zone0._visible = false;
         this._activeStrip.cutZones.zone1._visible = true;
         _loc11_._y -= 10;
         _loc11_.raggedEdgeBottom._visible = true;
         _loc10_.mc.raggedEdgeTop._visible = true;
      }
      else
      {
         this._activeStrip.cutZones.zone1._visible = false;
         this._activeStrip.btn._alpha = 30;
         this.clearBtnInteractions(this._activeStrip.btn);
         this._activeStrip.editComplete = true;
         trace("obj.mc.num == FRAMES_TO_BE_CUT[_activeStrip.num]: " + _loc10_.mc.num + "," + this.FRAMES_TO_BE_CUT[this._activeStrip.num]);
         _loc13_ = _loc10_.mc.num == this.FRAMES_TO_BE_CUT[this._activeStrip.num];
         if(_loc13_)
         {
            this._activeStrip.gotoAndStop(2);
            this._activeStrip.mcEditComplete._alpha = 100;
            com.greensock.TweenMax.delayedCall(1,this.gotoNextFrame,[this._activeStrip.mcEditComplete],this);
            this.returnRazor();
            _loc9_ = _loc10_.mc;
            _loc11_._y += 10;
            _loc9_._visible = false;
            _loc2_ = 0;
            while(_loc2_ < this.NUM_FRAMES)
            {
               _loc3_ = this._activeStrip.frameContainer["frame" + _loc2_];
               _loc6_ = _loc3_._y >= _loc9_._y ? (- this.FRAME_HEIGHT) / 2 : this.FRAME_HEIGHT / 2;
               com.greensock.TweenMax.to(_loc3_,0.3,{_y:_loc3_._y + _loc6_,ease:com.greensock.easing.Sine.easeInOut});
               _loc2_ = _loc2_ + 1;
            }
            _loc4_ = 0;
            while(_loc4_ < 3)
            {
               _loc5_ = this._strips[_loc4_];
               if(_loc5_.editComplete == false && _loc5_ != this._activeStrip)
               {
                  this._activeStrip = _loc5_;
               }
               _loc4_ = _loc4_ + 1;
            }
            this.setScoreTf();
            this.checkGameWon();
            if(this._state != "idle")
            {
               com.greensock.TweenMax.to(this._asset.razorInstructions,1,{delay:1.5,_alpha:100});
            }
         }
         else
         {
            this.gameLost("WrongFrame");
         }
      }
   }
   function gotoNextFrame(mc)
   {
      mc.nextFrame();
   }
   function checkGameWon()
   {
      var _loc3_ = true;
      var _loc2_ = 0;
      while(_loc2_ < 3)
      {
         if(!this._strips[_loc2_].editComplete)
         {
            _loc3_ = false;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(_loc3_)
      {
         this._state = "idle";
         com.greensock.TweenMax.delayedCall(1,this.gameWon,null,this);
      }
   }
   function onPlayAgainRelease()
   {
      this._asset.gotoAndPlay("init");
   }
   function onGameWonOkRelease()
   {
      _root.closePopup();
   }
   function snapToNearestFrame(strip)
   {
      var _loc2_ = this.findClosestFrameToCenter(strip);
      com.greensock.TweenMax.to(strip.frameContainer,0.3,{_y:strip.frameContainer._y + _loc2_.delta,ease:com.greensock.easing.Sine.easeInOut});
      this.checkScrolling(strip,Math.abs(_loc2_.delta) / _loc2_.delta);
      this.setFilmNotchBlur(strip,false);
   }
   function findClosestFrameToCenter(strip)
   {
      var _loc10_ = {};
      var _loc9_ = strip.frameContainer;
      var _loc8_ = this.FRAME_HEIGHT + 50;
      var _loc6_ = 10000;
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      var _loc5_;
      while(_loc3_ < this.NUM_FRAMES)
      {
         _loc2_ = strip.frameContainer["frame" + _loc3_];
         _loc4_ = new flash.geom.Point(_loc2_._x,_loc2_._y);
         _loc2_._parent.localToGlobal(_loc4_);
         strip.globalToLocal(_loc4_);
         _loc5_ = _loc8_ - _loc4_.y;
         if(Math.abs(_loc5_) < Math.abs(_loc6_))
         {
            _loc9_ = _loc2_;
            _loc6_ = _loc5_;
         }
         _loc3_ = _loc3_ + 1;
      }
      return {mc:_loc9_,delta:_loc6_};
   }
   function checkScrolling(strip, dir)
   {
      var _loc4_ = 0;
      var _loc2_;
      var _loc3_;
      while(_loc4_ < this.NUM_FRAMES)
      {
         _loc2_ = strip.frameContainer["frame" + _loc4_];
         _loc3_ = new flash.geom.Point(_loc2_._x,_loc2_._y);
         _loc2_._parent.localToGlobal(_loc3_);
         strip.globalToLocal(_loc3_);
         if(dir == -1 && _loc3_.y < -30)
         {
            _loc2_._y += this.FRAME_HEIGHT * this.NUM_FRAMES;
         }
         if(dir == 1 && _loc3_.y > 300)
         {
            _loc2_._y -= this.FRAME_HEIGHT * this.NUM_FRAMES;
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function checkCutComplete()
   {
      var _loc4_ = this._activeStrip.cutZones["zone" + this._cutZoneNum].zone.activeRect;
      var _loc3_ = this.rectInAssetSpace(_loc4_);
      var _loc2_ = this.rectInAssetSpace(this._razorCutMarks);
      if(_loc2_.left < _loc3_.left && _loc2_.right > _loc3_.right)
      {
         this.cutComplete();
      }
   }
   function onLoseAgainClick()
   {
      com.greensock.TweenMax.to(this._asset.screenLose,1.5,{_x:-500,ease:com.greensock.easing.Elastic.easeInOut});
   }
   function onWinAgainClick()
   {
      com.greensock.TweenMax.to(this._asset.screenWin,1.5,{_x:-500,ease:com.greensock.easing.Elastic.easeInOut});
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
      this.startGame();
   }
   function onCloseBtnPress()
   {
   }
}
