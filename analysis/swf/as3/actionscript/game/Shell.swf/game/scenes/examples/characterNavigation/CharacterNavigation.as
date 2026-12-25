package game.scenes.examples.characterNavigation
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.motion.MotionControl;
   import game.components.scene.SceneInteraction;
   import game.scene.template.CharacterGroup;
   import game.scene.template.PlatformerGameScene;
   import game.systems.entity.character.states.ClimbState;
   import game.systems.entity.character.states.FallState;
   import game.systems.entity.character.states.LandState;
   import game.systems.entity.character.states.RunState;
   import game.systems.entity.character.states.WalkState;
   import game.systems.entity.character.states.touch.JumpState;
   import game.systems.entity.character.states.touch.SkidState;
   import game.systems.entity.character.states.touch.StandState;
   import game.systems.motion.NavigationSystem;
   import game.util.CharUtils;
   
   public class CharacterNavigation extends PlatformerGameScene
   {
      
      private var followingPath:Boolean = false;
      
      public function CharacterNavigation()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/characterNavigation/";
         super.showHits = true;
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         addTestButton("navButton",handleNavButtonClicked);
         addTestButton("navLoopButton",handleNavLoopButtonClicked);
         var npc:Entity = super.getEntityById("npc");
         var states:Vector.<Class> = new <Class>[ClimbState,FallState,JumpState,LandState,RunState,SkidState,StandState,WalkState];
         CharacterGroup(super.getGroupById("characterGroup")).addFSM(npc,true,states);
         Sleep(npc.get(Sleep)).ignoreOffscreenSleep = true;
         Sleep(npc.get(Sleep)).sleeping = false;
         var sceneInteraction:SceneInteraction = npc.get(SceneInteraction);
         sceneInteraction.reached.removeAll();
         sceneInteraction.reached.add(npcReached);
         var navSystem:NavigationSystem = super.getSystem(NavigationSystem) as NavigationSystem;
         navSystem.debug = true;
      }
      
      private function npcReached(player:Entity, npc:Entity) : void
      {
         Dialog(npc.get(Dialog)).say("Ya betta check yo-self...");
         Dialog(player.get(Dialog)).say("...before ya wreck yo-self.");
      }
      
      private function addTestButton(name:String, handler:Function) : void
      {
         var buttonEntity:Entity = new Entity();
         buttonEntity.add(new Display(super._hitContainer[name]));
         buttonEntity.add(new Spatial());
         var interaction:Interaction = InteractionCreator.addToEntity(buttonEntity,["down"]);
         interaction.down.add(handler);
         super.addEntity(buttonEntity);
      }
      
      private function handleNavButtonClicked(entity:Entity) : void
      {
         var npc:Entity = super.getEntityById("npc");
         CharUtils.moveToTarget(npc,784,740,true,reachedTarget).ignorePlatformTarget = true;
      }
      
      private function handleNavLoopButtonClicked(entity:Entity) : void
      {
         var navClip:MovieClip = null;
         var n:uint = 0;
         followingPath = true;
         var totalNavPoints:uint = 8;
         var path:Vector.<Point> = new Vector.<Point>();
         for(n = 1; n < totalNavPoints + 1; )
         {
            navClip = super._hitContainer["nav" + n];
            navClip.label.text = n;
            path.push(new Point(navClip.x,navClip.y));
            n++;
         }
         var npc:Entity = super.getEntityById("npc");
         CharUtils.followPath(npc,path,pathComplete,true,false,new Point(30,50)).setDirectionOnReached("left");
         var charMotionCtrl:CharacterMotionControl = npc.get(CharacterMotionControl);
         charMotionCtrl.maxVelocityX = 400;
         charMotionCtrl.maxAirVelocityX = 400;
      }
      
      private function reachedTarget(entity:Entity) : void
      {
         Dialog(entity.get(Dialog)).say("I made it!");
      }
      
      private function pathComplete(entity:Entity) : void
      {
         followingPath = false;
         super.shellApi.camera.target = super.shellApi.player.get(Spatial);
         var motionControl:MotionControl = super.shellApi.player.get(MotionControl);
         motionControl.lockInput = false;
      }
   }
}

