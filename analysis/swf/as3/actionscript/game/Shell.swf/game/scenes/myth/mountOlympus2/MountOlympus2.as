package game.scenes.myth.mountOlympus2
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.util.Command;
   import fl.motion.easing.Quadratic;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.hit.Zone;
   import game.components.motion.FollowTarget;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.Animation;
   import game.data.animation.entity.character.Proud;
   import game.data.animation.entity.character.SoarDown;
   import game.data.comm.PopResponse;
   import game.data.display.BitmapWrapper;
   import game.scene.template.ItemGroup;
   import game.scenes.myth.mountOlympus3.MountOlympus3;
   import game.scenes.myth.shared.MythScene;
   import game.scenes.myth.shared.components.Cloud;
   import game.scenes.myth.shared.components.CloudMass;
   import game.scenes.myth.shared.components.ElectrifyComponent;
   import game.scenes.myth.shared.systems.CloudSystem;
   import game.scenes.myth.shared.systems.ElectrifySystem;
   import game.ui.popup.IslandEndingPopup;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class MountOlympus2 extends MythScene
   {
      
      private var _itemGroup:ItemGroup;
      
      private var totalLights:int = 7;
      
      private var triggeredLights:int = 4;
      
      private var lightsLeft:int = 4;
      
      private var zeusSpotLight:Entity;
      
      private var zeus:Entity;
      
      private var athena:Entity;
      
      public function MountOlympus2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/myth/mountOlympus2/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _itemGroup = getGroupById("itemGroup") as ItemGroup;
         super.shellApi.eventTriggered.add(eventTriggers);
         zeus = getEntityById("zeus");
         athena = getEntityById("athena");
         setupLighting();
         if(!shellApi.checkEvent("gotItem_" + "medalMythology"))
         {
            if(shellApi.checkEvent("returned_items"))
            {
               SceneUtil.lockInput(this);
               talkToAthena();
            }
         }
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         switch(event)
         {
            case "look_player":
               SceneUtil.setCameraTarget(this,player);
               break;
            case "player_become_god":
               equipTrident();
               break;
            case "getMedal":
               super.shellApi.eventTriggered.remove(eventTriggers);
               super.shellApi.getItem("medalMythology");
               ItemGroup(super.getGroupById("itemGroup")).showItem("medalMythology","",null,onMedalReceived);
               super.shellApi.triggerEvent("victory");
         }
      }
      
      private function onMedalReceived() : void
      {
         CharUtils.setAnim(player,Proud);
         RigAnimation(CharUtils.getRigAnim(player)).ended.add(onCelebrateEnd);
      }
      
      private function onCelebrateEnd(anim:Animation = null) : void
      {
         RigAnimation(CharUtils.getRigAnim(super.player)).ended.remove(onCelebrateEnd);
         shellApi.completedIsland("",onCompletions);
      }
      
      private function onCompletions(response:PopResponse) : void
      {
         SceneUtil.lockInput(this,false,false);
         var islandEndPopup:IslandEndingPopup = new IslandEndingPopup(this.overlayContainer);
         islandEndPopup.closeButtonInclude = true;
         this.addChildGroup(islandEndPopup);
      }
      
      private function talkToAthena(... params) : void
      {
         var interaction:Interaction = null;
         SceneUtil.setCameraTarget(this,player);
         if(athena != null)
         {
            interaction = athena.get(Interaction);
            interaction.click.dispatch(athena);
         }
      }
      
      private function setupLighting() : void
      {
         var display:Display = null;
         var light:Entity = null;
         var number:int = 0;
         var tween:* = null;
         var zone:Zone = null;
         var overlay:Entity = null;
         var clip:MovieClip = _hitContainer["overlay"];
         if(shellApi.checkEvent("returned_items"))
         {
            _hitContainer.removeChild(clip);
            for(number = 1; number <= totalLights; )
            {
               clip = _hitContainer["glow" + number];
               _hitContainer.removeChild(clip);
               number++;
            }
         }
         else
         {
            _hitContainer.setChildIndex(clip,_hitContainer.numChildren - 1);
            overlay = EntityUtils.createSpatialEntity(this,clip);
            overlay.add(new Id("overlay")).add(new Tween());
            for(number = 1; number <= totalLights; )
            {
               clip = _hitContainer["glow" + number];
               _hitContainer.setChildIndex(clip,_hitContainer.numChildren - 1);
               light = EntityUtils.createSpatialEntity(this,clip);
               light.add(new Id("glow" + number));
               display = light.get(Display);
               if(number <= triggeredLights)
               {
                  light.add(new Tween());
                  display.alpha = 0;
                  zone = getEntityById("lightZone" + number).get(Zone);
                  zone.entered.addOnce(Command.create(triggerLight,light));
               }
               else if(number < totalLights)
               {
                  light.add(new Tween());
                  alphaDown(light);
               }
               else
               {
                  display.alpha = 0;
                  zeusSpotLight = light;
               }
               number++;
            }
         }
      }
      
      private function triggerLight(zone:String, char:String, light:Entity) : void
      {
         alphaUp(light);
         lightsLeft--;
         if(lightsLeft <= 0)
         {
            shellApi.triggerEvent("zeus_appears_throne",true);
            EntityUtils.position(zeus,1278,973);
            SceneUtil.addTimedEvent(this,new TimedEvent(2,1,showThrone));
            SceneUtil.lockInput(this);
         }
         shellApi.triggerEvent("light_up_statue");
      }
      
      private function alphaDown(light:Entity) : void
      {
         var display:Display = light.get(Display);
         var tween:Tween = light.get(Tween);
         tween.to(display,1,{
            "alpha":0.3,
            "ease":Quadratic.easeInOut,
            "onComplete":alphaUp,
            "onCompleteParams":[light]
         });
      }
      
      private function alphaUp(light:Entity) : void
      {
         var display:Display = light.get(Display);
         var tween:Tween = light.get(Tween);
         tween.to(display,1,{
            "alpha":0.94,
            "ease":Quadratic.easeInOut,
            "onComplete":alphaDown,
            "onCompleteParams":[light]
         });
      }
      
      private function showThrone() : void
      {
         showZeus();
         SceneUtil.setCameraTarget(this,zeus);
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,lightsOn));
      }
      
      private function showZeus() : void
      {
         shellApi.triggerEvent("showZeus");
         var display:Display = zeus.get(Display);
         display.visible = false;
         CharUtils.setAnim(zeus,SoarDown);
         var timeline:Timeline = zeus.get(Timeline);
         timeline.gotoAndStop(9);
         MotionUtils.addWaveMotion(zeus,new WaveMotionData("y",8,0.05),this);
         electrifyZeus();
         var x1:Number = EntityUtils.getPosition(player).x;
         var x2:Number = EntityUtils.getPosition(zeus).x;
         if(x1 > x2)
         {
            CharUtils.setDirection(zeus,true);
            CharUtils.setDirection(player,false);
         }
         else
         {
            CharUtils.setDirection(zeus,false);
            CharUtils.setDirection(player,true);
         }
      }
      
      private function electrifyZeus() : void
      {
         var colorFill:GlowFilter = null;
         var colorGlow:GlowFilter = null;
         var whiteOutline:GlowFilter = null;
         var filters:Array = null;
         var number:int = 0;
         var sprite:Sprite = null;
         var startX:Number = NaN;
         var startY:Number = NaN;
         addSystem(new ElectrifySystem(),2);
         var display:Display = zeus.get(Display);
         var electrify:ElectrifyComponent = new ElectrifyComponent();
         if(!PlatformUtils.isMobileOS)
         {
            colorFill = new GlowFilter(16777215,1,100,100,1,1,true);
            colorGlow = new GlowFilter(16777215,1,20,20,1,1);
            whiteOutline = new GlowFilter(16777215,1,8,8,1,1,true);
            filters = new Array(colorFill,whiteOutline,colorGlow);
            display.displayObject.filters = filters;
         }
         for(number = 0; number < 10; )
         {
            sprite = new Sprite();
            startX = Math.random() * 120 - 60;
            startY = Math.random() * 280 - 140;
            sprite.graphics.lineStyle(1,16777215);
            sprite.graphics.moveTo(startX,startY);
            electrify.sparks.push(sprite);
            electrify.lastX.push(startX);
            electrify.lastY.push(startY);
            electrify.childNum.push(display.displayObject.numChildren);
            display.displayObject.addChildAt(sprite,display.displayObject.numChildren);
            number++;
         }
         zeus.add(electrify);
      }
      
      private function lightsOn() : void
      {
         var display:Display = zeus.get(Display);
         display.visible = true;
         DisplayUtils.moveToTop(display.displayObject);
         shellApi.triggerEvent("zeus_boom");
         display = zeusSpotLight.get(Display);
         display.alpha = 1;
      }
      
      private function equipTrident() : void
      {
         _itemGroup.takeItem("poseidonTrident","player","",null,equipCrown);
         SkinUtils.setSkinPart(player,"item","poseidon",false);
      }
      
      private function equipCrown() : void
      {
         _itemGroup.takeItem("hadesCrown","player");
         SkinUtils.setSkinPart(player,"hair","hades",false);
         var overlay:Entity = getEntityById("overlay");
         var tween:Tween = overlay.get(Tween);
         var display:Display = overlay.get(Display);
         tween.to(display,1,{
            "alpha":0,
            "onComplete":playerTransform
         });
      }
      
      private function playerTransform() : void
      {
         CharUtils.triggerSpecialAbility(player);
         DisplayUtils.moveToTop(player.get(Display).displayObject);
         makeClouds();
      }
      
      private function makeClouds() : void
      {
         var entity:Entity = null;
         var followTarget:FollowTarget = null;
         var spatial:Spatial = null;
         var cloud:Cloud = null;
         var display:Display = null;
         var sprite:Sprite = null;
         var bitmapData:BitmapData = null;
         var bitmap:Bitmap = null;
         var swirlOffset:Number = NaN;
         var number:int = 0;
         var playerSpatial:Spatial = player.get(Spatial);
         addSystem(new CloudSystem(true),10);
         var randX:Number = 0;
         var randY:Number = 0;
         var clip:MovieClip = _hitContainer["cloud"];
         var wrapper:BitmapWrapper = this.convertToBitmapSprite(clip,null,false);
         var displayObjectBounds:Rectangle = clip.getBounds(clip);
         var offsetMatrix:Matrix = new Matrix(1,0,0,1,displayObjectBounds.left,displayObjectBounds.top);
         var cloudMass:CloudMass = new CloudMass();
         var maxClouds:int = 20;
         if(PerformanceUtils.qualityLevel < 50)
         {
            maxClouds = 5;
         }
         for(number = 0; number < maxClouds; )
         {
            sprite = new Sprite();
            bitmapData = new BitmapData(clip.width,clip.height,true,0);
            bitmapData.draw(wrapper.data);
            bitmap = new Bitmap(bitmapData,"auto",true);
            bitmap.transform.matrix = offsetMatrix;
            sprite.addChild(bitmap);
            entity = EntityUtils.createMovingEntity(this,sprite,_hitContainer);
            entity.add(new Id("cloud" + number));
            spatial = entity.get(Spatial);
            display = entity.get(Display);
            cloud = new Cloud();
            followTarget = new FollowTarget(player.get(Spatial));
            entity.add(cloud).add(followTarget);
            cloud.state = "gather";
            cloud.attached = true;
            display.alpha = 1;
            MotionUtils.zeroMotion(entity);
            randX = GeomUtils.randomInRange(playerSpatial.x - 30,playerSpatial.x + 30) - 30;
            randY = GeomUtils.randomInRange(playerSpatial.y - 10,playerSpatial.y + 10) + 10;
            spatial.x = randX;
            spatial.y = randY;
            cloudMass.clouds.push(cloud);
            swirlOffset = GeomUtils.randomInRange(1,1.6);
            MotionUtils.addWaveMotion(entity,new WaveMotionData("x",(Math.random() * 3 + 3) * swirlOffset,0.2),this);
            entity.add(new SpatialAddition());
            number++;
         }
         player.add(cloudMass);
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,nextScene));
      }
      
      private function nextScene() : void
      {
         super.shellApi.loadScene(MountOlympus3);
      }
   }
}

