package game.scenes.con2.expo
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Dialog;
   import game.components.entity.character.CharacterWander;
   import game.components.hit.Door;
   import game.components.motion.Proximity;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.components.ui.ToolTip;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.tutorials.ShapeData;
   import game.data.tutorials.StepData;
   import game.data.tutorials.TextData;
   import game.scene.template.ItemGroup;
   import game.scenes.con2.hallways.Hallways;
   import game.scenes.con2.lobby.Lobby;
   import game.scenes.con2.shared.Poptropicon2Scene;
   import game.systems.motion.ProximitySystem;
   import game.ui.costumizer.Costumizer;
   import game.ui.costumizer.CostumizerPop;
   import game.ui.hud.Hud;
   import game.ui.tutorial.TutorialGroup;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   
   public class Expo extends Poptropicon2Scene
   {
      
      private var forrest:Entity;
      
      private var stan:Entity;
      
      private var sasha:Entity;
      
      private var costume:Entity;
      
      private var comicClick:Entity;
      
      private var comicInteraction:Interaction;
      
      private var card:Entity;
      
      private var animdoor:Entity;
      
      private var tornado:Entity;
      
      private var _tutorialGroup:TutorialGroup;
      
      private const TUTORIAL_ALPHA:Number = 0.85;
      
      private var doorHallwayInteraction:SceneInteraction;
      
      public function Expo()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/con2/expo/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var proximity:Proximity = null;
         var door:Entity = null;
         var interaction:SceneInteraction = null;
         var clip:MovieClip = null;
         var spatial:Spatial = null;
         this.addSystem(new ProximitySystem());
         this.forrest = this.getEntityById("forrest");
         this.stan = this.getEntityById("stan");
         this.sasha = this.getEntityById("sasha");
         this.costume = this.getEntityById("costume");
         super.shellApi.eventTriggered.add(handleEventTriggered);
         getEntityById("costumeInteraction").get(SceneInteraction).reached.add(clickedCloset);
         if(!this.shellApi.checkHasItem("omegon_costume"))
         {
            proximity = new Proximity(1500,this.player.get(Spatial));
            if(this.shellApi.checkEvent("omegon_body_photo") && this.shellApi.checkEvent("omegon_cape_photo") && this.shellApi.checkEvent("omegon_mask_photo"))
            {
               proximity.entered.addOnce(handleNearForrest);
               forrest.add(proximity);
            }
            else if(this.shellApi.checkEvent("gotItem_" + "cell_phone"))
            {
               Dialog(forrest.get(Dialog)).setCurrentById("get_photos");
            }
            else
            {
               proximity.entered.addOnce(becomeASpy);
               forrest.add(proximity);
               door = getEntityById("doorDemo");
               interaction = door.get(SceneInteraction);
               interaction.reached.removeAll();
               interaction.reached.add(openDemoDoor);
            }
         }
         else
         {
            Dialog(forrest.get(Dialog)).setCurrentById("nice_costume");
         }
         if(!this.shellApi.checkItemEvent("comic"))
         {
            setupComic();
         }
         if(!this.checkHasCard("trash_collector"))
         {
            setupCard();
         }
         else
         {
            _hitContainer.removeChild(_hitContainer["card"]);
         }
         setupDoor();
         if(!this.shellApi.checkEvent("sasha_left_expo"))
         {
            clip = _hitContainer["animdoor"];
            animdoor = TimelineUtils.convertClip(_hitContainer["animdoor"],this,null,null,false);
            spatial = new Spatial();
            spatial.x = clip.x;
            spatial.y = clip.y;
            animdoor.add(spatial);
         }
         else
         {
            this.removeEntity(this.getEntityById("sasha"));
            _hitContainer["animdoor"].visible = false;
            Dialog(stan.get(Dialog)).setCurrentById("everyone");
         }
         if(this.shellApi.checkEvent("hallway_cleared"))
         {
            setupLobbyDoor();
         }
         if(!this.shellApi.checkEvent("saw_tutorial"))
         {
            Dialog(costume.get(Dialog)).setCurrentById("ask_tutorial");
         }
         setupTornado();
         super.loaded();
      }
      
      private function openDemoDoor(entity:Entity, door:Entity) : void
      {
         if(!shellApi.checkEvent("gotItem_" + "cell_phone"))
         {
            becomeASpy(entity);
         }
         else
         {
            Door(door.get(Door)).open = true;
         }
      }
      
      private function becomeASpy(entity:Entity) : void
      {
         SceneUtil.lockInput(this);
         var interaction:SceneInteraction = forrest.get(SceneInteraction);
         interaction.activated = true;
         interaction.reached.addOnce(comere);
         forrest.remove(CharacterWander);
         CharUtils.moveToTarget(forrest,1588,935,true);
      }
      
      private function comere(... args) : void
      {
         Dialog(forrest.get(Dialog)).sayById("comere");
      }
      
      private function handleEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var targetX:Number = NaN;
         var hud:Hud = null;
         var stepDatas:Vector.<StepData> = undefined;
         var shapes:Vector.<ShapeData> = undefined;
         var texts:Vector.<TextData> = undefined;
         var hudButton:Entity = null;
         var hudButtonSpatial:Spatial = null;
         var clickHud:StepData = null;
         var clickCostumizer:StepData = null;
         var itemGroup:ItemGroup = super.getGroupById("itemGroup") as ItemGroup;
         if(event == "givePhone")
         {
            itemGroup.showAndGetItem("cell_phone",null,afterGetPhone);
         }
         else if(event == "give_back_phone")
         {
            itemGroup.takeItem("cell_phone","forrest","",null,afterGivePhoneBack);
         }
         else if(event == "getCostume")
         {
            targetX = forrest.get(Spatial).x - 700;
            tornado.get(Spatial).x = forrest.get(Spatial).x;
            tornado.get(Display).visible = true;
            forrest.get(Display).visible = false;
            tornado.get(Timeline).gotoAndPlay(1);
            tornado.get(Tween).to(tornado.get(Spatial),2,{
               "x":targetX,
               "ease":Sine.easeInOut,
               "onComplete":returnTornado
            });
         }
         else if(event == "giveCostume")
         {
            itemGroup.showAndGetItem("omegon_costume",null,afterGetCostume);
            SceneUtil.lockInput(this,false);
         }
         else if(event == "turn_stan")
         {
            SceneUtil.lockInput(this,true);
            stan.get(Dialog).faceSpeaker = false;
            CharUtils.setDirection(stan,true);
         }
         else if(event == "show_sasha")
         {
            sasha.remove(CharacterWander);
            MotionUtils.zeroMotion(sasha);
            super.shellApi.camera.target = super.getEntityById("doorHallway").get(Spatial);
            CharUtils.moveToTarget(sasha,3812,935,false,sashaReachedDoor);
         }
         else if(event == "start_tutorial")
         {
            shellApi.defaultCursor = "navigationArrow";
            hud = getGroupById("hud") as Hud;
            stepDatas = new Vector.<StepData>();
            shapes = new Vector.<ShapeData>();
            texts = new Vector.<TextData>();
            hudButton = hud.getButtonById("Hud");
            hudButtonSpatial = hudButton.get(Spatial);
            shapes.push(new ShapeData("circle",new Point(hudButtonSpatial.x,hudButtonSpatial.y),60,60,"greenShirt",null,null,hudButton.get(Interaction)));
            texts.push(new TextData("First, click on the menu button to open the costumizer.","tutorialwhite",new Point(400 * shellApi.viewportWidth / 960,100 * shellApi.viewportHeight / 640)));
            clickHud = new StepData("hud",0.85,0,1.5,true,shapes,texts);
            stepDatas.push(clickHud);
            shapes = new Vector.<ShapeData>();
            texts = new Vector.<TextData>();
            shapes.push(new ShapeData("circle",new Point(shellApi.viewportWidth - 200,42),40,40,"npc",null,costumizerLoaded,null,hud.openingHudElement));
            texts.push(new TextData("Then, click on the green shirt to open the costumizer.","tutorialwhite",new Point(500 * shellApi.viewportWidth / 960,100 * shellApi.viewportHeight / 640)));
            clickCostumizer = new StepData("greenShirt",0.85,0,2,true,shapes,texts);
            stepDatas.push(clickCostumizer);
            _tutorialGroup = new TutorialGroup(overlayContainer,stepDatas);
            _tutorialGroup.complete.addOnce(tutorialFinished);
            this.addChildGroup(_tutorialGroup);
            _tutorialGroup.start();
         }
         else if(event == "no_tutorial")
         {
            CharUtils.lockControls(player,false,false);
            getEntityById("costume").get(Interaction).lock = false;
            shellApi.defaultCursor = "navigationArrow";
         }
      }
      
      private function costumizerLoaded() : void
      {
         var costumizer:Costumizer = getGroupById("costumizer") as Costumizer;
         var costumeNPC:Entity = getEntityById("costume");
         var costumeUILoc:Point = DisplayUtils.localToLocal(costumeNPC.get(Display).displayObject,overlayContainer);
         costumeUILoc.x = costumeUILoc.x - 52;
         costumeUILoc.y -= 105;
         var shapes:Vector.<ShapeData> = new Vector.<ShapeData>();
         var texts:Vector.<TextData> = new Vector.<TextData>();
         shapes.push(new ShapeData("rectangle",costumeUILoc,115,155,"hatsOrParts",null,null,null,costumizer.onNPCSelected));
         texts.push(new TextData("Click on me to copy part of my outfit.","tutorialwhite",new Point(200 * shellApi.viewportWidth / 960,420 * shellApi.viewportHeight / 640)));
         var clickLady:StepData = new StepData("npc",0.85,0,3,true,shapes,texts);
         _tutorialGroup.addStep(clickLady);
         costumizer.onNPCSelected.addOnce(Command.create(charSelected,costumizer));
      }
      
      private function charSelected(char:Entity, costumizer:Costumizer) : void
      {
         costumizer.allCharsLoaded.addOnce(costumizerReady);
      }
      
      private function costumizerReady(group:Group) : void
      {
         var costumizer:Costumizer = group as Costumizer;
         var shapes:Vector.<ShapeData> = new Vector.<ShapeData>();
         var texts:Vector.<TextData> = new Vector.<TextData>();
         var char:Entity = costumizer.getEntityById("modelDummy");
         var scarf:Entity = SkinUtils.getSkinPartEntity(char,"overshirt");
         var rect:Rectangle = EntityUtils.getDisplayObject(scarf).getBounds(costumizer.screen.content.panel_L);
         shapes.push(new ShapeData("ellipse",rect.topLeft,rect.width,rect.height,"accept","partTray",null,null,costumizer.onNPCPartSelected));
         shapes.push(new ShapeData("rectangle",new Point(5,shellApi.viewportHeight - 200),100,100,"partTray",null,null,costumizer.partsTrayButton.get(Interaction)));
         texts.push(new TextData("Click on my scarf to costumize it...","tutorialwhite",new Point(160 * shellApi.viewportWidth / 960,200 * shellApi.viewportHeight / 640)));
         texts.push(new TextData("Or click this to see what you can costumize from me.","tutorialgreen",new Point(150 * shellApi.viewportWidth / 960,460 * shellApi.viewportHeight / 640)));
         var clickHatOrParts:StepData = new StepData("hatsOrParts",0.85,0,2,true,shapes,texts);
         _tutorialGroup.addStep(clickHatOrParts);
         shapes = new Vector.<ShapeData>();
         texts = new Vector.<TextData>();
         shapes.push(new ShapeData("rectangle",new Point(shellApi.viewportWidth - 733,shellApi.viewportHeight - 90),100,90,"accept",null,null,null,costumizer.onPartTraySelected));
         texts.push(new TextData("Here you can select the scarf.","tutorialwhite",new Point(shellApi.viewportWidth - 810,shellApi.viewportHeight - 190)));
         var partsHat:StepData = new StepData("partTray",0.85,0,2,true,shapes,texts);
         _tutorialGroup.addStep(partsHat);
         var acceptSpatial:Spatial = costumizer.acceptButton.get(Spatial);
         var cancelSpatial:Spatial = costumizer.cancelButton.get(Spatial);
         shapes = new Vector.<ShapeData>();
         texts = new Vector.<TextData>();
         shapes.push(new ShapeData("circle",new Point(acceptSpatial.x,acceptSpatial.y),50,50,null,null,null,costumizer.acceptButton.get(Interaction)));
         shapes.push(new ShapeData("circle",new Point(cancelSpatial.x,cancelSpatial.y),50,50,null,null,null,costumizer.cancelButton.get(Interaction)));
         texts.push(new TextData("Click the checkmark to accept your changes.","tutorialwhite",new Point(350 * shellApi.viewportWidth / 960,150 * shellApi.viewportHeight / 640)));
         texts.push(new TextData("Click the X to cancel your changes.","tutorialwhite",new Point(600 * shellApi.viewportWidth / 960,250 * shellApi.viewportHeight / 640)));
         var accept:StepData = new StepData("accept",0.85,0,0.5,true,shapes,texts);
         _tutorialGroup.addStep(accept);
      }
      
      private function tutorialFinished(group:DisplayGroup) : void
      {
         CharUtils.lockControls(player,false,false);
         this.removeGroup(group);
         var costume:Entity = getEntityById("costume");
         costume.get(Interaction).lock = false;
         costume.get(Dialog).sayById("tutorial_done");
         Dialog(costume.get(Dialog)).setCurrentById("tutorial_done");
         this.shellApi.completeEvent("saw_tutorial");
      }
      
      private function returnTornado() : void
      {
         var targetX:Number = Number(forrest.get(Spatial).x);
         tornado.get(Tween).to(tornado.get(Spatial),2,{
            "x":targetX,
            "ease":Sine.easeInOut,
            "onComplete":giveCostume
         });
      }
      
      private function giveCostume() : void
      {
         tornado.get(Display).visible = false;
         forrest.get(Display).visible = true;
         Dialog(forrest.get(Dialog)).sayById("here_you_go");
      }
      
      private function setupTornado() : void
      {
         tornado = EntityUtils.createSpatialEntity(this,_hitContainer["tornado"],_hitContainer);
         BitmapTimelineCreator.convertToBitmapTimeline(tornado);
         tornado.add(new Tween());
         tornado.get(Timeline).gotoAndStop(0);
         tornado.get(Display).visible = false;
      }
      
      private function sashaReachedDoor(entity:Entity) : void
      {
         animdoor.get(Timeline).gotoAndPlay("open");
         this.removeEntity(this.getEntityById("sasha"));
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,resetPan,true));
         this.shellApi.completeEvent("sasha_left_expo");
         Dialog(stan.get(Dialog)).setCurrentById("everyone");
         setupOpenDoor();
      }
      
      private function resetPan() : void
      {
         SceneUtil.lockInput(this,false);
         super.shellApi.camera.target = player.get(Spatial);
      }
      
      private function setupDoor() : void
      {
         var doorHallway:Entity = super.getEntityById("doorHallway");
         doorHallwayInteraction = SceneInteraction(doorHallway.get(SceneInteraction));
      }
      
      private function setupOpenDoor() : void
      {
         doorHallwayInteraction.reached.removeAll();
         doorHallwayInteraction.reached.add(useHallwayDoor);
      }
      
      private function setupLobbyDoor() : void
      {
         doorHallwayInteraction.reached.removeAll();
         doorHallwayInteraction.reached.add(useLobbyDoor);
      }
      
      private function setupClosedDoor() : void
      {
         doorHallwayInteraction.reached.removeAll();
         doorHallwayInteraction.reached.add(clickClosedDoor);
      }
      
      private function useLobbyDoor(... p) : void
      {
         shellApi.loadScene(Lobby);
      }
      
      private function useHallwayDoor(... p) : void
      {
         shellApi.loadScene(Hallways,50,570,"right");
      }
      
      private function clickClosedDoor(... p) : void
      {
         Dialog(player.get(Dialog)).sayById("locked");
      }
      
      private function afterGetPhone() : void
      {
         Dialog(forrest.get(Dialog)).setCurrentById("get_photos");
         returnControls();
      }
      
      private function afterGetCostume() : void
      {
         Dialog(forrest.get(Dialog)).setCurrentById("nice_costume");
      }
      
      private function afterGivePhoneBack() : void
      {
         Dialog(forrest.get(Dialog)).sayById("scoop");
      }
      
      private function handleGetCard(entity:Entity) : void
      {
         addCardToDeck("trash_collector");
         super.removeEntity(card);
      }
      
      private function handleNearForrest(entity:Entity) : void
      {
         SceneUtil.lockInput(this);
         CharUtils.moveToTarget(player,forrest.get(Spatial).x + 130,forrest.get(Spatial).y,false,reachedFocusTester);
         forrest.remove(CharacterWander);
         MotionUtils.zeroMotion(forrest);
      }
      
      private function reachedFocusTester(entity:Entity) : void
      {
         CharUtils.setDirection(player,false);
         CharUtils.setDirection(forrest,true);
         Dialog(player.get(Dialog)).sayById("gotIt");
      }
      
      private function setupCard() : void
      {
         card = EntityUtils.createSpatialEntity(this,_hitContainer["card"]);
         var proximity2:Proximity = new Proximity(100,this.player.get(Spatial));
         proximity2.entered.addOnce(handleGetCard);
         card.add(proximity2);
      }
      
      private function setupComic() : void
      {
         comicClick = ButtonCreator.createButtonEntity(MovieClip(MovieClip(_hitContainer)["comicClick"]),this);
         comicClick.remove(Timeline);
         comicInteraction = comicClick.get(Interaction);
         comicInteraction.downNative.add(Command.create(clickComic));
      }
      
      private function clickComic(event:Event) : void
      {
         var itemGroup:ItemGroup = super.getGroupById("itemGroup") as ItemGroup;
         itemGroup.showAndGetItem("comic",null,removeComicClick);
      }
      
      private function removeComicClick() : void
      {
         comicInteraction.downNative.removeAll();
         comicClick.remove(ToolTip);
         comicClick.get(Display).visible = false;
      }
      
      private function clickedCloset(entity:Entity, clicker:Entity) : void
      {
         this.pause(true,true);
         var costumizer:CostumizerPop = new CostumizerPop(null,null,false,true);
         addChildGroup(costumizer);
         costumizer.unpause(true,true);
         costumizer.init(this.overlayContainer);
         costumizer.popupRemoved.addOnce(costumizerClosed);
      }
      
      private function costumizerClosed() : void
      {
         this.unpause(true,true);
      }
   }
}

