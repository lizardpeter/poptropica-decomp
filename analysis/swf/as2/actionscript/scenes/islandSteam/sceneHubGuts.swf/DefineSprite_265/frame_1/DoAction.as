function bitmapPipes()
{
   pipes = new Array();
   var _loc3_ = 0;
   var _loc2_ = this["pipe" + _loc3_];
   while(_loc2_ != null)
   {
      pipes.push(_loc2_);
      initPipe(_loc2_);
      _loc3_ = _loc3_ + 1;
      _loc2_ = this["pipe" + _loc3_];
   }
}
function init()
{
   function loadSprocket()
   {
      createEmptyMovieClip("sprocket",getNextHighestDepth());
      sprocket.loadMovie("scenes/islandSteam/assets/sprocket.swf");
   }
   if(char.avatar.checkEvent("steam_sprocketFollows") || _root.desc == "SteamShop")
   {
      loadSprocket();
   }
   setMaze();
   if(char.avatar.checkEvent("steam_usedVine") == true)
   {
      vineUsed = true;
      plant._visible = false;
   }
   else
   {
      plant.init();
      plant._visible = false;
      plant.doStop();
   }
}
function init2()
{
   var _loc5_;
   var _loc3_;
   var _loc4_;
   if(vineUsed == false)
   {
      this.onEnterFrame = checkPipes;
      plant.onEnterFrame = waitLunge;
      steamPipe.onRollOver = _root.useArrow;
      steamPipe.onRelease = steamClick;
   }
   else
   {
      _loc5_ = new flash.geom.Rectangle(0,0,0,0);
      _loc4_ = pipes.length - 1;
      while(_loc4_ >= 0)
      {
         _loc3_ = pipes[_loc4_];
         _loc5_.width = _loc3_._width;
         _loc5_.height = _loc3_._height;
         _loc3_.bm.fillRect(_loc5_,16777215);
         _loc3_.bm.draw(_loc3_.artB);
         _loc3_.bitClip._x = _loc3_.artB._x;
         _loc3_.bitClip._y = _loc3_.artB._y;
         _loc4_ = _loc4_ - 1;
      }
      steamPipe.nextFrame();
   }
}
function initSprocket()
{
   if(char.avatar.checkEvent("steam_usedVine") == false)
   {
      sprocket.targetClip = startPlatform;
      sprocket.changeFace(4);
      savedInteraction = sprocket.interaction;
      sprocket.interaction = "statement";
      char.talkyText = "Something has really\nscared him!";
      delete sprocket.targetFunction;
   }
}
function setMaze()
{
   if(char.avatar.checkEvent("steam_mazeDone"))
   {
      startPowerWheel();
   }
   else
   {
      maze.onRollOver = _root.useArrow;
      maze.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      maze.targetFunction = function()
      {
         _root.popup("SteamWorks/WheelMaze.swf",true,true);
      };
   }
}
function startPowerWheel()
{
   powerWheel.onEnterFrame = function()
   {
      this._rotation += 10;
      powerHand._rotation += 12;
   };
}
function winMaze()
{
   char.avatar.completeEvent("steam_mazeDone");
   startPowerWheel();
   _root.manualSay(char,"Well, it looks like something\nis being powered now.");
   delete maze.onRollOver;
   delete maze.onRelease;
   _root.popupClose.btnClose.onRelease();
}
function initPipe(p)
{
   var _loc2_ = new flash.display.BitmapData(Math.ceil(p._width) + 4,Math.ceil(p._height) + 4,true,16777215);
   var _loc3_ = p.createEmptyMovieClip("bitClip",1);
   _loc2_.draw(p.artA);
   _loc3_.attachBitmap(_loc2_,1,null,true);
   _loc3_._x = p.artA._x;
   _loc3_._y = p.artA._y;
   p.bm = _loc2_;
   p.artA._visible = false;
   p.artB._visible = false;
}
function checkPipes()
{
   var _loc2_;
   var _loc4_;
   var _loc3_ = pipes.length - 1;
   while(_loc3_ >= 0)
   {
      _loc2_ = pipes[_loc3_];
      if(_loc2_._width > _loc2_._height)
      {
         _loc4_ = char._x - _loc2_._x;
      }
      else
      {
         _loc4_ = char._y - 50 - _loc2_._y;
      }
      if(!(Math.abs(_loc4_) > 100 || isVisible(_loc2_) == false))
      {
         if(!(_loc2_ == pipe4 && char._y < 772))
         {
            pipes.splice(_loc3_,1);
            _loc2_.onEnterFrame = waitBang;
            if(pipes.length == 0)
            {
               delete this.onEnterFrame;
            }
            break;
         }
      }
      _loc3_ = _loc3_ - 1;
   }
}
function waitBang()
{
   bangPipe(this);
   if(this == pipe4)
   {
      plantIn();
   }
}
function bangPipe(p)
{
   char.mouseFollow = false;
   p.bx = p._x;
   p.by = p._y;
   p.vx = p.vy = 0;
   p.bm.fillRect(new flash.geom.Rectangle(0,0,this._width,this._height),16777215);
   p.bm.draw(p.artB);
   p.bitClip._x = p.artB._x;
   p.bitClip._y = p.artB._y;
   if(p._width > p._height)
   {
      p.vy = 20;
   }
   else
   {
      p.vx = 28;
   }
   p.onEnterFrame = shake;
}
function shake()
{
   var _loc4_ = this.bx - this._x;
   var _loc3_ = this.by - this._y;
   this.vx = 0.5 * (this.vx + 0.8 * _loc4_);
   this.vy = 0.5 * (this.vy + 0.8 * _loc3_);
   if(Math.abs(this.vx) > 0.1 || Math.abs(_loc4_) > 0.2)
   {
      this._x += this.vx;
      _root.camera.scene._y += this.vx;
   }
   else if(Math.abs(this.vy) > 0.1 || Math.abs(_loc3_) > 0.2)
   {
      this._y += this.vy;
      _root.camera.scene._y += this.vy;
   }
   else
   {
      this._x = this.bx;
      this._y = this.by;
      _root.camera.scene._x = _root.camera.scene._y = 0;
      delete this.vx;
      delete this.vy;
      delete this.onEnterFrame;
      if(says.length > 0)
      {
         _root.manualSay(char,says.shift());
      }
   }
}
function plantIn()
{
   var destx = plant._x - 160;
   plant.onEnterFrame = function()
   {
      this._x += (destx - this._x) / 4;
      checkHit();
      if(Math.abs(this._x - destx) < 1)
      {
         this._x = destx;
         this.onEnterFrame = checkHit;
      }
   };
   plant._visible = true;
   plant.stem0.setAmplitude(15);
   plant.stem0.seg1.stem0.init();
   plant.stem0.seg1.stem1.init();
   plant.doStart();
}
function hurtPlant()
{
   plant.vx = 0;
   plant.stem0.seekAngle(0);
   plant.stem1.seekAngle(30);
   var t = 0;
   plant.onEnterFrame = function()
   {
      if(t++ > 10)
      {
         plant.onEnterFrame = hidePlant;
      }
   };
}
function hidePlant()
{
   this.vx += 1;
   this._x += this.vx;
   if(this._x > 1600)
   {
      plant.doStop();
      this._visible = false;
      delete this.onEnterFrame;
   }
}
function checkHit()
{
   if(!char.hurting && char.avatar.hit.hitTest(plant) == true)
   {
      _root.showSound("chomp",char._x,char._y - 70,3);
      char.hitChar(-20,-15,-16);
   }
}
function useVine()
{
   var _loc3_ = char._x - steamPipe._x;
   var _loc2_ = char._y - 50 - steamPipe._y;
   if(plant._visible == false)
   {
      _root.manualSay(char,"There\'s no point\nin using this now.");
      return undefined;
   }
   if(Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_) > 200)
   {
      charStand.targetFunction = useVine;
      char.clickClipTarget(charStand);
      return undefined;
   }
   _root.pickedItem = 200;
   _root.giveTarget = char;
   char.giveFunction = doSteam;
   _root.popupBack._visible = false;
   _root.popup("givecard.swf");
}
function steamClick()
{
   _root.manualSay(char,"Even if I could reach that\nIt\'s too hot to touch.");
}
function doSteam()
{
   function mov()
   {
      this.vx *= 0.9;
      this.vy += -0.1;
      this._x += this.vx;
      this._y += this.vy;
      this._xscale = this._yscale += 5;
      this._alpha -= 3;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   }
   delete char.giveFunction;
   char.avatar.deleteItem(200);
   char.avatar.completeEvent("steam_usedVine");
   sprocket.targetClip = char;
   sprocket.changeFace(2);
   sprocket.interaction = savedInteraction;
   delete steamPipe.onRelease;
   delete steamPipe.onRollOver;
   steamPipe.nextFrame();
   var _loc4_ = _root.camera.scene.createEmptyMovieClip("mySteam",getNextHighestDepth());
   _loc4_._x = steamPipe._x + steamPipe.crack._x;
   _loc4_._y = steamPipe._y + steamPipe.crack._y;
   _loc4_.t = 0;
   _loc4_.onEnterFrame = function()
   {
      var _loc2_ = this.attachMovie("Steam","s" + this.t,this.t);
      _loc2_._x = -2 + 8 * Math.random();
      _loc2_._y = -2 + 4 * Math.random();
      _loc2_.vx = 20 + 5 * Math.random();
      _loc2_.vy = -2 + 6 * Math.random();
      _loc2_._xscale = _loc2_._yscale = 50 + 20 * Math.random();
      _loc2_._rotation = Math.random() * 360;
      _loc2_.onEnterFrame = mov;
      this.t++;
      if(this.t == 30)
      {
         hurtPlant();
      }
      else if(this.t >= 50)
      {
         if(--this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      }
   };
}
function isVisible(mc)
{
   var _loc3_ = _root.camera._x + mc._x;
   var _loc2_ = _root.camera._y + mc._y;
   if(_loc3_ < 0 || _loc3_ > stageWidth)
   {
      return false;
   }
   if(_loc2_ < 0 || _loc2_ > stageHeight)
   {
      return false;
   }
   return true;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
var stageWidth = com.poptropica.models.PopModelConst.gameplayWidth;
var stageHeight = com.poptropica.models.PopModelConst.gameplayHeight;
baseGround = 1800;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2100;
upLimit = 0;
downLimit = 1850;
roomName = "Hub Interior";
roomNo = 328;
hasItems = false;
var says = ["Uh, what was that?","That can\'t be good."];
var pipes;
var curPipe;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var vineUsed = false;
bitmapPipes();
