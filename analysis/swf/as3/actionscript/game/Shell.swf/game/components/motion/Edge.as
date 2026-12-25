package game.components.motion
{
   import ash.core.Component;
   import flash.geom.Rectangle;
   
   public class Edge extends Component
   {
      
      public var unscaled:Rectangle = new Rectangle();
      
      public var rectangle:Rectangle = new Rectangle();
      
      private var _scaleX:Number = 1;
      
      private var _scaleY:Number = 1;
      
      public function Edge(param1:Number = 0, param2:Number = 0, param3:Number = 0, param4:Number = 0)
      {
         super();
         this.unscaled.setTo(param1,param2,param3,param4);
         this.scaleX = 1;
         this.scaleY = 1;
      }
      
      public function set scale(param1:Number) : void
      {
         this.scaleX = param1;
         this.scaleY = param1;
      }
      
      public function get scaleX() : Number
      {
         return this._scaleX;
      }
      
      public function set scaleX(param1:Number) : void
      {
         if(isFinite(param1))
         {
            this._scaleX = param1;
            if(this._scaleX >= 0)
            {
               this.rectangle.x = this.unscaled.x * this._scaleX;
               this.rectangle.width = this.unscaled.width * this._scaleX;
            }
            else
            {
               this.rectangle.x = -this.unscaled.right * -this._scaleX;
               this.rectangle.width = this.unscaled.width * -this._scaleX;
            }
         }
      }
      
      public function get scaleY() : Number
      {
         return this._scaleY;
      }
      
      public function set scaleY(param1:Number) : void
      {
         if(isFinite(param1))
         {
            this._scaleY = param1;
            if(this._scaleY >= 0)
            {
               this.rectangle.y = this.unscaled.y * this._scaleY;
               this.rectangle.height = this.unscaled.height * this._scaleY;
            }
            else
            {
               this.rectangle.y = -this.unscaled.bottom * -this._scaleY;
               this.rectangle.height = this.unscaled.height * -this._scaleY;
            }
         }
      }
   }
}

