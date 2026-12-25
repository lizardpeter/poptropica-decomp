class effects.particles.collision.CollisionSet
{
   function CollisionSet(targets, handler)
   {
      this._targets = targets;
      this._handler = handler;
   }
   function get targets()
   {
      return this._targets;
   }
   function get handler()
   {
      return this._handler;
   }
}
