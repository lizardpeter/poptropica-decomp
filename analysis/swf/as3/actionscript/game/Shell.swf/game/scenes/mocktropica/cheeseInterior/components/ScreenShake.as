package game.scenes.mocktropica.cheeseInterior.components
{
   import ash.core.Component;
   import engine.components.Spatial;
   
   public class ScreenShake extends Component
   {
      
      public var _shakeTarget:Spatial;
      
      public var frequency:Number = 25.132741228718345;
      
      public var shakeTime:Number;
      
      public var _timer:Number;
      
      public var maxShakeX:Number;
      
      public var maxShakeY:Number;
      
      public var timedShake:Boolean = true;
      
      public var _enabled:Boolean = true;
      
      public var _switchEnabled:Boolean = false;
      
      public function ScreenShake(shakeTime:Number = 4, maxShakeX:Number = 20, maxShakeY:Number = 20)
      {
         super();
         this.shakeTime = shakeTime;
         this.maxShakeX = maxShakeX;
         this.maxShakeY = maxShakeY;
      }
      
      public function reset() : void
      {
         this._timer = this.shakeTime;
      }
      
      public function get enabled() : Boolean
      {
         return this._enabled;
      }
      
      public function set enabled(b:Boolean) : void
      {
         this._enabled = b;
         this._switchEnabled = true;
      }
   }
}

