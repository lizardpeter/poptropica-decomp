function moveScrewdriver()
{
   if(!screwing)
   {
      screwX = _xmouse;
      screwY = _ymouse;
      this._xscale = this._yscale += (115 - this._xscale) / 2;
   }
   else
   {
      this._xscale = this._yscale += (100 - this._xscale) / 2;
   }
   dx = screwX - this._x;
   dy = screwY - this._y;
   d = Math.sqrt(dx * dx + dy * dy);
   dx2 = _xmouse - this._x;
   dy2 = _ymouse - this._y;
   radians = Math.atan2(dy2,dx2);
   this._rotation = 180 * radians / 3.141592653589793 - 90;
   this.top.turnArrow._rotation = - this._rotation;
   this._x += dx / 8;
   this._y += dy / 8;
   this.tip._yscale = this.handle._yscale = (- d) * 0.75;
   this.mid._y = this.handle._y = - this.tip._height;
   this.top._y = this.handle._y - this.handle._height;
   this.top._yscale = this.mid._yscale = 100 - Math.abs(d / 8);
   if(screwing && radians - prevRadians < 0 && Math.abs(radians - prevRadians) < 2)
   {
      curScrew.turnedRadians += radians - prevRadians;
      if(curScrew.turnedRadians < neededRadians)
      {
         curScrew.onRelease();
      }
   }
   if(screwing && radians - prevRadians > 0.1)
   {
      if(this.top.turnArrow._alpha < 100)
      {
         this.top.turnArrow._alpha += 5;
      }
   }
   else if(this.top.turnArrow._alpha > -10)
   {
      this.top.turnArrow._alpha -= 5;
   }
   prevRadians = radians;
}
function selectScrew()
{
   screwing = true;
   curScrew = this;
   screwWait = 0;
}
function releaseScrew()
{
   screwing = false;
   curScrew._rotation = 10 * curScrew.turnedRadians;
   curScrew.shad._x = curScrew._x - 4 + curScrew.turnedRadians / 2;
   curScrew.shad._y = curScrew._y + 4 - curScrew.turnedRadians / 2;
   curScrew.shad._rotation = curScrew._rotation;
   curScrew._xscale = curScrew._yscale = 100 - curScrew.turnedRadians;
   if(curScrew.turnedRadians < neededRadians)
   {
      dropCurScrew();
   }
}
function dropCurScrew()
{
   curScrew.dropped = true;
   delete curScrew.onRollOver;
   delete curScrew.onPress;
   delete curScrew.onRelease;
   delete curScrew.onReleaseOutside;
   curScrew.vy = 0;
   curScrew.onEnterFrame = dropScrew;
   if(!bar1.dropped && screw1.dropped && screw2.dropped)
   {
      bar1.dropped = true;
      bar1.vy = 0;
      bar1.onEnterFrame = dropBar;
   }
   if(!bar2.dropped && screw3.dropped && screw4.dropped)
   {
      bar2.dropped = true;
      bar2.vy = 0;
      bar2.onEnterFrame = dropBar;
   }
}
function dropBar()
{
   this.vy += 1;
   this._y += this.vy;
   this._rotation += 1;
   if(this._y > 1000)
   {
      delete this.onEnterFrame;
      this._visible = false;
   }
}
function dropScrew()
{
   this.vy += 1.5;
   this._y += this.vy;
   this.shad._y += this.vy;
   if(this._y > 500)
   {
      delete this.onEnterFrame;
      this._visible = false;
      screwsLeft--;
      if(screwsLeft <= 0)
      {
         winGame();
      }
   }
}
function winGame()
{
   screwdriver.vy = 0;
   screwdriver.onEnterFrame = function()
   {
      this.vy += 1;
      this._y += this.vy;
      this._rotation += 1;
      if(this._y > 1000)
      {
         delete this.onEnterFrame;
         this._visible = false;
         _root.camera.scene.openBarredWindow();
         _root.closePopup();
      }
   };
}
heightScale = 100 / screwdriver.bot._height;
screwing = false;
curScrew = screw1;
screwX = 0;
screwY = 0;
dx = 0;
dy = 0;
d = 0;
radians = 0;
prevRadians = 0;
dRadians = 0;
neededRadians = -20;
screwsLeft = 4;
screwdriver.top.turnArrow._alpha = -10;
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("target");
};
i = 1;
while(i <= 4)
{
   screw = this["screw" + i];
   screw.shad = this["shadow" + i];
   screw.shad._x = screw._x - 4;
   screw.shad._y = screw._y + 4;
   screw.onRollOver = _root.useArrow;
   screw.onPress = selectScrew;
   screw.onRelease = screw.onReleaseOutside = releaseScrew;
   screw.turnedRadians = 0;
   i++;
}
screwdriver.onEnterFrame = moveScrewdriver;
