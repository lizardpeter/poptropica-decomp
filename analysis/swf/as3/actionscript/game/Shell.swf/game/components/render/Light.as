package game.components.render
{
   import ash.core.Component;
   
   public class Light extends Component
   {
      
      public var radius:Number;
      
      public var darkAlpha:Number;
      
      public var gradient:Boolean;
      
      public var color:uint;
      
      public var color2:uint;
      
      public var lightAlpha:Number;
      
      public function Light(param1:Number = 100, param2:Number = 0.9, param3:Number = 0, param4:Boolean = true, param5:uint = 0, param6:uint = 0)
      {
         super();
         this.radius = param1;
         this.darkAlpha = param2;
         this.gradient = param4;
         this.color = param5;
         this.color2 = param6;
         this.lightAlpha = param3;
      }
   }
}

