class CityDestroy extends BacklotScene
{
   var _active;
   var _armyGuys;
   var _bloons;
   var _bloonsPopped;
   var _bullets;
   var _cannons;
   var _clapLayer;
   var _clapboard;
   var _damage;
   var _dialog;
   var _dialogContainer;
   var _hud;
   var _hudLayer;
   var _ladyInDress;
   var _normalPlayerOnEnterFrame;
   var _planes;
   var _player;
   var _playerDead;
   var _playerHittable;
   var _playerYHistory;
   var _prevCurrentHit;
   var _scene;
   var _searchLights;
   var _timeToDie;
   var char;
   var _maxDamage = 1.4;
   var DEBUG_INVINCIBLE = false;
   var DEBUG_DIE_EASY = false;
   function CityDestroy(container, base)
   {
      super(container,base);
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
      var _loc18_ = super.sceneContainer.panBoundingBox;
      _loc18_._visible = false;
      super.gravity = 1.5;
      super.leftLimit = _loc18_._x;
      super.rightLimit = Math.round(_loc18_._width) + _loc18_._x;
      super.upLimit = _loc18_._y;
      super.downLimit = Math.round(_loc18_._height) + _loc18_._y;
      super.baseGround = 2413;
      super.roomName = "City Destroy";
      super.roomNo = 794;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.stageVector,super.sceneContainer.stageBitmap,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._ladyInDress = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,13806194,16442803,"casual",9,"mthbonsaiwoman",1,"bl_gracie","bl_wdress","bl_wdress",1,1,1,1),[0,0,0,0]);
      var _loc4_;
      var _loc19_;
      _loc19_ = new entity.character.NpcLook(1,13806194,10066329,"casual",61,1,"bl_army","tourguide","bl_army","bl_army",1,"skullmainguard1",1,1);
      var _loc17_ = [];
      _loc17_[4] = {min:0,max:300};
      _loc17_[8] = {min:-200,max:0};
      _loc17_[9] = {min:0,max:200};
      _loc17_[20] = {min:-100,max:100};
      this._armyGuys = [];
      var _loc8_ = 0;
      var _loc10_;
      var _loc12_;
      var _loc5_;
      while(_loc8_ < 30)
      {
         _loc4_ = super.sceneContainer["charArmy" + _loc8_];
         if(_loc4_ != undefined)
         {
            _loc10_ = super.characterManager.addNpc(_loc4_,_loc19_,[0,0,0,0]);
            _loc12_ = new ArmyGuy(_loc4_,this._player,this);
            _loc5_ = _loc17_[_loc8_];
            if(_loc5_ == undefined)
            {
               _loc5_ = {min:-300,max:0};
            }
            _loc12_.init(_loc10_,_loc10_.x + _loc5_.min,_loc10_.x + _loc5_.max);
            this._armyGuys.push(_loc12_);
         }
         _loc8_ = _loc8_ + 1;
      }
      this._searchLights = [];
      _loc8_ = 0;
      var _loc11_;
      while(_loc8_ < 30)
      {
         _loc4_ = super.sceneContainer["searchLight" + _loc8_];
         if(_loc4_ != undefined)
         {
            _loc11_ = new SearchLight(_loc4_,this._player,this);
            _loc11_.init();
            this._searchLights.push(_loc11_);
         }
         _loc8_ = _loc8_ + 1;
      }
      this._cannons = [];
      _loc8_ = 0;
      var _loc6_;
      while(_loc8_ < 30)
      {
         _loc4_ = super.sceneContainer["cannon" + _loc8_];
         if(_loc4_ != undefined)
         {
            _loc6_ = new Cannon(_loc4_,this._player,this);
            _loc6_.init();
            _loc6_.addEventListener("Fire",Delegate.create(this,this.onFire));
            this._cannons.push(_loc6_);
         }
         _loc8_ = _loc8_ + 1;
      }
      this._bloons = [];
      _loc8_ = 0;
      var _loc9_;
      while(_loc8_ < 30)
      {
         _loc4_ = super.sceneContainer["bloon" + _loc8_];
         if(_loc4_ != undefined)
         {
            _loc9_ = new Bloon(_loc4_,this._player,this);
            _loc9_.init();
            _loc9_.indexNum = this._bloons.length;
            this._bloons.push(_loc9_);
         }
         _loc8_ = _loc8_ + 1;
      }
      trace("------- bloons:" + this._bloons.length);
      _loc8_ = 0;
      this._planes = [];
      _loc8_ = 0;
      var _loc7_;
      while(_loc8_ < 30)
      {
         _loc4_ = super.sceneContainer["plane" + _loc8_];
         if(_loc4_ != undefined)
         {
            _loc7_ = new Plane(_loc4_,this._player,this);
            _loc7_.init({dx:-10,dy:0});
            _loc7_.addEventListener("Fire",Delegate.create(this,this.onFire));
            this._planes.push(_loc7_);
         }
         _loc8_ = _loc8_ + 1;
      }
      this._bullets = [];
      this._damage = 0;
      this._bloonsPopped = 0;
      this._timeToDie = false;
      this._playerDead = false;
      this._clapLayer = _root.createEmptyMovieClip("cityDestroyclapBoardLayer",_root.getNextHighestDepth());
      var _loc23_ = new MovieClipLoader();
      var _loc22_ = {};
      _loc23_.addListener(_loc22_);
      _loc22_.onLoadInit = Delegate.create(this,this.onClapBoardLoaded);
      _loc23_.loadClip("scenes/islandBacklot/assets/clapboard.swf",this._clapLayer);
      this._hudLayer = _root.createEmptyMovieClip("cityDestroyHudLayer",_root.getNextHighestDepth());
      var _loc20_ = new MovieClipLoader();
      var _loc21_ = {};
      _loc20_.addListener(_loc21_);
      _loc21_.onLoadInit = Delegate.create(this,this.onHudLayerLoaded);
      _loc20_.loadClip("scenes/islandBacklot/assets/CityDestroyHudAndDialogs.swf",this._hudLayer);
      super.characterManager.load();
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
      this._clapboard.init(4,Delegate.create(this,this.startGame));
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
      this._dialogContainer = this._hudLayer.createEmptyMovieClip("backLotCityDestroyDialogContainer",this._hudLayer.getNextHighestDepth());
      this.drawLifeMeter();
      var _loc2_ = this.showDialog("gameStartDialog");
      _loc2_.btnOk.onRelease = Delegate.create(this,this.onStartGameRelease);
      if(_loc2_.btnInvincible)
      {
         _loc2_.btnInvincible.onRelease = Delegate.create(this,this.playInvincible);
      }
      if(_loc2_.btnLose)
      {
         _loc2_.btnLose.onRelease = Delegate.create(this,this.debugForceLose);
      }
   }
   function initChars()
   {
      super.initChars();
      this._ladyInDress.clip.interaction = "none";
      delete this._ladyInDress.clip.onRollOver;
      delete this._ladyInDress.clip.onPress;
      var _loc4_;
      var _loc3_ = 0;
      while(_loc3_ < this._armyGuys.length)
      {
         _loc4_ = this._armyGuys[_loc3_];
         delete _loc4_.clip.onRollOver;
         delete _loc4_.clip.onPress;
         _loc3_ = _loc3_ + 1;
      }
      super.base.nextFrame();
   }
   function init()
   {
      super.avatar.loadPart("facial","bl_gorilla");
      super.avatar.loadPart("overshirt","bl_gorilla");
      this._player.x = 350;
      this._player.y = this._player.clip.baseGround;
      this._playerYHistory = [this._player.y,this._player.y];
      this.scaleChar(this._player,200);
      this.scaleChar(this._ladyInDress,50);
      var _loc3_ = 0;
      while(_loc3_ < this._armyGuys.length)
      {
         this._armyGuys[_loc3_].scaleChar(50);
         _loc3_ = _loc3_ + 1;
      }
      this._scene.onEnterFrame = Delegate.create(this,this.update);
      this._playerHittable = true;
   }
   function update()
   {
      var _loc2_ = 0;
      while(_loc2_ < this._searchLights.length)
      {
         this._searchLights[_loc2_].update();
         this.checkCharCollisionWithPlayer(this._searchLights[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      if(this._active)
      {
         if(this._playerDead)
         {
            if(this.char.currentHit != null)
            {
               this.char.currentHit.id = "noHit";
               this.char.currentHit = null;
               this.char._y += 10;
            }
         }
         else
         {
            if(this._prevCurrentHit != this.char.currentHit)
            {
               if(this.char.currentHit != null)
               {
               }
            }
            this._prevCurrentHit = this.char.currentHit;
         }
         _loc2_ = 0;
         while(_loc2_ < this._armyGuys.length)
         {
            this._armyGuys[_loc2_].update();
            if(this.checkCharCollisionWithPlayer(this._armyGuys[_loc2_]))
            {
               this._armyGuys[_loc2_].attack();
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc2_ = 0;
         while(_loc2_ < this._cannons.length)
         {
            this._cannons[_loc2_].update();
            this.checkCharCollisionWithPlayer(this._cannons[_loc2_]);
            _loc2_ = _loc2_ + 1;
         }
         _loc2_ = 0;
         while(_loc2_ < this._bullets.length)
         {
            this._bullets[_loc2_].update();
            this.checkCharCollisionWithPlayer(this._bullets[_loc2_]);
            _loc2_ = _loc2_ + 1;
         }
         _loc2_ = 0;
         while(_loc2_ < this._bloons.length)
         {
            this._bloons[_loc2_].update();
            if(this.checkCharCollisionWithPlayer(this._bloons[_loc2_]))
            {
               this.popBloon(this._bloons[_loc2_]);
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc2_ = 0;
         while(_loc2_ < this._planes.length)
         {
            this._planes[_loc2_].update();
            this.checkCharCollisionWithPlayer(this._planes[_loc2_]);
            _loc2_ = _loc2_ + 1;
         }
         this._playerYHistory.shift();
         this._playerYHistory.push(this._player.y);
      }
   }
   function playerFallStep()
   {
      this._player.clip._y += 30;
      if(this._player.clip._y > super.baseGround - 10)
      {
         this._player.clip.onEnterFrame = this._normalPlayerOnEnterFrame;
      }
   }
   function popBloon(bloon)
   {
      var _loc2_ = bloon.indexNum;
      this._hud.bloons["bloon" + _loc2_].play();
      this._bloonsPopped++;
      if(bloon == this._bloons[this._bloons.length - 1])
      {
         this._player.clip.showCounterBalloon(1);
         bloon.clip._visible = false;
         if(this._bloonsPopped == this._bloons.length)
         {
            this._timeToDie = true;
            this.DEBUG_INVINCIBLE = false;
            com.greensock.TweenMax.delayedCall(0.3,this.showReachedTopDialog,null,this);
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
      _loc2_.btnOk.onRelease = Delegate.create(this,this.onReachTopDialogOk);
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
      if(this._player.clip.hit.hitTest(elem.hitShape))
      {
         _loc3_ = true;
         if(elem.hazardous)
         {
            if(elem.onlyDestroyFromAbove)
            {
               if(this._player.clip._y < elem.clip._y && this.isPlayerFalling)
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
         else if(!elem.requirePlayerMovingVertically || this.isPlayerMovingVertically)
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
   function hitPlayer(elem)
   {
      if(this.DEBUG_INVINCIBLE || !this._playerHittable)
      {
         return undefined;
      }
      var _loc4_ = new flash.geom.Point(elem.clip._x - this._player.clip._x,elem.clip._y - this._player.clip._y);
      _loc4_.normalize(elem.hitForce);
      this._player.knockBack(- _loc4_.x,- _loc4_.y,elem.hitRotations);
      this._damage += elem.damage;
      this._damage = Math.min(this._maxDamage,this._damage);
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
      _loc2_ = Math.min(4,_loc2_);
      if(_loc2_ > 1)
      {
         this._playerHittable = false;
         this._player.clip._alpha = 50;
         com.greensock.TweenMax.to(this._player.clip,0.1,{delay:0.1,_alpha:100,repeat:_loc2_,yoyo:true});
         com.greensock.TweenMax.delayedCall(0.1 * (_loc2_ + 1),this.setPlayerHittable,null,this);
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
      _loc2_.btnOk.onRelease = Delegate.create(this,this.onGameLostOkRelease);
      this._active = false;
   }
   function gameWon()
   {
      com.greensock.TweenMax.delayedCall(1.5,this.showGameWonDialog,null,this);
      this._playerDead = true;
      this._normalPlayerOnEnterFrame = this._player.clip.onEnterFrame;
      this._player.clip.onEnterFrame = Delegate.create(this,this.playerFallStep);
      super.avatar.completeEvent("backlot_completeSoundstage4");
   }
   function showGameWonDialog()
   {
      var _loc2_ = this.showDialog("gameWonDialog");
      _loc2_.btnOk.onRelease = Delegate.create(this,this.onGameWonOkRelease);
   }
   function showDialog(linkage)
   {
      if(this._dialog != undefined)
      {
         this._dialog.removeMovieClip();
      }
      this._dialog = this._dialogContainer.attachMovie(linkage,"dialog",1);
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
      this._player.clip.loadScene("Soundstage4",1493,1228,"Backlot");
   }
   function restartGame()
   {
      this._player.clip.loadScene("CityDestroy",1590,0,"Backlot");
   }
   function scaleChar(char, scale)
   {
      char.clip._yscale = char.clip.charScale = scale;
      char.clip._xscale = char.clip.dir * char.clip.charScale;
   }
   function setBtnInteractions(mc)
   {
      mc.onRollOver = Delegate.create(this,this.onBtnRollOver,mc);
      mc.onRollOut = mc.onReleaseOutside = Delegate.create(this,this.onBtnRollOut,mc);
      mc.onPress = Delegate.create(this,this.onBtnPress,mc);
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
      var _loc6_ = super.sceneContainer.bulletContainer.getNextHighestDepth();
      var _loc5_ = super.sceneContainer.bulletContainer.attachMovie(obj.bulletType,"bullet" + _loc6_,_loc6_);
      var _loc4_;
      switch(obj.bulletType)
      {
         case "cannonShot":
            _loc4_ = new BulletCannonShot(_loc5_,this._player,this);
            _loc4_.init(obj.degrees);
            break;
         case "planeBullet":
            _loc4_ = new BulletPlane(_loc5_,this._player,this);
            _loc4_.init(obj.degrees);
      }
      _loc5_._x = obj.x;
      _loc5_._y = obj.y;
      this._bullets.push(_loc4_);
   }
}
