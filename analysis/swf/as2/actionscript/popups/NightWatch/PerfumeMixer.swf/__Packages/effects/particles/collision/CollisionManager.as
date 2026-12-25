class effects.particles.collision.CollisionManager
{
   var _collisionSets;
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
      var _loc2_;
      while(_loc3_ < this._collisionSets.length)
      {
         _loc2_ = 0;
         _loc2_;
         while(_loc2_ < this._collisionSets[_loc3_].targets.length)
         {
            if(this.checkHitTest(this._collisionSets[_loc3_].targets[_loc2_],particle))
            {
               this._collisionSets[_loc3_].handler(particle,this._collisionSets[_loc3_].targets[_loc2_]);
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function checkHitTest(target, particle)
   {
      return target.hitTest(particle.hit);
   }
}
