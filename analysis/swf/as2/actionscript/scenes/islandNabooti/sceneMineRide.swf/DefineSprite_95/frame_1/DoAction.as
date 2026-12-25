function init()
{
   finishHit.id = null;
   cart.startMovement();
   bg.onEnterFrame = function()
   {
      wait += step;
      if(wait > 6.283185307179586)
      {
         wait = 0;
         loops++;
         if(loops < 4)
         {
            spike._x = spike.startX + spikeOffset;
            spikeOffset -= 400;
            spike.shape._yscale = Math.abs(spike.startX - spike._x) / 50 + 100;
            spike.hit._y = - spike.shape._height;
            spike.onEnterFrame = function()
            {
               this._x -= bgSpeed;
               sign._x = this._x + signOffset;
               sign._y = this._y + this.hit._y - 50;
               if(this._x < -100)
               {
                  delete this.onEnterFrame;
               }
            };
         }
         else
         {
            finishHit.id = "hit";
            fallen = true;
         }
      }
      this._x -= bgSpeed;
      rail._x -= bgSpeed;
      if(this._x < -1770)
      {
         this._x += 1770;
      }
      if(fallen)
      {
         bgSpeed *= 0.9;
         cart.speed = mp.speed = 20 - bgSpeed;
         if(bgSpeed < 0.1)
         {
            bgSpeed = 0;
            delete this.onEnterFrame;
            exit1._visible = exit2._visible = true;
            signs.onEnterFrame = function()
            {
               this._y += (1460 - this._y) / 8;
            };
         }
      }
      if(char.currentHit == waterHit)
      {
         fallen = true;
         cart._visible = false;
         delete cart.onEnterFrame;
      }
   };
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200,200,0,0,"specific",0,null,16769649,15383296,"squint",10,1,1,"agentGirl","agent1",1,1,1,1,1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1600;
gravity = 1.5;
leftLimit = 0;
rightLimit = 640;
upLimit = 0;
downLimit = 1504;
roomName = "Diamond Mine Ride";
roomNo = 117;
hasItems = false;
bgSpeed = 20;
wait = -0.7;
mp.speed = 0;
step = 0.03;
railStep = bgSpeed;
spike.startX = spike._x;
loops = 0;
spikeOffset = 800;
signOffset = sign._x - spike._x;
exit1._visible = exit2._visible = false;
rail.lineStyle(14,2698022);
rail.moveTo(0,0);
rail.posX = 0;
rail.t = 0;
i = 1;
while(i <= 1000)
{
   rail.posX += railStep;
   rail.t += step;
   rail.lineTo(rail.posX,300 * Math.sin(rail.t));
   i++;
}
rail.lineStyle(10,5790032);
rail.moveTo(0,0);
rail.posX = 0;
rail.t = 0;
i = 1;
while(i <= 1000)
{
   rail.posX += railStep;
   rail.t += step;
   rail.lineTo(rail.posX,300 * Math.sin(rail.t));
   i++;
}
_root.makeBackground(null,null,null,2800);
var Chars = new Array();
numChars = 0;
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
i = 1;
while(i <= numChars)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf",this["char" + i]);
   Chars.push(this["char" + i]);
   i++;
}
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
