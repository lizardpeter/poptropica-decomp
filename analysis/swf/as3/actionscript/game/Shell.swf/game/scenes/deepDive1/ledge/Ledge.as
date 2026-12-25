package game.scenes.deepDive1.ledge
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.SpatialOffset;
   import engine.components.Tween;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.hit.Radial;
   import game.components.motion.FollowTarget;
   import game.components.motion.MotionControl;
   import game.components.motion.Proximity;
   import game.components.motion.WaveMotion;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.scene.template.CameraGroup;
   import game.scenes.deepDive1.DeepDive1Events;
   import game.scenes.deepDive1.deepestOcean.DeepestOcean;
   import game.scenes.deepDive1.shared.SubScene;
   import game.scenes.deepDive1.shared.components.Filmable;
   import game.scenes.deepDive1.shared.components.SubCamera;
   import game.scenes.myth.shared.components.ElectrifyComponent;
   import game.scenes.myth.shared.systems.ElectrifySystem;
   import game.systems.motion.ProximitySystem;
   import game.util.MotionUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.Utils;
   
   public class Ledge extends SubScene
   {
      
      private var jellyFish:Boolean = false;
      
      private var floorWall:Entity;
      
      private var electrifyEffect:Entity;
      
      public var colorFill:GlowFilter = new GlowFilter(16711680,1,20,20,10,1,true);
      
      public var colorGlow:GlowFilter = new GlowFilter(16777215,1,20,20,1,1);
      
      public var whiteOutline:GlowFilter = new GlowFilter(16777215,1,8,8,1,1,true);
      
      private var _defaultCameraZoom:Number;
      
      private var _defaultPanRate:Number;
      
      private var cameraGroup:CameraGroup;
      
      private var player:Entity;
      
      public function Ledge()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/deepDive1/ledge/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var proximity:Proximity = null;
         var proximity2:Proximity = null;
         var subCamera:SubCamera = null;
         var jelly:Entity = null;
         _events = DeepDive1Events(events);
         if(jellyFish)
         {
            floorWall = getEntityById("bottomWall");
            floorWall.remove(Radial);
         }
         super.loaded();
         player = shellApi.player;
         if(shellApi.checkEvent("captured_all_fish") && !this.shellApi.checkItemEvent("medal_atlantis1"))
         {
            setupJellies();
            setupJellyTarget();
            electrifyEffect = new Entity();
            addSystem(new ElectrifySystem(),92);
            setupElectrifyEffect(electrifyEffect,"electrifySub");
            this.addSystem(new ProximitySystem());
            proximity = new Proximity(400,this.player.get(Spatial));
            proximity.entered.addOnce(frySub);
            proximity2 = new Proximity(1500,this.player.get(Spatial));
            proximity2.entered.addOnce(zoomIn);
            this.getEntityById("jellyTarget").add(proximity2);
            subCamera = super.shellApi.player.get(SubCamera);
            subCamera.angle = 120;
            subCamera.distanceMax = 400;
            subCamera.distanceMin = 0;
            jelly = this.getEntityById("j1");
            jelly.get(Spatial).rotation = 26;
            jelly.get(SpatialOffset).x = -1142;
            jelly.get(Tween).to(jelly.get(SpatialOffset),4,{
               "x":0,
               "ease":Sine.easeInOut,
               "onComplete":setFilmable
            });
            super.makeFilmable(jelly,onFishFilmEvent,230,10,false);
         }
         else
         {
            removeJellies();
            super.playMessage("watch_out_cliff");
         }
         super.addLight(super.shellApi.player,200,0.9,true,true,34,34);
         cameraGroup = super.getGroupById("cameraGroup",this) as CameraGroup;
         _defaultCameraZoom = cameraGroup.zoomTarget;
         _defaultPanRate = cameraGroup.rate;
         cameraGroup.zoomRate = 0.025;
      }
      
      private function setFilmable() : void
      {
         var jelly:Entity = this.getEntityById("j1");
         jelly.get(Filmable).isFilmable = true;
      }
      
      private function onFishFilmEvent(entity:Entity) : void
      {
         var xTarg:Number = NaN;
         var yTarg:Number = NaN;
         var filmable:Filmable = entity.get(Filmable);
         trace("[ShipUnderside] onFishFilmedEvent.  filmable.state: " + filmable.state);
         switch(filmable.state)
         {
            case "film_range":
               super.playMessage("tooFar");
               break;
            case "film_block":
               break;
            case "film_start":
               SceneUtil.lockInput(this,true);
               if(entity.get(Spatial).x < shellApi.player.get(Spatial).x)
               {
                  xTarg = entity.get(Spatial).x + 200;
               }
               else
               {
                  xTarg = entity.get(Spatial).x - 200;
               }
               yTarg = Number(entity.get(Spatial).y);
               shellApi.player.get(Tween).to(shellApi.player.get(Spatial),5,{
                  "x":xTarg,
                  "y":yTarg,
                  "rotation":0,
                  "ease":Sine.easeOut
               });
               attack();
               super.playMessage("filmStart");
               break;
            case "film_stop":
            case "film_complete":
               break;
            default:
               trace("invalid state: " + filmable.state);
         }
      }
      
      private function attack() : void
      {
         var i:uint = 0;
         var jelly:Entity = null;
         var startX:Number = NaN;
         var startY:Number = NaN;
         var startScale:Number = NaN;
         for(i = 2; i <= 13; )
         {
            trace(i);
            jelly = super.getEntityById("j" + i);
            if(jelly.get(Spatial).x < shellApi.player.get(Spatial).x)
            {
               startX = shellApi.player.get(Spatial).x + Utils.randNumInRange(-250,0);
            }
            else
            {
               startX = shellApi.player.get(Spatial).x + Utils.randNumInRange(0,250);
            }
            if(jelly.get(Spatial).y < shellApi.player.get(Spatial).y)
            {
               startY = shellApi.player.get(Spatial).y + Utils.randNumInRange(-200,-20);
            }
            else
            {
               startY = shellApi.player.get(Spatial).y + Utils.randNumInRange(20,200);
            }
            startScale = Number(jelly.get(Spatial).scale);
            jelly.get(Sleep).ignoreOffscreenSleep = true;
            jelly.get(Sleep).sleeping = false;
            jelly.get(Spatial).scale = 0.4;
            jelly.get(Display).alpha = 0;
            jelly.get(Display).visible = true;
            jelly.get(Tween).to(jelly.get(Display),10,{
               "alpha":1,
               "ease":Sine.easeOut
            });
            jelly.get(Tween).to(jelly.get(Spatial),10,{
               "x":startX,
               "y":startY,
               "scale":startScale,
               "ease":Sine.easeOut
            });
            i++;
         }
         SceneUtil.addTimedEvent(this,new TimedEvent(8,1,frySub,true));
      }
      
      private function zoomIn(entity:Entity) : void
      {
         cameraGroup.zoomTarget = 1.25;
      }
      
      private function frySub(entity:Entity = null) : void
      {
         var i:uint = 0;
         var dummy:Entity = getEntityById("dummyPlayer");
         var dialog:Dialog = dummy.get(Dialog);
         dialog.sayById("zap");
         super.shellApi.triggerEvent("zap");
         super.shellApi.triggerEvent("attack");
         var follow:FollowTarget = new FollowTarget(Spatial(shellApi.player.get(Spatial)));
         follow.properties = new <String>["x","y","rotation"];
         SceneUtil.lockInput(this,true);
         electrifyEffect.add(follow);
         electrifyEffect.get(ElectrifyComponent).on = true;
         for(i = 1; i <= 13; )
         {
            super.getEntityById("j" + i).get(Display).displayObject["shock"].visible = true;
            super.getEntityById("j" + i).get(Display).displayObject["shock"].play();
            super.getEntityById("j" + i).get(Display).displayObject["shock"].scaleX = 1;
            super.getEntityById("j" + i).get(Display).displayObject["shock"].scaleY = 1;
            i++;
         }
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,sinkSub,true));
      }
      
      private function sinkSub() : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,turnOffJellies,true));
         player.remove(WaveMotion);
         player.remove(MotionControl);
         shellApi.player.get(Tween).to(shellApi.player.get(Spatial),15,{
            "y":3000,
            "rotation":-360,
            "ease":Sine.easeInOut
         });
         SceneUtil.addTimedEvent(this,new TimedEvent(13,1,endScene,true));
         var subCamera:SubCamera = this.shellApi.player.get(SubCamera);
         subCamera.flashColor = "red";
         subCamera.numberOfFlashes = 40;
         cameraGroup.zoomTarget = 1;
      }
      
      private function endScene() : void
      {
         super.shellApi.loadScene(DeepestOcean,250,125,"right");
      }
      
      private function turnOffJellies() : void
      {
         var i:uint = 0;
         for(i = 1; i <= 13; )
         {
            super.getEntityById("j" + i).get(Display).displayObject["shock"].visible = false;
            super.getEntityById("j" + i).get(Display).displayObject["shock"].stop();
            super.getEntityById("j" + i).get(Display).displayObject["shock"].scaleX = 0;
            super.getEntityById("j" + i).get(Display).displayObject["shock"].scaleY = 0;
            i++;
         }
      }
      
      private function setupJellyTarget() : void
      {
         var clip:MovieClip = _hitContainer["jellyTarget"];
         var jt:Entity = new Entity();
         var spatial:Spatial = new Spatial();
         spatial.x = clip.x;
         spatial.y = clip.y;
         jt.add(spatial);
         jt.add(new Display(clip));
         jt.add(new Id("jellyTarget"));
         super.addEntity(jt);
         jt.get(Display).alpha = 0;
      }
      
      private function setupJellies() : void
      {
         var i:uint = 0;
         var clip:MovieClip = null;
         var j:Entity = null;
         var spatial:Spatial = null;
         for(i = 1; i <= 13; )
         {
            clip = _hitContainer["j" + i];
            if(PlatformUtils.isMobileOS)
            {
               this.convertContainer(clip);
            }
            j = new Entity();
            j = TimelineUtils.convertClip(clip,this,j);
            spatial = new Spatial();
            spatial.x = clip.x;
            spatial.y = clip.y;
            spatial.scale = Utils.randNumInRange(0.75,1.25);
            spatial.rotation = Utils.randNumInRange(-30,30);
            j.add(spatial);
            j.add(new Display(clip));
            j.add(new Id("j" + i));
            j.add(new SpatialOffset());
            j.add(new Tween());
            MotionUtils.addWaveMotion(j,new WaveMotionData("y",30,0.02),this);
            super.addEntity(j);
            j.get(Display).displayObject["shock"].visible = false;
            j.get(Display).displayObject["shock"].stop();
            j.get(Display).displayObject["shock"].scaleX = 0;
            j.get(Display).displayObject["shock"].scaleY = 0;
            if(i != 1)
            {
               j.get(Display).visible = false;
            }
            i++;
         }
      }
      
      private function removeJellies() : void
      {
         var i:uint = 0;
         var clip:MovieClip = null;
         for(i = 1; i <= 13; )
         {
            clip = _hitContainer["j" + i];
            clip.visible = false;
            i++;
         }
      }
      
      private function setupElectrifyEffect(e:Entity, clipName:String) : void
      {
         var electrify:ElectrifyComponent = null;
         var display:Display = null;
         var number:int = 0;
         var sprite:Sprite = null;
         var startX:Number = NaN;
         var startY:Number = NaN;
         electrify = new ElectrifyComponent();
         electrify.on = false;
         var clip:MovieClip = _hitContainer[clipName];
         var container:DisplayObjectContainer = super.getEntityById("foreground").get(Display).displayObject;
         container.addChild(clip);
         e.add(new Spatial(clip.x,clip.y));
         e.add(new Display(clip));
         e.add(electrify);
         super.addEntity(e);
         display = e.get(Display);
         for(number = 0; number < 10; )
         {
            sprite = new Sprite();
            startX = Math.random() * 60 - 60;
            startY = Math.random() * 60 - 60;
            sprite.graphics.lineStyle(1,16777215);
            sprite.graphics.moveTo(startX,startY);
            electrify.sparks.push(sprite);
            electrify.lastX.push(startX);
            electrify.lastY.push(startY);
            electrify.childNum.push(display.displayObject.numChildren);
            display.displayObject.addChildAt(sprite,display.displayObject.numChildren);
            sprite.filters = new Array(colorFill);
            number++;
         }
         e.get(Display).displayObject.filters = new Array(colorGlow);
      }
   }
}

