function startHeatVision()
{
   _root.navBar._visible = false;
   scene._visible = false;
   scene.char.mouseFollow = false;
   scene.char.airControl = false;
   _root.createEmptyMovieClip("coldOverlay",_root.navDepth - depthShift);
   coldBMD = new flash.display.BitmapData(gameWidth,gameHeight,false,0);
   _root.coldOverlay.attachBitmap(coldBMD,1);
   _root.createEmptyMovieClip("heatOverlay",_root.navDepth - depthShift + 1);
   heatBMD = new flash.display.BitmapData(gameWidth,gameHeight,true,0);
   _root.heatOverlay.attachBitmap(heatBMD,1);
   coldColorTransform = new flash.geom.ColorTransform();
   coldColorTransform.redOffset = -255;
   coldColorTransform.greenOffset = -200;
   coldColorTransform.blueOffset = 0;
   coldTransform = new flash.geom.Transform(_root.coldOverlay);
   coldTransform.colorTransform = coldColorTransform;
   heatGlow = new flash.filters.GlowFilter(16724736,1,100,100,10,1,true);
   innerHeatGlow = new flash.filters.GlowFilter(16763904,1,40,40,3,1,true);
   outerHeatGlow = new flash.filters.GlowFilter(3394645,1,8,8,2,1,true);
   heatBlur = new flash.filters.BlurFilter(16,16,2);
   scene.createEmptyMovieClip("panControl",scene.getNextHighestDepth());
   scene.panChar = scene.panControl;
   players = new Array();
   visibles = new Array();
   for(var _loc3_ in scene)
   {
      curTarget = scene[_loc3_];
      if(curTarget._visible && (curTarget.isPlayer || curTarget.isHot) && !curTarget.foreigner)
      {
         players.push(curTarget);
         curTarget.savedFilters = curTarget.filters;
         curTarget.filters = [heatGlow,innerHeatGlow,outerHeatGlow];
      }
      else if(curTarget._visible)
      {
         visibles.push(curTarget);
      }
   }
   scene.panControl.wait = 0;
   scene.panControl._x = scene.char._x;
   scene.panControl._y = scene.char._y;
   scene.panControl.onEnterFrame = function()
   {
      this._x += (scene._xmouse - this._x) / 4;
      this._y += (scene._ymouse - this._y) / 4;
      if(_root.desc == "NightClub")
      {
         if(!sawInventor && camera._x > -85 && camera._y > -150)
         {
            sawInventor = true;
            delete _root.coldOverlay.onPress;
            this.onEnterFrame = function()
            {
               this._x += (- this._x) / 10;
               this._y += (- this._y) / 10;
               _root.coldOverlay.onRollOver = function()
               {
                  _root.pointer.gotoAndStop("loading");
               };
               _root.pointer.gotoAndStop("loading");
               drawHeatVision();
               this.wait++;
               if(this.wait > 90)
               {
                  _root.manualSay(scene.char,"Someone--or something--just\nwent up that vent shaft!");
                  scene.char.avatar.completeEvent("gameshow_sawInventor");
                  stopHeatVision();
               }
               else if(this.wait == 50)
               {
                  scene.moveInventor();
               }
               else if(this.wait == 10)
               {
                  scene.char9.action("grief");
               }
            };
         }
      }
      drawHeatVision();
   };
   _root.coldOverlay.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   _root.coldOverlay.onPress = function()
   {
      stopHeatVision();
   };
}
function stopHeatVision()
{
   _root.navBar._visible = true;
   scene._visible = true;
   scene.panChar = scene.char;
   _root.coldOverlay.removeMovieClip();
   _root.heatOverlay.removeMovieClip();
   scene.panControl.removeMovieClip();
   i = 0;
   while(i < visibles.length)
   {
      visibles[i]._visible = true;
      i++;
   }
   i = 0;
   while(i < players.length)
   {
      players[i]._visible = true;
      players[i].filters = players[i].savedFilters;
      i++;
   }
   if(!scene.char.avatar.checkEvent("gameshow_sawInventor"))
   {
      if(_root.desc == "NightClub")
      {
         _root.manualSay(scene.char,"The inventor\'s got to\nbe around here. Maybe I\nshould take another look.");
      }
      else
      {
         _root.manualSay(scene.char,"Hmm... this heat vision might\nhelp me locate the inventor.\nIf only I knew where to look...");
      }
   }
}
function drawHeatVision()
{
   mat = new flash.geom.Matrix();
   mat.translate(camera._x,camera._y);
   coldBMD.draw(scene,mat);
   i = 0;
   while(i < visibles.length)
   {
      visibles[i]._visible = false;
      i++;
   }
   i = 0;
   while(i < players.length)
   {
      players[i]._visible = true;
      i++;
   }
   heatBMD.draw(scene,mat);
   heatBMD.applyFilter(heatBMD,heatBMD.rectangle,new flash.geom.Point(0,0),heatBlur);
   heatBMD.fillRect(new flash.geom.Rectangle(0,0,1,gameHeight),0);
   heatBMD.fillRect(new flash.geom.Rectangle(gameWidth - 1,0,1,gameHeight),0);
   heatBMD.fillRect(new flash.geom.Rectangle(0,0,gameWidth,1),0);
   heatBMD.fillRect(new flash.geom.Rectangle(0,gameHeight - 1,gameWidth,1),0);
   doBitmapScroll();
   i = 0;
   while(i < visibles.length)
   {
      visibles[i]._visible = true;
      i++;
   }
   i = 0;
   while(i < players.length)
   {
      players[i]._visible = false;
      i++;
   }
}
function doBitmapScroll()
{
   cameraDelX = camera._x - lastCameraX;
   cameraDelY = camera._y - lastCameraY;
   heatBMD.scroll(cameraDelX,cameraDelY);
   lastCameraX = camera._x;
   lastCameraY = camera._y;
}
function removeFan()
{
   char.avatar.itemFrame = 1;
   scene.fanClick.removeMovieClip();
   _root.fanButton.removeMovieClip();
   char.loadingFinished = false;
   char._xscale = char.charScale;
   var _loc3_ = new MovieClipLoader();
   _loc3_.loadClip("char.swf",char);
   this.createEmptyMovieClip("loadCheck",getNextHighestDepth());
   loadCheck.onEnterFrame = function()
   {
      if(char.loadingFinished)
      {
         delete this.onEnterFrame;
         char.createBackPlayer();
         char.avatar.nextFrame();
         char.nextFrame();
         _root.closePopup();
         this.removeMovieClip();
      }
   };
}
function equipFan()
{
   char.avatar.itemFrame = "GSelectricFan";
   char.avatar.loadPart("item",char.avatar.itemFrame);
   scene.createEmptyMovieClip("fanClick",scene.getNextHighestDepth());
   scene.fanClick.lineStyle(0,0,0);
   scene.fanClick.beginFill(0,0);
   scene.fanClick.moveTo(0,0);
   scene.fanClick.lineTo(scene.rightLimit,0);
   scene.fanClick.lineTo(scene.rightLimit,scene.downLimit);
   scene.fanClick.lineTo(0,scene.downLimit);
   scene.fanClick.endFill();
   scene.fanClick.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   _root.createEmptyMovieClip("fanButton",_root.navDepth + 1350);
   _root.fanButton.loadMovie("scenes/islandGameShow/assets/fanButton.swf");
   scene.fanClick.onPress = function()
   {
      this.pressing = true;
      this._parent.char.avatar.item.active_obj.gotoAndStop("fanOn");
   };
   scene.fanClick.onRelease = scene.fanClick.onReleaseOutside = function()
   {
      this.pressing = false;
      this._parent.char.avatar.item.active_obj.gotoAndStop("fanOff");
   };
   scene.fanClick.onEnterFrame = runFan;
   if(scene.useFan != undefined)
   {
      scene.useFan();
   }
}
function runFan()
{
   hand = char.avatar.hand1;
   arm = char.avatar.arm1;
   hand._x = char.dir * (_xmouse - char._x - char.avatar._x) / 0.36;
   hand._y = (_ymouse - char._y - char.avatar._y) / 0.36;
   dx = hand._x - arm._x;
   dy = hand._y - arm._y;
   d = Math.sqrt(dx * dx + dy * dy);
   maxArmLength = d / 4;
   if(maxArmLength > 80)
   {
      maxArmLength = 80;
   }
   if(d > maxArmLength)
   {
      radians = Math.atan2(dy,dx);
      hand._x = arm._x + maxArmLength * Math.cos(radians);
      hand._y = arm._y + maxArmLength * Math.sin(radians);
   }
   this.forceX = (- char.dir) * (hand._x - arm._x) / 30;
   this.forceY = (- (hand._y - arm._y)) / 30;
   if(this.pressing)
   {
      char.airControl = false;
      char.mouseFollow = false;
      char.speed += this.forceX;
      char.vSpeed += this.forceY;
      if(char.vSpeed < -7)
      {
         char.vSpeed = -7;
      }
      if(this.forceY < -1 && !char.jumping)
      {
         char.vSpeed = -7;
      }
   }
}
function callJet()
{
   if(_root.desc == "GameShowMain" || _root.desc == "Factory" || _root.desc == "BuenosAires" || _root.desc == "Miami" || _root.desc == "Moscow" || _root.desc == "Istanbul" || _root.desc == "Tokyo")
   {
      scene.createEmptyMovieClip("jet",scene.getNextHighestDepth());
      scene.jet.loadMovie("scenes/islandGameShow/assets/jet.swf");
   }
   else
   {
      _root.manualSay(char,"I can\'t call the\njet down in here!");
   }
}
function loadAsRobots(charArray)
{
   i = 0;
   while(i < charArray.length)
   {
      charLoadWait = createEmptyMovieClip(charArray[i]._name + "LoadWait",getNextHighestDepth());
      charLoadWait.char = charArray[i];
      charLoadWait.onEnterFrame = waitForCharLoad;
      i++;
   }
}
function waitForCharLoad()
{
   if(this.char.avatar)
   {
      delete this.onEnterFrame;
      this.char.foreigner = true;
      this.char.isRobot = true;
      this.onEnterFrame = function()
      {
         if(this.char.avatar.skinColor != undefined)
         {
            delete this.onEnterFrame;
            if(!this.char.avatar.hand1.robotHand)
            {
               loadRobotHand(this.char.avatar.hand1,2);
               loadRobotHand(this.char.avatar.hand2,2);
            }
            this.char.avatar.head.headSkin._visible = false;
            this.char.avatar.head.eyes._visible = false;
            this.char.avatar.head.eyelashes._visible = false;
            this.char.avatar.head.mouth._visible = false;
            this.char.avatar.body.skinShape._visible = false;
            this.char.avatar.body.underpants._visible = false;
            if(this.char.avatar.hairFrame == 1 || this.char.avatar.hairFrame == "1")
            {
               this.char.avatar.hair._xscale = this.char.avatar.hair._yscale = 0;
            }
         }
      };
   }
}
function loadRobotHand(clip, frameNum)
{
   clip.createEmptyMovieClip("robotHand",1);
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc1_.onLoadInit = function()
   {
      clip.robotHand.gotoAndStop(frameNum);
      clip.skinShape._visible = clip.skinShading._visible = false;
      if(clip._name == "hand1")
      {
         clip.robotHand.arm = clip._parent.arm1;
      }
      else
      {
         clip.robotHand.arm = clip._parent.arm2;
      }
      clip.robotHand.onEnterFrame = rotateRobotHand;
   };
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandGameShow/assets/avatar_hands.swf",clip.robotHand);
}
function rotateRobotHand()
{
   this._rotation = this.arm._x - this._parent._x - this._parent._rotation;
}
function setFloatingHands(clip)
{
   setFloatingHand(clip.avatar.hand1);
   setFloatingHand(clip.avatar.hand2);
}
function setFloatingHand(clip)
{
   clip.xOffset = clip._x - clip._parent.body._x;
   clip.yOffset = clip._y - clip._parent.body._y;
   clip.createEmptyMovieClip("floatingMovement",clip.getNextHighestDepth());
   clip.floatingMovement.onEnterFrame = function()
   {
      this._parent._x = this._parent._parent.body._x + this._parent.xOffset + 2 * Math.abs(this._parent._parent._parent.speed) - this._parent._parent.body._y;
      this._parent._y = this._parent._parent.body._y + this._parent.yOffset - 2 * this._parent._parent._parent.vSpeed;
   };
}
function loadNews(clip)
{
   clip.loadMovie("scenes/islandGameShow/assets/news.swf");
}
function loadHolmes(clip)
{
   clip.loadMovie("scenes/islandGameShow/assets/holmes.swf");
}
function loadQuitButton()
{
   _root.createEmptyMovieClip("gameShowQuit",_root.popup2Depth + 765);
   _root.gameShowQuit.loadMovie("scenes/islandGameShow/assets/quitButton.swf");
}
_parent.sharedContentLoaded();
camera = _parent._parent;
scene = _parent;
char = _parent.char;
gameWidth = 640;
gameHeight = 480;
depthShift = 30;
lastCameraX = camera._x;
lastCameraY = camera._y;
if(scene.newsScreen)
{
   loadNews(scene.newsScreen);
}
if(scene.holmes)
{
   loadHolmes(scene.holmes);
}
if(scene.roomNo == 518 || scene.roomNo == 520 || scene.roomNo == 522 || scene.roomNo == 524 || scene.roomNo == 526)
{
   loadQuitButton();
}
