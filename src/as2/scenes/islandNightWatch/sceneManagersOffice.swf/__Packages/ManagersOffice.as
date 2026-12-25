class ManagersOffice extends NightWatchScene
{
   function ManagersOffice(container, base) /*: 4 3 2 */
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
      var _loc3_ = super.__get__sceneContainer().panBoundingBox;
      super.__set__baseGround(546);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Managers Office");
      super.__set__roomNo(769);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      this._blueprint = super.__get__sceneContainer().blueprint;
      this._employeeOfMonth = super.__get__sceneContainer().employeeOfMonth;
      this._blowtorch = super.__get__sceneContainer().blowtorch;
      this._keypad = super.__get__sceneContainer().keypad;
      this._closetSegway = super.__get__sceneContainer().closetSegway;
      utils.ImageUtils.convertToBitmap(this._closetSegway.vectorArt, false);
      if(super.__get__avatar().checkEvent("nightwatch_openedSegwayCloset"))
      {
         this._closetSegway._visible = false;
         this._keypad._visible = false;
      }
      else
      {
         super.__get__sceneContainer().segway._visible = false;
      }
      this.setupClickables();
   }
   function setupClickables()
   {
      this._blueprint.onRollOver = _root.useArrow;
      this._blueprint.onRelease = Delegate.create(this, this.blueprintOnRelease);
      this._keypad.onRollOver = _root.useArrow;
      this._keypad.onRelease = Delegate.create(this, this.keypadOnRelease);
      this._keypad.targetFunction = Delegate.create(this, this.reachKeypad);
      if(super.__get__avatar().checkEvent("nightwatch_canGetBlowtorch"))
      {
         this._employeeOfMonth.onRollOver = _root.useArrow;
         this._employeeOfMonth.onRelease = Delegate.create(this, this.employeeOfMonthOnRelease);
         this._blowtorch.onRollOver = _root.useArrow;
         this._blowtorch.onRelease = Delegate.create(this, this.blowtorchOnRelease);
      }
      if(super.__get__avatar().checkItem(this.blowtorchNum))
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
      this._player.__get__clip().clickClipTarget(this._keypad);
   }
   function reachKeypad()
   {
      if(super.__get__avatar().checkEvent("nightwatch_receivedPasswordList"))
      {
         super.popup("NightWatch/Keypadpopup.swf", true, true, false);
      }
      else
      {
         _root.manualSay(this._player.__get__clip(), "I don't know the password.");
      }
   }
   function blueprintOnRelease()
   {
      super.popup("NightWatch/BlueprintPopup.swf", true, true, false);
   }
   function blowtorchOnRelease()
   {
      this._blowtorch._visible = false;
      super.__get__avatar().getItem(this.blowtorchNum);
      _root.pickedItem = this.blowtorchNum;
      super.popup("getcard.swf");
   }
   function applicationOnRelease()
   {
      super.popup("NightWatch/Applicationpopup.swf", true, true, false);
      if(!super.__get__avatar().checkEvent("nightwatch_sawApplication"))
      {
         _root.closePopupFunction = Delegate.create(this, this.giveApplicationHint);
      }
   }
   function giveApplicationHint()
   {
      this.sharedContent.incomingCallEvent("securityGuard", "secondStore");
      super.__get__avatar().completeEvent("nightwatch_sawApplication");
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
      super.__get__sceneContainer().segway._visible = true;
      super.__get__avatar().completeEvent("nightwatch_openedSegwayCloset");
      super.__get__timer().setTimer(2, Delegate.create(this, this.closeKeypadPopup));
      this._keypad._visible = false;
   }
   function closeKeypadPopup()
   {
      _root.closePopup();
   }
}
