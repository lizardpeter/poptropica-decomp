class MallLeft extends NightWatchScene
{
   var _player;
   var _x;
   var _xscale;
   var _y;
   var _yscale;
   var attachMovie;
   var clothingExit;
   var getNextHighestDepth;
   var onEnterFrame;
   var perfumeBooth;
   var printExit;
   var sharedContent;
   var snakeLead;
   var speedX;
   var speedY;
   var sportsExit;
   function MallLeft(container, base)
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
      var _loc3_ = super.sceneContainer.sizeGuide;
      super.baseGround = 1950;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      _loc3_._visible = false;
      super.roomName = "Mall Left";
      super.roomNo = 768;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.midVector,super.sceneContainer.mid,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit,false);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      super.characterManager.load();
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.update);
      super.sceneContainer.emitPerfume = Delegate.create(this,this.emitPerfume);
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
      this.perfumeBooth = super.sceneContainer.perfumeBooth;
      this.snakeLead = super.sceneContainer.snakeLead;
      this.snakeLead._visible = false;
      this.clothingExit = super.sceneContainer.clothingExit;
      this.sportsExit = super.sceneContainer.sportsExit;
      this.printExit = super.sceneContainer.printExit;
      super.sceneContainer.securityCartContainer._visible = false;
      if(!super.avatar.checkEvent("nightwatch_receivedPasswordList"))
      {
         if(super.avatar.checkEvent("nightwatch_sawBackRoom") && super.avatar.checkEvent("nightwatch_sawApplication"))
         {
            this.setGetRunOver();
         }
      }
      this.setPerfumeBooth();
   }
   function init2()
   {
      if(super.avatar.checkEvent("nightwatch_snakeIsMissing") && !super.avatar.checkEvent("nightwatch_sawSnakeInGadget"))
      {
         this.startSnake();
      }
   }
   function startSnake()
   {
      this.snakeLead._visible = true;
      this.snakeLead.vx = 4;
      this.snakeLead._x = this._player.clip._x + 150;
      this.snakeLead._y = this._player.clip._y;
      this.snakeLead._xscale *= -1;
      this.snakeLead.play();
      this.snakeLead.startMoving = Delegate.create(this,this.startMovingSnake);
   }
   function startMovingSnake()
   {
      this.snakeLead.onEnterFrame = Delegate.create(this,this.moveSnake);
   }
   function moveSnake()
   {
      if(this.snakeLead.vx < 15)
      {
         this.snakeLead.vx += 0.5;
      }
      else
      {
         this.snakeLead.vx += 0.1;
      }
      this.snakeLead._x += this.snakeLead.vx;
   }
   function setGetRunOver()
   {
      this.printExit.onEnterFrame = Delegate.create(this,this.checkForRunOver);
   }
   function checkForRunOver()
   {
      if(this._player.clip._x < 950 && this._player.clip._y < 800)
      {
         delete this.printExit.onEnterFrame;
         this._player.clip.mouseFollow = false;
         this.startSecurityCart();
      }
   }
   function startSecurityCart()
   {
      _root.takeClick._visible = true;
      this.sharedContent.loadSecurityCart();
      super.sceneContainer.securityCartLoaded = Delegate.create(this,this.securityCartLoaded);
   }
   function securityCartLoaded()
   {
      this._player.clip._xscale = this._player.clip.charScale;
      super.sceneContainer.panChar = super.sceneContainer.securityCartContainer.securityCart;
      super.sceneContainer.securityCartContainer.pt9.targetFunction = Delegate.create(this,this.stopSecurityCart);
   }
   function stopSecurityCart()
   {
      delete super.sceneContainer.securityCartContainer.securityCart.onEnterFrame;
      super.sceneContainer.securityCartContainer._visible = false;
      super.timer.setTimer(1.2,Delegate.create(this,this.completeGetRunOver));
      super.sceneContainer.panChar = this._player.clip;
   }
   function completeGetRunOver()
   {
      _root.takeClick._visible = false;
      this.sharedContent.incomingCallEvent("securityGuard","password");
      super.avatar.completeEvent("nightwatch_receivedPasswordList");
   }
   function exitRoom(clip)
   {
      this._player.clip.exitRoom(clip);
   }
   function setPerfumeBooth()
   {
      this.perfumeBooth.onRollOver = _root.useArrow;
      this.perfumeBooth.onRelease = Delegate.create(this,this.clickPerfumeBooth);
      this.perfumeBooth.targetFunction = Delegate.create(this,this.reachPerfumeBooth);
      super.sceneContainer.txt.text = this.perfumeBooth;
   }
   function clickPerfumeBooth()
   {
      this._player.clip.clickClipTarget(this.perfumeBooth);
   }
   function reachPerfumeBooth()
   {
      delete super.sceneContainer.perfumeEmitter_mc.onEnterFrame;
      super.popup("NightWatch/PerfumeMixer.swf",true,true);
   }
   function update()
   {
      super.sceneContainer.perfumeEmitter_mc._x = this._player.clip._x;
      super.sceneContainer.perfumeEmitter_mc._y = this._player.clip._y - this._player.clip._height / 2 + 10;
   }
   function emitPerfume()
   {
      var _loc8_ = _root.camera.scene._red;
      var _loc6_ = _root.camera.scene._blue;
      var _loc7_ = _root.camera.scene._green;
      var _loc9_;
      if(_loc8_ != null && _loc6_ != null && _loc7_ != null)
      {
         var cnt = 0;
         var blurfilter = new flash.filters.BlurFilter(9,9,1);
         _loc9_ = new Color(super.sceneContainer.perfumeEmitter_mc);
         _loc9_.setTransform({rb:_loc8_,gb:_loc7_,bb:_loc6_,aa:100});
         super.sceneContainer.perfumeEmitter_mc.onEnterFrame = function()
         {
            var _loc4_;
            var _loc3_;
            if(cnt < 500)
            {
               _loc4_ = this.getNextHighestDepth();
               _loc3_ = this.attachMovie("particle_speck","particle_speck" + _loc4_,_loc4_);
               _loc3_._x = - _root.camera.scene.char.speed * 5;
               _loc3_._y = - _root.camera.scene.char.vSpeed * 5;
               _loc3_._alpha = Math.random() * 90;
               _loc3_._xscale = _loc3_._yscale = Math.random() * 150;
               _loc3_._rotation = Math.random() * 360;
               _loc3_.filters = [blurfilter];
               _loc3_.dirX = Math.random() > 0.5;
               _loc3_.dirY = Math.random() > 0.5;
               _loc3_.speedX = Math.random() * 10;
               _loc3_.speedY = Math.random() * 5;
               _loc3_.onEnterFrame = function()
               {
                  var _loc4_ = this.speedX * Math.random();
                  var _loc3_ = this.speedY * Math.random();
                  this._y -= _root.camera.scene.char.vSpeed;
                  this._x -= _root.camera.scene.char.speed;
                  this._xscale = this._yscale -= 5;
                  if(this._xscale <= 0)
                  {
                     removeMovieClip(this);
                  }
               };
               cnt++;
            }
            else
            {
               delete this.onEnterFrame;
            }
         };
      }
   }
}
