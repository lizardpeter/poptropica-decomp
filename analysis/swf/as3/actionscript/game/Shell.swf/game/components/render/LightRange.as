package game.components.render
{
   import ash.core.Component;
   
   public class LightRange extends Component
   {
      
      public var minRadius:Number;
      
      public var maxDarkAlpha:Number;
      
      public var maxLightAlpha:Number;
      
      public var range:Number;
      
      public var baseDarkAlpha:Number;
      
      public var baseLightAlpha:Number;
      
      public var baseRadius:Number;
      
      public var horizontalRange:Boolean = false;
      
      private var _min:Number;
      
      private var _max:Number;
      
      public function LightRange(param1:Number = 0, param2:Number = 1000, param3:Number = 100, param4:Number = 0.8, param5:Number = 0, param6:Boolean = false)
      {
         super();
         this.min = param1;
         this.max = param2;
         this.minRadius = param3;
         this.maxDarkAlpha = param4;
         this.maxLightAlpha = param5;
         this.horizontalRange = param6;
      }
      
      public function set min(param1:Number) : void
      {
         _min = param1;
         this.range = _max - _min;
      }
      
      public function set max(param1:Number) : void
      {
         _max = param1;
         this.range = _max - _min;
      }
      
      public function get min() : Number
      {
         return _min;
      }
      
      public function get max() : Number
      {
         return _max;
      }
   }
}

