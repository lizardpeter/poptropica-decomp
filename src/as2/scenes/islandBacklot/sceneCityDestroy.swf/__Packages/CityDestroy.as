class CityDestroy extends BacklotScene
{
   var _maxDamage = 1.4;
   var DEBUG_INVINCIBLE = false;
   var DEBUG_DIE_EASY = false;
   function CityDestroy(container, base)
   {
      super(container, base);
      this._scene = container.scene;
      this._active = false;
   }
   function destroy()
   {
      super.destroy();
      this._hud.removeMovieClip();
      this._dialog.removeMovieClip();
   }
   function create()
   {
      super.create();
      var _loc18_ = super.__get__sceneContainer().panBoundingBox;
      _loc18_._visible = false;
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc18_._x);
      super.__set__rightLimit(Math.round(_loc18_._width) + _loc18_._x);
      super.__set__upLimit(_loc18_._y);
      super.__set__downLimit(Math.round(_loc18_._height) + _loc18_._y);
      super.__set__baseGround(2413);
      super.__set__roomName("City Destroy");
      super.__set__roomNo(794);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().stageVector, super.__get__sceneContainer().stageBitmap, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._ladyInDress = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 13806194, 16442803, "casual", 9, "mthbonsaiwoman", 1, "bl_gracie", "bl_wdress", "bl_wdress", 1, 1, 1, 1), [0, 0, 0, 0]);
      var _loc4_ = undefined;
      var _loc19_ = undefined;
      _loc19_ = new entity.character.NpcLook(1, 13806194, 10066329, "casual", 61, 1, "bl_army", "tourguide", "bl_army", "bl_army", 1, "skullmainguard1", 1, 1);
      var _loc17_ = [];
      _loc17_[4] = {min: 0, max: 300};
      _loc17_[8] = {min: -200, max: 0};
      _loc17_[9] = {min: 0, max: 200};
      _loc17_[20] = {min: -100, max: 100};
      this._armyGuys = [];
      for(var _loc8_ = 0; _loc8_ < 30; _loc8_++)
      {
         _loc4_ = super.__get__sceneContainer()["charArmy" + _loc8_];
         if(_loc4_ != undefined)
         {
            _loc10_ = super.__get__characterManager().addNpc(_loc4_, _loc19_, [0, 0, 0, 0]);
            _loc12_ = new ArmyGuy(_loc4_, this._player, this);
            _loc5_ = _loc17_[_loc8_];
            if(_loc5_ == undefined)
            {
               _loc5_ = {min: -300, max: 0};
            }
            _loc12_.init(_loc10_, _loc10_.__get__x() + _loc5_.min, _loc10_.__get__x() + _loc5_.max);
            this._armyGuys.push(_loc12_);
         }
      }
      this._searchLights = [];
      for(_loc8_ = 0; _loc8_ < 30; _loc8_++)
      {
         _loc4_ = super.__get__sceneContainer()["searchLight" + _loc8_];
         if(_loc4_ != undefined)
         {
            _loc11_ = new SearchLight(_loc4_, this._player, this);
            _loc11_.init();
            this._searchLights.push(_loc11_);
         }
      }
      this._cannons = [];
      for(_loc8_ = 0; _loc8_ < 30; _loc8_++)
      {
         _loc4_ = super.__get__sceneContainer()["cannon" + _loc8_];
         if(_loc4_ != undefined)
         {
            _loc6_ = new Cannon(_loc4_, this._player, this);
            _loc6_.init();
            _loc6_.addEventListener("Fire", Delegate.create(this, this.onFire));
            this._cannons.push(_loc6_);
         }
      }
      this._bloons = [];
      for(_loc8_ = 0; _loc8_ < 30; _loc8_++)
      {
         _loc4_ = super.__get__sceneContainer()["bloon" + _loc8_];
         if(_loc4_ != undefined)
         {
            _loc9_ = new Bloon(_loc4_, this._player, this);
            _loc9_.init();
            _loc9_.indexNum = this._bloons.length;
            this._bloons.push(_loc9_);
         }
      }
      trace("------- bloons:" + this._bloons.length);
      _loc8_ = 0;
      this._planes = [];
      for(_loc8_ = 0; _loc8_ < 30; _loc8_++)
      {
         _loc4_ = super.__get__sceneContainer()["plane" + _loc8_];
         if(_loc4_ != undefined)
         {
            _loc7_ = new Plane(_loc4_, this._player, this);
            _loc7_.init({dx: -10, dy: 0});
            _loc7_.addEventListener("Fire", Delegate.create(this, this.onFire));
            this._planes.push(_loc7_);
         }
      }
      this._bullets = [];
      this._damage = 0;
      this._bloonsPopped = 0;
      this._timeToDie = false;
      this._playerDead = false;
      this._clapLayer = _root.createEmptyMovieClip("cityDestroyclapBoardLayer", _root.getNextHighestDepth());
      var _loc23_ = new MovieClipLoader();
      var _loc22_ = {};
      _loc23_.addListener(_loc22_);
      _loc22_.onLoadInit = Delegate.create(this, this.onClapBoardLoaded);
      _loc23_.loadClip("scenes/islandBacklot/assets/clapboard.swf", this._clapLayer);
      this._hudLayer = _root.createEmptyMovieClip("cityDestroyHudLayer", _root.getNextHighestDepth());
      var _loc20_ = new MovieClipLoader();
      var _loc21_ = {};
      _loc20_.addListener(_loc21_);
      _loc21_.onLoadInit = Delegate.create(this, this.onHudLayerLoaded);
      _loc20_.loadClip("scenes/islandBacklot/assets/CityDestroyHudAndDialogs.swf", this._hudLayer);
      super.__get__characterManager().load();
   }
   function onClapBoardLoaded()
   {
      this._clapboard = this._clapLayer.clapboard;
      this._clapboard._visible = false;
   }
   function onStartGameRelease()
   {
      this.clearDialog();
      this._clapboard._visible = true;
      this._clapboard.init(4, Delegate.create(this, this.startGame));
      this._clapboard.animateIn();
   }
   function startGame()
   {
      this._active = true;
      this._clapboard._visible = false;
   }
   function playInvincible()
   {
      this.DEBUG_INVINCIBLE = true;
      this.onStartGameRelease();
   }
   function debugForceLose()
   {
      this.gameLost("MissedGreenBloons");
   }
   function onHudLayerLoaded()
   {
      this._hud = this._hudLayer.hud;
      this._dialogContainer = this._hudLayer.createEmptyMovieClip("backLotCityDestroyDialogContainer", this._hudLayer.getNextHighestDepth());
      this.drawLifeMeter();
      var _loc2_ = this.showDialog("gameStartDialog");
      _loc2_.btnOk.onRelease = Delegate.create(this, this.onStartGameRelease);
      if(_loc2_.btnInvincible)
      {
         _loc2_.btnInvincible.onRelease = Delegate.create(this, this.playInvincible);
      }
      if(_loc2_.btnLose)
      {
         _loc2_.btnLose.onRelease = Delegate.create(this, this.debugForceLose);
      }
   }
   function initChars()
   {
      super.initChars();
      this._ladyInDress.__get__clip().interaction = "none";
      delete this._ladyInDress.__get__clip().onRollOver;
      delete this._ladyInDress.__get__clip().onPress;
      var _loc4_ = undefined;
      for(var _loc3_ = 0; _loc3_ < this._armyGuys.length; _loc3_++)
      {
         _loc4_ = this._armyGuys[_loc3_];
         delete _loc4_.__get__clip().onRollOver;
         delete _loc4_.__get__clip().onPress;
      }
      super.__get__base().nextFrame();
   }
   function init()
   {
      super.__get__avatar().loadPart("facial", "bl_gorilla");
      super.__get__avatar().loadPart("overshirt", "bl_gorilla");
      this._player.__set__x(350);
      this._player.__set__y(this._player.__get__clip().baseGround);
      this._playerYHistory = [this._player.__get__y(), this._player.__get__y()];
      this.scaleChar(this._player, 200);
      this.scaleChar(this._ladyInDress, 50);
      for(var _loc3_ = 0; _loc3_ < this._armyGuys.length; _loc3_++)
      {
         this._armyGuys[_loc3_].scaleChar(50);
      }
      this._scene.onEnterFrame = Delegate.create(this, this.update);
      this._playerHittable = true;
   }
   function update()
   {
      for(var _loc2_ = 0; _loc2_ < this._searchLights.length; _loc2_++)
      {
         this._searchLights[_loc2_].update();
         this.checkCharCollisionWithPlayer(this._searchLights[_loc2_]);
      }
      if(this._active)
      {
         if(this._playerDead)
         {
            if(this.__get__char().currentHit != null)
            {
               this.__get__char().currentHit.id = "noHit";
               this.__get__char().currentHit = null;
               this.__get__char()._y += 10;
            }
         }
         else
         {
            if(this._prevCurrentHit != this.__get__char().currentHit)
            {
               if(this.__get__char().currentHit != null)
               {
               }
            }
            this._prevCurrentHit = this.__get__char().currentHit;
         }
         for(_loc2_ = 0; _loc2_ < this._armyGuys.length; _loc2_++)
         {
            this._armyGuys[_loc2_].update();
            if(this.checkCharCollisionWithPlayer(this._armyGuys[_loc2_]))
            {
               this._armyGuys[_loc2_].attack();
            }
         }
         for(_loc2_ = 0; _loc2_ < this._cannons.length; _loc2_++)
         {
            this._cannons[_loc2_].update();
            this.checkCharCollisionWithPlayer(this._cannons[_loc2_]);
         }
         for(_loc2_ = 0; _loc2_ < this._bullets.length; _loc2_++)
         {
            this._bullets[_loc2_].update();
            this.checkCharCollisionWithPlayer(this._bullets[_loc2_]);
         }
         for(_loc2_ = 0; _loc2_ < this._bloons.length; _loc2_++)
         {
            this._bloons[_loc2_].update();
            if(this.checkCharCollisionWithPlayer(this._bloons[_loc2_]))
            {
               this.popBloon(this._bloons[_loc2_]);
            }
         }
         for(_loc2_ = 0; _loc2_ < this._planes.length; _loc2_++)
         {
            this._planes[_loc2_].update();
            this.checkCharCollisionWithPlayer(this._planes[_loc2_]);
         }
         this._playerYHistory.shift();
         this._playerYHistory.push(this._player.__get__y());
      }
   }
   function playerFallStep()
   {
      this._player.__get__clip()._y += 30;
      if(this._player.__get__clip()._y > super.__get__baseGround() - 10)
      {
         this._player.__get__clip().onEnterFrame = this._normalPlayerOnEnterFrame;
      }
   }
   function popBloon(bloon)
   {
      var _loc2_ = bloon.indexNum;
      this._hud.bloons["bloon" + _loc2_].play();
      this._bloonsPopped++;
      if(bloon == this._bloons[this._bloons.length - 1])
      {
         this._player.__get__clip().showCounterBalloon(1);
         bloon.__get__clip()._visible = false;
         if(this._bloonsPopped == this._bloons.length)
         {
            this._timeToDie = true;
            this.DEBUG_INVINCIBLE = false;
            com.greensock.TweenMax.delayedCall(0.3, this.showReachedTopDialog, null, this);
            this._active = false;
         }
         else
         {
            this.gameLost("MissedGreenBloons");
         }
      }
   }
   function showReachedTopDialog()
   {
      var _loc2_ = this.showDialog("reachTopDialog");
      _loc2_.btnOk.onRelease = Delegate.create(this, this.onReachTopDialogOk);
   }
   function get isPlayerFalling()
   {
      return this._playerYHistory[0] < this._playerYHistory[1];
   }
   function get isPlayerMovingVertically()
   {
      return this._playerYHistory[0] != this._playerYHistory[1];
   }
   function checkCharCollisionWithPlayer(elem)
   {
      if(!elem.active || this._playerDead)
      {
         return false;
      }
      var _loc3_ = false;
      if(this._player.__get__clip().hit.hitTest(elem.hitShape))
      {
         _loc3_ = true;
         if(elem.hazardous)
         {
            if(elem.onlyDestroyFromAbove)
            {
               if(this._player.__get__clip()._y < elem.clip._y && this.__get__isPlayerFalling())
               {
                  elem.hit();
               }
               else
               {
                  this.hitPlayer(elem);
               }
            }
            else
            {
               elem.hit();
               this.hitPlayer(elem);
            }
         }
         else if(!elem.requirePlayerMovingVertically || this.__get__isPlayerMovingVertically())
         {
            elem.hit();
         }
         else
         {
            this.hitPlayer(elem);
         }
      }
      return _loc3_;
   }
   function hitPlayer(elem) /*: 9 3 */
   {
      if(this.DEBUG_INVINCIBLE || !this._playerHittable)
      {
         return;
      }
      var _loc4_ = new flash.geom.Point(elem.__get__clip()._x - this._player.__get__clip()._x, elem.__get__clip()._y - this._player.__get__clip()._y);
      _loc4_.normalize(elem.hitForce);
      this._player.knockBack(-_loc4_.x, -_loc4_.y, elem.hitRotations);
      this._damage += elem.damage;
      this._damage = Math.min(this._maxDamage, this._damage);
      if(this.DEBUG_DIE_EASY)
      {
         this._damage = this._maxDamage;
      }
      this.drawLifeMeter();
      if(this._damage >= this._maxDamage)
      {
         this._playerDead = true;
         if(!this._timeToDie)
         {
            this.gameLost("Died");
         }
         else
         {
            this.gameWon();
         }
      }
      var _loc2_ = Math.floor(elem.hitForce);
      _loc2_ = Math.min(4, _loc2_);
      if(_loc2_ > 1)
      {
         this._playerHittable = false;
         this._player.__get__clip()._alpha = 50;
         com.greensock.TweenMax.to(this._player.__get__clip(), 0.1, {delay: 0.1, _alpha: 100, repeat: _loc2_, yoyo: true});
         com.greensock.TweenMax.delayedCall(0.1 * (_loc2_ + 1), this.setPlayerHittable, null, this);
      }
   }
   function setPlayerHittable()
   {
      this._playerHittable = true;
   }
   function gameLost(how)
   {
      trace("[CityDestroy] gameLost." + how + "  _damage:" + this._damage);
      var _loc2_ = this.showDialog("gameLostDialog" + how);
      _loc2_.btnOk.onRelease = Delegate.create(this, this.onGameLostOkRelease);
      this._active = false;
   }
   function gameWon()
   {
      com.greensock.TweenMax.delayedCall(1.5, this.showGameWonDialog, null, this);
      this._playerDead = true;
      this._normalPlayerOnEnterFrame = this._player.__get__clip().onEnterFrame;
      this._player.__get__clip().onEnterFrame = Delegate.create(this, this.playerFallStep);
      super.__get__avatar().completeEvent("backlot_completeSoundstage4");
   }
   function showGameWonDialog()
   {
      var _loc2_ = this.showDialog("gameWonDialog");
      _loc2_.btnOk.onRelease = Delegate.create(this, this.onGameWonOkRelease);
   }
   function showDialog(linkage)
   {
      if(this._dialog != undefined)
      {
         this._dialog.removeMovieClip();
      }
      this._dialog = this._dialogContainer.attachMovie(linkage, "dialog", 1);
      this.setBtnInteractions(this._dialog.btnOk);
      this._dialog.bg.onRollOver = _root.useArrow();
      return this._dialog;
   }
   function clearDialog()
   {
      if(this._dialog != undefined)
      {
         this._dialog.removeMovieClip();
      }
   }
   function onGameLostOkRelease()
   {
      this.clearDialog();
      this.restartGame();
   }
   function onReachTopDialogOk()
   {
      this.clearDialog();
      this._active = true;
   }
   function onGameWonOkRelease()
   {
      trace("[CityDestroy.as] onGameWonOkRelease. this.create:" + this.create);
      this._player.__get__clip().loadScene("Soundstage4", 1493, 1228, "Backlot");
   }
   function restartGame()
   {
      this._player.__get__clip().loadScene("CityDestroy", 1590, 0, "Backlot");
   }
   function scaleChar(char, scale)
   {
      char.__get__clip()._yscale = char.__get__clip().charScale = scale;
      char.__get__clip()._xscale = char.__get__clip().dir * char.__get__clip().charScale;
   }
   function setBtnInteractions(mc)
   {
      mc.onRollOver = Delegate.create(this, this.onBtnRollOver, mc);
      mc.onRollOut = mc.onReleaseOutside = Delegate.create(this, this.onBtnRollOut, mc);
      mc.onPress = Delegate.create(this, this.onBtnPress, mc);
   }
   function onBtnRollOver(mc)
   {
      mc.gotoAndStop(2);
   }
   function onBtnRollOut(mc)
   {
      _root.useArrow();
      mc.gotoAndStop(1);
   }
   function onBtnPress(mc)
   {
      mc.gotoAndStop(3);
   }
   function drawLifeMeter()
   {
      var _loc2_ = Math.floor(this._damage / this._maxDamage * this._hud.life._totalframes);
      this._hud.life.gotoAndStop(_loc2_);
   }
   function onFire(obj)
   {
      var _loc6_ = super.__get__sceneContainer().bulletContainer.getNextHighestDepth();
      var _loc5_ = super.__get__sceneContainer().bulletContainer.attachMovie(obj.bulletType, "bullet" + _loc6_, _loc6_);
      var _loc4_ = undefined;
      switch(obj.bulletType)
      {
         case "cannonShot":
            _loc4_ = new BulletCannonShot(_loc5_, this._player, this);
            _loc4_.init(obj.degrees);
            break;
         case "planeBullet":
            _loc4_ = new BulletPlane(_loc5_, this._player, this);
            _loc4_.init(obj.degrees);
            break;
      }
      _loc5_._x = obj.x;
      _loc5_._y = obj.y;
      this._bullets.push(_loc4_);
   }
}
