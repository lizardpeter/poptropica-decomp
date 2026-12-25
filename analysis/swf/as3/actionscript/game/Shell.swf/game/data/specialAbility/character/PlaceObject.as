package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import game.data.animation.entity.character.Place;
   import game.data.specialAbility.SpecialAbility;
   import game.data.specialAbility.character.objects.Daisy;
   import game.data.specialAbility.character.objects.Firework;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.MotionUtils;
   
   public class PlaceObject extends SpecialAbility
   {
      
      public var required:Array = ["swfPath"];
      
      public var _swfPath:String;
      
      public var _audioFile:String;
      
      public var _className:Class;
      
      protected var _clip:MovieClip;
      
      private var daisy:Daisy;
      
      private var firework:Firework;
      
      public function PlaceObject()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var currentState:String = CharUtils.getStateType(entity);
         if(currentState == "stand" || currentState == "climb")
         {
            super.setActive(true);
            MotionUtils.zeroMotion(super.entity);
            CharUtils.stateDrivenOff(super.entity,0);
            super.loadAsset(_swfPath,loadComplete);
         }
      }
      
      private function loadComplete(clip:MovieClip) : void
      {
         if(clip == null)
         {
            return;
         }
         _clip = clip;
         CharUtils.lockControls(super.entity,true);
         CharUtils.setAnim(super.entity,Place);
         CharUtils.getTimeline(super.entity).handleLabel("trigger",placeItem);
         CharUtils.getTimeline(super.entity).handleLabel("ending",onAnimEnd);
      }
      
      protected function placeItem() : void
      {
         var objClass:Object = null;
         super.entity.get(Display).container.addChild(_clip);
         var _objectEntity:Entity = new Entity();
         _objectEntity.add(new Display(_clip,super.entity.get(Display).container));
         var handspatial:Spatial = CharUtils.getJoint(super.entity,"hand1").get(Spatial);
         var charspatial:Spatial = super.entity.get(Spatial);
         var xPos:Number = charspatial.x - handspatial.x * charspatial.scale;
         var yPos:Number = charspatial.y + handspatial.y * charspatial.scale;
         var direction:String = super.entity.get(Spatial).scaleX > 0 ? "left" : "right";
         if(direction == "left")
         {
            _clip.scaleX = -1;
            xPos = charspatial.x + handspatial.x * charspatial.scale;
         }
         _objectEntity.add(new Spatial(xPos,yPos));
         super.group.addEntity(_objectEntity);
         if(_audioFile)
         {
            AudioUtils.play(super.group,"effects/" + _audioFile,1.5,false);
         }
         if(_className)
         {
            _clip.gotoAndStop(1);
            objClass = new _className();
            objClass.init(super.group,_objectEntity);
         }
         else
         {
            trace("PlaceObject: class not found");
         }
         additionalSetup(_objectEntity);
      }
      
      protected function additionalSetup(groundEntity:Entity) : void
      {
      }
      
      private function onAnimEnd() : void
      {
         super.setActive(false);
         CharUtils.stateDrivenOn(super.entity);
         CharUtils.lockControls(super.entity,false,false);
      }
   }
}

