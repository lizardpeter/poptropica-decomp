package game.components.specialAbility.character
{
   import ash.core.Component;
   
   public class MotionBlur extends Component
   {
      
      public var lifeTime:Number;
      
      public var color:uint;
      
      public var colorize:Boolean;
      
      public var rate:Number;
      
      public var time:Number;
      
      public var quality:Number;
      
      public var startAlpha:Number = 1;
      
      public function MotionBlur(param1:Number = 1, param2:Number = 10, param3:Number = 1, param4:Number = NaN, param5:Number = NaN)
      {
         super();
         this.lifeTime = param1;
         this.color = param4;
         this.quality = param3;
         if(!isNaN(param5))
         {
            this.startAlpha = param5;
         }
         colorize = !isNaN(param4);
         rate = 1 / param2;
         time = 0;
      }
   }
}

