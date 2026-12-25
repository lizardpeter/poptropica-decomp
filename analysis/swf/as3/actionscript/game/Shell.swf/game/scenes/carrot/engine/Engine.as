package game.scenes.carrot.engine
{
   import ash.core.Entity;
   import com.greensock.TweenLite;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.components.entity.Sleep;
   import game.components.scene.SceneInteraction;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carrot.CarrotEvents;
   import game.util.SceneUtil;
   import game.util.ScreenEffects;
   
   public class Engine extends PlatformerGameScene
   {
      
      private var _crane:Entity;
      
      private var _craneL:Entity;
      
      private var _events:CarrotEvents;
      
      private var _switchPositions:Array = [0,25,50];
      
      private var _currentPositions:Array = [0,0,0];
      
      private var _targetPositions:Array = [25,50,25];
      
      private var _lights:Sprite;
      
      private var _screenEffects:ScreenEffects;
      
      public function Engine()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carrot/engine/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _events = super.events as CarrotEvents;
         _crane = super.getEntityById("crane");
         _craneL = super.getEntityById("craneL");
         Display(_craneL.get(Display)).alpha = 0;
         var audioGroup:AudioGroup = super.getGroupById("audioGroup") as AudioGroup;
         audioGroup.addAudioToEntity(_crane);
         if(!super.shellApi.checkEvent("engine_on"))
         {
            Spatial(_crane.get(Spatial)).x = Spatial(_crane.get(Spatial)).x + 1000;
            Spatial(_craneL.get(Spatial)).x = Spatial(_craneL.get(Spatial)).x + 1000;
            Sleep(_crane.get(Sleep)).ignoreOffscreenSleep = true;
            Sleep(_craneL.get(Sleep)).ignoreOffscreenSleep = true;
            Sleep(_crane.get(Sleep)).sleeping = true;
            Sleep(_craneL.get(Sleep)).sleeping = true;
            super._hitContainer["animation1"]["glow"].visible = false;
            super._hitContainer["animation2"]["glow"].visible = false;
            super._hitContainer["animation3"]["glow"].visible = false;
            _screenEffects = new ScreenEffects();
            _lights = _screenEffects.createBox(super.shellApi.viewportWidth,super.shellApi.viewportHeight,0);
            _lights.alpha = 0.4;
            _lights.mouseEnabled = false;
            _lights.x = -super.shellApi.viewportWidth * 0.5;
            _lights.y = -super.shellApi.viewportHeight * 0.5;
            super.groupContainer.addChild(_lights);
         }
         else
         {
            super.shellApi.triggerEvent("engine_on");
            super._hitContainer["interaction1"]["ball"].y = 25;
            super._hitContainer["interaction2"]["ball"].y = 50;
            super._hitContainer["interaction3"]["ball"].y = 25;
            beginSparks();
            spinGears(super._hitContainer,true);
         }
         SceneInteraction(super.getEntityById("interaction1").get(SceneInteraction)).reached.add(sceneInteractionTriggered);
         SceneInteraction(super.getEntityById("interaction2").get(SceneInteraction)).reached.add(sceneInteractionTriggered);
         SceneInteraction(super.getEntityById("interaction3").get(SceneInteraction)).reached.add(sceneInteractionTriggered);
      }
      
      private function sceneInteractionTriggered(character:Entity, interaction:Entity) : void
      {
         var interactionId:String = null;
         var interactionDisplay:DisplayObject = null;
         var ball:MovieClip = null;
         var targetY:Number = NaN;
         var index:int = 0;
         if(!super.shellApi.checkEvent("engine_on"))
         {
            interactionId = interaction.get(Id).id;
            interactionDisplay = Display(interaction.get(Display)).displayObject;
            ball = MovieClip(interactionDisplay).ball;
            targetY = 0;
            index = int(interactionId.slice("interaction".length)) - 1;
            if(ball.y == 0)
            {
               targetY = 25;
            }
            else if(ball.y == 25)
            {
               targetY = 50;
            }
            else
            {
               targetY = 0;
            }
            TweenLite.to(ball,0.2,{"y":targetY});
            _currentPositions[index] = targetY;
            if(_currentPositions[index] == _targetPositions[index])
            {
               super.shellApi.triggerEvent("lever_correct");
               super._hitContainer["animation" + (index + 1)]["glow"].visible = true;
            }
            else
            {
               super.shellApi.triggerEvent("lever_move");
               super._hitContainer["animation" + (index + 1)]["glow"].visible = false;
            }
            if(_currentPositions.toString() == _targetPositions.toString())
            {
               Sleep(_crane.get(Sleep)).sleeping = false;
               Sleep(_craneL.get(Sleep)).sleeping = false;
               TweenLite.to(_lights,1,{"alpha":0});
               super.shellApi.triggerEvent("engine_on",true);
               beginSparks();
               spinGears(super._hitContainer);
            }
         }
      }
      
      private function beginSparks() : void
      {
         var sparks:Sparks = new Sparks();
         sparks.init();
         var entity:Entity = EmitterCreator.create(this,super._hitContainer,sparks,0,-350,null,"sparks",_crane.get(Spatial));
         var sleep:Sleep = new Sleep();
         sleep.zone = super.sceneData.bounds;
         entity.add(sleep);
         SceneUtil.addTimedEvent(this,new TimedEvent(Math.random() * 5,1,sparkSound));
      }
      
      private function sparkSound() : void
      {
         super.shellApi.triggerEvent("shoot_sparks");
         SceneUtil.addTimedEvent(this,new TimedEvent(Math.random() * 5,1,sparkSound));
      }
      
      private function spinGears(container:DisplayObjectContainer, alreadyRunning:Boolean = false) : void
      {
         var clip:DisplayObjectContainer = null;
         var axel:Entity = null;
         var motion:Motion = null;
         var n:Number = NaN;
         var total:Number = container.numChildren;
         for(n = total - 1; n >= 0; )
         {
            clip = container.getChildAt(n) as DisplayObjectContainer;
            if(clip != null)
            {
               if(clip.name.indexOf("axel") > -1)
               {
                  motion = new Motion();
                  if(alreadyRunning)
                  {
                     motion.rotationVelocity = 200;
                  }
                  else
                  {
                     motion.rotationAcceleration = 10;
                     motion.rotationMaxVelocity = 200;
                  }
                  axel = new Entity();
                  axel.add(motion);
                  axel.add(new Spatial());
                  axel.add(new Sleep());
                  axel.add(new Display(clip));
                  convertContainer(clip);
                  super.addEntity(axel);
               }
            }
            n--;
         }
      }
   }
}

