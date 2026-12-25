class PerfumeMixer
{
   var BALL_RECT;
   var _asset;
   var _ballArr;
   var _customColors;
   var _customStrings;
   var _defaultColors;
   var _effectsManager;
   var _initialMouseAngle;
   var _knobPressed;
   var _knobs;
   var _particleEmitter;
   var _paticleEffect;
   var _presetBtns;
   var _presetColors;
   var _presetStrings;
   var _startKnobRot;
   var NUM_KNOBS = 3;
   var MAX_ANGLE = 200;
   function PerfumeMixer(pTarget)
   {
      super(pTarget);
      mx.events.EventDispatcher.initialize(this._asset);
      this._asset = pTarget;
      this._asset.onEnterFrame = com.poptropica.util.EventDelegate.create(this,this.checkLoaded);
      _root.useArrow();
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
      mc.onRollOut = com.poptropica.util.EventDelegate.create(this,this.onBtnRollOut,mc);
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
      this._knobs = [];
      var _loc4_ = 0;
      var _loc5_;
      while(_loc4_ < this.NUM_KNOBS)
      {
         _loc5_ = this._asset["knob" + _loc4_];
         _loc5_.onPress = com.poptropica.util.EventDelegate.create(this,this.onKnobPress,_loc4_);
         _loc5_.onRelease = _loc5_.onReleaseOutside = com.poptropica.util.EventDelegate.create(this,this.onKnobRelease);
         _loc5_.swoosh.elem.gotoAndStop(_loc4_ + 1);
         this._knobs.push(_loc5_);
         _loc4_ = _loc4_ + 1;
      }
      this._presetBtns = [];
      _loc4_ = 0;
      var _loc6_;
      while(_loc4_ < 3)
      {
         _loc6_ = this._asset["btnPreset" + _loc4_];
         _loc6_.onRelease = com.poptropica.util.EventDelegate.create(this,this.onPresetBtnPress,_loc4_);
         this.setBtnInteractions(_loc6_);
         this._presetBtns.push(_loc6_);
         _loc4_ = _loc4_ + 1;
      }
      this.BALL_RECT = new flash.geom.Rectangle(40,20,180,50);
      this._ballArr = [];
      _loc4_ = 0;
      var _loc3_;
      while(_loc4_ < 3)
      {
         _loc3_ = this._asset.molecule["ball" + _loc4_];
         _loc3_.dx = 0.5 + Math.random() * 0.5;
         if(Math.random() < 0.5)
         {
            _loc3_.dx = - _loc3_.dx;
         }
         _loc3_.dy = 0.5 + Math.random() * 0.5;
         if(Math.random() < 0.5)
         {
            _loc3_.dy = - _loc3_.dy;
         }
         _loc3_._xscale = _loc3_._yscale = 115 - Math.random() * 30;
         _loc3_.dScale = 0.3 + Math.random(0.3);
         this._ballArr.push(_loc3_);
         _loc4_ = _loc4_ + 1;
      }
      this._presetStrings = [];
      this._presetStrings.push(["SOUR ROSE","SURPRISING CITRUS MAKE THIS SCENT BRIGHT AND FRESH"]);
      this._presetStrings.push(["RIPE ETERNITY","A MATURE SCENT WITH A COMPLEX DANCE OF EARTHY BASE NOTES"]);
      this._presetStrings.push(["SEA SPRINKLE","PLAYFUL AND LIGHT MIX OF BREEZY TOPNOTES TO BOLDLY TINGLE YOUR NOSE"]);
      var _loc7_ = _root.camera.scene.char.avatar.loadName();
      this._customStrings = ["CUSTOM","SCENT","AN EXCITING NEW SCENT BY " + _loc7_];
      this._customColors = [];
      this._defaultColors = [81,39,202];
      this._presetColors = [[217,54,135],[217,171,54],[54,217,198]];
      this._asset.btnCustom.onRelease = com.poptropica.util.EventDelegate.create(this,this.onCustomBtnPress);
      this._asset.btnReset.onRelease = com.poptropica.util.EventDelegate.create(this,this.onResetPress);
      this._asset.btnMix.onRelease = com.poptropica.util.EventDelegate.create(this,this.onMixPress);
      this.setBtnInteractions(this._asset.btnMix);
      this.setBtnInteractions(this._asset.btnCustom);
      this.setBtnInteractions(this._asset.btnReset);
      this.stopMixAnim();
      this.setInitialColors();
      this.setCustomMode();
      this._effectsManager = new effects.EffectsManager();
      _root.camera.scene._red = null;
      _root.camera.scene._blue = null;
      _root.camera.scene._green = null;
      _root.closePopupFunction = function()
      {
         _root.camera.scene.txt.text = _root.camera.scene._red;
         _root.camera.scene.emitPerfume();
      };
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
   function update()
   {
      var _loc12_;
      var _loc10_;
      var _loc4_;
      var _loc11_;
      if(this._knobPressed)
      {
         _loc12_ = this.getMouseAngleFromTarget(this._knobPressed);
         _loc10_ = _loc12_ - this._initialMouseAngle;
         _loc4_ = this._startKnobRot + _loc10_;
         while(_loc4_ >= 360)
         {
            _loc4_ -= 360;
         }
         while(_loc4_ < 0)
         {
            _loc4_ += 360;
         }
         if(_loc4_ < this.MAX_ANGLE + 50)
         {
            _loc4_ = Math.min(Math.max(_loc4_,0),this.MAX_ANGLE);
            _loc11_ = Math.abs(_loc4_ - this._knobPressed.valve._rotation);
            if(_loc11_ > 1)
            {
               this._knobPressed.valve._rotation = _loc4_;
               this._knobPressed.shadow._rotation = _loc4_;
               this._knobPressed.val = _loc4_ / this.MAX_ANGLE * 255;
               this.updateSwoosh(this._knobPressed);
               this.updateMoleculeColor();
               this.setCustomMode();
            }
         }
      }
      var _loc3_ = 0;
      var _loc2_;
      var _loc7_;
      var _loc6_;
      var _loc5_;
      var _loc8_;
      while(_loc3_ < 3)
      {
         _loc2_ = this._ballArr[_loc3_];
         _loc7_ = _loc2_._x + _loc2_.dx;
         _loc6_ = _loc2_._y + _loc2_.dy;
         _loc5_ = _loc2_._xscale + _loc2_.dScale;
         if(_loc5_ > 140 || _loc5_ < 85)
         {
            _loc2_.dScale = - _loc2_.dScale;
         }
         else
         {
            _loc2_._xscale = _loc2_._yscale = _loc5_;
         }
         _loc8_ = true;
         if(_loc7_ < this.BALL_RECT.left && _loc2_.dx < 0)
         {
            _loc8_ = false;
         }
         if(_loc7_ > this.BALL_RECT.right && _loc2_.dx > 0)
         {
            _loc8_ = false;
         }
         if(_loc8_)
         {
            _loc2_._x = _loc7_;
         }
         else
         {
            _loc2_.dx = - _loc2_.dx;
         }
         if(_loc6_ < this.BALL_RECT.top || _loc6_ > this.BALL_RECT.bottom)
         {
            _loc2_.dy = - _loc2_.dy;
         }
         else
         {
            _loc2_._y = _loc6_;
         }
         _loc3_ = _loc3_ + 1;
      }
      var _loc9_ = this._asset.molecule.connectors;
      _loc9_.clear();
      _loc3_ = 0;
      while(_loc3_ < 2)
      {
         _loc9_.lineStyle(12,0,30);
         _loc9_.moveTo(this._ballArr[_loc3_]._x,this._ballArr[_loc3_]._y);
         _loc9_.lineTo(this._ballArr[_loc3_ + 1]._x,this._ballArr[_loc3_ + 1]._y);
         _loc3_ = _loc3_ + 1;
      }
      this._effectsManager.update();
   }
   function stopMixAnim()
   {
      this._asset.mixAnim.liquid._visible = false;
      this._asset.mixAnim.liquid.stop();
      this._paticleEffect.destroy();
   }
   function startMixAnim()
   {
      this._asset.mixAnim.liquid._visible = true;
      this._asset.mixAnim.liquid.gotoAndPlay(1);
      if(this._asset.mixAnim.liquid.particle != undefined)
      {
         this._asset.mixAnim.liquid.removeChild(this._asset.mixAnim.liquid.particle);
      }
      this._asset.mixAnim.liquid.createEmptyMovieClip("particle",this._asset.mixAnim.liquid.getNextHighestDepth());
      var _loc3_ = new Color(this._asset.mixAnim.liquid);
      _loc3_.setTransform({rb:this._knobs[0].val,gb:this._knobs[1].val,bb:this._knobs[2].val,aa:100});
      _root.camera.scene._red = this._knobs[0].val;
      _root.camera.scene._green = this._knobs[1].val;
      _root.camera.scene._blue = this._knobs[2].val;
      com.greensock.TweenMax.delayedCall(0.75,this.startParticles,null,this);
   }
   function startParticles()
   {
      this._particleEmitter = new effects.emitters.ParticleEmitter(100,effects.emitters.ParticleEmitter.START_RANDOM_TIME_DELAY,false,true,1);
      this._particleEmitter.delayRange(200,400);
      this._paticleEffect = new effects.ParticleEffect(this._particleEmitter,new effects.particles.GasParticle(),this._asset.mixAnim.liquid);
      this._effectsManager.addEffect(this._paticleEffect);
      this._effectsManager.start();
   }
   function setInitialColors()
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.NUM_KNOBS)
      {
         _loc3_ = this._knobs[_loc2_];
         _loc3_.val = this._defaultColors[_loc2_];
         this.updateSwoosh(_loc3_);
         this.updateValveFromValue(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      this.updateMoleculeColor();
   }
   function updateValveFromValue(mc)
   {
      mc.valve._rotation = mc.val / 255 * this.MAX_ANGLE;
      mc.shadow._rotation = mc.valve._rotation;
   }
   function onKnobPress(i)
   {
      this._knobPressed = this._knobs[i];
      this._startKnobRot = this._knobPressed.valve._rotation;
      this._initialMouseAngle = this.getMouseAngleFromTarget(this._knobPressed);
   }
   function onKnobRelease()
   {
      delete this._knobPressed;
   }
   function onPresetBtnPress(num)
   {
      var _loc4_ = this._presetBtns[num];
      this._asset.btnOn._x = _loc4_._x;
      this._asset.btnOn._y = _loc4_._y;
      var _loc2_ = 0;
      while(_loc2_ < 3)
      {
         this._customColors[_loc2_] = this._knobs[_loc2_].val;
         this._knobs[_loc2_].val = this._presetColors[num][_loc2_];
         this.updateSwoosh(this._knobs[_loc2_]);
         this.updateValveFromValue(this._knobs[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      this._asset.btnCustom.gotoAndStop(1);
      this.setBtnInteractions(this._asset.btnCustom);
      this.updateMoleculeColor();
      this._asset.tfTitle.text = "PRESET " + (num + 1);
      this._asset.tfSubtitle.text = this._presetStrings[num][0];
      this._asset.tfBody.text = this._presetStrings[num][1];
      this.stopMixAnim();
   }
   function onResetPress()
   {
      this.setCustomMode();
      this.setInitialColors();
   }
   function onMixPress()
   {
      this.startMixAnim();
   }
   function onCustomBtnPress()
   {
      this.setCustomMode();
      var _loc2_;
      if(this._customColors.length > 0)
      {
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            this._knobs[_loc2_].val = this._customColors[_loc2_];
            this.updateSwoosh(this._knobs[_loc2_]);
            this.updateValveFromValue(this._knobs[_loc2_]);
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function setCustomMode()
   {
      this._asset.btnOn._x = -1000;
      this._asset.btnCustom.gotoAndStop(4);
      this.clearBtnInteractions(this._asset.btnCustom);
      this._asset.tfTitle.text = this._customStrings[0];
      this._asset.tfSubtitle.text = this._customStrings[1];
      this._asset.tfBody.text = this._customStrings[2];
      this.stopMixAnim();
   }
   function updateSwoosh(k)
   {
      var _loc1_ = k.val / 2.55;
      k.swoosh.gotoAndStop(Math.floor(_loc1_));
   }
   function updateMoleculeColor()
   {
      var _loc2_ = new Color(this._asset.molecule);
      _loc2_.setTransform({rb:this._knobs[0].val,gb:this._knobs[1].val,bb:this._knobs[2].val,aa:100});
   }
   function getMouseAngleFromTarget(mc)
   {
      var _loc2_ = Math.atan2(this._asset._ymouse - mc._y,this._asset._xmouse - mc._x);
      var _loc3_ = Math.round(_loc2_ * 180 / 3.141592653589793);
      return _loc3_;
   }
}
