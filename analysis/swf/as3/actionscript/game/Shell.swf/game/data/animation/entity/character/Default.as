package game.data.animation.entity.character
{
   import ash.core.Entity;
   import game.components.entity.character.Character;
   import game.components.entity.character.part.item.ItemMotion;
   import game.data.animation.Animation;
   import game.data.animation.FrameEvent;
   import game.data.animation.entity.RigAnimationData;
   import game.util.CharUtils;
   
   public class Default extends Animation
   {
      
      public const XML_PATH:String = "entity/character/animation/";
      
      public const TYPE_HUMAN:String = "human/";
      
      public const TYPE_CREATURE:String = "creature/";
      
      public const TYPE_HORSE:String = "horse/";
      
      public const TYPE_APE:String = "ape/";
      
      public const TYPE_BIPED:String = "biped/";
      
      public var characterXmlPath:String;
      
      public var creatureXmlPath:String;
      
      public var horseXmlPath:String;
      
      public var apeXmlPath:String;
      
      public var bipedXmlPath:String;
      
      public function Default()
      {
         super();
      }
      
      override public function init(param1:RigAnimationData) : void
      {
         super.init(param1);
         setPartDefault("mouth");
         setPartDefault("eyeState");
      }
      
      override public function addComponentsTo(param1:Entity) : void
      {
         super.addComponentsTo(param1);
      }
      
      private function setPartDefault(param1:String) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:FrameEvent = null;
         _loc2_ = 0;
         while(_loc2_ < data.frames[0].events.length)
         {
            _loc3_ = data.frames[0].events[_loc2_];
            if(_loc3_.type == "setPart")
            {
               if(_loc3_.args[0] == param1)
               {
                  return;
               }
            }
            _loc2_++;
         }
         data.frames[0].addEvent(new FrameEvent("setPart",param1,"default"));
      }
      
      override public function remove(param1:Entity) : void
      {
         super.remove(param1);
      }
      
      protected function isAnimateChar(param1:Entity) : Boolean
      {
         if(Character(param1.get(Character)).type == "portrait")
         {
            return false;
         }
         return true;
      }
      
      protected function turnOffItemMotion(param1:Entity, param2:Boolean = true) : void
      {
         var _loc4_:ItemMotion = null;
         var _loc3_:Entity = CharUtils.getPart(param1,"item");
         if(_loc3_)
         {
            _loc4_ = _loc3_.get(ItemMotion);
            if(!_loc4_)
            {
               _loc3_.add(new ItemMotion());
               _loc4_ = _loc3_.get(ItemMotion);
            }
            if(_loc4_)
            {
               if(param2)
               {
                  _loc4_.state = "shoulder";
               }
               else
               {
                  _loc4_.state = "";
               }
            }
         }
      }
   }
}

