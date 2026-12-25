function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandTrain/assets/sharedContent.swf");
}
function loadTrainData(charList)
{
   var _loc3_ = _root.popupBack.getDepth() - 1;
   while(_root.getInstanceAtDepth(_loc3_) != null)
   {
      _loc3_ = _loc3_ - 1;
   }
   var _loc4_ = _root.createEmptyMovieClip("TrainDataClip",_loc3_);
   this.TrainDataClip = _loc4_;
   var loader = new MovieClipLoader();
   loader.addListener(this);
   loader.loadClip("./scenes/islandTrain/assets/trainData.swf",_loc4_);
   this.onLoadInit = function()
   {
      loader.removeListener(this);
      delete loader;
      delete this.onLoadInit;
      TrainDataClip.loadTrainChars(charList);
   };
}
function trainDataLoaded(clueMgr)
{
   this.clueManager = clueMgr;
   _root.nextFrame();
}
function addClue(id)
{
   this.clueManager.addClue(id);
}
function removeClue(id)
{
   this.clueManager.removeClue(id);
}
function clueActive(s)
{
   return this.clueManager.clueActive(s);
}
function clueFound(s)
{
   return this.clueManager.clueFound(s);
}
function loadBackdrop()
{
   createEmptyMovieClip("bdMoving",bd.getDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc1_.onLoadInit = function()
   {
      bdMoving.loadBackdrop();
   };
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandTrain/assets/backdropLoader.swf",bdMoving);
}
function stopTrain()
{
   bdMoving.stopTrain();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadTrainData([LeMonde,Weisz,Cleveland,Ferris]);
}
function init()
{
   if(char.avatar.checkItem(medalNum))
   {
      char.loadScene("TrainMain",3100,1620);
      return undefined;
   }
   char._x = startX;
   char._y = startY;
   LeMonde.targetFunction = Weisz.targetFunction = Cleveland.targetFunction = Ferris.targetFunction = null;
   LeMonde.checkHits = true;
   LeMonde.avatar.mouthFrame = "astroPrincess";
   LeMonde.avatar.itemFrame = 1;
   LeMonde.avatar.setParts();
   Weisz._xscale *= -1;
   setTilter();
   setGrabRope(grabRope1,grabClimb1,grabPivot1);
   setGrabRope(grabRope2,grabClimb2,grabPivot2);
   setFallingCar();
   waterTank._visible = false;
   Weisz._visible = Cleveland._visible = Ferris._visible = false;
   Weisz.interaction = Cleveland.interaction = Ferris.interaction = "phrase";
   Weisz.avatar.head.facial._visible = false;
   setExit();
   if(char.avatar.checkItem(transformerNum))
   {
      char.avatar.deleteItem(transformerNum);
   }
}
function init2()
{
   startChase();
}
function startChase()
{
   _root.takeClick._visible = true;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait == 180)
      {
         setLightning();
         delete onEnterFrame;
      }
      if(wait == 140)
      {
         LeMonde.currentHit = null;
         LeMonde.currentSpecialHit = null;
         LeMonde.targetHor = false;
         LeMonde.targetVer = false;
         LeMonde.trackingClip = false;
         LeMonde.charState = null;
         LeMonde.canClimb = false;
         LeMonde.climbing = false;
         LeMonde._y = LeMonde.ground = LeMonde.targetY = box._y;
         LeMonde._x = LeMonde.targetX = box._x + 80;
      }
      else if(wait == 120)
      {
         panChar = char;
         _root.takeClick._visible = false;
      }
      else if(wait == 30)
      {
         LeMonde.canRun = true;
         LeMonde.clickClipTarget(LeMondeTarget);
      }
      else if(wait == 10)
      {
         panChar = LeMonde;
      }
   };
}
function setTilter()
{
   tilterPlatform.onEnterFrame = function()
   {
      if(char.currentHit == this && char._x < this._x)
      {
         this._rotation += (0.1 * (char._x - this._x) - this._rotation) / 4;
      }
      else
      {
         this._rotation += (- this._rotation) / 4;
      }
      tilter._rotation = this._rotation;
   };
}
function setLightning()
{
   createEmptyMovieClip("lightning",getNextHighestDepth());
   startLightning();
   lightning.onEnterFrame = function()
   {
      this.wait--;
      if(this.wait == 0)
      {
         lightningOff();
      }
      else if(this.wait == 5)
      {
         lightningOn();
      }
      else if(this.wait == 8)
      {
         lightningOff();
      }
      else if(this.wait == 10)
      {
         lightningOn();
      }
      if(Math.random() * 300 < 1 && this.wait < -10 && !rainEnded && (_root.rainEffect.raining || _root.rainEffect.rainDensity <= 0))
      {
         startLightning();
      }
   };
}
function startLightning()
{
   lightning.wait = 11;
   _root.rainEffect.raining = true;
}
function lightningOn()
{
   bgTransform.colorTransform = bgColorTransform;
   bdTransform.colorTransform = bdColorTransform;
}
function lightningOff()
{
   bgTransform.colorTransform = new flash.geom.ColorTransform();
   bdTransform.colorTransform = new flash.geom.ColorTransform();
}
function setGrabRope(gr, gc, gp)
{
   gr.startX = gr._x;
   gr.startY = gr._y;
   gr.climb = gc;
   gr.pivot = gp;
   gr.dx = gp._x - gr._x;
   gr.dy = gp._y - gr._y;
   gr.r = Math.sqrt(gr.dx * gr.dx + gr.dy * gr.dy);
   gr.radians = Math.atan2(gr.dy,gr.dx);
   gr.targetRadians = -1.5707963267948966;
   if(gr.ropeLine == undefined)
   {
      gr.ropeLine = fg.createEmptyMovieClip(gr._name,fg.getNextHighestDepth());
   }
   drawRope(gr.ropeLine,gp,gr);
   gr.vr = 0;
   gr.ar = 0;
   gr.onEnterFrame = waitGrabRope;
   gr.onRollOver = _root.useArrow;
   gr.onRelease = function()
   {
      char.clickClipTarget(this);
   };
}
function resetGrabRope(gr)
{
   gr._x = gr.startX;
   gr._y = gr.startY;
   gr._rotation = 0;
   gr.climb.id = "hit";
   gr.prevFrame();
   setGrabRope(gr,gr.climb,gr.pivot);
}
function drawRope(cont, clip1, clip2)
{
   cont.clear();
   i = 1;
   while(i <= 2)
   {
      if(i == 1)
      {
         cont.lineStyle(11,4012850);
      }
      else
      {
         cont.lineStyle(7,12888418);
      }
      cont.moveTo(clip1._x,clip1._y);
      cont.midX = (clip1._x + clip2._x) / 2;
      cont.midY = (clip1._y + clip2._y) / 2 + 0.2 * Math.abs(clip1._x - clip2._x);
      cont.curveTo(cont.midX,cont.midY,clip2._x,clip2._y);
      i++;
   }
}
function waitGrabRope()
{
   if(char.currentSpecialHit == this.climb)
   {
      savedCharEnterFrame = char.onEnterFrame;
      char.mouseFollow = false;
      char.climbOff();
      char.onEnterFrame = checkCharMovement;
      char.currentGrabRope = this;
      this.nextFrame();
      this.climb.id = null;
      this.onEnterFrame = moveGrabRope;
      delete this.onRollOver;
      delete this.onRelease;
      _root.rainEffect.raining = false;
   }
}
function moveGrabRope()
{
   this.ar = -0.001 * Math.cos(this.radians);
   this.vr += this.ar;
   this.vr *= 0.995;
   this.radians += this.vr;
   this._x = this.pivot._x - this.r * Math.cos(this.radians);
   this._y = this.pivot._y - this.r * Math.sin(this.radians);
   drawRope(this.ropeLine,this.pivot,this);
   this.targetRotation = 180 * this.radians / 3.141592653589793 + 90;
   if(this.targetRotation < -180)
   {
      this.targetRotation += 360;
   }
   else if(this.targetRotation > 180)
   {
      this.targetRotation -= 360;
   }
   this._rotation += (this.targetRotation - this._rotation) / 8;
   if(char.currentGrabRope == this)
   {
      char._rotation = this._rotation;
      char._x = this._x - char._rotation;
      char._y = this._y + 100 - Math.abs(char._rotation);
   }
   else if(this._x < - _root.camera._x || this._x > - _root.camera._x + 640 || this._y < - _root.camera._y - this._height)
   {
      resetGrabRope(this);
   }
}
function checkCharMovement()
{
   if(char.mouseFollow)
   {
      char._rotation = 0;
      char.vSpeed = -20;
      char.onEnterFrame = savedCharEnterFrame;
      char.currentGrabRope = null;
   }
}
function setRain()
{
   _root.createEmptyMovieClip("rainEffect",_root.getNextHighestDepth());
   _root.rainEffect.loadMovie("popups/Train/rain.swf");
}
function setFallingCar()
{
   box.onEnterFrame = function()
   {
      if(char.currentHit == fallingCarPlatform1 || char.currentHit == fallingCarPlatform2)
      {
         startFallingCar();
      }
   };
}
function startFallingCar()
{
   _root.takeClick._visible = true;
   char.speed = 0;
   char.vSpeed = 0;
   char.mouseFollow = false;
   panChar = box;
   LeMonde.action("push");
   box.onEnterFrame = function()
   {
      LeMonde._x -= 0.7;
      LeMonde.targetX = LeMonde._x;
      this._x -= 0.7;
      if(this._x < 550)
      {
         this._rotation -= 0.3;
         this._y += 0.4;
      }
      if(this._x < 508)
      {
         this.vy = 0;
         LeMonde.clickClipTarget(LeMondeTarget2);
         startLightning();
         this.onEnterFrame = function()
         {
            this._y += this.vy;
            if(this._y > 1600)
            {
               if(!brokeCar)
               {
                  brokeCar = true;
                  breakFallingCar();
               }
               this.vy *= 0.86;
               fallingCar._y += this.vy;
               fallingCarRope._y += this.vy;
               fallingCarPlatform1._y += this.vy * 1.1;
               fallingCarPlatform2._y += this.vy;
               fallingCarPlatform3._y += this.vy * 1;
               fallingCarClimb._y += this.vy;
               if(this.vy < 0.05)
               {
                  delete this.onEnterFrame;
               }
            }
            else
            {
               this.vy += gravity;
               this._rotation -= 1.5;
            }
         };
      }
   };
}
function breakFallingCar()
{
   fallingCar.nextFrame();
   i = 1;
   while(i <= 10)
   {
      shard = fg.attachMovie("Shard","shard" + i,fg.getNextHighestDepth());
      shard._x = shards._x + Math.random() * shards._width;
      shard._y = shards._y + Math.random() * shards._height;
      shard._rotation = Math.random() * 360;
      shard._xscale = shard._yscale = Math.random() * 50 + 50;
      shard.vy = Math.random() * 4 - 2;
      shard.vx = Math.random() * 4 - 2;
      shard.turn = Math.random() * 4 - 2;
      shard.onEnterFrame = moveShard;
      i++;
   }
   panChar = char;
   _root.takeClick._visible = false;
   setTransformer();
}
function moveShard()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > shards._y + 500)
   {
      this.removeMovieClip();
   }
}
function setTransformer()
{
   transformerPlatform1.onEnterFrame = function()
   {
      if(char.currentHit == this || char.currentHit == transformerPlatform2)
      {
         delete LeMonde.onEnterFrame;
         LeMonde._x = LeMondeTarget3._x;
         LeMonde._y = LeMondeTarget3._y;
         LeMonde._xscale = - LeMonde.charScale;
         LeMonde.avatar.gotoAndPlay("stand");
         _root.takeClick._visible = true;
         panChar = LeMonde;
         char.airControl = false;
         char.mouseFollow = false;
         char.speed = 0;
         char.vSpeed = 0;
         this.wait = 0;
         this.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait == 130)
            {
               delete this.onEnterFrame;
               _root.takeClick._visible = false;
               panChar = char;
            }
            else if(this.wait == 120)
            {
               transformer.vx = 6;
               transformer.vy = -20;
               transformer.wait = 0;
               transformer.onEnterFrame = moveTransformer;
               startLightning();
            }
            else if(this.wait == 100)
            {
               LeMonde.action("hurl");
               transformer.onEnterFrame = function()
               {
                  this._x += (LeMonde._x - 20 - this._x) / 8;
                  this._y += (LeMonde._y - 90 - this._y) / 8;
               };
            }
            else if(this.wait == 30)
            {
               _root.manualSay(LeMonde,"Say goodbye to\nTesla\'s transformer!");
            }
         };
      }
   };
}
function moveTransformer()
{
   this.wait++;
   if(this.vy < 30)
   {
      this.vy += 1;
   }
   if(this.wait > 180 || this._y < 1170 || char._x < 2600)
   {
      this._x += this.vx;
      this._y += this.vy;
   }
   if(this._y > downLimit - 50)
   {
      delete this.onEnterFrame;
      this.nextFrame();
      this.wait = 0;
      this.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 40)
         {
            delete this.onEnterFrame;
            _root.popup("Train/loseScreen.swf",true,false,true);
         }
      };
   }
   else if(this._y > 2000)
   {
      _root.takeClick._visible = true;
      panChar = this;
   }
   if(this.hitTest(char.avatar.hit))
   {
      _root.manualSay(char,"Got it!");
      char.avatar.gotoAndPlay("climb");
      _root.pickedItem = transformerNum;
      char.avatar.getItem(transformerNum);
      _root.popup("getcard.swf");
      delete this.onEnterFrame;
      _root.takeClick._visible = false;
      panChar = char;
      this._visible = false;
      setCanCatch();
   }
}
function setCanCatch()
{
   LeMonde._xscale = LeMonde.charScale;
   LeMonde.avatar.gotoAndPlay("standNinja");
   LeMonde.onEnterFrame = function()
   {
      if(char.currentHit == ledgePlatform)
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = true;
         LeMonde.onPress();
         _root.rainEffect.raining = false;
      }
   };
   LeMonde.interaction = "phrase";
   LeMonde.talkyText = "Don\'t come any closer!\nI\'m warning you!!!";
   LeMonde.sayFunction = function()
   {
      delete this.sayFunction;
      shakeScene();
   };
   LeMonde.targetFunction = function()
   {
      delete this.targetFunction;
      this.onEnterFrame = function()
      {
         delete this.onEnterFrame;
         this.avatar.gotoAndPlay("standNinja");
      };
   };
}
function shakeScene()
{
   startLightning();
   createEmptyMovieClip("shaker",getNextHighestDepth());
   shaker.t = 0;
   shaker.mag = 10;
   LeMonde.avatar.gotoAndPlay("grief");
   shaker.onEnterFrame = function()
   {
      this.t += 1.5707963267948966;
      _X = this.mag * Math.sin(this.t);
      this.mag -= 0.2;
      if(this.mag <= 0)
      {
         delete this.onEnterFrame;
         _X = 0;
      }
      if(!haveDropped && this.mag < 7)
      {
         haveDropped = true;
         dropChar1();
      }
   };
}
function dropChar1()
{
   waterTank._visible = true;
   setUseTransformer();
   LeMonde.vy = 0;
   panChar = LeMonde;
   _root.manualSay(LeMonde,"AAAAAAAAAH!!!");
   LeMonde.avatar.gotoAndPlay("hurt");
   LeMonde.onEnterFrame = function()
   {
      if(!this.isCrying)
      {
         this.isCrying = true;
         this.avatar.head.mouth.gotoAndPlay("cry");
      }
      if(Math.random() * 20 < 1)
      {
         this.avatar.head.mouth.gotoAndPlay("cry");
      }
      if(this.vy < 30)
      {
         this.vy += gravity;
      }
      this._y += this.vy;
      this.avatar._rotation += (60 - this.avatar._rotation) / 8;
      if(this._y > waterTank._y + 150)
      {
         this._y = waterTank._y + 150;
         this.splash(40,30);
         this.avatar.gotoAndPlay("tread");
         this.wait = 0;
         this.onEnterFrame = function()
         {
            if(Math.random() * 20 < 1)
            {
               this.avatar.head.mouth.gotoAndPlay("cry");
            }
            this.wait++;
            if(this.wait == 30)
            {
               _root.takeClick._visible = false;
               panChar = char;
               _root.rainEffect.raining = false;
               rainEnded = true;
            }
            this.avatar._rotation += (- this.avatar._rotation) / 4;
         };
         this.isMasked = true;
         this.onPress = function()
         {
            _root.manualSay(this,"Let me out of here!\nI can\'t swim!");
         };
      }
   };
}
function setUseTransformer()
{
   exitClick._visible = false;
   Weisz._visible = Cleveland._visible = Ferris._visible = true;
   Weisz.talkyText = "Good thing I came along!";
   Cleveland.talkyText = "Well done! Now, I believe\nyou have something for\nGeorge Ferris...";
   Ferris.talkyText = "Do you have the transformer?";
   useTransformer = giveTransformer;
}
function useTransformer()
{
   _root.manualSay(char,"I should capture\nthe thief first!");
}
function giveTransformer()
{
   Ferris.onPress();
   Ferris.talkyText = "Thank you for saving the\ntransformer. Now my Ferris Wheel\nwill work at last!";
   Ferris.targetFunction = function()
   {
      delete this.targetFunction;
      _root.takeClick._visible = true;
   };
   Ferris.sayFunction = function()
   {
      delete this.sayFunction;
      setGetMedal();
      _root.pickedItem = transformerNum;
      char.avatar.deleteItem(transformerNum);
      _root.giveTarget = Ferris;
      _root.popup("givecard.swf");
      _root.takeClick._visible = false;
   };
}
function setGetMedal()
{
   Cleveland.talkyText = "Well done! Please\ntake this presidential\nmedal of honor.";
   Cleveland.targetFunction = function()
   {
      delete this.targetFunction;
      _root.takeClick._visible = true;
   };
   Cleveland.sayFunction = function()
   {
      delete this.sayFunction;
      _root.pickedItem = medalNum;
      char.avatar.getItem(medalNum);
      _root.popup("congrats.swf");
      onEnterFrame = function()
      {
         if(!pausedGame)
         {
            wait = 0;
            onEnterFrame = function()
            {
               wait++;
               if(wait > 70)
               {
                  delete onEnterFrame;
                  _root.popup("Train/ferrisWheel.swf");
               }
            };
         }
      };
   };
}
function setExit()
{
   exitClick.targetFunction = function()
   {
      startingOver = true;
      _root.popup("Train/loseScreen.swf",true,false,true);
   };
}
function doRetry()
{
   char.avatar.deleteItem(transformerNum);
   char.loadScene(_root.desc,3240,3890);
}
function doQuit()
{
   char.avatar.deleteItem(transformerNum);
   char.loadScene("WCStation",60,670);
}
baseGround = 4212;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Ferris Wheel";
roomNo = 488;
timesNum = 330;
lemondeNum = 331;
porterOutfitNum = 332;
suffrageNum = 333;
ticketNum = 334;
keyNum = 335;
grainyNum = 336;
lockPickNum = 337;
transformerSketchNum = 338;
telegramNum = 339;
pencilNum = 340;
scissorsNum = 341;
portersNotepadNum = 342;
transformerNum = 343;
teslasSketchNum = 344;
medalNum = 1021;
loadSharedContent();
var bgColorTransform = new flash.geom.ColorTransform();
bgColorTransform.rgb = 1977905;
var bdColorTransform = new flash.geom.ColorTransform();
bdColorTransform.rgb = 9819605;
var bgTransform = new flash.geom.Transform(bg);
var bdTransform = new flash.geom.Transform(bd);
setRain();
startX = char._x;
startY = char._y;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
