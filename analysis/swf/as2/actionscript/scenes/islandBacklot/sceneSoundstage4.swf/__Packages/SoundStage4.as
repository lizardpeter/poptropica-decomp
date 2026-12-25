class SoundStage4 extends BacklotScene
{
   var _carson;
   var _charToWatch;
   var _gorillaSuit;
   var _initSequenceInProgress;
   var _kirk;
   var _kirkGorilla;
   var _lastX;
   var _lastY;
   var _player;
   var _scene;
   var _stageHitArea;
   var _suitInPlace;
   var _swingItems;
   var _wearingSuit;
   var char;
   var container;
   function SoundStage4(container, base)
   {
      super(container,base);
   }
   function destroy()
   {
      super.destroy();
   }
   function create()
   {
      super.create();
      var _loc3_ = super.sceneContainer.panBoundingBox;
      _loc3_._visible = false;
      super.baseGround = super.sceneContainer.char._y;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Sound Stage 4";
      super.roomNo = 794;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.stageVector,super.sceneContainer.stageBitmap,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._kirk = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,16441545,0,"casual",131,"sideburns2",1,"wwpospector","nim2","nim2",1,1,1,1),[0,0,0,0]);
      this._kirkGorilla = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook(1,16506827,"0xundefined",1,5,1,"bl_gorilla",1,1,3,1,1,"bl_gorilla",1),[0,0,0,0]);
      this._carson = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(1,16441545,6710886,"squint",69,"bl_carson",1,"bl_carson","bl_carson","bl_carson",1,1,1,1),[0,0,0,0]);
      this._gorillaSuit = super.sceneContainer.gorillaSuit;
      this._stageHitArea = super.sceneContainer.stageHitArea;
      this._scene = this.container.scene;
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      this._carson.clip.interaction = "none";
      this._kirk.clip.interaction = "none";
      this._kirkGorilla.clip._visible = false;
      super.base.nextFrame();
   }
   function init()
   {
      if(!super.avatar.checkEvent("backlot_completeSoundstage4"))
      {
         this._gorillaSuit.onRollOver = _root.useArrow;
         this._gorillaSuit.onRelease = Delegate.create(this,this.onGorillaSuitClick);
         this._wearingSuit = false;
         if(!super.avatar.checkEvent("backlot_playerOfferedPartSoundStage4"))
         {
            this._carson.clip._xscale = -100;
            this._charToWatch = this._kirk;
            this._initSequenceInProgress = true;
            this._suitInPlace = false;
            super.blockInput = true;
            this.setCarsonTellKirkPutOnSuit();
         }
         else
         {
            this._gorillaSuit.head._x = -605;
            this._gorillaSuit.body._x = -570;
            this.setCarsonTellPlayerPutOnSuit();
            this._suitInPlace = true;
            this._kirk.x = 3000;
         }
      }
      else
      {
         this._kirk.x = 3000;
         this.checkCarsonDialogReFinishingSoundstages();
      }
      this._lastX = this._player.clip._x;
      this._lastY = this._player.clip._y;
      this._swingItems = [];
      this._swingItems.push(super.sceneContainer.swingPlane);
      this._swingItems.push(super.sceneContainer.swingHelicopter);
      this._scene.onEnterFrame = Delegate.create(this,this.update);
   }
   function checkCarsonDialogReFinishingSoundstages()
   {
      var _loc6_;
      var _loc7_ = ["dummy0","backlot_completeSoundstage1","backlot_completeSoundstage2","backlot_didWesternFilm","backlot_completeSoundstage4"];
      var _loc5_ = [];
      var _loc4_ = 1;
      while(_loc4_ <= 4)
      {
         if(!super.avatar.checkEvent(_loc7_[_loc4_]))
         {
            _loc5_.push(_loc4_);
         }
         _loc4_ = _loc4_ + 1;
      }
      var _loc3_;
      if(_loc5_.length == 0)
      {
         _loc6_ = "Great! All the scenes\n are shot! Now head over\n to Post-Production!";
      }
      else
      {
         if(!super.avatar.checkEvent("backlot_completeSoundstage4"))
         {
            _loc6_ = "We\'ve got to get\n that shot! Get back on stage\n in that gorilla suit!";
         }
         else
         {
            _loc6_ = "Great job \ngetting that scene! \nYou\'ve also got \nto do ";
            if(_loc5_.length > 1)
            {
               _loc6_ += "shoots";
            }
            else
            {
               _loc6_ += "a shoot";
            }
            _loc6_ += " on \nSoundstage";
            if(_loc5_.length > 1)
            {
               _loc6_ += "s";
            }
            _loc3_ = 0;
            while(_loc3_ < _loc5_.length)
            {
               _loc6_ += " " + _loc5_[_loc3_];
               if(_loc3_ < _loc5_.length - 1)
               {
                  if(_loc3_ == _loc5_.length - 2)
                  {
                     _loc6_ += "\n and";
                  }
                  else
                  {
                     _loc6_ += ", ";
                  }
               }
               _loc3_ = _loc3_ + 1;
            }
         }
         _loc6_ += ".";
      }
      this._carson.clip.interaction = "phrase";
      this._carson.clip.talkyText = _loc6_;
   }
   function setCarsonTellKirkPutOnSuit()
   {
      _root.manualSay(this._carson.clip,"Ok, Kirk go ahead\n and suit up.");
      this._carson.clip.sayFunction = Delegate.create(this,this.onCarsonTellKirkPutOnSuitComplete);
   }
   function onCarsonTellKirkPutOnSuitComplete()
   {
      super.eventManager.add(this._kirk,"npc","ReachedPoint",Delegate.create(this,this.onKirkReachedOffStage));
      this._kirk.moveToPoint(new flash.geom.Point(2000,this._kirk.y));
   }
   function onKirkReachedOffStage()
   {
      this._kirkGorilla.clip._visible = true;
      this._charToWatch = this._kirkGorilla;
      this._kirk.clip._visible = false;
      this._kirkGorilla.moveToPoint(new flash.geom.Point(1700,this._kirk.y));
      super.eventManager.add(this._kirkGorilla,"npc","ReachedPoint",Delegate.create(this,this.onKirkWalkToCarsonWithSuitComplete));
   }
   function onKirkWalkToCarsonWithSuitComplete()
   {
      super.eventManager.remove(this._kirkGorilla,"npc","ReachedPoint");
      _root.manualSay(this._kirkGorilla.clip,"A monkey suit?");
      this._kirkGorilla.clip.sayFunction = Delegate.create(this,this.onKirkDoneSayMonkeySuit);
   }
   function onKirkDoneSayMonkeySuit()
   {
      _root.manualSay(this._carson.clip,"You look marvelous.");
      this._carson.clip.sayFunction = Delegate.create(this,this.onCarsonSayYouLookMarvelousComplete);
   }
   function onCarsonSayYouLookMarvelousComplete()
   {
      super.eventManager.remove(this._kirkGorilla,"npc","ReachedPoint");
      _root.manualSay(this._kirkGorilla.clip,"It’s demeaning! \nI won’t do it!");
      this._kirkGorilla.clip.sayFunction = Delegate.create(this,this.onKirkDoneComplaining);
   }
   function onKirkDoneComplaining()
   {
      this._kirkGorilla.moveToPoint(new flash.geom.Point(2100,this._kirk.y));
      super.eventManager.add(this._kirkGorilla,"npc","ReachedPoint",Delegate.create(this,this.onKirkStormedOffstage));
   }
   function onKirkStormedOffstage()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      this.throwGorillaSuit();
   }
   function throwGorillaSuit()
   {
      this._gorillaSuit.onEnterFrame = Delegate.create(this,this.stepGorillaSuitThrown);
      this._gorillaSuit.head.vx = -19;
      this._gorillaSuit.head.vy = -9;
      this._gorillaSuit.head.vrot = 2;
      this._gorillaSuit.body.vx = -15;
      this._gorillaSuit.body.vy = -14;
      this._gorillaSuit.body.vrot = 1;
      com.greensock.TweenMax.delayedCall(0.7,this.turnPlayerLeft,null,this);
      this._charToWatch = null;
   }
   function turnPlayerLeft()
   {
      this._player.clip._xscale = 100;
   }
   function stepGorillaSuitThrown()
   {
      var _loc4_ = [this._gorillaSuit.head,this._gorillaSuit.body];
      var _loc5_ = false;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc4_.length)
      {
         _loc2_ = _loc4_[_loc3_];
         if(_loc2_.vx < -0.01)
         {
            _loc5_ = true;
            _loc2_._x += _loc2_.vx;
            _loc2_._y += _loc2_.vy;
            _loc2_.vy += 0.8;
            _loc2_._rotation += _loc2_.vrot;
            if(_loc2_.vy > 0 && _loc2_._y > 0)
            {
               _loc2_.vy = -0.45 * _loc2_.vy;
               _loc2_.vx *= 0.45;
               _loc2_.vrot *= 0.5;
            }
            if(_loc2_.vx > -0.2)
            {
               _loc2_.vy = 0;
               _loc2_.vx = 0;
            }
         }
         _loc3_ = _loc3_ + 1;
      }
      if(!_loc5_)
      {
         delete this._gorillaSuit.onEnterFrame;
         this._suitInPlace = true;
         this._charToWatch = this._carson;
         this.carsonSaySigh();
      }
   }
   function carsonSaySigh()
   {
      _root.manualSay(this._carson.clip,"Sigh.");
      this._carson.clip.sayFunction = Delegate.create(this,this.onCarsonSaySighDone);
   }
   function onCarsonSaySighDone()
   {
      _root.manualSay(this._player.clip,"Does he need\n another coffee?");
      this._player.clip.sayFunction = Delegate.create(this,this.onPlayerAskCoffeeDone);
   }
   function onPlayerAskCoffeeDone()
   {
      _root.manualSay(this._carson.clip,"I’ve had it up to here\n with his primadonna\n hijinks! You think you’re\nup for the role of\n a lifetime?");
      this._carson.clip.sayFunction = Delegate.create(this,this.onCarsonSayWantJobDone);
   }
   function onCarsonSayWantJobDone()
   {
      this._carson.clip.sayFunction = undefined;
      _root.manualSay(this._player.clip,"Sure!");
      this._player.clip.sayFunction = Delegate.create(this,this.onPlayerAcceptJobDone);
   }
   function onPlayerAcceptJobDone()
   {
      var _loc3_ = this._gorillaSuit.head._xscale + 20;
      com.greensock.TweenMax.to(this._gorillaSuit.head,0.3,{_xscale:_loc3_,_yscale:_loc3_,yoyo:true,repeat:1});
      _loc3_ = this._gorillaSuit.body._xscale + 20;
      com.greensock.TweenMax.to(this._gorillaSuit.body,0.3,{_xscale:_loc3_,_yscale:_loc3_,yoyo:true,repeat:1});
      super.blockInput = false;
      this._initSequenceInProgress = false;
      super.avatar.completeEvent("backlot_playerOfferedPartSoundStage4");
      this._player.clip.sayFunction = undefined;
      this.setCarsonTellPlayerPutOnSuit();
   }
   function setCarsonTellPlayerPutOnSuit()
   {
      this._carson.clip.interaction = "phrase";
      this._carson.clip.talkyText = "Go ahead and\n try on that suit.";
   }
   function update()
   {
      if(this._suitInPlace)
      {
         if(this._player.clip.hit.hitTest(this._gorillaSuit.hit))
         {
            this.putOnSuit();
         }
      }
      if(this._initSequenceInProgress)
      {
         if(this._charToWatch != null)
         {
            this._player.clip._xscale = this._charToWatch.clip._x >= this._player.clip._x ? -100 : 100;
         }
      }
      if(this._wearingSuit)
      {
         if(this._player.clip.hit.hitTest(this._stageHitArea))
         {
            com.greensock.TweenMax.delayedCall(0.5,this.openCityDestroyScene,null,this);
         }
      }
      var _loc4_ = 0;
      var _loc3_;
      while(_loc4_ < this._swingItems.length)
      {
         _loc3_ = this._swingItems[_loc4_];
         if(this._player.clip.avatar.hit.hitTest(_loc3_.hit) && this._lastX != this._player.clip._x)
         {
            if(this._player.clip._x < this._lastX && _loc3_._rotation == 0)
            {
               caurina.transitions.Tweener.addTween(_loc3_,{time:0.5,_rotation:25,delay:0,transition:"easeOutQuad"});
               caurina.transitions.Tweener.addTween(_loc3_,{time:0.5,_rotation:0,delay:0.5,transition:"easeOutQuad"});
            }
            else if(this._player.clip._x > this._lastX && _loc3_._rotation == 0)
            {
               caurina.transitions.Tweener.addTween(_loc3_,{time:0.5,_rotation:-25,delay:0,transition:"easeOutQuad"});
               caurina.transitions.Tweener.addTween(_loc3_,{time:0.5,_rotation:0,delay:0.5,transition:"easeOutQuad"});
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      var _loc10_ = super.sceneContainer.cameraHead;
      trace("elem hit:" + _loc10_ + "," + this._player.clip.hit.hitTest(_loc10_.hit) + "  isPlayerFalling:" + this.isPlayerFalling);
      var _loc11_;
      var _loc5_;
      if(this._player.clip.hit.hitTest(_loc10_.hit) && this.isPlayerFalling)
      {
         _loc11_ = this._player.clip._x >= _loc10_._x ? 1 : -1;
         _loc5_ = _loc10_._rotation + 10 * _loc11_;
         while(_loc5_ > 360)
         {
            _loc5_ -= 360;
         }
         while(_loc5_ < 0)
         {
            _loc5_ += 360;
         }
         if(_loc5_ > 330 || _loc5_ < 30)
         {
            _loc10_._rotation = _loc5_;
         }
      }
      this._lastX = this._player.clip._x;
      this._lastY = this._player.clip._y;
   }
   function get isPlayerFalling()
   {
      return this._lastY < this._player.clip._y;
   }
   function putOnSuit()
   {
      super.avatar.loadPart("facial","bl_gorilla");
      super.avatar.loadPart("overshirt","bl_gorilla");
      this._gorillaSuit._visible = false;
      this._wearingSuit = true;
      this._carson.clip.sayFunction = undefined;
      this._carson.clip.interaction = "phrase";
      this._carson.clip.talkyText = "Now jump up on \nthat stage. Time\n is money in \nthis business.";
   }
   function openCityDestroyScene()
   {
      this.char.loadScene("CityDestroy",1590,0,"Backlot");
   }
   function onGorillaSuitClick()
   {
      this._player.moveToPoint(new flash.geom.Point(1400,this._player.clip._y));
   }
}
