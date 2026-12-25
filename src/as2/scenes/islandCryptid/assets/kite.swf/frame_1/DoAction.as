function init()
{
   r = 280;
   t = 0;
   this._x = char._x;
   this._y = char._y - r;
   vx = 0;
   vy = 0;
   ax = 0;
   ay = 0;
   damp = 0.85;
   avatarScale = 0.36;
   slack = 0;
   string = _parent.createEmptyMovieClip("kiteString", 2);
   shape.gotoAndStop(char.avatar.FunBrain_so.data.cryptidKiteFrame);
   onEnterFrame = function()
   {
      dir = Math.abs(char._xscale) / char._xscale;
      scaleMag = char._yscale / 100;
      if(!char.speed)
      {
         char.speed = 0;
      }
      if(!char.vSpeed)
      {
         char.vSpeed = 0;
      }
      tx = char._x + scaleMag * (dir * char.avatar._x + dir * avatarScale * char.avatar.hand1._x) + char.speed;
      ty = char._y + scaleMag * (char.avatar._y + avatarScale * char.avatar.hand1._y) + char.vSpeed;
      t += 0.1;
      dx = tx - r / 2 - this._x;
      dy = ty - r - this._y;
      ax = dx / 40 + 1 * Math.sin(t);
      ay = dy / 40 - 1 * Math.sin(t);
      vx += ax;
      vy += ay;
      vx *= damp;
      vy *= damp;
      this._x += vx;
      this._y += vy;
      this._rotation += (3 * vx - this._rotation) / 4;
      if(!_parent.pausedGame && dy > -100)
      {
         char.vSpeed -= 1;
      }
      dx = tx - this._x;
      dy = ty - this._y;
      slack = 200 - Math.sqrt(dx * dx + dy * dy) / 2;
      if(slack < 0)
      {
         slack = 0;
      }
      midX = (tx + this._x) / 2;
      midY = (ty + this._y) / 2 + slack;
      string.clear();
      string.lineStyle(1, 16639932);
      string.moveTo(tx, ty);
      string.curveTo(midX, midY, this._x, this._y);
   };
}
stop();
scene = _root.camera.scene;
char = scene.char;
avatarScale = 0.36;
onEnterFrame = function()
{
   if(_root.sceneIsVisible)
   {
      init();
   }
};
