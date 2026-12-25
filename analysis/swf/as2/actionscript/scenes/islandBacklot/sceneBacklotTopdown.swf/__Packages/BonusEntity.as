class BonusEntity extends topDown.entities.PhysicsEntity
{
   var bonus;
   var inst;
   function BonusEntity(clip, b)
   {
      super(clip._x,clip._y,topDown.entities.Entity.RAD_PER_DEG * clip._rotation,clip.hit.getGeometry(),1);
      this.inst = clip;
      clip.hit.swapDepths(clip.getNextHighestDepth());
      clip.hit.removeMovieClip();
      this.bonus = b;
   }
   function kill()
   {
      delete this.bonus;
      super.kill();
   }
   function getBonus()
   {
      return this.bonus;
   }
}
