class SoundStage4 extends BacklotScene
{
   function SoundStage4(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function destroy()
   {
      super.destroy();
   }
   function create()
   {
      super.create();
      var _loc3_ = super.__get__sceneContainer().panBoundingBox;
      _loc3_._visible = false;
      super.__set__baseGround(super.__get__sceneContainer().char._y);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Sound Stage 4");
      super.__set__roomNo(794);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().stageVector, super.__get__sceneContainer().stageBitmap, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._kirk = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 16441545, 0, "casual", 131, "sideburns2", 1, "wwpospector", "nim2", "nim2", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._kirkGorilla = super.__get__characterManager().addNpc(super.__get__sceneContainer().char3, new entity.character.NpcLook(1, 16506827, "0xundefined", 1, 5, 1, "bl_gorilla", 1, 1, 3, 1, 1, "bl_gorilla", 1), [0, 0, 0, 0]);
      this._carson = super.__get__characterManager().addNpc(super.__get__sceneContainer().char2, new entity.character.NpcLook(1, 16441545, 6710886, "squint", 69, "bl_carson", 1, "bl_carson", "bl_carson", "bl_carson", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._gorillaSuit = super.__get__sceneContainer().gorillaSuit;
      this._stageHitArea = super.__get__sceneContainer().stageHitArea;
      this._scene = this.__get__container().scene;
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      this._carson.__get__clip().interaction = "none";
      this._kirk.__get__clip().interaction = "none";
      this._kirkGorilla.__get__clip()._visible = false;
      super.__get__base().nextFrame();
   }
   function init()
   {
      if(!super.__get__avatar().checkEvent("backlot_completeSoundstage4"))
      {
         this._gorillaSuit.onRollOver = _root.useArrow;
         this._gorillaSuit.onRelease = Delegate.create(this, this.onGorillaSuitClick);
         this._wearingSuit = false;
         if(!super.__get__avatar().checkEvent("backlot_playerOfferedPartSoundStage4"))
         {
            this._carson.__get__clip()._xscale = -100;
            this._charToWatch = this._kirk;
            this._initSequenceInProgress = true;
            this._suitInPlace = false;
            super.__set__blockInput(true);
            this.setCarsonTellKirkPutOnSuit();
         }
         else
         {
            this._gorillaSuit.head._x = -605;
            this._gorillaSuit.body._x = -570;
            this.setCarsonTellPlayerPutOnSuit();
            this._suitInPlace = true;
            this._kirk.__set__x(3000);
         }
      }
      else
      {
         this._kirk.__set__x(3000);
         this.checkCarsonDialogReFinishingSoundstages();
      }
      this._lastX = this._player.__get__clip()._x;
      this._lastY = this._player.__get__clip()._y;
      this._swingItems = [];
      this._swingItems.push(super.__get__sceneContainer().swingPlane);
      this._swingItems.push(super.__get__sceneContainer().swingHelicopter);
      this._scene.onEnterFrame = Delegate.create(this, this.update);
   }
   function checkCarsonDialogReFinishingSoundstages()
   {
      var _loc6_ = undefined;
      var _loc7_ = ["dummy0", "backlot_completeSoundstage1", "backlot_completeSoundstage2", "backlot_didWesternFilm", "backlot_completeSoundstage4"];
      var _loc5_ = [];
      for(var _loc4_ = 1; _loc4_ <= 4; _loc4_++)
      {
         if(!super.__get__avatar().checkEvent(_loc7_[_loc4_]))
         {
            _loc5_.push(_loc4_);
         }
      }
      if(_loc5_.length == 0)
      {
         _loc6_ = "Great! All the scenes\n are shot! Now head over\n to Post-Production!";
      }
      else
      {
         if(!super.__get__avatar().checkEvent("backlot_completeSoundstage4"))
         {
            _loc6_ = "We've got to get\n that shot! Get back on stage\n in that gorilla suit!";
         }
         else
         {
            _loc6_ = "Great job \ngetting that scene! \nYou've also got \nto do ";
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
            for(_loc3_ = 0; _loc3_ < _loc5_.length; _loc3_++)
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
            }
         }
         _loc6_ += ".";
      }
      this._carson.__get__clip().interaction = "phrase";
      this._carson.__get__clip().talkyText = _loc6_;
   }
   function setCarsonTellKirkPutOnSuit()
   {
      _root.manualSay(this._carson.__get__clip(), "Ok, Kirk go ahead\n and suit up.");
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.onCarsonTellKirkPutOnSuitComplete);
   }
   function onCarsonTellKirkPutOnSuitComplete()
   {
      super.__get__eventManager().add(this._kirk, "npc", "ReachedPoint", Delegate.create(this, this.onKirkReachedOffStage));
      this._kirk.moveToPoint(new flash.geom.Point(2000, this._kirk.__get__y()));
   }
   function onKirkReachedOffStage()
   {
      this._kirkGorilla.__get__clip()._visible = true;
      this._charToWatch = this._kirkGorilla;
      this._kirk.__get__clip()._visible = false;
      this._kirkGorilla.moveToPoint(new flash.geom.Point(1700, this._kirk.__get__y()));
      super.__get__eventManager().add(this._kirkGorilla, "npc", "ReachedPoint", Delegate.create(this, this.onKirkWalkToCarsonWithSuitComplete));
   }
   function onKirkWalkToCarsonWithSuitComplete()
   {
      super.__get__eventManager().remove(this._kirkGorilla, "npc", "ReachedPoint");
      _root.manualSay(this._kirkGorilla.__get__clip(), "A monkey suit?");
      this._kirkGorilla.__get__clip().sayFunction = Delegate.create(this, this.onKirkDoneSayMonkeySuit);
   }
   function onKirkDoneSayMonkeySuit()
   {
      _root.manualSay(this._carson.__get__clip(), "You look marvelous.");
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.onCarsonSayYouLookMarvelousComplete);
   }
   function onCarsonSayYouLookMarvelousComplete()
   {
      super.__get__eventManager().remove(this._kirkGorilla, "npc", "ReachedPoint");
      _root.manualSay(this._kirkGorilla.__get__clip(), "It’s demeaning! \nI won’t do it!");
      this._kirkGorilla.__get__clip().sayFunction = Delegate.create(this, this.onKirkDoneComplaining);
   }
   function onKirkDoneComplaining()
   {
      this._kirkGorilla.moveToPoint(new flash.geom.Point(2100, this._kirk.__get__y()));
      super.__get__eventManager().add(this._kirkGorilla, "npc", "ReachedPoint", Delegate.create(this, this.onKirkStormedOffstage));
   }
   function onKirkStormedOffstage()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      this.throwGorillaSuit();
   }
   function throwGorillaSuit()
   {
      this._gorillaSuit.onEnterFrame = Delegate.create(this, this.stepGorillaSuitThrown);
      this._gorillaSuit.head.vx = -19;
      this._gorillaSuit.head.vy = -9;
      this._gorillaSuit.head.vrot = 2;
      this._gorillaSuit.body.vx = -15;
      this._gorillaSuit.body.vy = -14;
      this._gorillaSuit.body.vrot = 1;
      com.greensock.TweenMax.delayedCall(0.7, this.turnPlayerLeft, null, this);
      this._charToWatch = null;
   }
   function turnPlayerLeft()
   {
      this._player.__get__clip()._xscale = 100;
   }
   function stepGorillaSuitThrown()
   {
      var _loc4_ = [this._gorillaSuit.head, this._gorillaSuit.body];
      var _loc5_ = false;
      for(var _loc3_ = 0; _loc3_ < _loc4_.length; _loc3_++)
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
      _root.manualSay(this._carson.__get__clip(), "Sigh.");
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.onCarsonSaySighDone);
   }
   function onCarsonSaySighDone()
   {
      _root.manualSay(this._player.__get__clip(), "Does he need\n another coffee?");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.onPlayerAskCoffeeDone);
   }
   function onPlayerAskCoffeeDone()
   {
      _root.manualSay(this._carson.__get__clip(), "I’ve had it up to here\n with his primadonna\n hijinks! You think you’re\nup for the role of\n a lifetime?");
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.onCarsonSayWantJobDone);
   }
   function onCarsonSayWantJobDone()
   {
      this._carson.__get__clip().sayFunction = undefined;
      _root.manualSay(this._player.__get__clip(), "Sure!");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.onPlayerAcceptJobDone);
   }
   function onPlayerAcceptJobDone() /*: 8 */
   {
      var _loc3_ = this._gorillaSuit.head._xscale + 20;
      com.greensock.TweenMax.to(this._gorillaSuit.head, 0.3, {_xscale: _loc3_, _yscale: _loc3_, yoyo: true, repeat: 1});
      _loc3_ = this._gorillaSuit.body._xscale + 20;
      com.greensock.TweenMax.to(this._gorillaSuit.body, 0.3, {_xscale: _loc3_, _yscale: _loc3_, yoyo: true, repeat: 1});
      super.__set__blockInput(false);
      this._initSequenceInProgress = false;
      super.__get__avatar().completeEvent("backlot_playerOfferedPartSoundStage4");
      this._player.__get__clip().sayFunction = undefined;
      this.setCarsonTellPlayerPutOnSuit();
   }
   function setCarsonTellPlayerPutOnSuit()
   {
      this._carson.__get__clip().interaction = "phrase";
      this._carson.__get__clip().talkyText = "Go ahead and\n try on that suit.";
   }
   function update()
   {
      if(this._suitInPlace)
      {
         if(this._player.__get__clip().hit.hitTest(this._gorillaSuit.hit))
         {
            this.putOnSuit();
         }
      }
      if(this._initSequenceInProgress)
      {
         if(this._charToWatch != null)
         {
            this._player.__get__clip()._xscale = this._charToWatch.__get__clip()._x < this._player.__get__clip()._x ? 100 : -100;
         }
      }
      if(this._wearingSuit)
      {
         if(this._player.__get__clip().hit.hitTest(this._stageHitArea))
         {
            com.greensock.TweenMax.delayedCall(0.5, this.openCityDestroyScene, null, this);
         }
      }
      for(var _loc4_ = 0; _loc4_ < this._swingItems.length; _loc4_++)
      {
         _loc3_ = this._swingItems[_loc4_];
         if(this._player.__get__clip().avatar.hit.hitTest(_loc3_.hit) && this._lastX != this._player.__get__clip()._x)
         {
            if(this._player.__get__clip()._x < this._lastX && _loc3_._rotation == 0)
            {
               caurina.transitions.Tweener.addTween(_loc3_, {time: 0.5, _rotation: 25, delay: 0, transition: "easeOutQuad"});
               caurina.transitions.Tweener.addTween(_loc3_, {time: 0.5, _rotation: 0, delay: 0.5, transition: "easeOutQuad"});
            }
            else if(this._player.__get__clip()._x > this._lastX && _loc3_._rotation == 0)
            {
               caurina.transitions.Tweener.addTween(_loc3_, {time: 0.5, _rotation: -25, delay: 0, transition: "easeOutQuad"});
               caurina.transitions.Tweener.addTween(_loc3_, {time: 0.5, _rotation: 0, delay: 0.5, transition: "easeOutQuad"});
            }
         }
      }
      var _loc10_ = super.__get__sceneContainer().cameraHead;
      trace("elem hit:" + _loc10_ + "," + this._player.__get__clip().hit.hitTest(_loc10_.hit) + "  isPlayerFalling:" + this.__get__isPlayerFalling());
      if(this._player.__get__clip().hit.hitTest(_loc10_.hit) && this.__get__isPlayerFalling())
      {
         _loc11_ = this._player.__get__clip()._x < _loc10_._x ? -1 : 1;
         for(_loc5_ = _loc10_._rotation + 10 * _loc11_; _loc5_ > 360; _loc5_ -= 360)
         {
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
      this._lastX = this._player.__get__clip()._x;
      this._lastY = this._player.__get__clip()._y;
   }
   function get isPlayerFalling()
   {
      return this._lastY < this._player.__get__clip()._y;
   }
   function putOnSuit()
   {
      super.__get__avatar().loadPart("facial", "bl_gorilla");
      super.__get__avatar().loadPart("overshirt", "bl_gorilla");
      this._gorillaSuit._visible = false;
      this._wearingSuit = true;
      this._carson.__get__clip().sayFunction = undefined;
      this._carson.__get__clip().interaction = "phrase";
      this._carson.__get__clip().talkyText = "Now jump up on \nthat stage. Time\n is money in \nthis business.";
   }
   function openCityDestroyScene()
   {
      this.__get__char().loadScene("CityDestroy", 1590, 0, "Backlot");
   }
   function onGorillaSuitClick()
   {
      this._player.moveToPoint(new flash.geom.Point(1400, this._player.__get__clip()._y));
   }
}
