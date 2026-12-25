package game.scenes.time.graff2
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.scene.SceneInteraction;
   import game.creators.entity.EmitterCreator;
   import game.scene.template.CharacterGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.scenes.time.shared.emitters.Flies;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SkinUtils;
   
   public class Graff2 extends PlatformerGameScene
   {
      
      private var tEvents:TimeEvents;
      
      private var timeButton:Entity;
      
      private var _returnedBool:Boolean = false;
      
      public function Graff2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/graff2/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         tEvents = super.events as TimeEvents;
         super.shellApi.eventTriggered.add(handleEventTriggered);
         if(super.shellApi.checkItemUsedUp("declaration"))
         {
            equipDeclaration();
            hideNpc();
         }
         setUpFlies();
         placeTimeDeviceButton();
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "returned_" + "declaration" && !_returnedBool)
         {
            equipDeclaration();
            shellApi.triggerEvent("item_returned_sound");
            if(timeButton)
            {
               timeButton.get(TimeDeviceButton).flashButton();
            }
            moveNpc();
         }
      }
      
      private function setUpFlies() : void
      {
         var fly:Flies = new Flies();
         var fliesEnt:Entity = EntityUtils.createSpatialEntity(this,_hitContainer["fliesLoc"]);
         fly.init(new Point(1381,635));
         EmitterCreator.create(this,this._hitContainer,fly,0,0,fliesEnt);
         var audio:Audio = new Audio();
         audio.play("effects/insect_flies_01_L.mp3",true,"position");
         fliesEnt.add(audio);
         fliesEnt.add(new AudioRange(600,0.01,1,Quad.easeIn));
      }
      
      private function equipDeclaration() : void
      {
         _returnedBool = true;
         var char:Entity = super.getEntityById("char1");
         SkinUtils.setSkinPart(char,"item","scroll");
      }
      
      private function moveNpc() : void
      {
         var navClip:MovieClip = null;
         var i:uint = 0;
         var char:Entity = super.getEntityById("char1");
         var charGroup:CharacterGroup = super.getGroupById("characterGroup") as CharacterGroup;
         charGroup.addFSM(char);
         SceneInteraction(char.get(SceneInteraction)).reached.removeAll();
         var totalNavPoints:uint = 4;
         var path:Vector.<Point> = new Vector.<Point>();
         for(i = 1; i <= totalNavPoints; )
         {
            navClip = this._hitContainer["nav" + i];
            path.push(new Point(navClip.x,navClip.y));
            i++;
         }
         CharUtils.followPath(char,path,finishedPath);
      }
      
      private function finishedPath(entity:Entity) : void
      {
         hideNpc();
      }
      
      private function hideNpc() : void
      {
         var char:Entity = super.getEntityById("char1");
         removeEntity(char);
      }
      
      private function placeTimeDeviceButton() : void
      {
         if(shellApi.checkHasItem("timeDevice"))
         {
            timeButton = new Entity();
            timeButton.add(new TimeDeviceButton());
            TimeDeviceButton(timeButton.get(TimeDeviceButton)).placeButton(timeButton,this);
         }
      }
   }
}

