package game.components.entity.character.part
{
   import ash.core.Component;
   import game.util.DataUtils;
   import org.osflash.signals.Signal;
   
   public class SkinPart extends Component
   {
      
      public static const EMPTY:String = "empty";
      
      public static const PREVIOUS_VALUE:String = "previous";
      
      public static const DEFAULT_VALUE:String = "default";
      
      public var id:String;
      
      public var _invalidate:Boolean = false;
      
      public var loaded:Signal;
      
      public var refreshDisplay:Boolean;
      
      public var hidden:Boolean = false;
      
      public var reload:Boolean = false;
      
      public var empty:Boolean = false;
      
      public var restart:Boolean = false;
      
      public var lock:Boolean = false;
      
      private var _value:*;
      
      private var _permanent:*;
      
      private var _saveValue:Boolean;
      
      public function SkinPart(param1:String = "", param2:* = null)
      {
         super();
         this.id = param1;
         if(param2 != null)
         {
            setValue(param2);
         }
         loaded = new Signal(SkinPart);
      }
      
      public function get value() : *
      {
         return _value;
      }
      
      public function get permanent() : *
      {
         return _permanent;
      }
      
      public function get saveValue() : Boolean
      {
         return _saveValue;
      }
      
      public function saveComplete() : void
      {
         _saveValue = false;
      }
      
      public function setValue(param1:*, param2:Boolean = true) : void
      {
         if(!lock)
         {
            if(DataUtils.isValidStringOrNumber(param1))
            {
               if(param1 != "previous")
               {
                  if(param1 == "default")
                  {
                     if(revertValue())
                     {
                        _invalidate = true;
                     }
                  }
                  else
                  {
                     if(typeof param1 == "string")
                     {
                        param1 = String(param1).toLowerCase();
                     }
                     if(param1 == "empty")
                     {
                        if(_value != "empty")
                        {
                           _value = param1;
                           _invalidate = true;
                        }
                     }
                     else
                     {
                        _value = param1;
                        _invalidate = true;
                     }
                     if(param2 && _permanent != param1)
                     {
                        _permanent = param1;
                        _saveValue = true;
                     }
                  }
               }
            }
         }
      }
      
      public function revertValue() : Boolean
      {
         if(_value != _permanent)
         {
            if(_permanent)
            {
               setValue(_permanent,true);
            }
            else
            {
               this.remove();
            }
            return true;
         }
         return false;
      }
      
      public function confirmValue() : void
      {
         _permanent = _value;
      }
      
      public function isPermanent() : Boolean
      {
         return _value == _permanent;
      }
      
      public function remove(param1:Boolean = true) : void
      {
         this.setValue("empty",param1);
      }
      
      public function get isEmpty() : Boolean
      {
         return value == "empty";
      }
   }
}

