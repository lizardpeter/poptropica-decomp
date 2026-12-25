package game.scenes.mocktropica.mainStreet.bossIntro
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.DisplayGroup;
   import engine.group.Scene;
   import engine.systems.CameraSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.components.entity.Sleep;
   import game.components.entity.VariableTimeline;
   import game.components.entity.character.CharacterWander;
   import game.scenes.mocktropica.cheeseInterior.systems.VariableTimelineSystem;
   import game.scenes.mocktropica.mainStreet.MainStreet;
   import game.scenes.virusHunter.joesCondo.classes.CutScenePopup;
   import game.systems.actionChain.ActionChain;
   import game.systems.actionChain.actions.MoveAction;
   import game.systems.actionChain.actions.VariableTimelineAction;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   
   public class BossIntroGroup extends DisplayGroup
   {
      
      private const robot_urls:Array = ["ft_robot.swf","as_robot.swf","cc_robot.swf","si_robot.swf"];
      
      private var focusTester:Entity;
      
      private var salesManager:Entity;
      
      private var costCutter:Entity;
      
      private var safetyInspector:Entity;
      
      private var player:Entity;
      
      private var scene:MainStreet;
      
      private var popup:CutScenePopup;
      
      private var robots:Vector.<Entity>;
      
      private var openCount:int = 0;
      
      public function BossIntroGroup(scene:Scene, container:DisplayObjectContainer = null)
      {
         super(container);
         this.groupPrefix = scene.groupPrefix;
         this.id = "bossIntro";
         scene.addSystem(new VariableTimelineSystem(),4);
         this.scene = scene as MainStreet;
         this.focusTester = this.scene.getEntityById("focusTester");
         this.salesManager = this.scene.getEntityById("salesManager");
         this.costCutter = this.scene.getEntityById("costCutter");
         this.safetyInspector = this.scene.getEntityById("safetyInspector");
         var pm:Entity = this.scene.getEntityById("projectManager");
         pm.remove(CharacterWander);
         this.player = this.scene.getEntityById("player");
         var s:Sprite = new Sprite();
         s.name = "groupContainer";
         container.addChildAt(s,container.getChildIndex((this.player.get(Display) as Display).displayObject) - 6);
         super.groupContainer = s;
         scene.addChildGroup(this);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         this.robots = new Vector.<Entity>();
         this.loadFiles(this.robot_urls,false,true,this.robotsLoaded);
      }
      
      private function robotsLoaded() : void
      {
         var i:int = 0;
         var camera:CameraSystem = this.shellApi.camera;
         var x:Number = -camera.x - camera.viewportWidth / 2 - 250;
         var y:Number = (this.focusTester.get(Spatial) as Spatial).y + 10;
         var spacing:Number = camera.viewportWidth * 0.18;
         for(i = 0; i <= 3; )
         {
            this.createRobot(i,x + i * spacing,y);
            i++;
         }
         SceneUtil.setCameraTarget(this.scene,this.robots[2]);
         this.enterRobots();
      }
      
      private function createRobot(id:int, x:Number, y:Number) : void
      {
         var clip:MovieClip = this.getAsset(this.robot_urls[id],true,false,true);
         clip.gotoAndStop(1);
         this.groupContainer.addChild(clip);
         var display:Display = new Display(clip);
         var spatial:Spatial = new Spatial(x,y);
         var vt:VariableTimeline = new VariableTimeline(false);
         vt.handleLabel("hatchopen",this.idleLoop,false);
         vt.onTimelineEnd.addOnce(this.robotOpen);
         var e:Entity = new Entity("robot" + id).add(new Sleep(false,true)).add(new Display(clip)).add(spatial,Spatial).add(vt,VariableTimeline);
         this.addEntity(e);
         this.robots.push(e);
      }
      
      private function enterRobots() : void
      {
         var chain:ActionChain = new ActionChain(this.parent as Scene);
         var tlAction:VariableTimelineAction = new VariableTimelineAction(this.robots[0],"falling","landing");
         tlAction.stopAtLabel = false;
         chain.addAction(tlAction);
         tlAction = new VariableTimelineAction(this.robots[1],"falling","landing");
         tlAction.stopAtLabel = false;
         chain.addAction(tlAction);
         tlAction = new VariableTimelineAction(this.robots[2],"falling","landing");
         tlAction.stopAtLabel = false;
         chain.addAction(tlAction);
         tlAction = new VariableTimelineAction(this.robots[3],"falling","landing");
         tlAction.stopAtLabel = false;
         chain.addAction(tlAction);
         var dirX:Number = (this.player.get(Spatial) as Spatial).x;
         chain.addAction(new MoveAction(this.focusTester,this.robots[0].get(Spatial),null,dirX));
         chain.addAction(new MoveAction(this.salesManager,this.robots[1].get(Spatial),null,dirX));
         chain.addAction(new MoveAction(this.costCutter,this.robots[2].get(Spatial),null,dirX));
         chain.addAction(new MoveAction(this.safetyInspector,this.robots[3].get(Spatial),null,dirX));
         chain.execute(this.openHatches);
      }
      
      private function openHatches(ac:ActionChain) : void
      {
         var i:int = 0;
         for(i = robots.length - 1; i >= 0; )
         {
            (this.robots[i].get(VariableTimeline) as VariableTimeline).removeLabelHandler(this.idleLoop);
            i--;
         }
      }
      
      private function idleLoop(e:Entity, tl:VariableTimeline) : void
      {
         tl.gotoAndPlay("idle");
      }
      
      public function showCutScene() : void
      {
         this.popup = new CutScenePopup("boss_cutscene.swf",this.scene.groupPrefix,this.scene.overlayContainer,this.cutSceneDone);
         popup.ready.addOnce(this.hideNpcs);
         this.scene.addChildGroup(this.popup);
         this.shellApi.triggerEvent("show_cutscene");
      }
      
      private function hideNpcs(group:DisplayGroup) : void
      {
         var i:int = 0;
         for(i = this.robots.length - 1; i >= 0; )
         {
            this.removeEntity(this.robots[i],false);
            i--;
         }
      }
      
      private function cutSceneDone() : void
      {
         SceneUtil.setCameraTarget(this.scene,this.player);
         CharUtils.setDirection(this.player,true);
         this.shellApi.triggerEvent("boss_transformed");
      }
      
      private function robotOpen(e:Entity, tl:VariableTimeline) : void
      {
         if(++this.openCount >= 4)
         {
            this.showCutScene();
            removeEntity(focusTester);
            removeEntity(safetyInspector);
            removeEntity(salesManager);
            removeEntity(costCutter);
         }
      }
      
      override public function destroy() : void
      {
         this.safetyInspector = this.salesManager = this.costCutter = this.focusTester = null;
         this.robots.length = 0;
         this.robots = null;
         super.groupContainer = null;
         super.destroy();
      }
   }
}

