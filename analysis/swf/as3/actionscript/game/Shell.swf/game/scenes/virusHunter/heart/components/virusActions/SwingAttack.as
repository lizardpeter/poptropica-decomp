package game.scenes.virusHunter.heart.components.virusActions
{
   import ash.core.Entity;
   
   public class SwingAttack extends VirusAction
   {
      
      protected var baseRotate:Number;
      
      protected var maxRotate:Number = 24;
      
      public var springConst:Number = 0.1;
      
      public var numSwings:Number = 1.25;
      
      public var period:Number;
      
      public function SwingAttack(virus:Entity)
      {
         super(virus);
         baseRotate = spatial.rotation;
         period = 2 * 3.141592653589793 * Math.sqrt(1 / springConst);
      }
      
      override public function start(doneFunc:Function = null) : void
      {
         super.start(doneFunc);
         baseRotate = spatial.rotation;
         var dtheta:Number = spatial.rotation - baseRotate;
         if(dtheta > 180)
         {
            dtheta -= 360;
         }
         else if(dtheta < -180)
         {
            dtheta += 360;
         }
         if(motion.rotationVelocity >= 0)
         {
            motion.rotationVelocity = Math.sqrt(springConst) * maxRotate;
         }
         else
         {
            motion.rotationVelocity = -Math.sqrt(springConst) * maxRotate;
         }
         timer = 0;
      }
      
      public function setPeriod(period:Number) : void
      {
         this.period = period;
         springConst = 2 * 3.141592653589793 / period;
         springConst *= springConst;
      }
      
      override public function update(time:Number) : void
      {
         var dtheta:Number = NaN;
         timer += time;
         if(timer > numSwings * period)
         {
            onActionDone();
         }
         else
         {
            dtheta = baseRotate - spatial.rotation;
            if(dtheta > 180)
            {
               dtheta -= 360;
            }
            else if(dtheta < -180)
            {
               dtheta += 360;
            }
            motion.rotationVelocity += springConst * dtheta * time;
         }
      }
   }
}

