class SpeedBoost
{
   var timer;
   var type = 1;
   function SpeedBoost()
   {
      this.timer = 93;
   }
   function reset()
   {
      this.timer = 93;
   }
   function update()
   {
      if(this.timer-- <= 0)
      {
         return true;
      }
      return false;
   }
   function applyPower(v)
   {
      v.drag = 0.96;
   }
   function undoPower(v)
   {
      v.drag = topDown.entities.PhysicsEntity.baseDrag;
   }
}
