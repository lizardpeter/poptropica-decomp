function mcPlasmaBubble()
{
   if(this._parent.color == undefined)
   {
      this.color = 16711680;
   }
   else
   {
      this.color = this._parent.color;
   }
   if(this._parent.size == undefined)
   {
      this.size = 100;
   }
   else
   {
      this.size = this._parent.size;
   }
   if(this._parent.alphas == undefined)
   {
      this.alphas = [80, 0];
   }
   else
   {
      this.alphas = this._parent.alphas;
   }
   var obj = this.createEmptyMovieClip("gradient_mc", this.getNextHighestDepth());
   with(obj)
   {
      fillType = "radial";
      colors = [this.color, 0];
      alphas = this.alphas;
      ratios = [48, 240];
      spreadMethod = "pad";
      interpolationMethod = "RGB";
      focalPointRatio = 0;
      matrix = new flash.geom.Matrix();
      matrix.createGradientBox(this.size, this.size, 0, 0, 0);
      beginGradientFill(fillType, colors, alphas, ratios, matrix, spreadMethod, interpolationMethod, focalPointRatio);
      moveTo(0, 0);
      lineTo(0, this.size);
      lineTo(this.size, this.size);
      lineTo(this.size, 0);
      lineTo(0, 0);
      endFill();
   }
   obj._x -= this.size / 2;
   obj._y -= this.size / 2;
   this.blendMode = "add";
   this.xt = this.xo;
   this._y = this.yo;
   this.dir = Math.random();
   this.max_speed = 1;
   if(this.dir < 0.5)
   {
      this.dir = 1;
   }
   else
   {
      this.dir = -1;
   }
   this.dx = this.reset_dx();
   var new_scale = 80 + random(50);
   this.xtscale = this._yscale = new_scale;
   this.speed = Math.random() * this.max_speed;
   this.interval = setInterval(this.on_enter, 10, this);
   this.interval.mc_base = this;
}
mcPlasmaBubble.prototype = new MovieClip();
mcPlasmaBubble.prototype.reset_dx = function()
{
   var _loc1_ = 0.3 * (Math.random() - 0.5);
   return _loc1_;
};
mcPlasmaBubble.prototype.on_enter = function(mc_base)
{
   mc_base._y += mc_base.dir * mc_base.speed;
   mc_base.xt += mc_base.dx;
   if(mc_base._y < 0)
   {
      mc_base._y = 0;
      mc_base.dir *= -1;
      mc_base.speed = (0.1 + Math.random()) * mc_base.max_speed;
      mc_base.dx = mc_base.reset_dx();
   }
   if(mc_base._y > mc_base._parent.ho)
   {
      mc_base.speed = (0.1 + Math.random()) * mc_base.max_speed;
      mc_base._y = mc_base._parent.ho;
      mc_base.dir *= -1;
      mc_base.dx = mc_base.reset_dx();
   }
   if(mc_base.xt < 0)
   {
      mc_base.xt = 0;
      mc_base.dx *= -1;
   }
   if(mc_base.xt > mc_base._parent.wo)
   {
      mc_base.xt = mc_base._parent.wo;
      mc_base.dx *= -1;
   }
   mc_base._x = mc_base.xt - mc_base._parent.wo / 2;
};
Object.registerClass("mcPlasmaBubble", mcPlasmaBubble);
