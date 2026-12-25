package game.components.hit
{
   import ash.core.Component;
   
   public class Projectile extends Component
   {
      
      public var lifespan:Number;
      
      public var damage:Number;
      
      public var type:String;
      
      public var level:uint = 0;
      
      public var color:uint;
      
      public var size:uint;
      
      public var spin:Number = 0;
      
      public var removeOnHit:Boolean = true;
      
      public function Projectile(param1:Number = 1, param2:Number = 0.5)
      {
         super();
         this.lifespan = param1;
         this.damage = param2;
      }
   }
}

