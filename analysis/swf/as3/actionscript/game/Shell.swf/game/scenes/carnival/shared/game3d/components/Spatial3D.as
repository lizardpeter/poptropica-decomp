package game.scenes.carnival.shared.game3d.components
{
   import ash.core.Component;
   import flash.display.DisplayObject;
   
   public class Spatial3D extends Component
   {
      
      public var x:Number;
      
      public var y:Number;
      
      public var z:Number;
      
      public var _cx:Number = 0;
      
      public var _cy:Number = 0;
      
      public var _cz:Number = 0;
      
      public var focusScale:Number;
      
      public var enableScaling:Boolean = true;
      
      public var enablePerspective:Boolean = false;
      
      public var enableDepthSwapping:Boolean = true;
      
      public var _displayObject:DisplayObject;
      
      public var _updateDepth:Boolean = true;
      
      public function Spatial3D(tx:Number = 0, ty:Number = 0, tz:Number = 0)
      {
         this.x = tx;
         this.y = ty;
         this.z = tz;
         super();
      }
      
      public function get cx() : Number
      {
         return this._cx;
      }
      
      public function get cy() : Number
      {
         return this._cy;
      }
      
      public function set cz(nz:Number) : void
      {
         if(this._cz != nz)
         {
            this._cz = nz;
            this._updateDepth = true;
         }
      }
      
      public function get cz() : Number
      {
         return this._cz;
      }
   }
}

