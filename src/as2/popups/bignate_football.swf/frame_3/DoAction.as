function initBall()
{
   velX = 0;
   velY = 0;
   velZ = 0;
   t = 0;
   scored = false;
   goalX = Math.random() * 400 + 120;
   goalY = Math.random() * 190 + 50;
   ball._x = ball.startX;
   ball._y = ball.startY;
   ball._xscale = ball._yscale = 100;
   ball._rotation = 0;
   ball._alpha = 0;
   goal.swapDepths(10);
   table.swapDepths(12);
   ball.swapDepths(14);
   heightArrow.swapDepths(16);
   onEnterFrame = aimBall;
   ball.onRelease = clickBall;
   heightArrow._visible = true;
}
function clickBall()
{
   delete ball.onRelease;
   heightArrow._visible = false;
   velX = (midX - ball._x) / 8;
   velY = (ball._y - _ymouse) / 2 - 20;
   velZ = -5;
   if(velY < -40)
   {
      velY = -40;
   }
   else if(velY > -25)
   {
      velY = -25;
   }
   ball.side.startScale = ball.side._xscale;
   if(ball._x > midX)
   {
      spin = 1;
   }
   else
   {
      spin = -1;
   }
   ball._alpha = 100;
   onEnterFrame = shootBall;
}
function aimBall()
{
   if(ball._alpha < 100)
   {
      ball._alpha += 10;
   }
   ball._x += (_xmouse - ball._x) / 4;
   ball.side._xscale = -100 * (_xmouse - midX) / 500;
}
function shootBall()
{
   velY += gravity;
   velX *= zDamp;
   velY *= zDamp;
   velZ *= zDamp;
   ball._x += velX;
   ball._y += velY;
   ball._xscale = ball._yscale += velZ;
   t += 0.3;
   ball.side._xscale = ball.side.startScale + spin * 80 * Math.sin(t);
   ball._rotation = spin * 0.5 * 180 * t / 3.141592653589793;
   groundSpeed *= zDamp;
   ground._y += groundSpeed;
   if(ball._y > table._y && ball._xscale < 50)
   {
      initBall();
   }
   if(ball._xscale < 30 && !scored)
   {
      scored = true;
      shots++;
      if(goal.hands.hitTest(ball._x + _root._x, ball._y + _root._y, true))
      {
         missGoal();
         velZ = 1;
         ball.swapDepths(11);
         spin *= -1;
      }
      else if(goal.hit.hitTest(ball._x + _root._x, ball._y + _root._y, true))
      {
         hits++;
         makeGoal();
         ball.swapDepths(9);
      }
      else
      {
         missGoal();
         ball.swapDepths(9);
      }
      tally();
   }
}
function makeGoal()
{
   attachMovie("Ring", "ring", 100);
   ring._x = ball._x;
   ring._y = ball._y;
   ring.onEnterFrame = function()
   {
      this._xscale = this._yscale += 10;
      this._alpha -= 10;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
}
function missGoal()
{
   attachMovie("Miss", "miss", 100);
   miss._x = ball._x;
   miss._y = ball._y;
   miss.onEnterFrame = function()
   {
      this._xscale = this._yscale += 10;
      this._alpha -= 10;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
}
function tally()
{
   table.fldScore.text = hits + "/" + shots;
   if(shots >= 5)
   {
      _root.pointer.gotoAndStop("loading");
      ball._visible = false;
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 30)
         {
            delete onEnterFrame;
            if(hits >= 3)
            {
               _root.camera.scene.winFootball();
            }
            else
            {
               _root.camera.scene.loseFootball();
            }
            _root.unPauseGame();
            _root.popupBack._visible = false;
            _root.popupClip.removeMovieClip();
         }
      };
   }
}
stop();
midX = stageWidth / 2;
gravity = 1;
zDamp = 0.95;
groundSpeed = -8;
hits = 0;
shots = 0;
ball.startX = ball._x;
ball.startY = ball._y;
initBall();
ball.onRollOver = function()
{
   _root.useArrow();
   heightArrow.tAlpha = 50;
};
_root.popupBack.btnClose.onRollOver = _root.useArrow;
ball.onRollOut = _root.popupBack.btnClose.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
   heightArrow.tAlpha = 0;
};
goal.onEnterFrame = function()
{
   this._x += (goalX - this._x) / 8;
   this._y += (goalY - this._y) / 8;
};
heightArrow.tAlpha = 0;
heightArrow.onEnterFrame = function()
{
   this._x = ball._x;
   this._y = ball._y - 60;
   this._alpha += (this.tAlpha - this._alpha) / 4;
   this._yscale = 0 - (ball._y - _ymouse) + 70;
   if(this._yscale < 0)
   {
      this._yscale = 0;
   }
   this._rotation = (midX - ball._x) / 4;
};
