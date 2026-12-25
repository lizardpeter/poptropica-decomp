class KirkTrailer extends BacklotScene
{
   var _npc1;
   var _npc2;
   var _player;
   var local_data;
   var fill = "empty";
   var menuItem = "Leviathan Empty";
   function KirkTrailer(container, base)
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
      super.baseGround = 883;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Kirk Trailer";
      super.roomNo = 791;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._npc1 = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,16441545,6710886,"squint",69,"bl_carson",1,"bl_carson","bl_carson","bl_carson",1,1,1,1),[200,200,0,0]);
      this._npc2 = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(1,16441545,0,"casual",131,"sideburns2",1,"wwpospector","nim2","nim2",1,1,1,1),[0,0,0,0]);
      super.characterManager.load();
      super.sceneContainer.mixCoffee = Delegate.create(this,this.mixCoffee);
   }
   function initChars()
   {
      super.initChars();
      this._npc2.clip.isMasked = true;
      super.base.nextFrame();
   }
   function init()
   {
      this._player.clip.avatar.FunBrain_so.data.backlot_prevScene = _root.desc;
      this.local_data = _root.camera.scene.char.avatar.FunBrain_so;
      this._npc2.clip._xscale = -100;
      this._npc2.clip._visible = false;
      super.sceneContainer.char2.setMask(super.sceneContainer.kirkmask);
      super.sceneContainer.item1._xscale = super.sceneContainer.item1._yscale = 0;
      if(!super.avatar.checkEvent("backlot_gaveKirkCoffee"))
      {
         this._npc1.clip.interaction = "phrase";
         this._npc1.clip.talkyText = "He\'s the star of the movie.\nYou understand? There\'s no\nmovie without the star.";
         this._npc1.clip.sayFunction = Delegate.create(this,this.carsonSay1);
      }
      else
      {
         this._npc1.clip.interaction = "phrase";
         this._npc1.clip.talkyText = "You\'ve saved my production!\nI might have a few more tasks\nfor you. Meet me on the\nsoundstage when you\'re ready.";
         this._npc1.clip.sayFunction = Delegate.create(this,this.carsonLeave);
      }
      if(super.avatar.checkEvent("backlot_kirkThrewCup") && !super.avatar.checkEvent("backlot_gaveKirkCoffee") && !super.avatar.checkItem(this.kirkCoffeeNum))
      {
         super.sceneContainer.item1._x = 1420;
         super.sceneContainer.item1._y = 883;
         super.sceneContainer.item1._rotation = 90;
         super.sceneContainer.item1._xscale = super.sceneContainer.item1._yscale = 100;
         super.sceneContainer.item1.id = "hit";
         super.sceneContainer.item1.item = this.kirkCoffeeNum;
         super.sceneContainer.item1.funcName = "itemHit";
         super.sceneContainer.item1.onRollOver = _root.useArrow;
         super.sceneContainer.item1.onRelease = Delegate.create(this,this.cupOnRelease);
      }
      if(super.avatar.checkEvent("backlot_kirkReturnedStage1"))
      {
         this._npc2.clip._visible = false;
         super.sceneContainer.door_mc.gotoAndStop("end");
         super.sceneContainer.enterTrailerHit._y = 772;
      }
      if(super.avatar.checkEvent("backlot_carsonReturnedStage1"))
      {
         this._npc1.clip._visible = false;
      }
      super.sceneContainer.door_mc.onRollOver = _root.useArrow;
      super.sceneContainer.door_mc.onRelease = Delegate.create(this,this.doorOnRelease);
      super.sceneContainer.eggSplat.onRollOver = _root.useArrow;
      super.sceneContainer.eggSplat.onRelease = Delegate.create(this,this.eggSplatOnRelease);
   }
   function mixCoffee()
   {
      super.popup("Backlot/mixCoffee.swf",true,true);
   }
   function eggSplatOnRelease()
   {
      super.sceneContainer.eggSplat.gotoAndPlay(2);
   }
   function carsonLeave()
   {
      delete this._npc1.clip.sayFunction;
      _root.takeClick._visible = true;
      super.cameraTarget = this._npc1;
      this._npc1.moveToPoint(new flash.geom.Point(2050,883));
      super.eventManager.add(this._npc1,"npc","ReachedPoint",Delegate.create(this,this.carsonLeft));
      super.avatar.completeEvent("backlot_carsonReturnedStage1");
   }
   function carsonLeft()
   {
      super.eventManager.remove(this._npc1,"npc","ReachedPoint");
      super.cameraTarget = this._player;
      _root.takeClick._visible = false;
      this._npc1.clip._visible = false;
   }
   function carsonSay1()
   {
      delete this._npc1.clip.sayFunction;
      _root.takeClick._visible = true;
      _root.manualSay(this._player.clip,"What do we do?");
      this._player.clip.sayFunction = Delegate.create(this,this.carsonSay2);
   }
   function carsonSay2()
   {
      delete this._player.clip.sayFunction;
      _root.manualSay(this._npc1.clip,"You ruined my picture.\nNow, you\'d better figure\nout how to save it!");
      this._npc1.clip.sayFunction = Delegate.create(this,this.carsonSay3);
   }
   function carsonSay3()
   {
      delete this._npc1.clip.sayFunction;
      _root.takeClick._visible = false;
      this._npc1.clip.interaction = "phrase";
      this._npc1.clip.talkyText = "Save my picture!";
   }
   function doorOnRelease()
   {
      _root.takeClick._visible = true;
      this._player.moveToPoint(new flash.geom.Point(980,772));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.doorKnock));
   }
   function doorKnock()
   {
      if(this._player.clip._xscale < 0)
      {
         this._player.clip._xscale = - this._player.clip._xscale;
      }
      super.eventManager.remove(this._player,"player","ReachedPoint");
      this._player.clip.avatar.gotoAndPlay("knock");
      super.timer.setTimer(1.3,Delegate.create(this,this.kirkSay1));
   }
   function kirkSay1()
   {
      if(super.avatar.checkEvent("backlot_kirkReturnedStage1"))
      {
         _root.manualSay(this._player.clip,"No one is there.");
         _root.takeClick._visible = false;
      }
      else if(!super.avatar.checkEvent("backlot_kirkThrewCup"))
      {
         _root.manualSay(this._npc2.clip,"Go away!");
         this._npc2.clip.sayFunction = Delegate.create(this,this.kirkSay2);
      }
      else
      {
         if(this.local_data.data.backlot_coffeePopKirk_menuItem)
         {
            this.menuItem = this.local_data.data.backlot_coffeePopKirk_menuItem;
         }
         if(this.menuItem.toString().toLowerCase() == "half-caf leviathan latte-espresso")
         {
            this.fill = "right";
         }
         else if(this.menuItem != "Leviathan Empty")
         {
            this.fill = "wrong";
         }
         if(super.avatar.checkItem(this.kirkCoffeeNum) && this.fill == "right")
         {
            _root.manualSay(this._player.clip,"I\'ve got your coffee, sir.");
            this._player.clip.sayFunction = Delegate.create(this,this.kirkEmerge);
         }
         else if(super.avatar.checkItem(this.kirkCoffeeNum) && this.fill == "wrong")
         {
            _root.manualSay(this._player.clip,"I\'ve got your coffee, sir.");
            this._player.clip.sayFunction = Delegate.create(this,this.wrongCoffee);
         }
         else
         {
            _root.manualSay(this._npc2.clip,"Refill my half-caf leviathan\nlatte-espresso, on the double!");
            _root.takeClick._visible = false;
         }
      }
   }
   function wrongCoffee()
   {
      delete this._npc2.clip.sayFunction;
      _root.manualSay(this._npc2.clip,"That doesn\'t smell like a\nhalf-caf leviathan latte-espresso!");
      this.local_data.data.backlot_coffeePopKirk_menuItem = "";
      _root.takeClick._visible = false;
   }
   function kirkEmerge()
   {
      delete this._player.clip.sayFunction;
      this._player.moveToPoint(new flash.geom.Point(980,883));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.kirkDoorOpen));
   }
   function kirkDoorOpen()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      super.sceneContainer.door_mc.gotoAndPlay(2);
      super.timer.setTimer(1,Delegate.create(this,this.kirkWalkOut));
   }
   function kirkWalkOut()
   {
      this._npc2.clip._visible = true;
      super.sceneContainer.plat._y = 772;
      this._npc2.clip.canRun = false;
      this._npc2.clip.checkHits = true;
      this._npc2.moveToPoint(new flash.geom.Point(982,772));
      super.eventManager.add(this._npc2,"npc","ReachedPoint",Delegate.create(this,this.kirkOutside));
   }
   function kirkOutside()
   {
      super.eventManager.remove(this._npc2,"npc","ReachedPoint");
      this._npc2.clip.giveFunction = Delegate.create(this,this.getCup);
      super.base.giveTarget = this._npc2.clip;
      super.base.pickedItem = this.kirkCoffeeNum;
      super.popup("givecard.swf");
      super.avatar.deleteItem(this.kirkCoffeeNum);
      super.sceneContainer.txt.text = "getCup";
   }
   function doorClose()
   {
      super.sceneContainer.door_mc.gotoAndPlay("close");
   }
   function getCup()
   {
      delete this._npc2.clip.sayFunction;
      _root.manualSay(this._npc2.clip,"A little common courtesy,\nthat\'s all I ask. I shall\nbe back on set momentarily.");
      this._npc2.clip.avatar.loadPart("item","kirk_coffee");
      this._npc2.clip.sayFunction = Delegate.create(this,this.gaveCup);
      super.sceneContainer.plat._y = 1000;
   }
   function gaveCup()
   {
      delete this._npc2.clip.giveFunction;
      super.sceneContainer.txt.text = "gaveCup";
      super.avatar.completeEvent("backlot_gaveKirkCoffee");
      super.cameraTarget = this._npc2;
      this._npc2.moveToPoint(new flash.geom.Point(2050,883));
      super.eventManager.add(this._npc2,"npc","ReachedPoint",Delegate.create(this,this.kirkLeft));
   }
   function kirkLeft()
   {
      super.eventManager.remove(this._npc2,"npc","ReachedPoint");
      super.avatar.completeEvent("backlot_kirkReturnedStage1");
      super.cameraTarget = this._npc1;
      this._npc1.clip._xscale = -100;
      _root.manualSay(this._npc1.clip,"You\'ve saved my production!\nI might have a few more\ntasks for you. Meet me on\nsoundstage 1 when you\'re ready.");
      super.sceneContainer.enterTrailerHit._y = 772;
      this._npc1.clip.sayFunction = Delegate.create(this,this.carsonLeave);
      this._npc2.clip._visible = false;
   }
   function kirkSay2()
   {
      delete this._npc2.clip.sayFunction;
      _root.manualSay(this._player.clip,"What can I do to make\nyou come out of there?");
      this._player.clip.sayFunction = Delegate.create(this,this.kirkSay3);
   }
   function kirkSay3()
   {
      delete this._player.clip.sayFunction;
      _root.manualSay(this._npc2.clip,"You can refill my half-caf leviathan\nlatte-espresso, on the double!");
      this._npc2.clip.sayFunction = Delegate.create(this,this.throwCup);
   }
   function throwCup()
   {
      delete this._npc2.clip.sayFunction;
      super.cameraTarget = super.sceneContainer.item1;
      caurina.transitions.Tweener.addTween(super.sceneContainer.item1,{time:0.25,_xscale:100,_yscale:100,_rotation:30,_x:1210,_y:505,delay:0,transition:"easeOutQuad"});
      caurina.transitions.Tweener.addTween(super.sceneContainer.item1,{time:0.75,_rotation:95,_x:1420,_y:873,delay:0.25,transition:"easeInQuad"});
      caurina.transitions.Tweener.addTween(super.sceneContainer.item1,{time:0.2,_rotation:90,_x:1420,_y:883,delay:1,transition:"easeOutBounce"});
      super.timer.setTimer(1.2,Delegate.create(this,this.cupLanded));
   }
   function cupLanded()
   {
      super.sceneContainer.item1.id = "hit";
      super.sceneContainer.item1.item = this.kirkCoffeeNum;
      super.sceneContainer.item1.funcName = "itemHit";
      super.sceneContainer.item1.onRollOver = _root.useArrow;
      super.sceneContainer.item1.onRelease = Delegate.create(this,this.cupOnRelease);
      super.avatar.completeEvent("backlot_kirkThrewCup");
      _root.takeClick._visible = false;
      super.cameraTarget = this._player;
   }
   function cupOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.sceneContainer.item1._x,super.sceneContainer.item1._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.cupPosition));
   }
   function cupPosition()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
   }
}
