package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import game.components.timeline.Timeline;
   import game.data.animation.entity.character.Sword;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.CharUtils;
   
   public class TimelineGun extends SpecialAbility
   {
      
      public var _animationClass:Class = Sword;
      
      public var _triggerFrame:String = "fire";
      
      public var _toggleClipName:String;
      
      public var _instanceFlip:String;
      
      private var partEntity:Entity;
      
      public function TimelineGun()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         super.init(node);
         partEntity = CharUtils.getPart(super.entity,"item");
         if(_toggleClipName)
         {
            toggleClip(false);
         }
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var currentState:String = null;
         if(!super.data.isActive)
         {
            currentState = CharUtils.getStateType(entity);
            if(currentState == "stand" || currentState == "climb")
            {
               setActive(true);
               CharUtils.lockControls(super.entity,true,false);
               CharUtils.setAnim(super.entity,_animationClass);
               CharUtils.getTimeline(super.entity).handleLabel("ending",completed);
               CharUtils.getTimeline(super.entity).handleLabel(_triggerFrame,fireGun);
            }
         }
      }
      
      private function fireGun() : void
      {
         var spatial:Spatial = null;
         var clip:MovieClip = null;
         var instanceArray:Array = null;
         var i:uint = 0;
         var child:String = null;
         var timeline:Timeline = partEntity.get(Timeline);
         timeline.play();
         if(_toggleClipName)
         {
            toggleClip(true);
         }
         if(_instanceFlip)
         {
            spatial = entity.get(Spatial);
            clip = partEntity.get(Display).displayObject as MovieClip;
            instanceArray = _instanceFlip.split(".");
            for(i = 0; i < instanceArray.length; )
            {
               child = instanceArray[i];
               clip = clip.getChildByName(child) as MovieClip;
               if(clip)
               {
               }
               i++;
            }
            if(clip)
            {
               if(spatial.scaleX < 0)
               {
                  clip.gotoAndStop(2);
               }
               else
               {
                  clip.gotoAndStop(1);
               }
            }
         }
         actionCall("now_actions");
      }
      
      private function completed() : void
      {
         super.setActive(false);
         CharUtils.stateDrivenOn(super.entity);
         CharUtils.lockControls(super.entity,false,false);
         if(_toggleClipName)
         {
            toggleClip(false);
         }
      }
      
      private function toggleClip(state:Boolean) : void
      {
         var clip:MovieClip = MovieClip(partEntity.get(Display).displayObject);
         if(clip && clip[_toggleClipName])
         {
            clip[_toggleClipName].visible = state;
         }
      }
   }
}

