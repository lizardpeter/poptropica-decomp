package game.data.specialAbility.islands.ghd
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Scene;
   import engine.util.Command;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.components.hit.CurrentHit;
   import game.components.timeline.Timeline;
   import game.data.animation.entity.character.Place;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scenes.ghd.shared.mushroom.Mushroom;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   
   public class RubGuano extends SpecialAbility
   {
      
      private const USED_GUANO:String = "used_guano";
      
      private const CLOSE_GUANO:String = "close_guano";
      
      private const NO_USE_GUANO:String = "no_use_guano";
      
      private const LEFT:String = "left";
      
      private const RIGHT:String = "right";
      
      private const FART_1:String = "fart_01.mp3";
      
      private const FART_2:String = "fart_02.mp3";
      
      private const MUSHROOM:String = "mushroom";
      
      private const ROOTS:String = "roots";
      
      private var _dialog:Dialog;
      
      public function RubGuano()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var currentHit:CurrentHit = null;
         var currentHitId:Id = null;
         var mushroomEntity:Entity = null;
         var mushroomNumber:String = null;
         var timeline:Timeline = null;
         _dialog = super.entity.get(Dialog);
         var fsmControl:FSMControl = node.entity.get(FSMControl);
         if(fsmControl.state.type == "stand")
         {
            currentHit = super.entity.get(CurrentHit);
            if(super.shellApi.sceneName.toLowerCase().indexOf("mushroom") > -1 && currentHit && currentHit.hit)
            {
               currentHitId = currentHit.hit.get(Id);
               if(currentHitId.id.indexOf("roots") > -1)
               {
                  mushroomNumber = currentHitId.id.substr(5);
                  mushroomEntity = super.group.getEntityById("mushroom" + mushroomNumber);
                  CharUtils.setAnim(super.entity,Place);
                  timeline = super.entity.get(Timeline);
                  timeline.handleLabel("trigger",Command.create(onPlace,mushroomEntity));
                  SceneUtil.lockInput(super.group);
               }
               else
               {
                  _dialog.sayById("close_guano");
               }
            }
            else
            {
               _dialog.sayById("no_use_guano");
            }
            super.setActive(true);
         }
      }
      
      private function onPlace(mushroomEntity:Entity) : void
      {
         var mushroom:Mushroom = mushroomEntity.get(Mushroom);
         var spatial:Spatial = mushroomEntity.get(Spatial);
         SceneUtil.setCameraPoint(Scene(super.group),spatial.x,spatial.y - 200);
         if(!mushroom.isMoving && !mushroom.isInvalid)
         {
            if(!super.shellApi.checkEvent("used_guano"))
            {
               super.shellApi.completeEvent("used_guano");
            }
            mushroom.isFacingLeft = !mushroom.isFacingLeft;
            mushroom.stemTimeline.play();
            mushroom.stemTimeline.handleLabel("left",Command.create(returnControl,mushroom));
            mushroom.stemTimeline.handleLabel("right",Command.create(returnControl,mushroom));
         }
         var sound:String = Math.random() < 0.5 ? "fart_01.mp3" : "fart_02.mp3";
         AudioUtils.play(super.group,"effects/" + sound);
      }
      
      private function returnControl(mushroom:Mushroom) : void
      {
         mushroom.stemTimeline.removeLabelHandler(returnControl);
         SceneUtil.setCameraTarget(Scene(super.group),super.entity);
         SceneUtil.lockInput(super.group,false);
         CharUtils.stateDrivenOn(super.entity);
         super.setActive(false);
      }
   }
}

