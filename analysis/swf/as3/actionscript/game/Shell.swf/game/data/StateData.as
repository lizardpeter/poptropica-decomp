package game.data
{
   import game.components.entity.State;
   import game.util.DataUtils;
   
   public class StateData
   {
      
      public var id:String;
      
      public var _parent:State;
      
      private var _invalidate:Boolean = false;
      
      protected var _value:*;
      
      private var _parentStateData:StateData;
      
      public var childrenStates:Vector.<StateData>;
      
      public function StateData(param1:String = "", param2:* = null)
      {
         super();
         invalidate = true;
         this.id = param1;
         if(param2 != null)
         {
            _value = param2;
         }
      }
      
      public function get invalidate() : Boolean
      {
         return _invalidate;
      }
      
      public function set invalidate(param1:Boolean) : void
      {
         _invalidate = param1;
         if(param1)
         {
            if(_parent)
            {
               _parent.invalidate = true;
            }
         }
      }
      
      public function get value() : *
      {
         return _value;
      }
      
      public function set value(param1:*) : void
      {
         if(this.value != param1)
         {
            this.invalidate = true;
            _value = param1;
         }
      }
      
      public function manualInvalidate(param1:* = true) : void
      {
         var _loc2_:int = 0;
         invalidate = param1;
         if(_parent)
         {
            _parent.invalidate = param1;
         }
         if(childrenStates)
         {
            _loc2_ = 0;
            while(_loc2_ < childrenStates.length)
            {
               childrenStates[_loc2_].manualInvalidate(param1);
               _loc2_++;
            }
         }
      }
      
      public function parse(param1:XML) : void
      {
         this.id = DataUtils.getString(param1.attribute("id"));
         _value = param1;
      }
      
      public function get parentStateData() : StateData
      {
         return _parentStateData;
      }
      
      public function set parentStateData(param1:StateData) : void
      {
         _parentStateData = param1;
         if(param1.childrenStates == null)
         {
            param1.childrenStates = new Vector.<StateData>();
         }
         param1.childrenStates.push(this);
      }
      
      public function addChildState(param1:StateData) : StateData
      {
         param1.parentStateData = this;
         return param1;
      }
   }
}

