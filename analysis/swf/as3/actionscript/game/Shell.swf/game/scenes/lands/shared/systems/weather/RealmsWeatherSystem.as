package game.scenes.lands.shared.systems.weather
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import game.scene.template.CameraGroup;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.components.LandMeteor;
   import game.scenes.lands.shared.components.LandWeatherCollider;
   import game.scenes.lands.shared.nodes.LifeNode;
   import game.scenes.lands.shared.systems.LandMeteorSystem;
   import game.scenes.lands.shared.world.BiomeWeatherType;
   import game.util.AudioUtils;
   
   public class RealmsWeatherSystem extends System
   {
      
      private var charNodes:NodeList;
      
      private var waitCount:int;
      
      private var gameEntity:Entity;
      
      private var activeWeathers:Vector.<BiomeWeatherType>;
      
      private var curWeatherSystem:WeatherSystemBase;
      
      private var weatherTime:Number;
      
      private var weatherStopping:Boolean;
      
      private var cameraGroup:CameraGroup;
      
      public function RealmsWeatherSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var target:Number = NaN;
         var clip:DisplayObject = null;
         var weather:BiomeWeatherType = null;
         var i:int = 0;
         if(this.curWeatherSystem != null)
         {
            this.weatherTime -= time;
            if(this.weatherTime <= 0)
            {
               if(!this.weatherStopping)
               {
                  this.fadeOutWeather();
               }
               else if(this.curWeatherSystem.stopped)
               {
                  this.stopWeather();
               }
            }
            else
            {
               target = this.cameraGroup.zoomTarget;
               clip = this.curWeatherSystem.getWeatherClip();
               if(clip != null)
               {
                  if(target != 1)
                  {
                     clip.alpha -= 0.01;
                  }
                  else
                  {
                     clip.alpha += (1 - clip.alpha) / 4;
                  }
               }
            }
         }
         if(--this.waitCount > 0)
         {
            return;
         }
         this.waitCount = 120;
         if(this.gameEntity.sleeping)
         {
            return;
         }
         for(i = this.activeWeathers.length - 1; i >= 0; )
         {
            weather = this.activeWeathers[i];
            if(Math.random() < 2 * weather.rate)
            {
               switch(weather.type)
               {
                  case "rain":
                     this.startRain();
                     break;
                  case "sandstorm":
                     this.startSandstorm();
                     break;
                  case "meteor":
                     this.startMeteor();
                     break;
                  case "snow":
                     this.startSnow();
                     break;
                  case "acid":
                     this.startAcidRain();
               }
               break;
            }
            i--;
         }
      }
      
      public function hideWeather() : void
      {
         if(this.curWeatherSystem == null)
         {
            return;
         }
         this.curWeatherSystem.getWeatherClip().visible = false;
      }
      
      public function showWeather() : void
      {
         if(this.curWeatherSystem == null)
         {
            return;
         }
         this.curWeatherSystem.getWeatherClip().visible = true;
      }
      
      private function onBiomeChanged() : void
      {
         if(this.curWeatherSystem != null)
         {
            this.group.removeSystem(this.curWeatherSystem);
            this.curWeatherSystem = null;
         }
      }
      
      public function fadeOutWeather() : void
      {
         this.weatherStopping = true;
         this.curWeatherSystem.fade();
      }
      
      public function stopWeather() : void
      {
         if(this.curWeatherSystem != null)
         {
            this.group.removeSystem(this.curWeatherSystem);
            this.curWeatherSystem = null;
            this.weatherStopping = false;
         }
      }
      
      private function setCurWeather(sys:WeatherSystemBase) : void
      {
         var node:LifeNode = null;
         this.curWeatherSystem = sys;
         this.weatherStopping = false;
         this.weatherTime = 40 + 40 * Math.random();
         this.group.addSystem(sys,2);
         node = this.charNodes.head;
         while(node)
         {
            if(node.entity.get(LandWeatherCollider) == null)
            {
               node.entity.add(new LandWeatherCollider(),LandWeatherCollider);
            }
            node = node.next;
         }
      }
      
      public function startRain() : void
      {
         if(this.curWeatherSystem != null)
         {
            return;
         }
         this.setCurWeather(new LandRainSystem(this.group as LandGroup));
      }
      
      public function startAcidRain() : void
      {
         if(this.curWeatherSystem != null)
         {
            return;
         }
         var rainSystem:LandRainSystem = new LandRainSystem(this.group as LandGroup,12313182,true);
         rainSystem.rainAlpha = 0.7;
         this.setCurWeather(rainSystem);
      }
      
      public function startSandstorm() : void
      {
         if(this.curWeatherSystem != null)
         {
            return;
         }
         this.setCurWeather(new SandStormSystem(this.group as LandGroup));
      }
      
      public function startSnow() : void
      {
         if(this.curWeatherSystem != null)
         {
            return;
         }
         this.setCurWeather(new LandSnowSystem(this.group as LandGroup));
      }
      
      public function startMeteor() : void
      {
         var land:LandGroup = this.group as LandGroup;
         if(!land.worldMgr.curRealm.hasSavedData(land.worldMgr.curLoc.x))
         {
            this.group.shellApi.loadFile((this.group as LandGroup).sharedAssetURL + "meteor.swf",this.onMeteorLoaded);
         }
      }
      
      private function onMeteorLoaded(meteor:MovieClip) : void
      {
         AudioUtils.play(this.group,"effects/object_fall_01.mp3");
         meteor.gotoAndStop(1);
         meteor.mouseChildren = meteor.mouseEnabled = false;
         var art:MovieClip = meteor.art;
         art.gotoAndStop(1 + Math.floor(Math.random() * meteor.totalFrames));
         art.mouseEnabled = false;
         art.mouseChildren = false;
         var motion:Motion = new Motion();
         motion.velocity.x = -360 + 720 * Math.random();
         motion.velocity.y = 200 + 100 * Math.random();
         motion.acceleration.y = 200;
         var e:Entity = new Entity().add(new Spatial(Math.random() * (this.group as LandGroup).sceneBounds.width,0),Spatial).add(new LandMeteor(true),LandMeteor).add(new Display(meteor,(this.group as LandGroup).curScene.hitContainer),Display).add(motion,Motion);
         this.systemManager.addEntity(e);
         if(this.systemManager.getSystem(LandMeteorSystem) == null)
         {
            this.group.addSystem(new LandMeteorSystem(),2);
         }
      }
      
      private function onCharAdded(node:LifeNode) : void
      {
         if(this.systemManager.getSystem(LandRainSystem) != null)
         {
            node.entity.add(new LandWeatherCollider(),LandWeatherCollider);
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.waitCount = 0;
         (this.group as LandGroup).onBiomeChanged.add(this.onBiomeChanged);
         this.charNodes = systemManager.getNodeList(LifeNode);
         this.charNodes.nodeAdded.add(this.onCharAdded);
         this.gameEntity = (this.group as LandGroup).gameEntity;
         this.activeWeathers = (this.group as LandGroup).gameData.biomeData.weatherTypes;
         this.cameraGroup = this.group.getGroupById("cameraGroup") as CameraGroup;
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         (this.group as LandGroup).onBiomeChanged.remove(this.onBiomeChanged);
         this.curWeatherSystem = null;
         this.charNodes.nodeAdded.remove(this.onCharAdded);
         this.charNodes = null;
      }
   }
}

