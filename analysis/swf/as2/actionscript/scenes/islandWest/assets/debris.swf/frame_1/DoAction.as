function moveDebris()
{
   this.t -= this.speed;
   this.bx += 12;
   this._x = this.bx + this.r * Math.cos(this.t);
   this._y = this.by + this.r * Math.sin(this.t);
   this._rotation = 90 * Math.sin(this.t);
   if(this._x > - _root.camera._x + 700)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
var count = 0;
scene = _parent._parent;
char = scene.char;
onEnterFrame = function()
{
   if(Math.random() >= 0.01)
   {
      return undefined;
   }
   count++;
   var _loc2_ = Debris.duplicateMovieClip("d" + count,count);
   _loc2_.gotoAndStop(Math.ceil(Math.random() * _loc2_._totalframes));
   _loc2_.t = 0;
   _loc2_.speed = Math.random() * 0.1 + 0.1;
   _loc2_.r = Math.random() * 20 + 10;
   _loc2_._x = - _root.camera._x - _loc2_.r;
   _loc2_._y = char._y - Math.random() * 200;
   _loc2_._xscale = _loc2_._yscale = Math.random() * 50 + 50;
   _loc2_.bx = _loc2_._x;
   _loc2_.by = _loc2_._y;
   _loc2_.onEnterFrame = moveDebris;
};
