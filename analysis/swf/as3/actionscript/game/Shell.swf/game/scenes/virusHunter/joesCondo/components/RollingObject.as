package game.scenes.virusHunter.joesCondo.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import flash.display.MovieClip;
   import flash.geom.Point;
   
   public class RollingObject extends Component
   {
      
      public var myEntity:Entity;
      
      public var pusher:Entity;
      
      public var pushRate:Number = 0.05;
      
      public var motion:Motion;
      
      public var friction:Number = 0.9;
      
      public var radius:Number = 10;
      
      public function RollingObject(owner:Entity, pusher:Entity = null)
      {
         super();
         myEntity = owner;
         this.pusher = pusher;
         motion = owner.get(Motion) as Motion;
         if(motion == null)
         {
         }
         motion.friction = new Point(0,0);
         motion.acceleration = new Point(0,100);
         var clip:MovieClip = owner.get(Display).displayObject as MovieClip;
         if(clip != null)
         {
            radius = clip.width / 2;
         }
      }
      
      public function onHit(objectId:String, hitterId:String) : void
      {
         var charMotion:Motion = pusher.get(Motion) as Motion;
         if(motion == null || charMotion == null)
         {
            return;
         }
         motion.velocity.x += pushRate * charMotion.velocity.x;
      }
   }
}

