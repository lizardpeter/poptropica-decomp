package game.components.entity.character
{
   import ash.core.Component;
   import game.data.character.CharacterData;
   import game.data.character.CharacterSceneData;
   import org.osflash.signals.Signal;
   
   public class BitmapCharacter extends Component
   {
      
      public var loadComplete:Signal;
      
      public var type:String;
      
      public var variant:String;
      
      public var id:String;
      
      public var loading:Boolean = false;
      
      public var active:Boolean = false;
      
      public var currentCharData:CharacterData;
      
      public var nextCharData:CharacterData;
      
      public var _charSceneData:CharacterSceneData;
      
      public var event:String;
      
      public function BitmapCharacter()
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
               }
            }
         }
      }
   }
}

