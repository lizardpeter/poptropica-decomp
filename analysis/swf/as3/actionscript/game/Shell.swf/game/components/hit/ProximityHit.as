package game.components.hit
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class ProximityHit extends Component
   {
      
      public var hitRange:Number;
      
      public var hitWidth:Number;
      
      public var hitHeight:Number;
      
      public var isHit:Boolean = false;
      
      public var colliderX:Number;
      
      public var colliderY:Number;
      
      public var colliderId:String;
      
      public var colliderWidth:Number;
      
      public var colliderHeight:Number;
      
      public var colliderEntity:Entity;
      
      public function ProximityHit(param1:Number = -1, param2:Number = -1, param3:Number = -1)
      {
         super();
         this.hitWidth = param1;
         this.hitHeight = param2;
         this.hitRange = param3;
      }
   }
}

