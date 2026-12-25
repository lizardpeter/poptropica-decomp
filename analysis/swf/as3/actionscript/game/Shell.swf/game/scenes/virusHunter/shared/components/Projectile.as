package game.scenes.virusHunter.shared.components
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
      
      public function Projectile(lifespan:Number = 1, damage:Number = 0.5)
      {
         super();
         this.lifespan = lifespan;
         this.damage = damage;
      }
   }
}

