class ManagersOffice extends NightWatchScene
{
   var _blowtorch;
   var _blueprint;
   var _closetSegway;
   var _employeeOfMonth;
   var _keypad;
   var _player;
   var blowtorchNum;
   var sharedContent;
   function ManagersOffice(container, base)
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
      super.baseGround = 546;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Managers Office";
      super.roomNo = 769;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
      this._blueprint = super.sceneContainer.blueprint;
      this._employeeOfMonth = super.sceneContainer.employeeOfMonth;
      this._blowtorch = super.sceneContainer.blowtorch;
      this._keypad = super.sceneContainer.keypad;
      this._closetSegway = super.sceneContainer.closetSegway;
      utils.ImageUtils.convertToBitmap(this._closetSegway.vectorArt,false);
      if(super.avatar.checkEvent("nightwatch_openedSegwayCloset"))
      {
         this._closetSegway._visible = false;
         this._keypad._visible = false;
      }
      else
      {
         super.sceneContainer.segway._visible = false;
      }
      this.setupClickables();
   }
   function setupClickables()
   {
      this._blueprint.onRollOver = _root.useArrow;
      this._blueprint.onRelease = Delegate.create(this,this.blueprintOnRelease);
      this._keypad.onRollOver = _root.useArrow;
      this._keypad.onRelease = Delegate.create(this,this.keypadOnRelease);
      this._keypad.targetFunction = Delegate.create(this,this.reachKeypad);
      if(super.avatar.checkEvent("nightwatch_canGetBlowtorch"))
      {
         this._employeeOfMonth.onRollOver = _root.useArrow;
         this._employeeOfMonth.onRelease = Delegate.create(this,this.employeeOfMonthOnRelease);
         this._blowtorch.onRollOver = _root.useArrow;
         this._blowtorch.onRelease = Delegate.create(this,this.blowtorchOnRelease);
      }
      if(super.avatar.checkItem(this.blowtorchNum))
      {
         this._blowtorch._visible = false;
      }
   }
   function employeeOfMonthOnRelease()
   {
      this._employeeOfMonth.play();
      delete this._employeeOfMonth.onRelease;
      delete this._employeeOfMonth.onRollOver;
   }
   function keypadOnRelease()
   {
      this._player.clip.clickClipTarget(this._keypad);
   }
   function reachKeypad()
   {
      if(super.avatar.checkEvent("nightwatch_receivedPasswordList"))
      {
         super.popup("NightWatch/Keypadpopup.swf",true,true,false);
      }
      else
      {
         _root.manualSay(this._player.clip,"I don\'t know the password.");
      }
   }
   function blueprintOnRelease()
   {
      super.popup("NightWatch/BlueprintPopup.swf",true,true,false);
   }
   function blowtorchOnRelease()
   {
      this._blowtorch._visible = false;
      super.avatar.getItem(this.blowtorchNum);
      _root.pickedItem = this.blowtorchNum;
      super.popup("getcard.swf");
   }
   function applicationOnRelease()
   {
      super.popup("NightWatch/Applicationpopup.swf",true,true,false);
      if(!super.avatar.checkEvent("nightwatch_sawApplication"))
      {
         _root.closePopupFunction = Delegate.create(this,this.giveApplicationHint);
      }
   }
   function giveApplicationHint()
   {
      this.sharedContent.incomingCallEvent("securityGuard","secondStore");
      super.avatar.completeEvent("nightwatch_sawApplication");
      delete _root.closePopupFunction;
   }
   function randRange(min, max)
   {
      var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
      return _loc1_;
   }
   function openSegwayCloset()
   {
      this._closetSegway._visible = false;
      super.sceneContainer.segway._visible = true;
      super.avatar.completeEvent("nightwatch_openedSegwayCloset");
      super.timer.setTimer(2,Delegate.create(this,this.closeKeypadPopup));
      this._keypad._visible = false;
   }
   function closeKeypadPopup()
   {
      _root.closePopup();
   }
}
