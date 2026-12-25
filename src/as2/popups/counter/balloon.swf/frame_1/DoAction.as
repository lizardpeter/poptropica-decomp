function init()
{
   speed = 0.8;
   t = 0;
   this._x = char._x;
   this._y = char._y - 160;
   vx = 0;
   vy = 0;
   ax = 0;
   ay = 0;
   damp = 0.85;
   r = 130;
   avatarScale = 0.36;
   stringName = char._name + "BalloonString";
   string = scene.createEmptyMovieClip(stringName, scene.getNextHighestDepth());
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
      dx = tx - this._x;
      dy = ty - r - this._y;
      ax = dx / 40;
      ay = dy / 40;
      vx += ax;
      vy += ay;
      vx *= damp;
      vy *= damp;
      this._x += vx;
      this._y += vy;
      speed = Math.sqrt(vx * vx + vy * vy);
      this._rotation += (-1.5 * vx - this._rotation) / 4;
      string.clear();
      string.lineStyle(1, 16777215);
      string.moveTo(tx, ty);
      string.lineTo(this._x, this._y);
      if(!char.avatar)
      {
         string.removeMovieClip();
         this.removeMovieClip();
      }
      if(char._visible && !_parent.pausedGame && dy > -100)
      {
         char.vSpeed -= 1.3;
      }
   };
   if(char == scene.char)
   {
      shape.onRollOver = _root.useArrow;
      shape.onRelease = function()
      {
         delete _root.char.avatar.FunBrain_so.data.counterBalloonFrame;
         delete _root.camera.scene.lastBalloon;
         delete onEnterFrame;
         nextFrame();
      };
   }
}
stop();
scene = this._parent;
avatarScale = 0.36;
onEnterFrame = function()
{
   if(_root.sceneIsVisible)
   {
      init();
   }
};
