class effects.particles.collision.CollisionManager
{
   function CollisionManager()
   {
   }
   function addCollisionSet(collisionSet)
   {
      if(!this._collisionSets)
      {
         this._collisionSets = new Array();
      }
      this._collisionSets.push(collisionSet);
   }
   function update(particle)
   {
      this.checkCollisions(particle);
   }
   function checkCollisions(particle)
   {
      var _loc3_ = 0;
      _loc3_;
      while(_loc3_ < this._collisionSets.length)
      {
         _loc2_ = 0;
         _loc2_;
         while(_loc2_ < this._collisionSets[_loc3_].targets.length)
         {
            if(this.checkHitTest(this._collisionSets[_loc3_].targets[_loc2_], particle))
            {
               this._collisionSets[_loc3_].handler(particle, this._collisionSets[_loc3_].targets[_loc2_]);
            }
            _loc2_++;
         }
         _loc3_++;
      }
   }
   function checkHitTest(target, particle) /*: 3 2 1 */
   {
      return target.hitTest(particle.__get__hit());
   }
}
