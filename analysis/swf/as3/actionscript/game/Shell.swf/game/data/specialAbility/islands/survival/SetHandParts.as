package game.data.specialAbility.islands.survival
{
   import ash.core.Entity;
   import game.components.entity.character.part.item.ItemMotion;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   
   public class SetHandParts extends SpecialAbility
   {
      
      public var _handFrontValue:String;
      
      public var _handBackValue:String;
      
      private const FRONT_ID:String = "front";
      
      private const BACK_ID:String = "back";
      
      private const DEFAULT_VALUE:String = "hand";
      
      public function SetHandParts()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         var handEntity:Entity = null;
         var itemMotion:ItemMotion = null;
         super.init(node);
         _handFrontValue = super.data.params.byId("front");
         _handBackValue = super.data.params.byId("back");
         if(_handFrontValue)
         {
            handEntity = CharUtils.getPart(node.entity,"hand1");
            if(handEntity)
            {
               itemMotion = new ItemMotion();
               itemMotion.isFront = true;
               handEntity.add(itemMotion);
               SkinUtils.setSkinPart(node.entity,"hand1",_handFrontValue);
            }
         }
         if(_handBackValue)
         {
            handEntity = CharUtils.getPart(node.entity,"hand2");
            if(handEntity)
            {
               itemMotion = new ItemMotion();
               itemMotion.isFront = false;
               handEntity.add(itemMotion);
               SkinUtils.setSkinPart(node.entity,"hand2",_handBackValue);
            }
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         var handEntity:Entity = null;
         if(_handFrontValue)
         {
            handEntity = CharUtils.getPart(node.entity,"hand1");
            if(handEntity)
            {
               handEntity.remove(ItemMotion);
               SkinUtils.setSkinPart(node.entity,"hand1","hand");
            }
         }
         if(_handBackValue)
         {
            handEntity = CharUtils.getPart(node.entity,"hand2");
            if(handEntity)
            {
               handEntity.remove(ItemMotion);
               SkinUtils.setSkinPart(node.entity,"hand2","hand");
            }
         }
      }
   }
}

