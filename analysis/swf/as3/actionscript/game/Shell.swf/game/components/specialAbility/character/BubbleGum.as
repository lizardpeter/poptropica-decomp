package game.components.specialAbility.character
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class BubbleGum extends Component
   {
      
      public var gum:Entity;
      
      public var maxScale:Number;
      
      public var ax:Number;
      
      public var ay:Number;
      
      public var vx:Number = 0;
      
      public var vy:Number = 0;
      
      public var maxHeight:Number;
      
      public var popped:Boolean;
      
      public var particleClass:Class;
      
      public var trailsEmitter:Entity;
      
      public function BubbleGum(param1:Entity, param2:Class)
      {
         super();
         gum = param1;
         particleClass = param2;
         maxScale = Math.random() / 2 + 0.75;
         ax = Math.random() * 0.1 - 0.05;
         ay = -Math.random() * 0.1 - 0.1;
         maxHeight = -Math.random() * 5 - 5;
      }
   }
}

