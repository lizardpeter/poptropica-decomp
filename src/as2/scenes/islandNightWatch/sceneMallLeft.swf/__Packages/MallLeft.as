class MallLeft extends NightWatchScene
{
   function MallLeft(container, base) /*: 4 3 2 */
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
      var _loc3_ = super.__get__sceneContainer().sizeGuide;
      super.__set__baseGround(1950);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      _loc3_._visible = false;
      super.__set__roomName("Mall Left");
      super.__set__roomNo(768);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().midVector, super.__get__sceneContainer().mid, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit(), false);
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      super.__get__characterManager().load();
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.update);
      super.__get__sceneContainer().emitPerfume = Delegate.create(this, this.emitPerfume);
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      this.perfumeBooth = super.__get__sceneContainer().perfumeBooth;
      this.snakeLead = super.__get__sceneContainer().snakeLead;
      this.snakeLead._visible = false;
      this.clothingExit = super.__get__sceneContainer().clothingExit;
      this.sportsExit = super.__get__sceneContainer().sportsExit;
      this.printExit = super.__get__sceneContainer().printExit;
      super.__get__sceneContainer().securityCartContainer._visible = false;
      if(super.__get__avatar().checkEvent("nightwatch_receivedPasswordList"))
      {
      }
      else if(super.__get__avatar().checkEvent("nightwatch_sawBackRoom") && super.__get__avatar().checkEvent("nightwatch_sawApplication"))
      {
         this.setGetRunOver();
      }
      this.setPerfumeBooth();
   }
   function init2()
   {
      if(super.__get__avatar().checkEvent("nightwatch_snakeIsMissing") && !super.__get__avatar().checkEvent("nightwatch_sawSnakeInGadget"))
      {
         this.startSnake();
      }
   }
   function startSnake()
   {
      this.snakeLead._visible = true;
      this.snakeLead.vx = 4;
      this.snakeLead._x = this._player.__get__clip()._x + 150;
      this.snakeLead._y = this._player.__get__clip()._y;
      this.snakeLead._xscale *= -1;
      this.snakeLead.play();
      this.snakeLead.startMoving = Delegate.create(this, this.startMovingSnake);
   }
   function startMovingSnake()
   {
      this.snakeLead.onEnterFrame = Delegate.create(this, this.moveSnake);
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
      this.printExit.onEnterFrame = Delegate.create(this, this.checkForRunOver);
   }
   function checkForRunOver()
   {
      if(this._player.__get__clip()._x < 950 && this._player.__get__clip()._y < 800)
      {
         delete this.printExit.onEnterFrame;
         this._player.__get__clip().mouseFollow = false;
         this.startSecurityCart();
      }
   }
   function startSecurityCart()
   {
      _root.takeClick._visible = true;
      this.sharedContent.loadSecurityCart();
      super.__get__sceneContainer().securityCartLoaded = Delegate.create(this, this.securityCartLoaded);
   }
   function securityCartLoaded()
   {
      this._player.__get__clip()._xscale = this._player.__get__clip().charScale;
      super.__get__sceneContainer().panChar = super.__get__sceneContainer().securityCartContainer.securityCart;
      super.__get__sceneContainer().securityCartContainer.pt9.targetFunction = Delegate.create(this, this.stopSecurityCart);
   }
   function stopSecurityCart()
   {
      delete super.__get__sceneContainer().securityCartContainer.securityCart.onEnterFrame;
      super.__get__sceneContainer().securityCartContainer._visible = false;
      super.__get__timer().setTimer(1.2, Delegate.create(this, this.completeGetRunOver));
      super.__get__sceneContainer().panChar = this._player.clip;
   }
   function completeGetRunOver()
   {
      _root.takeClick._visible = false;
      this.sharedContent.incomingCallEvent("securityGuard", "password");
      super.__get__avatar().completeEvent("nightwatch_receivedPasswordList");
   }
   function exitRoom(clip)
   {
      this._player.__get__clip().exitRoom(clip);
   }
   function setPerfumeBooth()
   {
      this.perfumeBooth.onRollOver = _root.useArrow;
      this.perfumeBooth.onRelease = Delegate.create(this, this.clickPerfumeBooth);
      this.perfumeBooth.targetFunction = Delegate.create(this, this.reachPerfumeBooth);
      super.__get__sceneContainer().txt.text = this.perfumeBooth;
   }
   function clickPerfumeBooth()
   {
      this._player.__get__clip().clickClipTarget(this.perfumeBooth);
   }
   function reachPerfumeBooth()
   {
      delete super.__get__sceneContainer().perfumeEmitter_mc.onEnterFrame;
      super.popup("NightWatch/PerfumeMixer.swf", true, true);
   }
   function update()
   {
      super.__get__sceneContainer().perfumeEmitter_mc._x = this._player.__get__clip()._x;
      super.__get__sceneContainer().perfumeEmitter_mc._y = this._player.__get__clip()._y - this._player.__get__clip()._height / 2 + 10;
   }
   function emitPerfume() /*: 16 */
   {
      var _loc8_ = _root.camera.scene._red;
      var _loc6_ = _root.camera.scene._blue;
      var _loc7_ = _root.camera.scene._green;
      if(_loc8_ != null && _loc6_ != null && _loc7_ != null)
      {
         var cnt = 0;
         var blurfilter = new flash.filters.BlurFilter(9, 9, 1);
         _loc9_ = new Color(super.__get__sceneContainer().perfumeEmitter_mc);
         _loc9_.setTransform({rb: _loc8_, gb: _loc7_, bb: _loc6_, aa: 100});
         super.__get__sceneContainer().perfumeEmitter_mc.onEnterFrame = function() /*: 7 */
         {
            if(cnt < 500)
            {
               _loc4_ = this.getNextHighestDepth();
               _loc3_ = this.attachMovie("particle_speck", "particle_speck" + _loc4_, _loc4_);
               _loc3_._x = 0 - _root.camera.scene.char.speed * 5;
               _loc3_._y = 0 - _root.camera.scene.char.vSpeed * 5;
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
