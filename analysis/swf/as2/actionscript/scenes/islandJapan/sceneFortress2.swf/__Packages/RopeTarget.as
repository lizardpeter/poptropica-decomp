class RopeTarget extends MovieClip
{
   var target;
   var starHit = true;
   function RopeTarget()
   {
      super();
   }
   function init(t)
   {
      this.target = t;
   }
   function starHitFunction(star)
   {
      this.target.breakRope();
      delete this.starHitFunction;
      this.starHit = false;
      this._visible = false;
      star._parent.destroyStar(star);
   }
}
