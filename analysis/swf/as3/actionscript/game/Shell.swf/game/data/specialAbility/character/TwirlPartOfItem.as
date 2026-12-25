package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   
   public class TwirlPartOfItem extends SpecialAbility
   {
      
      public var _spinSpeed:Number = 800;
      
      public var _clipName:String = "active_obj";
      
      private var partOfItemEntity:Entity;
      
      public function TwirlPartOfItem()
      {
         super();
      }
      
      override public function destroy() : void
      {
         partOfItemEntity = null;
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         var mc:MovieClip = null;
         super.init(node);
         var partEntity:Entity = CharUtils.getPart(node.entity,"item");
         if(partEntity)
         {
            mc = partEntity.get(Display).displayObject.getChildByName(_clipName);
            if(mc)
            {
               partOfItemEntity = EntityUtils.createMovingEntity(node.entity.group,mc);
            }
            else
            {
               trace("TwirlPartOfItem :: Couldn\'t find movieclip");
               deactivate(node);
            }
         }
         else
         {
            trace("TwirlPartOfItem :: Couldn\'t find Item Part");
            deactivate(node);
         }
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var motion:Motion = null;
         if(partOfItemEntity)
         {
            motion = partOfItemEntity.get(Motion);
            if(!data.isActive)
            {
               setActive(true);
               motion.rotationVelocity = _spinSpeed;
            }
            else
            {
               setActive(false);
               MotionUtils.zeroMotion(partOfItemEntity,"rotation");
               partOfItemEntity.get(Spatial).rotation = 0;
            }
         }
      }
   }
}

