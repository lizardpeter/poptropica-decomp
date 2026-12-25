class DigitalDreamscapes extends BacklotScene
{
   var _female;
   var _larry;
   var _male;
   var _player;
   var _tvchar;
   var _baseScale = 0.7;
   var _tvScale = 0.7;
   var _itemNum = 745;
   var _cameraZoom = 1;
   function DigitalDreamscapes(container, base)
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
      _loc3_._visible = false;
      super.baseGround = super.sceneContainer.char._y;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "DigitalDreamscapes";
      super.roomNo = 787;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._male = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,16703704,16106581,"casual",99,"sideburns2","bl_drem","bl_drem","bl_drem","fisherman",1,1,1,1),[0,0,0,0]);
      this._larry = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(1,16441545,10066329,"casual",14,"shadow1b",1,"bl_mocap ","bl_mocap","bl_mocap",1,1,1,1),[90,90,0,0]);
      this._female = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook(0,8150334,0,"open",18,1,1,"bl_dref","bl_dref","finvendor",1,1,1,1),[0,0,0,0]);
      this._tvchar = super.characterManager.addNpc(super.sceneContainer.char4,new entity.character.NpcLook(1,12956873,10066329,"open","bl_tooth","bags","bl_smea",1,"bl_smea","bl_smea",1,1,1,1),[0,0,0,0]);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      this._male.clip._xscale = -100;
      this._male.clip.interaction = "chat";
      this._male.clip.q1 = "This is a movie studio?\nWhere is the crew, the cast?";
      this._male.clip.a1 = "It doesn\'t take a lot of people to\nmake a movie these days. You just need\nthe right computer algorithms.";
      this._male.clip.q2 = "But who writes the stories?";
      this._male.clip.a2 = "Stories? Nobody cares about stories. Film-\nmaking these days is all about marketing!\nIt\'s about putting rear ends in seats!";
      this._male.clip.q3 = "That doesn\'t sound very exciting.";
      this._male.clip.a3 = "Our data indicates that \"Lord of the Witches 5\"\nwill gross 7.1% more overseas than \"Lord of\nthe Witches 4!\" What could be more exciting?";
      this._larry.clip._xscale = -100;
      this._larry.clip.interaction = "phrase";
      this._larry.clip.talkyText = "Acting isn\'t what it used to be. I once\nplayed Hamlet in the park! Now I stand\naround all day in this ridiculous suit.";
      this._larry.clip.startX = this._larry.clip._x;
      this._female.clip._xscale = -100;
      this._female.clip.interaction = "chat";
      this._female.clip.q1 = "What\'s this place?";
      this._female.clip.a1 = "Welcome to the top-grossing\nmovie studio in the world!";
      this._female.clip.q2 = "You make movies?";
      this._female.clip.a2 = "That\'s right: this is where\ndreams are made.";
      this._female.clip.q3 = "What are you working on now?";
      this._female.clip.a3 = "We\'re making \"Lord of the Witches 5: Redemption,\"\nthe sequel to our box-office smash,\n\"Lord of the Witches 4: Retaliation.\"";
      this._tvchar.clip._xscale = -100 * this._tvScale;
      this._tvchar.clip._yscale = 100 * this._tvScale;
      this._tvchar.clip.interaction = "none";
      this._tvchar.clip.startX = this._tvchar.clip._x;
      this._tvchar.clip.needReset = false;
      super.base.nextFrame();
   }
   function init()
   {
      this._tvchar.clip.onRollover = null;
      delete this._tvchar.clip.onRollover;
      delete this._tvchar.clip.onPress;
      var _loc3_;
      if(super.avatar.checkEvent("backlot_usedWhiteHat"))
      {
         this._larry.clip._visible = false;
         this._tvchar.clip._visible = false;
      }
      else
      {
         delete this._tvchar.clip.onEnterFrame;
         this._tvchar.clip.avatar.head.eyes.pupils.gotoAndStop(2);
         _loc3_ = super.base.camera.scene.createEmptyMovieClip("copy",super.base.camera.scene.getNextHighestDepth());
         _loc3_.onEnterFrame = Delegate.create(this,this.fnCopyLarry,this._tvchar.clip);
      }
      super.sceneContainer.chicken1.onRelease = Delegate.create(this,this.fnClickDoll,super.sceneContainer.chicken1);
      super.sceneContainer.chicken2.onRelease = Delegate.create(this,this.fnClickDoll,super.sceneContainer.chicken2);
      super.sceneContainer.chicken3.onRelease = Delegate.create(this,this.fnClickDoll,super.sceneContainer.chicken3);
      super.sceneContainer.chicken1.onRollOver = super.sceneContainer.chicken2.onRollOver = super.sceneContainer.chicken3.onRollOver = super.base.useArrow;
      super.sceneContainer.Camera.onRelease = Delegate.create(this,this.fnClickCamera,super.sceneContainer.Camera);
      super.sceneContainer.Camera.onRollOver = super.base.useArrow;
   }
   function fnCopyLarry(aChar)
   {
      if(aChar.needReset && this._larry.clip.charState != "action")
      {
         aChar.needReset = false;
         aChar.avatar.resetFace();
      }
      var _loc5_ = super.sceneContainer.Camera._currentframe - 1;
      if(super.sceneContainer.Camera._currentframe < 25)
      {
         this._tvScale = this._baseScale + _loc5_ / 24 * (1 - this._baseScale);
      }
      else
      {
         this._tvScale = this._baseScale + (49 - _loc5_) / 24 * (1 - this._baseScale);
      }
      aChar._x = aChar.startX + (this._larry.clip._x - this._larry.clip.startX) * this._tvScale;
      aChar._xscale = this._larry.clip._xscale * this._tvScale;
      aChar._yscale = 100 * this._tvScale;
      super.sceneContainer.tvScreen._xscale = super.sceneContainer.tvScreen._yscale = 100 * this._tvScale;
      aChar.avatar.gotoAndStop(this._larry.clip.avatar._currentframe);
      var _loc3_;
      if(!this._larry.clip.talking && !this._larry.clip.engaged && Math.random() < 0.02 && this._larry.clip.avatar._currentframe < 79)
      {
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
         }
         this._larry.clip.action(_loc3_);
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
      if(Math.abs(this._player.clip._x - this._larry.clip.startX) < 350)
      {
         super.blockInput = true;
         this._larry.clip.targetHor = false;
         this._larry.clip.maxRight = this._larry.clip.maxLeft = this._larry.clip.targetX = this._larry.clip._x;
         this._larry.clip.targetVer = false;
         this._larry.clip.targetY = this._larry.clip._y;
         this._larry.clip.action("stand");
         this._larry.clip.interaction = "none";
         this._larry.clip.onPress();
         this._larry.clip.targetFunction = Delegate.create(this,this.fnNearLarry);
         return true;
      }
      return false;
   }
   function fnUseBlackHat()
   {
      if(Math.abs(this._player.clip._x - this._larry.clip.startX) < 350)
      {
         super.base.manualSay(this._player.clip,"I don\'t think he would\nmake a good villain.");
         return true;
      }
      return false;
   }
   function fnNearLarry()
   {
      super.base.pickedItem = this._itemNum;
      super.base.giveTarget = this._larry.clip;
      super.popup("givecard.swf",false,false,true);
      this._larry.clip.giveFunction = Delegate.create(this,this.fnGotHat);
   }
   function fnGotHat()
   {
      super.base.closePopup();
      this._larry.clip.avatar.loadPart("hair","wwannouncer");
      this._larry.clip.interaction = "";
      super.base.manualSay(this._larry.clip,"Finally, a heroic role!\nNo more of this middle-\nearthiness for me.");
      this._larry.clip.sayFunction = Delegate.create(this,this.fnWalkOff);
   }
   function fnWalkOff()
   {
      this._larry.moveToPoint(new flash.geom.Point(this._larry.clip._x + 600,this._larry.clip._y));
      this._larry.addEventListener("ReachedPoint",Delegate.create(this,this.fnDoneWalk));
   }
   function fnDoneWalk()
   {
      super.blockInput = false;
      this._larry.clip._visible = false;
      this._tvchar.clip._visible = false;
      super.avatar.completeEvent("backlot_usedWhiteHat");
      super.avatar.deleteItem(this._itemNum);
   }
}
