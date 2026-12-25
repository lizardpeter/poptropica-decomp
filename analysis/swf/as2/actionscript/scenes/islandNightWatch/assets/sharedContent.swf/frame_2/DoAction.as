function loadSmartPhone()
{
   function movieLoaded(mc)
   {
      loader.removeListener(listener);
      delete loader;
      delete this.onLoadInit;
      smartPhone._visible = false;
      checkSmartPhone();
   }
   var loader = new MovieClipLoader();
   var listener = new Object();
   loader.addListener(listener);
   listener.onLoadInit = movieLoaded;
   smartPhone = _root.createEmptyMovieClip("smartPhoneMC",_root.navDepth + 10);
   smartPhone.cacheAsBitmap = true;
   loader.loadClip("scenes/islandNightWatch/smartPhone.swf",smartPhone);
}
function checkSmartPhone()
{
   if(_parent.char.avatar.checkItem(725) == true)
   {
      _root.trc("Show Smartphone!");
      smartPhone._visible = true;
      if(!_root.camera.scene.char.avatar.checkEvent("nightwatch_viewedPhone"))
      {
         incomingCallEvent("securityGuard","foundPhone");
      }
   }
   else
   {
      _root.trc("Hide Smartphone!");
   }
}
function incomingCallEvent($who, $event)
{
   _root.trc("INCOMING CALL EVENT: " + $who + " : " + $event);
   if(_parent.char.avatar.checkItem(725) == true)
   {
      smartPhone.phone.ring($who,$event);
   }
}
function incomingAlertEvent($alertNum)
{
   _root.trc("INCOMING ALERT EVENT: " + $alertNum);
   if(_parent.char.avatar.checkItem(725) == true)
   {
      smartPhone.phone.alert($alertNum);
   }
}
function setAlertStage()
{
   alertStage = -1;
   i = 0;
   while(i <= 7)
   {
      curEvent = "nightwatch_alert" + i;
      if(char.avatar.checkEvent(curEvent))
      {
         alertStage = i;
      }
      i++;
   }
   switch(alertStage)
   {
      case 0:
         if(_root.desc == "MallRight" && char.avatar.checkItem(phoneNum))
         {
            setPhoneAlert(1);
         }
         break;
      case 1:
         if(_root.desc == "MallMiddle" && char.avatar.checkEvent("nightwatch_openedSafe"))
         {
            setPhoneAlert(2);
         }
         break;
      case 2:
         if(_root.desc == "MallMiddle" && char.avatar.checkItem(toyRobotNum))
         {
            setPhoneAlert(3);
         }
         break;
      case 3:
         if(_root.desc == "MallRight" && char.avatar.checkEvent("nightwatch_sawTanningLady"))
         {
            setPhoneAlert(4);
         }
         break;
      case 4:
         if(_root.desc == "MallMiddle" && char.avatar.checkEvent("nightwatch_sawThiefInCamera"))
         {
            setPhoneAlert(5);
         }
         break;
      case 5:
         if((_root.desc == "MallRight" || _root.desc == "MallLeft") && char.avatar.checkEvent("nightwatch_fedSnake"))
         {
            setPhoneAlert(6);
         }
         break;
      case 6:
         if((_root.desc == "MallRight" || _root.desc == "MallLeft") && char.avatar.checkEvent("nightwatch_fooledByThief"))
         {
            setPhoneAlert(7);
         }
      default:
         return;
   }
}
function setPhoneAlert(alertNum)
{
   _root.trc("phone alert " + alertNum);
   createEmptyMovieClip("phoneAlertWaiter",getNextHighestDepth());
   phoneAlertWaiter.wait = 0;
   phoneAlertWaiter.alertNum = alertNum;
   phoneAlertWaiter.onEnterFrame = function()
   {
      if(_root.sceneIsVisible && smartPhone._currentframe == 1)
      {
         this.wait++;
      }
      if(this.wait > 60)
      {
         delete this.onEnterFrame;
         incomingAlertEvent(this.alertNum);
      }
   };
}
function bonusCheck()
{
   var checker = this.createEmptyMovieClip("bonusLdr",this.getNextHighestDepth());
   checker.onEnterFrame = function()
   {
      if(char.loadingFinished != true)
      {
         return undefined;
      }
      delete checker.onEnterFrame;
      if(char.avatar.checkEvent("nightwatch_startedBonusQuest") && !char.avatar.checkEvent("nightwatch_completedBonusQuest"))
      {
         preloadBonus();
      }
      checker.removeMovieClip();
   };
}
function loadBonusQuest()
{
}
function preloadBonus()
{
   this.bonusClip = _root.createEmptyMovieClip("nwBonusQuest",_root.getNextHighestDepth());
   bonusClip.loadMovie("scenes/islandNightWatch/assets/bonusQuest.swf");
}
function loadSegway()
{
   segwayDepth = char.getDepth() - 1;
   segway = scene.createEmptyMovieClip("segway",segwayDepth);
   segway.loadMovie("scenes/islandNightWatch/assets/segway.swf");
   onEnterFrame = function()
   {
      if(segway.loadingFinished)
      {
         _parent.sharedContentLoaded();
         onEnterFrame = function()
         {
            if(char.loadingFinished)
            {
               checkMembership();
               checkSegway();
               setAlertStage();
               setEscalators();
               setMotionLights();
               loadSmartPhone();
               onEnterFrame = function()
               {
                  if(_root.sceneIsVisible)
                  {
                     delete onEnterFrame;
                     checkApplyingState();
                  }
               };
            }
         };
      }
   };
}
function checkSegway()
{
   cookie = char.avatar.FunBrain_so.data;
   if(cookie.segwayScene == undefined || cookie.segwayX == undefined || cookie.segwayY == undefined)
   {
      if(char.avatar.checkEvent("nightwatch_gotJob"))
      {
         cookie.segwayScene = "ManagersOffice";
         cookie.segwayX = 450;
         cookie.segwayY = 546;
         cookie.segwayEntered = false;
      }
      else
      {
         cookie.segwayScene = "MallMiddle";
         cookie.segwayX = 1306;
         cookie.segwayY = 1724;
         cookie.segwayEntered = false;
      }
   }
   if(cookie.segwayEntered == undefined)
   {
      cookie.segwayEntered = char.avatar.checkEvent("nightwatch_ridingSegway");
   }
   if(!char.avatar.checkEvent("nightwatch_alert7") && _root.desc != "NightWatchCommon" && (_root.desc == cookie.segwayScene || cookie.segwayEntered))
   {
      segway.init();
   }
   else
   {
      segway._visible = false;
   }
}
function setEscalators()
{
   if(_root.desc.substr(0,4) == "Mall")
   {
      elevatorMusic.loadSound("scenes/islandNightWatch/assets/elevatorMusic.mp3",false);
      i = 1;
      while(i <= 2)
      {
         curEsc = scene["escalator" + i];
         if(curEsc.flipped)
         {
            curEsc._xscale = -100;
         }
         _root.convertToBitmap(scene["escalator" + i],false);
         curEsc = scene["escalator" + i];
         curEsc.offsetY = curEsc._y + curEsc._height - 30;
         curEsc.riseHit = scene["escalatorRise" + i];
         curEsc.baseHit = scene["escalatorBase" + i];
         curEsc.riseHit.speed = curEsc.baseHit.speed = -2;
         curEsc.onEnterFrame = udpateEscalator;
         i++;
      }
      i = 1;
      while(i <= 3)
      {
         curDoors = scene["elevatorDoors" + i];
         curDoors.myLevel = i;
         _root.convertToBitmap(curDoors.door1,false);
         _root.convertToBitmap(curDoors.door2,false);
         curDoors.door1.startX = curDoors.door1._x;
         curDoors.door2.startX = curDoors.door2._x;
         curDoors.openAmount = 70;
         btnUp = scene["elevatorBtnUp" + i];
         btnDown = scene["elevatorBtnDown" + i];
         btnUp.onRollOver = btnDown.onRollOver = _root.useArrow;
         btnUp.myLevel = btnDown.myLevel = i;
         btnUp.targetLevel = i + 1;
         btnDown.targetLevel = i - 1;
         btnUp.onRelease = btnDown.onRelease = clickElevatorButton;
         i++;
      }
      elev = scene.elevator;
      _root.convertToBitmap(elev.vectorArt,false);
      elev.curLevel = 1;
      if(_root.desc == "MallLeft")
      {
         elev.levelsArray = [1910,1331,757];
      }
      else
      {
         elev.levelsArray = [1900,1320,747];
      }
      elev.targetY = elev.levelsArray[elev.curLevel - 1];
      elev.depthClip = scene.elevatorDepthClip;
      elev.depthClip._visible = false;
      elev.backDepth = elev.depthClip.getDepth();
      elev.hit = scene.elevatorHit;
      elev.hit.id = null;
      elev.maxSpeed = 4;
      elev.clickArea.onRollOver = _root.exitClickRollOver;
      elev.clickArea.angle = 360;
      elev.clickArea.labelText = "ENTER";
      elev.clickArea.onRelease = clickElevator;
      elev.clickArea._visible = false;
      elev.targetFunction = enterElevator;
   }
}
function udpateEscalator()
{
   if(char.getDepth() == elev.backDepth)
   {
      return undefined;
   }
   if((char.currentHit == this.riseHit || char.currentHit == this.baseHit) && this.getDepth() < char.getDepth())
   {
      this.swapDepths(char);
   }
   else if(char.currentHit != this.riseHit && char.currentHit != this.baseHit && this.getDepth() > char.getDepth())
   {
      this.swapDepths(char);
   }
}
function clickElevatorButton()
{
   elev.clickArea._visible = false;
   curBtn.gotoAndStop(1);
   curBtn = this;
   curBtn.gotoAndStop(2);
   elev.targetY = elev.levelsArray[curBtn.myLevel - 1];
   elev.maxSpeed = 10;
   elev.onEnterFrame = moveElevator;
   elevatorReachedTarget = function()
   {
      openElevatorDoors(scene["elevatorDoors" + curBtn.myLevel]);
   };
   doorsAreOpen = makeElevatorClickable;
}
function makeElevatorClickable()
{
   elev.clickArea._visible = true;
}
function clickElevator()
{
   char.clickClipTarget(elev);
   elev.hit.id = "hit";
}
function enterElevator()
{
   curBtn.gotoAndStop(1);
   elev.clickArea._visible = false;
   elev.charStartDepth = char.getDepth();
   char.swapDepths(elev.backDepth);
   _root.takeClick._visible = true;
   elev.targetY = elev.levelsArray[curBtn.targetLevel - 1];
   elev.maxSpeed = 4;
   elev.onEnterFrame = moveElevator;
   closeElevatorDoors(scene["elevatorDoors" + curBtn.myLevel]);
   elevatorReachedTarget = function()
   {
      openElevatorDoors(scene["elevatorDoors" + curBtn.targetLevel]);
   };
   doorsAreOpen = exitElevator;
   elevatorMusic.start();
}
function openElevatorDoors(clip)
{
   clip.onEnterFrame = moveDoorsOpen;
}
function closeElevatorDoors(clip)
{
   clip.onEnterFrame = moveDoorsClosed;
}
function moveDoorsOpen()
{
   this.door1.dx = Math.max((this.door1.startX - this.openAmount - this.door1._x) / 2,-5);
   this.door2.dx = Math.min((this.door2.startX + this.openAmount - this.door2._x) / 2,5);
   this.door1._x += this.door1.dx;
   this.door2._x += this.door2.dx;
   if(this.door2.dx < 0.1)
   {
      delete this.onEnterFrame;
      this.door1._x = this.door1.startX - this.openAmount;
      this.door2._x = this.door2.startX + this.openAmount;
      doorsAreOpen();
   }
}
function moveDoorsClosed()
{
   this.door1.dx = Math.min((this.door1.startX - this.door1._x) / 2,5);
   this.door2.dx = Math.max((this.door2.startX - this.door2._x) / 2,-5);
   this.door1._x += this.door1.dx;
   this.door2._x += this.door2.dx;
   if(this.door1.dx < 0.1)
   {
      delete this.onEnterFrame;
      this.door1._x = this.door1.startX;
      this.door2._x = this.door2.startX;
   }
}
function moveElevator()
{
   this.dy = (this.targetY - this._y) / 4;
   if(this.dy > this.maxSpeed)
   {
      this.dy = this.maxSpeed;
   }
   else if(this.dy < - this.maxSpeed)
   {
      this.dy = - this.maxSpeed;
   }
   if(Math.abs(this.dy) < 0.1)
   {
      delete this.onEnterFrame;
      this._y = this.targetY;
      elevatorReachedTarget();
   }
   this._y += this.dy;
   this.hit._y = this._y;
}
function exitElevator()
{
   elev.hit.id = null;
   char.platformOff();
   char.swapDepths(elev.charStartDepth);
   _root.takeClick._visible = false;
   closeElevatorDoors(scene["elevatorDoors" + curBtn.targetLevel]);
}
function setMotionLights()
{
   if(_root.desc == "NightWatchMain" || _root.desc == "ParkingLot" || _root.desc == "NightWatchCommon" || _root.desc == "AdGroundH28" || _root.desc == "Vent" || _root.desc == "MallMiddle" || _root.desc == "MallLeft" || _root.desc == "MallRight" || _root.desc == "SecurityOffice" || _root.desc == "ManagersOffice")
   {
      return undefined;
   }
   trace("!!!!!!!!!!!!!!!!!!setMotionLights!");
   overlayLayerMC = scene.createEmptyMovieClip("overlayLayerMC",scene.getNextHighestDepth());
   darkOverlayMC = overlayLayerMC.createEmptyMovieClip("darkOverlay",overlayLayerMC.getNextHighestDepth());
   overlayLightsMC = overlayLayerMC.createEmptyMovieClip("overlayLights",overlayLayerMC.getNextHighestDepth());
   overlayLayerMC.blendMode = 2;
   overlayLightsMC.blendMode = 12;
   darkOverlayMC.padding = 50;
   darkOverlayMC.lightWait = 0;
   darkOverlayMC.darkWait = 0;
   darkOverlayMC.targetAlpha = darkOverlayMC._alpha = 100;
   darkOverlayMC.enteringScene = true;
   darkOverlayMC.lineStyle(1,0,0);
   darkOverlayMC.beginFill(0,85);
   darkOverlayMC.moveTo(- darkOverlayMC.padding,- darkOverlayMC.padding);
   darkOverlayMC.lineTo(gameWidth + darkOverlayMC.padding,- darkOverlayMC.padding);
   darkOverlayMC.lineTo(gameWidth + darkOverlayMC.padding,gameHeight + darkOverlayMC.padding);
   darkOverlayMC.lineTo(- darkOverlayMC.padding,gameHeight + darkOverlayMC.padding);
   darkOverlayMC.endFill();
   darkOverlayMC.onEnterFrame = updateDarkOverlay;
}
function controlLights()
{
   darkOverlayMC.onEnterFrame = updateLightControl;
}
function updateLightControl()
{
   this._x = - _root.camera._x;
   this._y = - _root.camera._y;
   this._alpha += (this.targetAlpha - this._alpha) / 2;
   var _loc3_ = scene.nw_getLightState();
   if(_loc3_ == 1)
   {
      this.targetAlpha = 0;
   }
   else if(_loc3_ == 0)
   {
      this.targetAlpha = 100;
      this.lightWait = 0;
   }
   else if(char.speed != 0 || char.vSpeed != 0 || this.enteringScene)
   {
      this.darkWait = 0;
      this.lightWait++;
      if(this.lightWait < 20)
      {
         if(Math.random() < 0.5)
         {
            this.targetAlpha = Math.random() * 100;
         }
      }
      else
      {
         this.enteringScene = false;
         this.targetAlpha = 0;
      }
   }
   else
   {
      this.darkWait++;
      if(this.darkWait > 155)
      {
         this.targetAlpha = 100;
         this.lightWait = 0;
      }
      else
      {
         this.targetAlpha = 0;
      }
   }
}
function updateDarkOverlay()
{
   this._x = - _root.camera._x;
   this._y = - _root.camera._y;
   this._alpha += (this.targetAlpha - this._alpha) / 2;
   if(!_root.sceneIsVisible)
   {
      return undefined;
   }
   if(!forceLightsOff && (char.speed != 0 || char.vSpeed != 0 || this.enteringScene || _root.takeClick._visible || char.talking || scene.pausedGame || smartPhone._currentframe != 1))
   {
      this.darkWait = 0;
      this.lightWait++;
      if(this.lightWait < 20)
      {
         if(Math.random() < 0.5)
         {
            this.targetAlpha = Math.random() * 100;
         }
      }
      else
      {
         this.enteringScene = false;
         this.targetAlpha = 0;
      }
   }
   else
   {
      this.darkWait++;
      if(this.darkWait > 155 || forceLightsOff)
      {
         this.targetAlpha = 100;
         this.lightWait = 0;
      }
      else
      {
         this.targetAlpha = 0;
      }
   }
}
function checkApplyingState()
{
   if(_root.desc.substr(0,4) == "Mall" && !char.avatar.checkEvent("nightwatch_gotJob"))
   {
      for(p in scene)
      {
         curClickCheck = scene[p];
         if(!(curClickCheck.isPlayer || curClickCheck == scene.bg || curClickCheck == segway || curClickCheck._name.substr(0,8) == "elevator" || curClickCheck == scene.leftExit || curClickCheck == scene.rightExit || curClickCheck == scene.securityExit))
         {
            if(curClickCheck.onPress != undefined || curClickCheck.onRelease != undefined)
            {
               delete curClickCheck.onPress;
               delete curClickCheck.onRelease;
               delete curClickCheck.onRollOver;
            }
         }
      }
   }
}
function loadSecurityCart()
{
   securityCart = scene.securityCartContainer.createEmptyMovieClip("securityCart",1);
   cart = securityCart.createEmptyMovieClip("cart",1);
   cart.loadMovie("scenes/islandNightWatch/assets/policeCart.swf");
   securityCart.onEnterFrame = function()
   {
      var _loc2_;
      if(this.cart.loadingFinished)
      {
         scene.securityCartLoaded();
         scene.securityCartContainer._visible = true;
         this.pointsArray = new Array();
         _loc2_ = 0;
         while(this._parent["pt" + _loc2_] != undefined)
         {
            this.pointsArray.push(this._parent["pt" + _loc2_]);
            this._parent["pt" + _loc2_]._visible = false;
            _loc2_ = _loc2_ + 1;
         }
         this.maxV = 20;
         this.maxA = 2;
         this.r = 0;
         this.vr = 0;
         this.vx = 0;
         this.vy = 0;
         this.ax = 0;
         this.ay = 1.5;
         this.targetPtNum = 0;
         this.targetPt = this.pointsArray[this.targetPtNum];
         this._x = this.targetPt._x;
         this._y = this.targetPt._y;
         getNextSecurityCartPoint();
         this.onEnterFrame = updateSecurityCart;
      }
   };
}
function updateSecurityCart()
{
   this.ground = this.targetPt._y + (this.lastPt._y - this.targetPt._y) * (this._x - this.targetPt._x) / (this.lastPt._x - this.targetPt._x);
   this.ax = (this.targetPt._x - this._x) / 10;
   if(this.ax > this.maxA)
   {
      this.ax = this.maxA;
   }
   else if(this.ax < - this.maxA)
   {
      this.ax = - this.maxA;
   }
   this.vx += this.ax;
   if(this.vx > this.maxV)
   {
      this.vx = this.maxV;
   }
   else if(this.vx < - this.maxV)
   {
      this.vx = - this.maxV;
   }
   this.dir = 2 * (this.ax <= 0) - 1;
   this.vy += this.ay;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y >= this.ground)
   {
      this._y = this.ground;
      if(this.vy > 0)
      {
         this.vy *= -0.1;
      }
   }
   if(this.dir > 0)
   {
      this.targetR = this.targetRotation - 180;
   }
   else
   {
      this.targetR = this.targetRotation;
   }
   if(this.targetR > 180)
   {
      this.targetR -= 360;
   }
   else if(this.targetR < -180)
   {
      this.targetR += 360;
   }
   this.vr = (this.targetR - this.r) / 8;
   this.r += this.vr;
   this._rotation = this.r;
   this.cart._xscale = 100 * this.dir;
   if(Math.abs(this._x - this.targetPt._x) <= this.maxV / 2)
   {
      if(this.targetPt.vy != undefined)
      {
         this.vy = this.targetPt.vy;
      }
      if(this.targetPt.targetFunction != undefined)
      {
         this.targetPt.targetFunction();
      }
      getNextSecurityCartPoint();
   }
   if(!char.hurting && !cookie.segwayEntered && this.hitTest(char.hit))
   {
      char.hitChar(-10,-20,this.vx,"whack");
   }
}
function getNextSecurityCartPoint()
{
   securityCart.lastPt = securityCart.targetPt;
   securityCart.targetPtNum++;
   if(securityCart.targetPtNum >= securityCart.pointsArray.length)
   {
      securityCart.targetPtNum = 0;
   }
   securityCart.targetPt = securityCart.pointsArray[securityCart.targetPtNum];
   securityCart.targetRotation = 180 * Math.atan2(securityCart.targetPt._y - securityCart.lastPt._y,securityCart.targetPt._x - securityCart.lastPt._x) / 3.141592653589793;
}
var smartPhone;
camera = _parent._parent;
scene = _parent;
char = _parent.char;
gameWidth = 640;
gameHeight = 480;
var overlayLightsMC;
var darkOverlayMC;
var overlayLayerMC;
var smartPhone;
var phoneNum = 725;
var toyRobotNum = 726;
var elevatorMusic = new Sound();
loadSegway();
bonusCheck();
