class ParkingLot extends NightWatchScene
{
   var _npc1;
   var _npc2;
   var _npc3;
   var _player;
   var car;
   var windowMask;
   var applyText = "Say, why don’t you speak to the\nMall Manager and apply for the job?";
   function ParkingLot(container, base)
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
      super.baseGround = 972;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      _loc3_._visible = false;
      super.roomName = "Parking Lot";
      super.roomNo = 764;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit,false,16777215,0.9);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._npc1 = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,16703704,10066329,"open",17,"wwrough","tyson","realityteen","securityguard1","securityguard1",1,1,"securityguard1","securityguard1"),[0,0,0,0]);
      this._npc2 = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(1,16441545,4536617,"casual",6,"shadow2",1,"swaziguy2","mthannie","birthday_3",1,1,"nw_print",1),[0,0,0,0]);
      this._npc3 = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook(1,13277301,8150886,1,390,"nw_sportsowner",1,"nw_sportsowner","nw_sportsowner",2,1,1,"nw_sportsowner",1),[0,0,0,0]);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
      this.car = super.sceneContainer.car;
      this.windowMask = super.sceneContainer.windowMask;
      if(super.avatar.checkEvent("nightwatch_canApply"))
      {
         this.setFinished();
      }
      else
      {
         this.setStart();
      }
      this.setClock();
   }
   function setStart()
   {
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.updateScene);
      this._npc1.clip.interaction = "phrase";
      this._npc1.clip.talkyText = "Ten years on the job and they\nlet me go just like that!\nThe mall’s not safe, I tell ya!";
      this._npc1.clip.targetFunction = Delegate.create(this,this.targetNPC1);
      this._npc1.clip.sayFunction = Delegate.create(this,this.exitNPC1);
      this._npc2.clip.interaction = "phrase";
      this._npc2.clip.talkyText = "Too bad about Gus, the security guard,\nbut I guess the stress of the\njob was too much for him.";
      this._npc2.clip.sayFunction = Delegate.create(this,this.exitNPC2);
      this._npc3.clip.interaction = "phrase";
      this._npc3.clip.talkyText = "I know nothing much ever happens here,\nbut with no night watchman, who’s\ngoing to look after my shop?";
      this._npc3.clip.targetFunction = Delegate.create(this,this.reachNPC3);
      this._npc3.clip.sayFunction = Delegate.create(this,this.tellPlayerToApply);
      this._npc2.clip.charScale = this._npc2.clip._xscale = this._npc2.clip._yscale = 90;
      this._npc2.clip._xscale *= -1;
      this._npc2.clip.isMasked = true;
      this._npc2.clip.setMask(this.windowMask);
      this._npc2.clip.onPress = Delegate.create(this,this.targetCar);
      this.bitmapCar();
   }
   function setFinished()
   {
      this._npc1.clip._visible = false;
      this._npc2.clip._visible = false;
      this._npc3.clip._visible = false;
      this.car._visible = false;
      this.windowMask._visible = false;
   }
   function updateScene()
   {
      if(this._player.clip._x > this._npc1.clip._x && !this._npc1.clip.exited)
      {
         this._player.clip.mouseFollow = false;
         this._npc1.clip.onPress();
      }
      else if(this._player.clip._x > 1800 && !this._npc2.clip.exited)
      {
         this._player.clip.mouseFollow = false;
         this._npc2.clip.onPress();
      }
      if(!this._npc1.clip.exited && !this._npc1.clip.talking && this._npc1.clip.charState != "action")
      {
         this._npc1.clip.action("cry");
      }
   }
   function setClock()
   {
      if(super.avatar.checkEvent("nightwatch_gotJob"))
      {
         super.sceneContainer.timeClip.nextFrame();
      }
   }
   function bitmapCar()
   {
      utils.ImageUtils.convertToBitmap(this.car.carFront,false);
      utils.ImageUtils.convertToBitmap(this.car.carBack,false);
   }
   function targetNPC1()
   {
      this._npc1.clip.exited = true;
   }
   function exitNPC1()
   {
      this._npc1.moveToPoint(new flash.geom.Point(2900,972));
      delete this._npc1.clip.onRollOver;
      delete this._npc1.clip.onPress;
      this._npc1.clip.exited = true;
   }
   function targetCar()
   {
      this._player.moveToPoint(new flash.geom.Point(1770,972));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.reachedCar));
   }
   function reachedCar()
   {
      this._player.clip._xscale = this._player.clip.charScale;
      _root.manualSay(this._npc2.clip,this._npc2.clip.talkyText);
      this._npc2.clip.exited = true;
   }
   function exitNPC2()
   {
      delete this._npc2.clip.onRollOver;
      delete this._npc2.clip.onPress;
      delete this._npc2.clip.onEnterFrame;
      this.car.velocity = 0;
      this.car.acceleration = 0.3;
      this.car.startY = this.car._y;
      this.car.startX = this.car._x;
      this.car.onEnterFrame = Delegate.create(this,this.moveCar);
      this._npc2.clip.exited = true;
   }
   function moveCar()
   {
      if(this.car.velocity < 10)
      {
         this.car.velocity += this.car.acceleration;
      }
      this.car._x += this.car.velocity;
      this._npc2.clip._x += this.car.velocity;
      this.windowMask._x += this.car.velocity;
      this.car._y = this.car.startY + 1 * Math.sin((this.car._x - this.car.startX) / 8);
      if(this.car._x > super.rightLimit + 200)
      {
         delete this.car.onEnterFrame;
         this._npc2.clip._visible = false;
         this.car._visible = false;
         this.windowMask._visible = false;
      }
   }
   function reachNPC3()
   {
      _root.takeClick._visible = true;
   }
   function tellPlayerToApply()
   {
      _root.manualSay(this._npc3.clip,this.applyText);
      this._npc3.clip.sayFunction = Delegate.create(this,this.exitNPC3);
   }
   function exitNPC3()
   {
      _root.takeClick._visible = false;
      super.avatar.completeEvent("nightwatch_canApply");
      delete this._npc3.clip.sayFunction;
      delete this._npc3.clip.targetFunction;
      this._npc3.clip.talkyText = this.applyText;
   }
}
