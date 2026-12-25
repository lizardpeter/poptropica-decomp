class CoffeshopLeft extends BacklotScene
{
   var _npc1;
   var _npc2;
   var _npc3;
   var _player;
   function CoffeshopLeft(container, base)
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
      super.roomName = "Coffeeshop Left";
      super.roomNo = 787;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._npc1 = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,13806194,4536617,"casual",5,1,1,"bl_barf","bl_barf","bl_barf",1,"bl_latte","bl_barf",1),[0,0,0,0]);
      this._npc2 = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(1,13806194,16445609,"open",235,1,"explorer","bl_hipm","bl_hipm","egyptarch",1,1,1,1),[0,0,0,0]);
      this._npc3 = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook(1,16441545,5785918,"casual",229,"beardmed4",1,"bl_hipd","wlgoon","edison",1,"paper",1,1),[0,0,0,0]);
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
      this._npc1.clip._xscale = -100;
      this._npc2.clip._xscale = -100;
      super.sceneContainer.shopName = "Left";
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
         this._npc1.clip.talkyText = "Interest you in a fair\ntrade organic coffee today?";
         this._npc1.clip.sayFunction = Delegate.create(this,this.baristaSay1);
      }
      this._npc2.clip.interaction = "phrase";
      this._npc2.clip.talkyText = "My big break is coming any day\nnow. I just missed out on a role\nas \"Surprised Onlooker #3!\"";
      this._npc3.clip.interaction = "phrase";
      this._npc3.clip.talkyText = "I\'m working on a killer original\nscreenplay, \"The Explodo-Squad.\"\nIt\'s like \"Bomb-Bots\" meets\n\"The Robo-Bombers\"-\nbut in outer space!";
      super.sceneContainer.stroller.onRollOver = _root.useArrow;
      super.sceneContainer.stroller.onRelease = Delegate.create(this,this.strollerOnRelease);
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
   function strollerOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.sceneContainer.stroller._x - 35,super.sceneContainer.stroller._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.strollerSay));
   }
   function strollerSay()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      if(this._player.clip._xscale > 0)
      {
         this._player.clip._xscale = - this._player.clip._xscale;
      }
      this._player.clip.avatar.gotoAndPlay("salute");
      _root.showSound("tickle",super.sceneContainer.stroller._x,super.sceneContainer.stroller._y - 100);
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
      _root.manualSay(this._npc1.clip,"Oh, sorry, we\'re out of\nespresso. You can order\nsomething else off the menu.");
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
      if(!super.avatar.checkItem(this.leftCoffeeNum))
      {
         super.avatar.getItem(this.leftCoffeeNum);
      }
      _root.pickedItem = this.leftCoffeeNum;
      _root.popup("getcard.swf");
   }
}
