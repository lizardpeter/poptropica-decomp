class CoffeshopRight extends BacklotScene
{
   var _npc1;
   var _npc2;
   var _player;
   function CoffeshopRight(container, base)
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
      super.baseGround = 472;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Coffeeshop Right";
      super.roomNo = 787;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._npc1 = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,13806194,4536617,"casual",5,"shadow2",1,"bl_barm","bl_barf","butler",1,"bl_cream","bl_barf",1),[0,0,0,0]);
      this._npc2 = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(1,16506827,4536617,1,2,"rowboatman",1,"sponsor_kk_bully04","farmerboy","butler",1,1,"hyde",1),[0,0,0,0]);
      super.characterManager.load();
      super.sceneContainer.getCoffee = Delegate.create(this,this.getCoffee);
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
      this._npc1.clip.avatar._y = this._npc1.clip.avatarStartY -= 40;
      this._npc1.clip.talkHeight = 140;
      this._npc1.clip.isMasked = true;
      this._npc1.clip.setMask(super.sceneContainer.mask_mc);
      super.sceneContainer.shopName = "Right";
      if(super.avatar.checkItem(this.kirkCoffeeNum))
      {
         this._npc1.clip.interaction = "phrase";
         this._npc1.clip.talkyText = "What can I get you?";
         this._npc1.clip.sayFunction = Delegate.create(this,this.baristaSay2);
         super.sceneContainer.screen.onRollOver = _root.useArrow;
         super.sceneContainer.screen.onRelease = Delegate.create(this,this.screenOnRelease);
      }
      else
      {
         this._npc1.clip.interaction = "phrase";
         this._npc1.clip.talkyText = "What can I get you? Decaf,\nhalf-caf, mega-caf? Latte,\nespresso, latte-espresso?";
         this._npc1.clip.sayFunction = Delegate.create(this,this.baristaSay1);
      }
      if(!super.avatar.checkEvent("backlot_chattedWilly"))
      {
         this._npc2.clip.interaction = "phrase";
         this._npc2.clip.talkyText = "That\'s right. It\'s me,\nWilly Bingleman.";
         this._npc2.clip.sayFunction = Delegate.create(this,this.willySay1);
      }
      else
      {
         this._npc2.clip.interaction = "phrase";
         this._npc2.clip.talkyText = "I can\'t believe you never\nheard of me... Willy Bingleman.";
         super.avatar.completeEvent("backlot_chattedWilly");
      }
      if(super.avatar.checkEvent("backlot_usedBlackHat"))
      {
         this._npc2.clip._visible = false;
      }
      super.sceneContainer.soy_btn.onRollOver = _root.useArrow;
      super.sceneContainer.soy_btn.onRelease = Delegate.create(this,this.soyOnRelease);
      super.sceneContainer.milk_btn.onRollOver = _root.useArrow;
      super.sceneContainer.milk_btn.onRelease = Delegate.create(this,this.milkOnRelease);
      super.sceneContainer.coffeemachine.onRollOver = _root.useArrow;
      super.sceneContainer.coffeemachine.onRelease = Delegate.create(this,this.coffeeMachineOnRelease);
   }
   function soyOnRelease()
   {
      if(super.sceneContainer.soy_mc.isplay == true)
      {
         super.sceneContainer.soy_mc.gotoAndPlay("flow");
      }
      else
      {
         super.sceneContainer.soy_mc.gotoAndPlay(2);
      }
   }
   function milkOnRelease()
   {
      if(super.sceneContainer.milk_mc.isplay == true)
      {
         super.sceneContainer.milk_mc.gotoAndPlay("flow");
      }
      else
      {
         super.sceneContainer.milk_mc.gotoAndPlay(2);
      }
   }
   function coffeeMachineOnRelease()
   {
      super.sceneContainer.coffeemachine.gotoAndPlay(2);
   }
   function baristaSay1()
   {
      delete this._npc1.clip.sayFunction;
      _root.manualSay(this._player.clip,"Nothing for me, thanks.");
   }
   function baristaSay2()
   {
      delete this._npc1.clip.sayFunction;
      _root.takeClick._visible = true;
      _root.manualSay(this._player.clip,"Half-caf leviathan latte-espresso.");
      this._player.clip.sayFunction = Delegate.create(this,this.baristaSay3);
   }
   function baristaSay3()
   {
      delete this._player.clip.sayFunction;
      _root.manualSay(this._npc1.clip,"Oh, sorry, we\'re out of\nlattes. You can order\nsomething else off the menu.");
      this._npc1.clip.sayFunction = Delegate.create(this,this.baristaSay4);
   }
   function baristaSay4()
   {
      delete this._npc1.clip.sayFunction;
      super.popup("Backlot/CoffeePopup.swf",true,true);
      _root.takeClick._visible = false;
      this._npc1.clip.interaction = "phrase";
      this._npc1.clip.talkyText = "What can I get you?";
      this._npc1.clip.sayFunction = Delegate.create(this,this.baristaSay2);
   }
   function willySay1()
   {
      delete this._npc2.clip.sayFunction;
      _root.takeClick._visible = true;
      _root.manualSay(this._player.clip,"...who?");
      this._player.clip.sayFunction = Delegate.create(this,this.willySay2);
   }
   function willySay2()
   {
      delete this._player.clip.sayFunction;
      _root.manualSay(this._npc2.clip,"You know... \"Me no likey!\"");
      this._npc2.clip.action("stomp");
      this._npc2.clip.sayFunction = Delegate.create(this,this.willySay3);
   }
   function willySay3()
   {
      delete this._npc2.clip.sayFunction;
      _root.manualSay(this._player.clip,"I don\'t follow.");
      this._player.clip.sayFunction = Delegate.create(this,this.willySay4);
   }
   function willySay4()
   {
      delete this._player.clip.sayFunction;
      _root.manualSay(this._npc2.clip,"You never saw my big hit,\n\"First-Grade Sourpuss?\"");
      this._npc2.clip.sayFunction = Delegate.create(this,this.willySay5);
   }
   function willySay5()
   {
      delete this._npc2.clip.sayFunction;
      _root.manualSay(this._player.clip,"Sorry, never saw it.");
      this._player.clip.sayFunction = Delegate.create(this,this.willySay6);
   }
   function willySay6()
   {
      delete this._player.clip.sayFunction;
      _root.manualSay(this._npc2.clip,"Someday I\'ll get a serious\nrole again, and then\neveryone will likey me!");
      this._npc2.clip.sayFunction = Delegate.create(this,this.willySay7);
   }
   function willySay7()
   {
      delete this._npc2.clip.sayFunction;
      this._npc2.clip.avatar.head.mouth.gotoAndStop("distressedMom");
      _root.takeClick._visible = false;
      this._npc2.clip.interaction = "phrase";
      this._npc2.clip.talkyText = "I can\'t believe you never\nheard of me... Willy Bingleman.";
      super.avatar.completeEvent("backlot_chattedWilly");
   }
   function screenOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.sceneContainer.screen._x,super.sceneContainer.screen._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.screenOpen));
   }
   function screenOpen()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      super.popup("Backlot/CoffeePopup.swf",true,true);
   }
   function getCoffee()
   {
      _root.savedClose();
      _root.popupClose.btnClose.onRelease();
      _root.takeClick._visible = false;
      if(!super.avatar.checkItem(this.rightCoffeeNum))
      {
         super.avatar.getItem(this.rightCoffeeNum);
      }
      _root.pickedItem = this.rightCoffeeNum;
      _root.popup("getcard.swf");
   }
   function fnUseBlackHat()
   {
      if(Math.abs(this._player.clip._x - this._npc2.clip._x) < 350)
      {
         _root.takeClick._visible = true;
         this._npc2.clip.interaction = "none";
         this._npc2.clip.onPress();
         this._npc2.clip.targetFunction = Delegate.create(this,this.fnNearnpc2);
         return true;
      }
      return false;
   }
   function fnUseWhiteHat()
   {
      if(Math.abs(this._player.clip._x - this._npc2.clip._x) < 350)
      {
         super.base.manualSay(this._player.clip,"I don\'t think he would\nmake a good hero.");
         return true;
      }
      return false;
   }
   function fnNearnpc2()
   {
      super.base.pickedItem = this.blackHatNum;
      super.base.giveTarget = this._npc2.clip;
      super.popup("givecard.swf",false,false,true);
      this._npc2.clip.giveFunction = Delegate.create(this,this.fnGotHat);
   }
   function fnGotHat()
   {
      super.base.closePopup();
      this._npc2.clip.avatar.loadPart("hair","bl_villain");
      this._npc2.clip.interaction = "";
      super.base.manualSay(this._npc2.clip,"At last, a chance to\nshow my dark side!");
      this._npc2.clip.sayFunction = Delegate.create(this,this.fnWalkOff);
   }
   function fnWalkOff()
   {
      this._npc2.moveToPoint(new flash.geom.Point(370,this._npc2.clip._y));
      this._npc2.addEventListener("ReachedPoint",Delegate.create(this,this.fnDoneWalk));
   }
   function fnDoneWalk()
   {
      _root.takeClick._visible = false;
      this._npc2.clip._visible = false;
      super.avatar.completeEvent("backlot_usedBlackHat");
      super.avatar.deleteItem(this.blackHatNum);
   }
}
