class ToyStore extends NightWatchScene
{
   var _player;
   var base;
   var char;
   var robot;
   var sceneContainer;
   var sharedContent;
   var toyBird;
   var toyBirdNum;
   var toyRobotNum;
   var lightsOn = false;
   var lightCheckOn = false;
   function ToyStore(container, base)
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
      super.baseGround = 532;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Toy Store";
      super.roomNo = 771;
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
      this.sceneContainer.helicopter.init(this.sceneContainer.helicopter.heli);
      this.robot = this.sceneContainer.robot;
      this.toyBird = this.sceneContainer.toyBird;
      this.robot.stop();
      this.robot._visible = false;
      if(this.sharedContent.alertStage == 2)
      {
         this.setupRobot();
      }
      if(!this._player.clip.avatar.checkItem(this.toyBirdNum) && !this._player.clip.avatar.checkEvent("nightwatch_fedSnake"))
      {
         this.toyBird.onRollOver = this.base.useArrow;
         this.toyBird.onRelease = Delegate.create(this,this.toyBirdOnRelease);
      }
      else
      {
         this.toyBird.stop();
         this.toyBird._visible = false;
      }
   }
   function setLightCheck()
   {
      if(!this.lightCheckOn)
      {
         this.sceneContainer.onEnterFrame = Delegate.create(this,this.lightCheckEF);
         this.lightCheckOn = true;
      }
   }
   function lightCheckEF()
   {
      if(this.sceneContainer.train._currentframe < 500 || this.robot._visible || this.toyBird._visible)
      {
         this.lightsOn = true;
      }
      else
      {
         this.lightsOn = false;
      }
      if(this.lightsOn)
      {
         this.sharedContent.darkOverlayMC._visible = false;
      }
      else
      {
         this.sharedContent.darkOverlayMC._visible = true;
      }
   }
   function toyBirdOnRelease()
   {
      this._player.clip.avatar.getItem(this.toyBirdNum);
      _root.pickedItem = this.toyBirdNum;
      _root.popup("getcard.swf");
      this.toyBird.stop();
      this.toyBird._visible = false;
   }
   function setupRobot()
   {
      this.robot._visible = true;
      this.robot.play();
      this.robot.onEnterFrame = Delegate.create(this,this.robotEF);
      if(this.char.avatar.checkItem(this.toyRobotNum))
      {
         this.robot._visible = false;
      }
      else
      {
         this.robot.funcName = "itemHit";
         this.robot.item = this.toyRobotNum;
         this.robot.id = "hit";
         this.robot.getItemFunction = Delegate.create(this,this.sayRobotLine);
         this.robot.onRollOver = _root.useArrow;
         this.robot.onRelease = Delegate.create(this,this.robotOnRelease);
      }
   }
   function sayRobotLine()
   {
      super.timer.setTimer(3,Delegate.create(this,this.robotLine));
   }
   function robotLine()
   {
      this._player.clip.avatar.completeEvent("nightwatch_alert2_sp");
      _root.manualSay(this._player.clip,"This little guy must\nhave been setting off\nthe security lights.");
   }
   function robotEF()
   {
      if(this.robot._xscale > 0)
      {
         if(this.robot._x > 146)
         {
            this.robot._x -= 0.3;
         }
         else
         {
            this.robot._xscale = -100;
         }
      }
      else if(this.robot._x < 1565)
      {
         this.robot._x += 0.3;
      }
      else
      {
         this.robot._xscale = 100;
      }
      if(!this.robot._visible)
      {
         delete this.robot.onEnterFrame;
      }
   }
   function robotOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(this.robot._x,this.robot._y));
   }
   function randRange(min, max)
   {
      var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
      return _loc1_;
   }
}
