package game.components.ui
{
   import ash.core.Component;
   
   public class Ratio extends Component
   {
      
      private var _decimal:Number = 0;
      
      private var _min:Number = 0;
      
      private var _max:Number = 1;
      
      public function Ratio(param1:Number = 0, param2:Number = 0, param3:Number = 1)
      {
         super();
         this.set(param1,param2,param3);
      }
      
      public function set(param1:Number = 0, param2:Number = 0, param3:Number = 1) : void
      {
         var _loc4_:Boolean = false;
         if(this._min != param2)
         {
            this._min = param2;
            _loc4_ = true;
         }
         if(this._max != param3)
         {
            this._max = param3;
            _loc4_ = true;
         }
         if(_loc4_)
         {
            this.checkMinMax();
         }
         this.decimal = param1;
      }
      
      public function get min() : Number
      {
         return this._min;
      }
      
      public function set min(param1:Number) : void
      {
         if(this._min != param1)
         {
            this._min = param1;
            this.checkMinMax();
            this.decimal = this._decimal;
         }
      }
      
      public function get max() : Number
      {
         return this._max;
      }
      
      public function set max(param1:Number) : void
      {
         if(this._max != param1)
         {
            this._max = param1;
            this.checkMinMax();
            this.decimal = this._decimal;
         }
      }
      
      private function checkMinMax() : void
      {
         var _loc1_:Number = NaN;
         if(this._min > this._max)
         {
            _loc1_ = this._min;
            this._min = this._max;
            this._max = _loc1_;
         }
      }
      
      public function get decimal() : Number
      {
         return this._decimal;
      }
      
      public function set decimal(param1:Number) : void
      {
         if(param1 < this._min)
         {
            param1 = this._min;
         }
         else if(param1 > this._max)
         {
            param1 = this._max;
         }
         if(isFinite(param1))
         {
            this._decimal = param1;
         }
      }
      
      public function setFrom(param1:Number, param2:Number, param3:Number) : void
      {
         this.decimal = (param1 - param2) / (param3 - param2);
      }
      
      public function get percent() : Number
      {
         return this._decimal * 100;
      }
      
      public function set percent(param1:Number) : void
      {
         this.decimal = param1 / 100;
      }
   }
}

