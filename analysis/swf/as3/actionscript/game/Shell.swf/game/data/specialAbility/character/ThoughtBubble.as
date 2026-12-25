package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionChain;
   import game.util.TimelineUtils;
   
   public class ThoughtBubble extends SpecialAbility
   {
      
      public var required:Array = ["swfPath"];
      
      public var _swfPath:String;
      
      private const OFFSET_Y:Number = 90;
      
      private const ANIM_DELAY:int = 64;
      
      private const SCALE_INCREMENT:Number = 0.05;
      
      private var _clip:MovieClip;
      
      private var _thoughtEntity:Entity;
      
      private var _animationTime:Number = 0;
      
      private var _pauseScaling:Boolean = false;
      
      private var _scaleDown:Boolean = false;
      
      public function ThoughtBubble()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         if(!super.data.isActive && _swfPath)
         {
            super.setActive(true);
            super.loadAsset(_swfPath,loadComplete);
         }
      }
      
      private function loadComplete(clip:MovieClip) : void
      {
         if(clip == null)
         {
            return;
         }
         var charSpatial:Spatial = super.entity.get(Spatial);
         _clip = clip;
         clip.visible = false;
         _thoughtEntity = new Entity();
         _thoughtEntity.add(new Display(clip,super.entity.get(Display).container));
         super.group.addEntity(_thoughtEntity);
         var spatial:Spatial = new Spatial(charSpatial.x,charSpatial.y - 90);
         spatial.scaleX = spatial.scaleY = 0;
         _thoughtEntity.add(spatial);
         _pauseScaling = false;
         _scaleDown = false;
         _animationTime = 0;
         var vTimeline:Entity = TimelineUtils.convertClip(clip.content,super.group);
         TimelineUtils.onLabel(vTimeline,"ending",endPopupAnim);
         actionCall("now_actions");
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var thoughtSpatial:Spatial = null;
         var charSpatial:Spatial = null;
         if(_thoughtEntity)
         {
            thoughtSpatial = _thoughtEntity.get(Spatial);
            charSpatial = super.entity.get(Spatial);
            thoughtSpatial.x = charSpatial.x;
            thoughtSpatial.y = charSpatial.y - 90;
            if(!_pauseScaling && !_scaleDown)
            {
               thoughtSpatial.scaleX += 0.05;
               thoughtSpatial.scaleY += 0.05;
            }
            if(thoughtSpatial.scaleX >= 1)
            {
               _pauseScaling = true;
            }
            if(_pauseScaling)
            {
               _animationTime++;
            }
            if(_animationTime >= 64)
            {
               _pauseScaling = false;
               _scaleDown = true;
               thoughtSpatial.scaleX -= 0.05;
               thoughtSpatial.scaleY -= 0.05;
            }
            if(thoughtSpatial.scaleX <= 0)
            {
               thoughtSpatial.scaleX = thoughtSpatial.scaleY = 0;
            }
         }
      }
      
      private function endPopupAnim() : void
      {
         if(_thoughtEntity)
         {
            removePopup();
            if(!actionCall("after_actions",null,endAbility))
            {
               endAbility();
            }
         }
      }
      
      private function endAbility(action:ActionChain = null) : void
      {
         super.setActive(false);
      }
      
      private function removePopup() : void
      {
         super.group.removeEntity(_thoughtEntity);
         _thoughtEntity = null;
         _clip = null;
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         if(_thoughtEntity)
         {
            removePopup();
         }
      }
   }
}

