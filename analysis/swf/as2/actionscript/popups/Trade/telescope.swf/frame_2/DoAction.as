function completeLight()
{
   scene.raft.light.showLight();
}
function win()
{
   showSay(5);
   _root.scene.getRaft();
}
function showSay(frameNum)
{
   say.gotoAndStop(frameNum);
   say._xscale = say._yscale = 0;
   say._visible = true;
   say.onEnterFrame = function()
   {
      this._xscale = this._yscale += (100 - this._xscale) / 4;
   };
}
midX = stageWidth / 2;
midY = stageHeight / 2;
char = _root.char;
vx = 0;
vy = 0;
say._visible = false;
if(!char.avatar.checkItem(183))
{
   mirror._visible = false;
}
mirror.onRollOver = _root.useArrow;
mirror.onRelease = function()
{
   if(sawRaft)
   {
      _root.popupClose._visible = false;
      takeClick.onRollOver = function()
      {
         _root.pointer.gotoAndStop("loading");
      };
      light.showLight();
   }
   else if(sawPirate)
   {
      showSay(4);
   }
   else
   {
      showSay(3);
   }
};
if(char.avatar.checkEvent("trade_usedCandle"))
{
   scene.ship = scene.raft;
   scene.crawfish._visible = false;
}
else
{
   scene.ship = scene.crawfish;
   scene.raft._visible = false;
}
scene.ship.t = 0;
scene.ship.by = ship._y;
scene.ship.onEnterFrame = function()
{
   this.t += 0.1;
   this._y = this.by + 4 + 4 * Math.sin(this.t);
   this._rotation = 2 * Math.cos(this.t);
   if(this._x < scene.rightLimit - 200)
   {
      this._x += 0.5;
   }
};
onEnterFrame = function()
{
   if(sawRaft)
   {
      scene.raft.coordinates.x = 0;
      scene.raft.coordinates.y = 0;
      scene.raft.localToGlobal(scene.raft.coordinates);
      tx = scene.raft.coordinates.x - _root._x;
      ty = scene.raft.coordinates.y - 50 - _root._y;
   }
   else
   {
      tx = _xmouse;
      ty = _ymouse;
   }
   dx = tx - midX;
   dy = ty - midY;
   dist = Math.sqrt(dx * dx + dy * dy);
   if(dist < 185)
   {
      vx += ((- dx) / 10 - vx) / 8;
      vy += ((- dy) / 10 - vy) / 8;
   }
   else
   {
      vx += (- vx) / 8;
      vy += (- vy) / 8;
   }
   scene._x += vx;
   scene._y += vy;
   if(scene._x > 0)
   {
      scene._x = 0;
   }
   else if(scene._x < - scene.rightLimit + stageWidth)
   {
      scene._x = - scene.rightLimit + stageWidth;
   }
   if(scene._y > 0)
   {
      scene._y = 0;
   }
   else if(scene._y < - scene.downLimit + stageHeight)
   {
      scene._y = - scene.downLimit + stageHeight;
   }
};
if(char.avatar.checkEvent("trade_usedMirror"))
{
   scene.raft._visible = false;
}
else
{
   hit.onEnterFrame = function()
   {
      if(this.hitTest(scene.ship))
      {
         if(scene.raft._visible)
         {
            sawRaft = true;
            showSay(2);
            char.avatar.completeEvent("trade_sawRaft");
         }
         else
         {
            sawPirate = true;
            showSay(1);
         }
         delete this.onEnterFrame;
      }
   };
}
