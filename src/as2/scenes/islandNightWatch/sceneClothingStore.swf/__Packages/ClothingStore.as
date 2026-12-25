class ClothingStore extends NightWatchScene
{
   var counter = 0;
   var numBalls = 6;
   var _w = 72;
   var _h = 191;
   var CARD_ID = 7;
   var collectCard = true;
   function ClothingStore(container, base) /*: 4 3 2 */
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
      var _loc4_ = super.__get__sceneContainer().panBoundingBox;
      super.__set__baseGround(575);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc4_._x);
      super.__set__rightLimit(Math.round(_loc4_._width) + _loc4_._x);
      super.__set__upLimit(_loc4_._y);
      super.__set__downLimit(Math.round(_loc4_._height) + _loc4_._y);
      super.__set__roomName("Clothing Store");
      super.__set__roomNo(772);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToBitmap(super.__get__sceneContainer().glow0.glow, true);
      utils.ImageUtils.convertToBitmap(super.__get__sceneContainer().glow1.glow, true);
      utils.ImageUtils.convertToBitmap(super.__get__sceneContainer().speakertop, false);
      utils.ImageUtils.convertToBitmap(super.__get__sceneContainer().lights0.left_mc, false);
      utils.ImageUtils.convertToBitmap(super.__get__sceneContainer().lights0.right_mc, false);
      utils.ImageUtils.convertToBitmap(super.__get__sceneContainer().lights1.left_mc, false);
      utils.ImageUtils.convertToBitmap(super.__get__sceneContainer().lights1.right_mc, false);
      for(var _loc3_ = 0; _loc3_ <= 9; _loc3_++)
      {
         utils.ImageUtils.convertToBitmap(super.__get__sceneContainer().speaker[_loc3_], true);
      }
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._npc1 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(null, 16046256, 15383296, "mannequin", 1, 1, "nw_hat03", 1, "nw_gshirt02", 1, 1, "nw_bag03", 1, "nw_belt01"), [0, 0, 0, 0]);
      this._npc2 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char2, new entity.character.NpcLook(null, 16046256, 15383296, "mannequin", 1, 1, "nw_glasses01", "bald", "nw_bshirt01", 1, 1, 1, "nw_scarf02", 1), [0, 0, 0, 0]);
      this._npc3 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char3, new entity.character.NpcLook(null, 16046256, 15383296, "mannequin", 1, 1, "nw_hat02", 1, "nw_bshirt02", 1, 1, "nw_bag01", "nw_scarf01", "nw_belt02"), [0, 0, 0, 0]);
      this._npc4 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char4, new entity.character.NpcLook(null, 16046256, 15383296, "mannequin", 1, 1, "nw_glasses02", "nw_hat01", "nw_gshirt03", 1, 1, 1, "nw_scarf03", 1), [0, 0, 0, 0]);
      this._npc5 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char5, new entity.character.NpcLook(null, 16046256, 15383296, "mannequin", 1, 1, "nw_glasses03", "bald", "nw_gshirt01", 1, 1, "nw_bag02", 1, "nw_belt03"), [0, 0, 0, 0]);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      this._npc1.__get__clip().avatar._y = this._npc1.__get__clip().avatarStartY -= 68;
      this._npc2.__get__clip().avatar._y = this._npc2.__get__clip().avatarStartY -= 68;
      this._npc3.__get__clip().avatar._y = this._npc3.__get__clip().avatarStartY -= 68;
      this._npc4.__get__clip().avatar._y = this._npc4.__get__clip().avatarStartY -= 68;
      this._npc5.__get__clip().avatar._y = this._npc5.__get__clip().avatarStartY -= 68;
      this.gender = this._player.__get__clip().avatar.gender;
      super.__get__base().nextFrame();
   }
   function init()
   {
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.update);
      this.setTvs();
      this.spinBalls();
      this.createLamp();
      this.setupBell();
      this.setupDoors();
      this.setupSpeakers();
      if(super.__get__avatar().checkEvent("nightwatch_startedBonusQuest") && !super.__get__avatar().checkEvent("nightwatch_completedBonusQuest"))
      {
         super.__get__sceneContainer().onBonusQuestLoaded = Delegate.create(this, this.bonusQuestLoaded);
         this.sharedContent.loadBonusQuest();
      }
      else
      {
         super.__get__sceneContainer().bonusCard._visible = false;
         this.collectCard = false;
      }
   }
   function bonusQuestLoaded(bonusInterface)
   {
      if(bonusInterface.hasCard(this.CARD_ID))
      {
         super.__get__sceneContainer().bonusCard._visible = false;
         this.collectCard = false;
      }
      else
      {
         super.__get__sceneContainer().bonusCard._visible = true;
         this.collectCard = true;
      }
   }
   function setupSpeakers()
   {
      for(var _loc4_ = 0; _loc4_ <= 9; _loc4_++)
      {
         super.__get__sceneContainer()["speaker" + _loc4_].by = super.__get__sceneContainer()["speaker" + _loc4_]._y;
         super.__get__sceneContainer()["speaker" + _loc4_].t = random(3);
         super.__get__sceneContainer()["speaker" + _loc4_].maxMag = super.__get__sceneContainer()["speaker" + _loc4_].mag = 6;
         super.__get__sceneContainer()["speaker" + _loc4_].onRollOver = _root.useArrow;
         _loc5_ = super.__get__sceneContainer()["speaker" + _loc4_].onRelease = Delegate.create(this, this.speakerOnRelease);
         _loc5_.id = _loc4_;
      }
   }
   function speakerOnRelease()
   {
      var _loc4_ = arguments.caller.id;
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer()["speaker" + _loc4_]._x, 575));
      super.__get__eventManager().add(this._player, "player", "ReachedFinalPoint", Delegate.create(this, this.speakerMove)(_loc4_));
   }
   function speakerMove(id)
   {
      super.__get__sceneContainer()["speaker" + id].onEnterFrame = function()
      {
         this.t += 0.7853981633974483;
         this._y = this.by - Math.abs(this.mag * Math.sin(this.t));
         this.mag -= 0.4;
         if(this.mag <= 0)
         {
            this.mag = 0;
         }
         if(this.t > 25.132741228718345)
         {
            this.t = 0;
            this.mag = this.maxMag;
            delete this.onEnterFrame;
         }
      };
      if(this.collectCard == true && id == 3)
      {
         this.sharedContent.getBonusInterface().collectCard(this.CARD_ID, super.__get__sceneContainer().bonusCard);
         this.collectCard = false;
      }
   }
   function setTvs() /*: 6 */
   {
      for(var _loc4_ = 0; _loc4_ <= 7; _loc4_++)
      {
         _loc3_ = super.__get__sceneContainer()["tv" + _loc4_];
         _loc3_.cnt = 0;
         _loc3_.gotoAndStop(random(3) + 1);
         _loc3_.onEnterFrame = function()
         {
            this.cnt++;
            if(this.cnt > 60)
            {
               _loc2_ = random(2);
               if(_loc2_ == 1)
               {
                  this.gotoAndStop(random(3) + 1);
               }
               this.cnt = 0;
            }
         };
      }
   }
   function spinBalls()
   {
      for(var _loc3_ = 0; _loc3_ < 2; _loc3_++)
      {
         _loc4_ = super.__get__sceneContainer()["globe" + _loc3_].globe;
         _loc2_ = super.__get__sceneContainer()["glow" + _loc3_];
         _loc2_._alpha = random(60) + 40;
         _loc2_.speed = _loc4_.speed = (random(5) + 3) / 10;
         if(random(2) == 1)
         {
            _loc2_.dir = _loc4_.dir = 1;
         }
         else
         {
            _loc2_.dir = _loc4_.dir = -1;
         }
      }
   }
   function createLamp() /*: 9 */
   {
      this.glow = new flash.filters.GlowFilter(5720995, 100, 30, 30, 8, 2, false, false);
      this.glow2 = new flash.filters.GlowFilter(9655484, 50, 40, 40, 2, 2, true);
      this.blur = new flash.filters.BlurFilter(2, 2, 1);
      this.bmp0 = new flash.display.BitmapData(this._w, this._h, true);
      this.bmp1 = new flash.display.BitmapData(this._w, this._h, true);
      for(var _loc4_ = 0; _loc4_ < 2; _loc4_++)
      {
         super.__get__sceneContainer()["lava" + _loc4_].cont.attachMovie("gradient", "gradient", 99, {_x: 100, _y: 100, _visible: false});
         super.__get__sceneContainer()["lava" + _loc4_].cont.createEmptyMovieClip("balls", 10);
         super.__get__sceneContainer()["lava" + _loc4_].cont.balls._visible = false;
         for(_loc5_ = 0; _loc5_ < this.numBalls; _loc5_++)
         {
            _loc3_ = super.__get__sceneContainer()["lava" + _loc4_].cont.balls.attachMovie("ball", "b" + _loc5_, _loc5_, {_x: Math.random() * this._w, _y: this._h * Math.random()});
            _loc3_._xscale = _loc3_._yscale = Math.random() * 40 + 40;
            _loc3_.vx = 1 * (Math.random() - Math.random());
            _loc3_.speed = Math.random();
            if(_loc3_.speed >= 0.5)
            {
               _loc3_.dir = 1;
            }
            else
            {
               _loc3_.dir = -1;
            }
         }
         super.__get__sceneContainer()["lava" + _loc4_].cont.balls.filters = [this.glow];
         super.__get__sceneContainer()["lava" + _loc4_].cont.attachBitmap(this["bmp" + _loc4_], 2);
      }
   }
   function update()
   {
      this.counter++;
      for(var _loc3_ = 0; _loc3_ < 2; _loc3_++)
      {
         for(_loc4_ = this.numBalls; _loc4_ >= 0; _loc4_--)
         {
            this.curBall = super.__get__sceneContainer()["lava" + _loc3_].cont.balls["b" + _loc4_];
            this.curBall._x += this.curBall.vx;
            this.curBall._y += this.curBall.speed * this.curBall.dir;
            if(this.curBall._x < 0 || this.curBall._x > this._w)
            {
               this.curBall.vx *= -1;
            }
            if(this.curBall._y < 0 || this.curBall._y > this._h)
            {
               this.curBall.dir = -this.curBall.dir;
               this.curBall.speed = Math.random();
            }
         }
         this["bmp" + _loc3_].fillRect(this["bmp" + _loc3_].rectangle, 0);
         this["bmp" + _loc3_].draw(super.__get__sceneContainer()["lava" + _loc3_].cont.balls);
         this["bmp" + _loc3_].threshold(this["bmp" + _loc3_], this["bmp" + _loc3_].rectangle, new flash.geom.Point(0, 0), "<", 5720995, 0);
         this["bmp" + _loc3_].applyFilter(this["bmp" + _loc3_], this["bmp" + _loc3_].rectangle, new flash.geom.Point(0, 0), this.glow2);
         this["bmp" + _loc3_].applyFilter(this["bmp" + _loc3_], this["bmp" + _loc3_].rectangle, new flash.geom.Point(0, 0), this.blur);
      }
      for(var _loc7_ = 0; _loc7_ < 2; _loc7_++)
      {
         _loc5_ = super.__get__sceneContainer()["globe" + _loc7_].globe;
         _loc6_ = super.__get__sceneContainer()["glow" + _loc7_];
         if(Math.floor(_loc5_._rotation) == 0)
         {
            _loc6_.dir = _loc5_.dir = -_loc5_.dir;
            _loc6_.speed = _loc5_.speed = (random(5) + 3) / 10;
            _loc6_.alphaTo(random(40) + 40, 1);
         }
         _loc6_._rotation += _loc6_.dir * _loc6_.speed;
         _loc5_._rotation += _loc5_.dir * _loc5_.speed;
      }
   }
   function setupBell()
   {
      super.__get__sceneContainer().bell.onRollOver = _root.useArrow;
      super.__get__sceneContainer().bell.onRelease = Delegate.create(this, this.bellOnRelease);
   }
   function bellOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer().bell._x, super.__get__sceneContainer().bell._y));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.bellRing));
   }
   function bellRing()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      _root.showSound("ring", super.__get__sceneContainer().bell._x, super.__get__sceneContainer().bell._y - 100);
   }
   function setupDoors()
   {
      for(var _loc4_ = 0; _loc4_ <= 1; _loc4_++)
      {
         super.__get__sceneContainer()["door" + _loc4_].onRollOver = _root.useArrow;
         _loc5_ = super.__get__sceneContainer()["door" + _loc4_].onRelease = Delegate.create(this, this.doorOnRelease);
         _loc5_.id = _loc4_;
      }
   }
   function doorOnRelease()
   {
      var _loc4_ = arguments.caller.id;
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer()["door" + _loc4_]._x, super.__get__sceneContainer()["door" + _loc4_]._y));
      super.__get__eventManager().add(this._player, "player", "ReachedFinalPoint", Delegate.create(this, this.doorSay)(_loc4_));
   }
   function doorSay(id)
   {
      var _loc4_ = undefined;
      super.__get__eventManager().remove(this._player, "player", "ReachedFinalPoint");
      if(id == this.gender)
      {
         _root.manualSay(this._player.__get__clip(), "It's locked.");
      }
      else
      {
         if(id == 0)
         {
            _loc4_ = "girls";
         }
         else
         {
            _loc4_ = "boys";
         }
         _root.manualSay(this._player.__get__clip(), "I can't go in there, that's\nthe " + _loc4_ + " fitting room!");
      }
   }
}
