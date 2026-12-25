class DigitalDreamscapes extends BacklotScene
{
   var _baseScale = 0.7;
   var _tvScale = 0.7;
   var _itemNum = 745;
   var _cameraZoom = 1;
   function DigitalDreamscapes(container, base) /*: 4 3 2 */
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
      _loc3_._visible = false;
      super.__set__baseGround(super.__get__sceneContainer().char._y);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("DigitalDreamscapes");
      super.__set__roomNo(787);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._male = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 16703704, 16106581, "casual", 99, "sideburns2", "bl_drem", "bl_drem", "bl_drem", "fisherman", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._larry = super.__get__characterManager().addNpc(super.__get__sceneContainer().char2, new entity.character.NpcLook(1, 16441545, 10066329, "casual", 14, "shadow1b", 1, "bl_mocap ", "bl_mocap", "bl_mocap", 1, 1, 1, 1), [90, 90, 0, 0]);
      this._female = super.__get__characterManager().addNpc(super.__get__sceneContainer().char3, new entity.character.NpcLook(0, 8150334, 0, "open", 18, 1, 1, "bl_dref", "bl_dref", "finvendor", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._tvchar = super.__get__characterManager().addNpc(super.__get__sceneContainer().char4, new entity.character.NpcLook(1, 12956873, 10066329, "open", "bl_tooth", "bags", "bl_smea", 1, "bl_smea", "bl_smea", 1, 1, 1, 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      this._male.__get__clip()._xscale = -100;
      this._male.__get__clip().interaction = "chat";
      this._male.__get__clip().q1 = "This is a movie studio?\nWhere is the crew, the cast?";
      this._male.__get__clip().a1 = "It doesn't take a lot of people to\nmake a movie these days. You just need\nthe right computer algorithms.";
      this._male.__get__clip().q2 = "But who writes the stories?";
      this._male.__get__clip().a2 = "Stories? Nobody cares about stories. Film-\nmaking these days is all about marketing!\nIt's about putting rear ends in seats!";
      this._male.__get__clip().q3 = "That doesn't sound very exciting.";
      this._male.__get__clip().a3 = "Our data indicates that \"Lord of the Witches 5\"\nwill gross 7.1% more overseas than \"Lord of\nthe Witches 4!\" What could be more exciting?";
      this._larry.__get__clip()._xscale = -100;
      this._larry.__get__clip().interaction = "phrase";
      this._larry.__get__clip().talkyText = "Acting isn't what it used to be. I once\nplayed Hamlet in the park! Now I stand\naround all day in this ridiculous suit.";
      this._larry.__get__clip().startX = this._larry.__get__clip()._x;
      this._female.__get__clip()._xscale = -100;
      this._female.__get__clip().interaction = "chat";
      this._female.__get__clip().q1 = "What's this place?";
      this._female.__get__clip().a1 = "Welcome to the top-grossing\nmovie studio in the world!";
      this._female.__get__clip().q2 = "You make movies?";
      this._female.__get__clip().a2 = "That's right: this is where\ndreams are made.";
      this._female.__get__clip().q3 = "What are you working on now?";
      this._female.__get__clip().a3 = "We're making \"Lord of the Witches 5: Redemption,\"\nthe sequel to our box-office smash,\n\"Lord of the Witches 4: Retaliation.\"";
      this._tvchar.__get__clip()._xscale = -100 * this._tvScale;
      this._tvchar.__get__clip()._yscale = 100 * this._tvScale;
      this._tvchar.__get__clip().interaction = "none";
      this._tvchar.__get__clip().startX = this._tvchar.__get__clip()._x;
      this._tvchar.__get__clip().needReset = false;
      super.__get__base().nextFrame();
   }
   function init()
   {
      this._tvchar.__get__clip().onRollover = null;
      delete this._tvchar.__get__clip().onRollover;
      delete this._tvchar.__get__clip().onPress;
      if(super.__get__avatar().checkEvent("backlot_usedWhiteHat"))
      {
         this._larry.__get__clip()._visible = false;
         this._tvchar.__get__clip()._visible = false;
      }
      else
      {
         delete this._tvchar.__get__clip().onEnterFrame;
         this._tvchar.__get__clip().avatar.head.eyes.pupils.gotoAndStop(2);
         _loc3_ = super.__get__base().camera.scene.createEmptyMovieClip("copy", super.__get__base().camera.scene.getNextHighestDepth());
         _loc3_.onEnterFrame = Delegate.create(this, this.fnCopyLarry, this._tvchar.__get__clip());
      }
      super.__get__sceneContainer().chicken1.onRelease = Delegate.create(this, this.fnClickDoll, super.__get__sceneContainer().chicken1);
      super.__get__sceneContainer().chicken2.onRelease = Delegate.create(this, this.fnClickDoll, super.__get__sceneContainer().chicken2);
      super.__get__sceneContainer().chicken3.onRelease = Delegate.create(this, this.fnClickDoll, super.__get__sceneContainer().chicken3);
      super.__get__sceneContainer().chicken1.onRollOver = super.__get__sceneContainer().chicken2.onRollOver = super.__get__sceneContainer().chicken3.onRollOver = super.__get__base().useArrow;
      super.__get__sceneContainer().Camera.onRelease = Delegate.create(this, this.fnClickCamera, super.__get__sceneContainer().Camera);
      super.__get__sceneContainer().Camera.onRollOver = super.__get__base().useArrow;
   }
   function fnCopyLarry(aChar)
   {
      if(aChar.needReset && this._larry.__get__clip().charState != "action")
      {
         aChar.needReset = false;
         aChar.avatar.resetFace();
      }
      var _loc5_ = super.__get__sceneContainer().Camera._currentframe - 1;
      if(super.__get__sceneContainer().Camera._currentframe < 25)
      {
         this._tvScale = this._baseScale + _loc5_ / 24 * (1 - this._baseScale);
      }
      else
      {
         this._tvScale = this._baseScale + (49 - _loc5_) / 24 * (1 - this._baseScale);
      }
      aChar._x = aChar.startX + (this._larry.__get__clip()._x - this._larry.__get__clip().startX) * this._tvScale;
      aChar._xscale = this._larry.__get__clip()._xscale * this._tvScale;
      aChar._yscale = 100 * this._tvScale;
      super.__get__sceneContainer().tvScreen._xscale = super.__get__sceneContainer().tvScreen._yscale = 100 * this._tvScale;
      aChar.avatar.gotoAndStop(this._larry.__get__clip().avatar._currentframe);
      if(!this._larry.__get__clip().talking && !this._larry.__get__clip().engaged && Math.random() < 0.02 && this._larry.__get__clip().avatar._currentframe < 79)
      {
         _loc3_ = undefined;
         switch(Math.floor(Math.random() * 8))
         {
            case 0:
               _loc3_ = "proud";
               break;
            case 1:
               _loc3_ = "angry";
               break;
            case 2:
               _loc3_ = "laugh";
               break;
            case 3:
               _loc3_ = "stomp";
               break;
            case 4:
               _loc3_ = "grief";
               break;
            case 5:
               _loc3_ = "cry";
               break;
            case 6:
               _loc3_ = "salute";
               break;
            case 7:
               _loc3_ = "wave";
               break;
         }
         this._larry.__get__clip().action(_loc3_);
         aChar.action(_loc3_);
         aChar.needReset = true;
      }
   }
   function fnClickDoll(aClip)
   {
      aClip.chicken.gotoAndPlay(2);
      aClip.text.gotoAndPlay(2);
   }
   function fnClickCamera(aClip)
   {
      this._cameraZoom = 1 - this._cameraZoom;
      aClip.gotoAndPlay("camera" + this._cameraZoom);
   }
   function fnUseWhiteHat()
   {
      if(Math.abs(this._player.__get__clip()._x - this._larry.__get__clip().startX) < 350)
      {
         super.__set__blockInput(true);
         this._larry.__get__clip().targetHor = false;
         this._larry.__get__clip().maxRight = this._larry.__get__clip().maxLeft = this._larry.__get__clip().targetX = this._larry.__get__clip()._x;
         this._larry.__get__clip().targetVer = false;
         this._larry.__get__clip().targetY = this._larry.__get__clip()._y;
         this._larry.__get__clip().action("stand");
         this._larry.__get__clip().interaction = "none";
         this._larry.__get__clip().onPress();
         this._larry.__get__clip().targetFunction = Delegate.create(this, this.fnNearLarry);
         return true;
      }
      else
      {
         return false;
      }
   }
   function fnUseBlackHat()
   {
      if(Math.abs(this._player.__get__clip()._x - this._larry.__get__clip().startX) < 350)
      {
         super.__get__base().manualSay(this._player.__get__clip(), "I don't think he would\nmake a good villain.");
         return true;
      }
      else
      {
         return false;
      }
   }
   function fnNearLarry()
   {
      super.__get__base().pickedItem = this._itemNum;
      super.__get__base().giveTarget = this._larry.clip;
      super.popup("givecard.swf", false, false, true);
      this._larry.__get__clip().giveFunction = Delegate.create(this, this.fnGotHat);
   }
   function fnGotHat()
   {
      super.__get__base().closePopup();
      this._larry.__get__clip().avatar.loadPart("hair", "wwannouncer");
      this._larry.__get__clip().interaction = "";
      super.__get__base().manualSay(this._larry.__get__clip(), "Finally, a heroic role!\nNo more of this middle-\nearthiness for me.");
      this._larry.__get__clip().sayFunction = Delegate.create(this, this.fnWalkOff);
   }
   function fnWalkOff()
   {
      this._larry.moveToPoint(new flash.geom.Point(this._larry.__get__clip()._x + 600, this._larry.__get__clip()._y));
      this._larry.addEventListener("ReachedPoint", Delegate.create(this, this.fnDoneWalk));
   }
   function fnDoneWalk()
   {
      super.__set__blockInput(false);
      this._larry.__get__clip()._visible = false;
      this._tvchar.__get__clip()._visible = false;
      super.__get__avatar().completeEvent("backlot_usedWhiteHat");
      super.__get__avatar().deleteItem(this._itemNum);
   }
}
