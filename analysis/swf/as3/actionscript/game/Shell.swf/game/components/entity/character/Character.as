package game.components.entity.character
{
   import ash.core.Component;
   import game.data.character.CharacterData;
   import game.data.character.CharacterSceneData;
   import org.osflash.signals.Signal;
   
   public class Character extends Component
   {
      
      public var loadComplete:Signal;
      
      public var costumizable:Boolean = true;
      
      public var type:String;
      
      public var variant:String;
      
      public var id:String;
      
      public var loading:Boolean = false;
      
      public var active:Boolean = false;
      
      public var currentCharData:CharacterData;
      
      public var nextCharData:CharacterData;
      
      public var _charSceneData:CharacterSceneData;
      
      public var event:String;
      
      public var scaleDefault:Number;
      
      public function Character()
      {
         super();
         loadComplete = new Signal();
      }
      
      public function eventTriggered(param1:String, param2:Boolean = true, param3:Boolean = false, param4:String = null) : void
      {
         var _loc5_:CharacterData = null;
         if(_charSceneData != null)
         {
            _loc5_ = _charSceneData.getCharData(param1);
            if(_loc5_ != null)
            {
               this.event = param1;
               if(param4 == null)
               {
                  this.nextCharData = _loc5_;
                  this.type = _loc5_.type;
                  this.variant = _loc5_.variant;
               }
            }
         }
      }
      
      public function hasDormantEvent(param1:String) : Boolean
      {
         var _loc2_:CharacterData = null;
         if(_charSceneData != null)
         {
            _loc2_ = _charSceneData.getCharData(param1);
            if(_loc2_ != null)
            {
               if(_loc2_ != currentCharData)
               {
                  return true;
               }
            }
         }
         return false;
      }
   }
}

