package game.data.specialAbility.character
{
   import ash.core.Entity;
   import flash.display.MovieClip;
   import game.components.timeline.Timeline;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.CharUtils;
   
   public class PartTimelineOpenClose extends SpecialAbility
   {
      
      public var required:Array = ["partType"];
      
      public var _partType:String;
      
      public var _childClip:String;
      
      private var partEntity:Entity;
      
      private var partClip:MovieClip;
      
      private var timeline:Timeline;
      
      private var timelineMC:MovieClip;
      
      private var isOpen:Boolean = false;
      
      public function PartTimelineOpenClose()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         if(!super.data.isActive)
         {
            partEntity = CharUtils.getPart(super.entity,_partType);
            timeline = partEntity.get(Timeline);
            if(isOpen)
            {
               doClose();
            }
            else
            {
               doOpen();
            }
         }
      }
      
      private function doOpen() : void
      {
         super.setActive(true);
         timeline.gotoAndPlay("open");
         timeline.handleLabel("close",openComplete);
      }
      
      private function openComplete() : void
      {
         timeline.stop();
         isOpen = true;
         super.setActive(false);
      }
      
      private function doClose() : void
      {
         super.setActive(true);
         timeline.gotoAndPlay("close");
         timeline.handleLabel("ending",closeComplete);
      }
      
      private function closeComplete() : void
      {
         timeline.stop();
         isOpen = false;
         super.setActive(false);
      }
   }
}

