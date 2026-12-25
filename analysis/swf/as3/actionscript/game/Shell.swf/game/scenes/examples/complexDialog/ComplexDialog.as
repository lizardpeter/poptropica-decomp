package game.scenes.examples.complexDialog
{
   import ash.core.Entity;
   import engine.components.Camera;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.character.Character;
   import game.components.motion.Edge;
   import game.components.scene.SceneInteraction;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.PlatformerGameScene;
   import game.util.CharUtils;
   
   public class ComplexDialog extends PlatformerGameScene
   {
      
      public function ComplexDialog()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/complexDialog/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         super.shellApi.eventTriggered.add(handleEventTriggered);
      }
      
      private function handleEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "playerSmall")
         {
            CharUtils.setScale(super.player,0.2);
         }
         else if(event == "playerBig")
         {
            CharUtils.setScale(super.player,0.8);
         }
         else if(event == "playerNormal")
         {
            CharUtils.setScale(super.player,0.4);
         }
      }
      
      private function setupCustomDialog() : void
      {
         var entity:Entity = new Entity();
         var dialog:Dialog = new Dialog();
         dialog.faceSpeaker = true;
         dialog.dialogPositionPercents = new Point(0,1);
         entity.add(dialog);
         entity.add(new Id("customDialog"));
         entity.add(new Spatial());
         entity.add(new Display(_hitContainer["customDialog"]));
         entity.add(new Edge(33,66,33,0));
         entity.add(new Character());
         InteractionCreator.addToEntity(entity,["down"]);
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.offsetX = 120;
         sceneInteraction.offsetY = 0;
         entity.add(sceneInteraction);
         super.addEntity(entity);
      }
      
      override protected function addCharacterDialog(container:Sprite) : void
      {
         setupCustomDialog();
         super.addCharacterDialog(container);
      }
      
      override protected function allCharactersLoaded() : void
      {
         super.allCharactersLoaded();
         var wizard:Entity = super.getEntityById("wizard");
         Dialog(wizard.get(Dialog)).complete.add(wizardDialogComplete);
         Dialog(wizard.get(Dialog)).start.add(wizardDialogStart);
      }
      
      private function wizardDialogComplete(dialogData:DialogData) : void
      {
         trace("wizard done talking! " + dialogData.id);
      }
      
      private function wizardDialogStart(dialogData:DialogData) : void
      {
         trace("wizard started talking!" + dialogData.id);
      }
      
      public function cycleZoom() : void
      {
         var cameraEntity:Entity = super.getEntityById("camera");
         var camera:Camera = cameraEntity.get(Camera);
         if(camera.scaleTarget == 0.5)
         {
            camera.scaleTarget = 2;
         }
         else if(camera.scaleTarget == 2)
         {
            camera.scaleTarget = 1;
         }
         else
         {
            camera.scaleTarget = 0.5;
         }
      }
   }
}

