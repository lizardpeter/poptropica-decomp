class GolfCartScene extends topDown.TopDownScene
{
   var bonusCount;
   var char;
   var createEmptyMovieClip;
   var day2;
   var day2Display;
   var engine;
   var foundKirk;
   var getNextHighestDepth;
   var invincible;
   var locations;
   var loseText;
   var mainView;
   var npcs;
   var pCtrl;
   var panner;
   var player;
   var roomName;
   var roomNo;
   function GolfCartScene()
   {
      super();
      this.roomName = "TopDown";
      this.roomNo = 289;
   }
   function init()
   {
      super.init();
      this.initPlayer();
      this.engine.initVisible();
      if(this.char.avatar.checkEvent("backlot_day2Started") && !this.char.avatar.checkEvent("backlot_day2EscapedLot"))
      {
         this.day2 = true;
      }
      else
      {
         this.day2 = false;
      }
   }
   function initPlayer()
   {
      var _loc2_ = this.mainView.attachClip("BlueCart","player");
      var _loc3_ = this.char.avatar.FunBrain_so;
      if(_loc3_.data.golfCartX == null || _loc3_.data.golfCartY == null)
      {
         if(_loc3_.data.backlot_prevScene != null)
         {
            this.placePlayer(_loc3_.data.backlot_prevScene,_loc2_);
         }
         else
         {
            _loc2_._x = 525;
            _loc2_._y = 117;
         }
      }
      else
      {
         _loc2_._x = _loc3_.data.golfCartX;
         _loc2_._y = _loc3_.data.golfCartY;
         _loc2_._rotation = topDown.entities.Entity.DEG_PER_RAD * _loc3_.data.golfCartAngle;
      }
      this.player = new GolfCart(_loc2_);
      this.pCtrl = new topDown.controllers.PlayerCtrl(this.player,this.mainView.getBg());
      this.player.setCtrl(this.pCtrl);
      this.player.doShow();
   }
   function init2()
   {
      super.init2();
      this.panner.setPan(this.player.x,this.player.y);
      this.panner.panToClip(this.player);
      if(!this.day2)
      {
         this.startEngine();
         this.day2Display._visible = false;
         this.initLocations();
      }
      else
      {
         this.loadDay2Intro();
      }
   }
   function startEngine()
   {
      this.engine.addEntity(this.player,false);
      this.player.getCtrl().enable();
      super.startEngine();
   }
   function loadDay2Intro()
   {
      var _loc2_ = this.createEmptyMovieClip("day2Intro",this.getNextHighestDepth());
      _loc2_.loadMovie("./scenes/islandBacklot/assets/day2Intro.swf");
   }
   function day2Update()
   {
      if(this.bonusCount < 6 && Math.random() < 0.01)
      {
         this.makeBonus();
      }
   }
   function makeBonus()
   {
      var _loc2_;
      if(Math.random() < 0.5)
      {
         _loc2_ = this.mainView.attachLow("SpeedBoostClip","b");
         _loc2_.bonus = new SpeedBoost();
      }
      else
      {
         _loc2_ = this.mainView.attachLow("PowerBoostClip","b");
         _loc2_.bonus = new PowerBoost();
      }
      _loc2_._x = _loc2_._width + Math.random() * (this.mainView.XMax - _loc2_._width);
      _loc2_._y = _loc2_._height + Math.random() * (this.mainView.YMax - _loc2_._height);
      _loc2_.hit._visible = false;
      _loc2_.onEnterFrame = this.bonusWait(_loc2_);
   }
   function bonusWait(clip)
   {
      var _loc3_ = function()
      {
         arguments.callee.scene.makeBonusEntity(arguments.callee.clip);
      };
      _loc3_.scene = this;
      _loc3_.clip = clip;
      return _loc3_;
   }
   function makeBonusEntity(mc)
   {
      delete mc.onEnterFrame;
      var _loc2_ = new BonusEntity(mc,mc.bonus);
      this.engine.addEntity(_loc2_);
      this.bonusCount++;
   }
   function hitPlayer(hitter)
   {
      var _loc2_;
      if(hitter instanceof GolfCart)
      {
         if(this.invincible != true)
         {
            this.day2Display.doDamage(5);
         }
      }
      else if(hitter instanceof BonusEntity)
      {
         _loc2_ = hitter.getBonus();
         this.player.addPower(_loc2_);
         this.bonusCount--;
         this.engine.removeEntity(topDown.entities.Entity(hitter));
         if(_loc2_.type == 3)
         {
            _loc2_.onBonusEnd = mx.utils.Delegate.create(this,this.stopInvincible);
            this.startInvincible();
         }
         return true;
      }
      return false;
   }
   function startDay2()
   {
      this.startEngine();
      this.day2Display.init(120);
      this.bonusCount = 0;
      this.initNpcs();
      var _loc2_ = this.mainView.getLocations();
      _loc2_.swapDepths(this.mainView.getNextHighestDepth());
      _loc2_.removeMovieClip();
      this.day2Display.onTimeOut = mx.utils.Delegate.create(this,this.onTimeOut);
      this.day2Display.onLifeOut = mx.utils.Delegate.create(this,this.onLifeOut);
      this.day2Display.doStart();
      this.player.onHit = mx.utils.Delegate.create(this,this.hitPlayer);
      var _loc3_ = this.mainView.getBg();
      _loc3_.onEnterFrame = mx.utils.Delegate.create(this,this.day2Update);
   }
   function beatDay2()
   {
      this.char.loadScene("ExternalSoundstage1",3572,1147);
   }
   function onTimeOut()
   {
      delete this.day2Display.onLifeOut;
      this.char.avatar.completeEvent("backlot_day2EscapedLot");
      this.killNpcs();
      this.day2Display.waitTime(31,mx.utils.Delegate.create(this,this.beatDay2));
   }
   function onLifeOut()
   {
      this.day2Display.waitTime(31,mx.utils.Delegate.create(this,this.loseDay2));
      this.killNpcs();
      delete this.day2Display.onLifeOut;
      this.player.omega += 0.19634954084936207;
      this.player.setCtrl(null);
   }
   function startInvincible()
   {
      this.invincible = true;
      var _loc2_ = this.npcs.length - 1;
      while(_loc2_ >= 0)
      {
         this.npcs[_loc2_].getCtrl().doFlee();
         _loc2_ = _loc2_ - 1;
      }
   }
   function stopInvincible()
   {
      this.invincible = false;
      var _loc2_ = this.npcs.length - 1;
      while(_loc2_ >= 0)
      {
         this.npcs[_loc2_].getCtrl().doSeek();
         _loc2_ = _loc2_ - 1;
      }
   }
   function loseDay2()
   {
      this.loseText = "You\'ve been caught!";
      _root.popup("loseScreen.swf");
   }
   function doQuit()
   {
      this.char.loadScene("ExternalSoundstage1",3572,1147);
   }
   function doRetry()
   {
      this.char.loadScene("BacklotTopdown",0,0);
   }
   function clickLocation(loc)
   {
      this.pCtrl.clickEntity(loc,loc.onArrive);
   }
   function arriveLocation(loc)
   {
      var _loc2_ = this.char.avatar.FunBrain_so;
      _loc2_.data.golfCartX = this.player.x;
      _loc2_.data.golfCartY = this.player.y;
      _loc2_.data.golfCartAngle = - this.player.theta;
      this.char.loadScene(loc.getSceneFile(),loc.charX,loc.charY);
   }
   function sayNoExit()
   {
      var _loc3_ = this.player.getClip();
      if(_loc3_.coordinates == null)
      {
         _loc3_.coordinates = {};
         _loc3_.charScale = 100;
         _loc3_.clipHeight = 50;
      }
      _loc3_.coordinates.x = _loc3_.coordinates.y = 0;
      _loc3_.localToGlobal(_loc3_.coordinates);
      if(this.foundKirk)
      {
         _root.manualSay(_loc3_,"I should get Kirk\nhis coffee.");
      }
      else
      {
         _root.manualSay(_loc3_,"I need to find\nKirk\'s trailer.");
      }
   }
   function killNpcs()
   {
      var _loc3_;
      var _loc2_ = this.npcs.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.npcs[_loc2_];
         _loc3_.setCtrl(null);
         _loc2_ = _loc2_ - 1;
      }
   }
   function initNpcs()
   {
      var _loc5_ = this.mainView.getMidView();
      this.npcs = [];
      var _loc4_;
      var _loc3_ = 1;
      var _loc2_ = _loc5_["cart" + _loc3_].entity;
      while(_loc2_ != null)
      {
         this.npcs.push(_loc2_);
         _loc4_ = new topDown.controllers.NpcCtrl(_loc2_,this.player);
         _loc2_.setCtrl(_loc4_);
         this.engine.activate(_loc2_);
         _loc3_ = _loc3_ + 1;
         _loc2_ = _loc5_["cart" + _loc3_].entity;
      }
   }
   function placePlayer(sceneName, cart)
   {
      var _loc3_ = this.mainView.getLocations();
      var _loc2_;
      if(sceneName == "SunriseStreet")
      {
         _loc2_ = _loc3_.sunriseStreet;
      }
      else if(sceneName == "KirkTrailer")
      {
         _loc2_ = _loc3_.kirksTrailer;
      }
      else if(sceneName == "ExternalSoundstage2")
      {
         _loc2_ = _loc3_.soundStage2;
      }
      else if(sceneName == "ExternalSoundstage3")
      {
         _loc2_ = _loc3_.soundStage3;
      }
      else if(sceneName == "ExternalSoundstage4")
      {
         _loc2_ = _loc3_.soundStage4;
      }
      else if(sceneName == "ExternalPostProduction")
      {
         _loc2_ = _loc3_.postProduction;
      }
      else
      {
         _loc2_ = _loc3_.soundStage1;
      }
      cart._x = _loc2_._x;
      cart._y = _loc2_._y;
   }
   function initLocations()
   {
      var _loc5_ = this.mainView.getLocations();
      var _loc4_ = mx.utils.Delegate.create(this,this.arriveLocation);
      this.locations = [];
      var _loc3_ = new topDown.entities.Location(_loc5_.soundStage1,"ExternalSoundstage1","SOUND STAGE 1",3572,1147);
      _loc3_.onArrive = _loc4_;
      this.locations.push(_loc3_);
      _loc3_ = new topDown.entities.Location(_loc5_.sunriseStreet,"SunriseStreet","SUNRISE STREET",4397,1111);
      _loc3_.onArrive = _loc4_;
      this.locations.push(_loc3_);
      if(!this.char.avatar.checkEvent("backlot_openedBacklotGate"))
      {
         _loc3_.doDisable();
      }
      _loc3_ = new topDown.entities.Location(_loc5_.kirksTrailer,"KirkTrailer","KIRK\'S TRAILER",1602,886);
      _loc3_.onArrive = _loc4_;
      this.locations.push(_loc3_);
      _loc3_ = new topDown.entities.Location(_loc5_.soundStage2,"ExternalSoundstage2","SOUND STAGE 2",282,1136);
      _loc3_.onArrive = _loc4_;
      this.locations.push(_loc3_);
      _loc3_ = new topDown.entities.Location(_loc5_.soundStage3,"ExternalSoundstage3","SOUND STAGE 3",293,1136);
      _loc3_.onArrive = _loc4_;
      this.locations.push(_loc3_);
      _loc3_ = new topDown.entities.Location(_loc5_.soundStage4,"ExternalSoundstage4","SOUND STAGE 4",1540,1131);
      _loc3_.onArrive = _loc4_;
      this.locations.push(_loc3_);
      _loc3_ = new topDown.entities.Location(_loc5_.postProduction,"ExternalPostProduction","POST PRODUCTION",1424,1090);
      _loc3_.onArrive = _loc4_;
      this.locations.push(_loc3_);
      var _loc6_ = this.char.avatar;
      var _loc2_;
      if(!_loc6_.checkEvent("backlot_gaveKirkCoffee"))
      {
         if(!_loc6_.checkEvent("backlot_kirkThrewCup"))
         {
            this.foundKirk = false;
         }
         else
         {
            this.foundKirk = true;
         }
         _loc4_ = mx.utils.Delegate.create(this,this.sayNoExit);
         _loc2_ = 3;
         while(_loc2_ < this.locations.length)
         {
            this.locations[_loc2_].onArrive = _loc4_;
            _loc2_ = _loc2_ + 1;
         }
      }
   }
}
