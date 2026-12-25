package game.scenes.myth.olympusMuseum
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.character.Character;
   import game.components.hit.Zone;
   import game.components.motion.Edge;
   import game.components.scene.SceneInteraction;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.AudioGroup;
   import game.scenes.myth.shared.MythScene;
   import game.util.SceneUtil;
   
   public class OlympusMuseum extends MythScene
   {
      
      private var tourIndex:Number = 0;
      
      private var cameraTargets:Vector.<Entity>;
      
      private var dialogEnts:Vector.<Entity>;
      
      public function OlympusMuseum()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/myth/olympusMuseum/";
         super.init(container);
         cameraTargets = new Vector.<Entity>();
         dialogEnts = new Vector.<Entity>();
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         super.shellApi.eventTriggered.add(eventTriggers);
         setupInfoPlaques();
         setupTourPanning();
         setUpTourButton();
         setupTourStartZone();
      }
      
      override protected function addGroups() : void
      {
         var audioGroup:AudioGroup = addAudio();
         super.addCamera();
         super.addCollisions(audioGroup);
         super.addCharacters();
         addCharacterDialog(this.uiLayer);
         addUI(this.uiLayer);
         super.addDoors(audioGroup);
         super.addItems();
         super.addPhotos();
         addBaseSystems();
      }
      
      override protected function addCharacterDialog(container:Sprite) : void
      {
         setupTourDialog();
         super.addCharacterDialog(container);
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
      }
      
      private function setupInfoPlaques() : void
      {
         var i:int = 0;
         var infoId:String = null;
         var plaqueCount:int = 14;
         for(i = 1; i <= plaqueCount; )
         {
            infoId = "infoInteraction" + i;
            SceneInteraction(super.getEntityById(infoId).get(SceneInteraction)).reached.add(Command.create(playInfo,infoId));
            i++;
         }
      }
      
      private function playInfo(character:Entity, interactionEntity:Entity, infoId:String) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById(infoId);
      }
      
      private function setupTourDialog() : void
      {
         var i:int = 0;
         var entity:Entity = null;
         var dialog:Dialog = null;
         var sceneInteraction:SceneInteraction = null;
         for(i = 1; i <= 8; )
         {
            entity = new Entity();
            dialog = new Dialog();
            dialog.faceSpeaker = true;
            dialog.dialogPositionPercents = new Point(0,1);
            entity.add(dialog);
            entity.add(new Id("customDialog" + i));
            entity.add(new Spatial());
            entity.add(new Display(_hitContainer["customDialog" + i]));
            entity.add(new Edge(30,30,30,30));
            entity.add(new Character());
            InteractionCreator.addToEntity(entity,["click"]);
            sceneInteraction = new SceneInteraction();
            sceneInteraction.offsetX = 120;
            sceneInteraction.offsetY = 0;
            entity.add(sceneInteraction);
            super.addEntity(entity);
            dialogEnts.push(entity);
            i++;
         }
      }
      
      private function setUpTourButton() : void
      {
         var infoId:String = "interactionStart";
         var infoEnt:Entity = getEntityById(infoId);
         SceneInteraction(super.getEntityById(infoId).get(SceneInteraction)).reached.add(runMuseumTour);
      }
      
      private function setupTourPanning() : void
      {
         var i:int = 0;
         var entity:Entity = null;
         cameraTargets.push(player);
         for(i = 1; i <= 8; )
         {
            entity = new Entity();
            entity.add(new Id("pan" + i));
            entity.add(new Spatial());
            entity.add(new Display(_hitContainer["pan" + i]));
            super.addEntity(entity);
            cameraTargets.push(entity);
            i++;
         }
      }
      
      private function runMuseumTour(character:Entity = null, interactionEntity:Entity = null) : void
      {
         var i:int = 0;
         SceneUtil.lockInput(this,true);
         advanceMuseumTour();
         for(i = 0; i < dialogEnts.length; )
         {
            Dialog(dialogEnts[i].get(Dialog)).complete.addOnce(advanceMuseumTour);
            i++;
         }
         Dialog(dialogEnts[0].get(Dialog)).sayById("talk1");
      }
      
      private function triggerMuseumTour(zoneId:String = "", characterId:String = "") : void
      {
         if(!shellApi.checkEvent("museum_toured"))
         {
            runMuseumTour();
         }
      }
      
      private function advanceMuseumTour(dialogData:DialogData = null) : void
      {
         if(tourIndex < cameraTargets.length - 1)
         {
            tourIndex++;
            SceneUtil.setCameraTarget(this,cameraTargets[tourIndex]);
         }
         else
         {
            endMuseumTour();
         }
      }
      
      private function endMuseumTour() : void
      {
         tourIndex = 0;
         SceneUtil.setCameraTarget(this,cameraTargets[tourIndex]);
         SceneUtil.lockInput(this,false);
         shellApi.completeEvent("museum_toured");
      }
      
      private function setupTourStartZone() : void
      {
         var hit:Entity = null;
         var zone:Zone = null;
         if(!shellApi.checkEvent("museum_toured"))
         {
            hit = super.getEntityById("zone1");
            zone = hit.get(Zone);
            zone.pointHit = true;
            zone.entered.addOnce(triggerMuseumTour);
         }
      }
   }
}

