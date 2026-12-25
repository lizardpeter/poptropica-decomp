package game.scenes.mocktropica.robotBossBattle.components
{
   import ash.core.Component;
   import flash.display.DisplayObject;
   
   public class ZDepthNumber extends Component
   {
      
      public var _displayObject:DisplayObject;
      
      public var _updateDepth:Boolean = true;
      
      public var fixed:Boolean = true;
      
      public var ignore:Boolean = false;
      
      private var _z:Number;
      
      public function ZDepthNumber(zValue:Number = 0)
      {
         super();
         if(!isNaN(zValue))
         {
            _z = zValue;
         }
      }
      
      public function get z() : Number
      {
         return _z;
      }
      
      public function set z(zValue:Number) : void
      {
         if(zValue != z)
         {
            _updateDepth = true;
            _z = zValue;
         }
      }
   }
}

