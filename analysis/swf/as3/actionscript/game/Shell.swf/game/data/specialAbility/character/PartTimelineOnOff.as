package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Motion;
   import game.components.timeline.Timeline;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.CharUtils;
   
   public class PartTimelineOnOff extends SpecialAbility
   {
      
      public var required:Array = ["partType"];
      
      public var _partType:String;
      
      public var _stopWhenJump:Boolean = false;
      
      public var _stopWhenMove:Boolean = false;
      
      public var _playUntilMove:Boolean = false;
      
      private var _timeline:Timeline;
      
      private var _isOpen:Boolean = false;
      
      private var _action:Class;
      
      private var _label:String;
      
      public function PartTimelineOnOff()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var partEntity:Entity = CharUtils.getPart(super.entity,_partType);
         _timeline = partEntity.get(Timeline);
         if(_playUntilMove)
         {
            if(this.data.isActive)
            {
               return;
            }
            this.data.isActive = true;
         }
         if(_timeline)
         {
            if(_isOpen)
            {
               _timeline.gotoAndPlay("off");
               _isOpen = false;
               super.setActive(false);
            }
            else
            {
               _timeline.gotoAndPlay("on");
               _isOpen = true;
               super.setActive(true);
            }
         }
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var motion:Motion = null;
         if(_timeline)
         {
            motion = super.entity.get(Motion);
            if(_stopWhenJump && super.data.isActive && motion.velocity.y != 0)
            {
               _timeline.gotoAndPlay("off");
               _isOpen = false;
               super.setActive(false);
            }
            if(_stopWhenMove && super.data.isActive && motion.velocity.x != 0)
            {
               _timeline.gotoAndPlay("off");
               _isOpen = false;
               super.setActive(false);
            }
         }
      }
   }
}

