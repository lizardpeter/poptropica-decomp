package game.systems.dragAndDrop
{
   import ash.core.Component;
   
   public class Capacity extends Component
   {
      
      public var capacity:Number;
      
      public var count:Number;
      
      public var allowOverflow:Boolean;
      
      public function Capacity(param1:Number = 1, param2:Boolean = false, param3:Boolean = false)
      {
         super();
         this.capacity = param1;
         if(param2)
         {
            count = param1;
         }
         else
         {
            count = 0;
         }
         this.allowOverflow = param3;
      }
      
      public function add(param1:Number) : Number
      {
         var _loc2_:Number = param1;
         if(count + param1 > capacity && !infinte || count + capacity < 0 && !infinte)
         {
            if(allowOverflow)
            {
               if(count + param1 > capacity)
               {
                  _loc2_ = capacity - count;
                  count = capacity;
               }
               else
               {
                  _loc2_ = count;
                  count = 0;
               }
            }
            else
            {
               _loc2_ = 0;
            }
         }
         else
         {
            count += param1;
         }
         return _loc2_;
      }
      
      public function remove(param1:Number) : Number
      {
         return add(-param1);
      }
      
      public function get full() : Boolean
      {
         return count == capacity && capacity > 0;
      }
      
      public function get empty() : Boolean
      {
         return count == 0 && capacity > 0;
      }
      
      public function get infinte() : Boolean
      {
         return capacity <= 0;
      }
   }
}

