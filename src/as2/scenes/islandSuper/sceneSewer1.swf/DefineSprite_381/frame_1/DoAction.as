function init()
{
   if(char.avatar.gender == 0)
   {
      exitUp.desc = ["Bathroom2", 541, 340];
   }
   if(char._y > water._y)
   {
      water._y = targetY = char._y + 100;
      if(water._y > 1540)
      {
         water._y = targetY = 1540;
      }
      waterHit._y = water._y + 55;
      for(i = 1; i <= 3; i++)
      {
         this["fpHit" + i].startY = water._y - 50;
      }
   }
}
function init2()
{
   if(char._y < 600)
   {
      char._y = 35;
      char.ground = baseGround;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1716;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2776;
upLimit = 0;
downLimit = 1652;
roomName = "Sewer Room 1";
roomNo = 96;
hasItems = false;
waterSpeed = 0;
maxWaterSpeed = 3;
waterAccel = 0;
targetY = water._y;
water.onEnterFrame = function()
{
   if(!pausedGame)
   {
      if(Math.abs(waterSpeed + waterAccel) < maxWaterSpeed)
      {
         waterSpeed += waterAccel;
      }
      this._y += waterSpeed;
      waterHit._y = this._y + 55;
      for(i = 1; i <= 3; i++)
      {
         this._parent["fpHit" + i].startY = this._y - 50;
      }
      if(this._y > targetY + maxWaterSpeed * 2)
      {
         waterAccel = -0.5;
      }
      else if(this._y < targetY - maxWaterSpeed * 2)
      {
         waterAccel = 0.5;
      }
      else
      {
         waterAccel = 0;
         waterSpeed *= 0.8;
      }
      for(h = 1; h <= 4; h++)
      {
         curHit = this._parent["hit" + h];
         if(curHit._y < this._y)
         {
            curHit.id = "hit";
         }
         else
         {
            curHit.id = null;
         }
      }
   }
};
for(w = 1; w <= 4; w++)
{
   curWheel = this["wheel" + w];
   curTarget = this["wheelTarget" + w];
   curWheel.onRollOver = _root.useArrow;
   curWheel.targetWheel = curTarget;
   curWheel.onPress = function()
   {
      char.clickClipTarget(this.targetWheel);
   };
   curTarget.wheel = curWheel;
   curTarget.targetFunction = function()
   {
      targetY = this.wheel.waterLevel;
      this.wheel.onEnterFrame = function()
      {
         this._rotation += 2;
         if(this._rotation < 0)
         {
            this._rotation = 0;
            delete this.onEnterFrame;
         }
      };
   };
}
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
