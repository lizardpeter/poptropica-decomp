class ToyStore extends NightWatchScene
{
   var lightsOn = false;
   var lightCheckOn = false;
   function ToyStore(container, base) /*: 4 3 2 */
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
      super.__set__baseGround(532);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Toy Store");
      super.__set__roomNo(771);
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
      this.__get__sceneContainer().helicopter.init(this.__get__sceneContainer().helicopter.heli);
      this.robot = this.__get__sceneContainer().robot;
      this.toyBird = this.__get__sceneContainer().toyBird;
      this.robot.stop();
      this.robot._visible = false;
      if(this.sharedContent.alertStage == 2)
      {
         this.setupRobot();
      }
      if(!this._player.__get__clip().avatar.checkItem(this.toyBirdNum) && !this._player.__get__clip().avatar.checkEvent("nightwatch_fedSnake"))
      {
         this.toyBird.onRollOver = this.__get__base().useArrow;
         this.toyBird.onRelease = Delegate.create(this, this.toyBirdOnRelease);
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
         this.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.lightCheckEF);
         this.lightCheckOn = true;
      }
   }
   function lightCheckEF()
   {
      if(this.__get__sceneContainer().train._currentframe < 500 || this.robot._visible || this.toyBird._visible)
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
      this._player.__get__clip().avatar.getItem(this.toyBirdNum);
      _root.pickedItem = this.toyBirdNum;
      _root.popup("getcard.swf");
      this.toyBird.stop();
      this.toyBird._visible = false;
   }
   function setupRobot()
   {
      this.robot._visible = true;
      this.robot.play();
      this.robot.onEnterFrame = Delegate.create(this, this.robotEF);
      if(this.__get__char().avatar.checkItem(this.toyRobotNum))
      {
         this.robot._visible = false;
      }
      else
      {
         this.robot.funcName = "itemHit";
         this.robot.item = this.toyRobotNum;
         this.robot.id = "hit";
         this.robot.getItemFunction = Delegate.create(this, this.sayRobotLine);
         this.robot.onRollOver = _root.useArrow;
         this.robot.onRelease = Delegate.create(this, this.robotOnRelease);
      }
   }
   function sayRobotLine()
   {
      super.__get__timer().setTimer(3, Delegate.create(this, this.robotLine));
   }
   function robotLine()
   {
      this._player.__get__clip().avatar.completeEvent("nightwatch_alert2_sp");
      _root.manualSay(this._player.__get__clip(), "This little guy must\nhave been setting off\nthe security lights.");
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
      this._player.moveToPoint(new flash.geom.Point(this.robot._x, this.robot._y));
   }
   function randRange(min, max)
   {
      var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
      return _loc1_;
   }
}
