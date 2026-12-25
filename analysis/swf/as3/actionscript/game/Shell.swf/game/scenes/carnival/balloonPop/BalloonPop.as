package game.scenes.carnival.balloonPop
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.group.Scene;
   import engine.systems.CameraSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.components.entity.VariableTimeline;
   import game.components.ui.Cursor;
   import game.creators.ui.ButtonCreator;
   import game.data.display.BitmapWrapper;
   import game.data.scene.SceneParser;
   import game.scene.template.CameraGroup;
   import game.scenes.carnival.CarnivalEvents;
   import game.scenes.carnival.midwayDay.MidwayDay;
   import game.scenes.carnival.midwayEvening.MidwayEvening;
   import game.scenes.carnival.midwayNight.MidwayNight;
   import game.scenes.carnival.shared.game3d.components.Camera3D;
   import game.scenes.carnival.shared.game3d.components.ClipReference;
   import game.scenes.carnival.shared.game3d.components.ConstantForce3D;
   import game.scenes.carnival.shared.game3d.components.Draggable3D;
   import game.scenes.carnival.shared.game3d.components.Frustum;
   import game.scenes.carnival.shared.game3d.components.Hit3D;
   import game.scenes.carnival.shared.game3d.components.Motion3D;
   import game.scenes.carnival.shared.game3d.components.Spatial3D;
   import game.scenes.carnival.shared.game3d.geom.Box3D;
   import game.scenes.carnival.shared.game3d.systems.ConstantForceSystem;
   import game.scenes.carnival.shared.game3d.systems.Depth3DSystem;
   import game.scenes.carnival.shared.game3d.systems.Drag3DSystem;
   import game.scenes.carnival.shared.game3d.systems.Hit3DSystem;
   import game.scenes.carnival.shared.game3d.systems.Motion3DSystem;
   import game.scenes.carnival.shared.game3d.systems.Render3DSystem;
   import game.scenes.carnival.shared.game3d.utils.Game3DUtils;
   import game.scenes.mocktropica.cheeseInterior.systems.VariableTimelineSystem;
   import game.scenes.virusHunter.condoInterior.components.SimpleUpdater;
   import game.scenes.virusHunter.condoInterior.systems.SimpleUpdateSystem;
   import game.systems.input.InteractionSystem;
   import game.util.AudioUtils;
   import game.util.DisplayUtils;
   
   public class BalloonPop extends Scene
   {
      
      private const MIN_DART_SKEW:Number = 0.5;
      
      private const MAX_DART_SKEW:Number = 1;
      
      private const MAX_DART_ROTATE:Number = 16;
      
      private const DART_HIT:int = 1;
      
      private const BALLOON_HIT:int = 2;
      
      private const WALL_HIT:int = 4;
      
      private const FLOOR_HIT:int = 8;
      
      private const FOCUS_DEPTH:Number = -1000;
      
      private const BALLOON_Z:int = 700;
      
      private const MAX_DRAG_COORDS:int = 3;
      
      private const MIN_THROW_SPEED:Number = 100;
      
      private const MAX_THROW_SPEED:Number = 300;
      
      private var myEvents:CarnivalEvents;
      
      private var cameraSystem:CameraSystem;
      
      private var cam3D:Camera3D;
      
      private var darts:Vector.<Entity>;
      
      private var curDart:Entity;
      
      private var dragCoords:Vector.<Number>;
      
      private var dartsSharp:Boolean = false;
      
      private var dartPrefix:String = "blunt";
      
      private var view3D:Sprite;
      
      private var inputEntity:Entity;
      
      private var playerEntity:Entity;
      
      private var dartsUsed:int = 0;
      
      private var endTimer:Number = 0;
      
      private var gameWon:Boolean = false;
      
      private var prevX:Number;
      
      private var prevY:Number;
      
      private var closeButton:Entity;
      
      public function BalloonPop()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carnival/balloonPop/";
         super.init(container);
         this.load();
      }
      
      override public function load() : void
      {
         this.dragCoords = new Vector.<Number>();
         super.shellApi.fileLoadComplete.addOnce(this.loadAssets);
         super.loadFiles(["scene.xml","sounds.xml"]);
      }
      
      protected function loadAssets() : void
      {
         var parser:SceneParser = new SceneParser();
         var sceneXml:XML = super.getData("scene.xml");
         super.sceneData = parser.parse(sceneXml);
         super.shellApi.fileLoadComplete.addOnce(this.loaded);
         super.loadFiles(super.sceneData.assets);
      }
      
      protected function loadCloseButton(baseClip:MovieClip) : void
      {
         this.closeButton = ButtonCreator.loadCloseButton(this,baseClip,handleCloseClicked,"topRight");
      }
      
      private function handleCloseClicked(... args) : void
      {
         AudioUtils.play(this,"effects/" + "ui_close_cancel.mp3");
         this.endGame(false);
      }
      
      override public function loaded() : void
      {
         this.myEvents = this.events as CarnivalEvents;
         super.addSystem(new Render3DSystem(),81);
         this.addSystem(new Depth3DSystem(),92);
         this.addSystem(new Motion3DSystem(),2);
         super.addSystem(new InteractionSystem(),2);
         this.addSystem(new ConstantForceSystem(),1);
         this.addSystem(new VariableTimelineSystem(),4);
         this.addSystem(new Drag3DSystem(),1);
         super.addSystem(new Hit3DSystem(),14);
         var cameraGroup:CameraGroup = new CameraGroup();
         cameraGroup.setupScene(this,1);
         this.cameraSystem = this.shellApi.camera;
         this.create3DView();
         this.dartsSharp = super.shellApi.checkHasItem("dart_sharp");
         if(this.dartsSharp)
         {
            this.dartPrefix = "sharp";
         }
         var interactive:MovieClip = (super.getEntityById("interactive").get(Display) as Display).displayObject;
         this.initForeground(interactive);
         this.initDarts(interactive);
         this.initBalloons(interactive);
         this.initWalls();
         this.loadCloseButton(interactive);
         this.inputEntity = this.shellApi.inputEntity;
         super.loaded();
      }
      
      public function onHitObject(dart:Entity, hitEntity:Entity) : void
      {
         var i:int = 0;
         var motion:Motion3D = this.curDart.get(Motion3D) as Motion3D;
         motion.velocity.x *= -0.2;
         motion.velocity.y *= -0.2;
         motion.velocity.z *= -0.1;
         var type:int = (hitEntity.get(Hit3D) as Hit3D).hitType;
         if(type == 2)
         {
            (dart.get(Hit3D) as Hit3D).hitCheck = (dart.get(Hit3D) as Hit3D).hitCheck & ~2;
            if(this.dartsSharp)
            {
               this.destroyBalloon(hitEntity);
            }
            else
            {
               this.wobbleBalloon(hitEntity);
            }
         }
         else if(type == 4)
         {
            (dart.get(Hit3D) as Hit3D).hitCheck = (dart.get(Hit3D) as Hit3D).hitCheck & ~4;
            if(this.dartsSharp)
            {
               dart.remove(Motion3D);
               dart.remove(Hit3D);
               this.checkDartsUsed();
            }
         }
         else if(type == 8)
         {
            this.removeEntity(dart);
            for(i = darts.length - 1; i >= 0; )
            {
               if(darts[i] == dart)
               {
                  darts[i] = darts[darts.length - 1];
                  darts.pop();
                  break;
               }
               i--;
            }
            this.checkDartsUsed();
         }
      }
      
      private function checkDartsUsed() : void
      {
         var viewLayer:Entity = null;
         if(++this.dartsUsed == 3)
         {
            viewLayer = super.getEntityById("view3d");
            viewLayer.add(new SimpleUpdater(this.timeEnd),SimpleUpdater);
            this.addSystem(new SimpleUpdateSystem(),2);
         }
      }
      
      private function timeEnd(time:Number) : void
      {
         var viewLayer:Entity = null;
         this.endTimer += time;
         if(this.endTimer >= 1.5)
         {
            viewLayer = super.getEntityById("view3d");
            viewLayer.remove(SimpleUpdater);
            this.endGame(this.gameWon);
         }
      }
      
      private function endGame(wonGame:Boolean = false) : void
      {
         if(wonGame)
         {
            this.shellApi.completeEvent("won_balloon_pop");
         }
         if(this.shellApi.checkEvent("set_night"))
         {
            this.shellApi.loadScene(MidwayNight,2243,1950);
         }
         else if(this.shellApi.checkEvent("set_evening"))
         {
            this.shellApi.loadScene(MidwayEvening,2243,1950);
         }
         else
         {
            this.shellApi.loadScene(MidwayDay,2243,1950);
         }
      }
      
      private function destroyBalloon(b:Entity) : void
      {
         var i:int = 0;
         var hit:Hit3D = b.get(Hit3D);
         hit.hitType = 0;
         var soundNum:int = Math.floor(3 * Math.random()) + 1;
         AudioUtils.play(this,"effects/balloon_pop_0" + soundNum + ".mp3");
         var tl:VariableTimeline = b.get(VariableTimeline);
         tl.gotoAndStop("pop");
         var viewLayer:Entity = super.getEntityById("view3d");
         this.gameWon = true;
         viewLayer.add(new SimpleUpdater(this.timeEnd),SimpleUpdater);
         for(i = darts.length - 1; i >= 0; )
         {
            darts[i].remove(Draggable3D);
            i--;
         }
         this.addSystem(new SimpleUpdateSystem(),2);
      }
      
      private function wobbleBalloon(b:Entity) : void
      {
         var soundNum:int = Math.floor(2 * Math.random()) + 1;
         AudioUtils.play(this,"effects/balloon_bounce_0" + soundNum + ".mp3");
         var tl:VariableTimeline = b.get(VariableTimeline);
         tl.gotoAndPlay(1);
         (b.get(ClipReference) as ClipReference).clip.gotoAndPlay(1);
      }
      
      private function create3DView() : void
      {
         var viewLayer:Entity = super.getEntityById("view3d");
         this.view3D = new Sprite();
         (Display(viewLayer.get(Display)).displayObject as DisplayObjectContainer).addChild(this.view3D);
         this.view3D.x = this.cameraSystem.x + this.cameraSystem.viewportWidth / 2;
         this.view3D.y = this.cameraSystem.y + this.cameraSystem.viewportHeight / 2;
         var e:Entity = new Entity();
         e.add(new Display(this.view3D),Display);
         this.cam3D = new Camera3D();
         e.add(cam3D,Camera3D);
         e.add(new Frustum(0,0,-1000),Frustum);
         this.addEntity(e);
         Cursor(super.shellApi.inputEntity.get(Cursor)).defaultType = "target";
         (super.getGroupById("cameraGroup") as CameraGroup).setTarget(new Spatial(0,0),true);
      }
      
      private function initForeground(baseClip:MovieClip) : void
      {
         var fg:MovieClip = baseClip.fg;
         if(super.shellApi.checkEvent("set_night"))
         {
            fg.gotoAndStop("night");
         }
         else if(super.shellApi.checkEvent("set_evening"))
         {
            fg.gotoAndStop("evening");
         }
         else
         {
            fg.gotoAndStop("day");
         }
         var bw:BitmapWrapper = DisplayUtils.convertToBitmapSprite(fg);
         var loc:Spatial3D = new Spatial3D(bw.sprite.x - view3D.x,bw.sprite.y - view3D.y,3);
         loc.enableScaling = false;
         var e:Entity = Game3DUtils.makeObject(bw.sprite,loc,null);
         this.addEntity(e);
      }
      
      private function initDarts(baseClip:MovieClip) : void
      {
         var e:Entity = null;
         var loc:Spatial3D = null;
         var hit:Hit3D = null;
         var drag:Draggable3D = null;
         this.darts = new Vector.<Entity>();
         var i:int = 0;
         var mc:MovieClip = baseClip["dart" + i++];
         while(mc)
         {
            loc = new Spatial3D(mc.x - view3D.x,mc.y - view3D.y,4);
            loc.enableScaling = false;
            hit = new Hit3D(new Box3D(20,20,mc.height),1);
            hit.onHit.add(this.onHitObject);
            e = Game3DUtils.makeObject(mc,loc,hit);
            drag = new Draggable3D();
            drag.onStartDrag.add(this.startDragDart);
            drag.onEndDrag.add(this.throwDart);
            e.add(drag,Draggable3D);
            e.add(new Interaction(),Interaction);
            this.addEntity(e);
            this.darts.push(e);
            if(this.dartsSharp)
            {
               mc.gotoAndStop(1);
            }
            else
            {
               mc.gotoAndStop(0);
            }
            mc = baseClip["dart" + i++];
         }
      }
      
      private function initBalloons(baseClip:MovieClip) : void
      {
         var e:Entity = null;
         var loc:Spatial3D = null;
         var hit:Hit3D = null;
         var tl:VariableTimeline = null;
         var shadow:MovieClip = null;
         var i:int = 0;
         var mc:MovieClip = baseClip["balloon" + i];
         var scale:Number = this.cam3D.getScaleAtCameraZ(700);
         while(mc)
         {
            loc = new Spatial3D(mc.x - view3D.x,mc.y - view3D.y,700);
            loc.enableScaling = false;
            hit = new Hit3D(new Box3D(0.8 * mc.width,0.8 * mc.height,40),2);
            e = Game3DUtils.makeObject(mc,loc,hit);
            tl = new VariableTimeline(false);
            tl.onLabelReached.add(this.balloonLabelReached);
            e.add(tl,VariableTimeline);
            shadow = baseClip["shadow" + i];
            shadow.gotoAndStop(0);
            e.add(new ClipReference(shadow),ClipReference);
            this.addEntity(e);
            i++;
            mc = baseClip["balloon" + i];
         }
      }
      
      private function initWalls() : void
      {
         var hit:Hit3D = new Hit3D(new Box3D(1000,1000,40),4);
         var e:Entity = Game3DUtils.makeObject(null,new Spatial3D(0,0,700 + 40),hit);
         this.addEntity(e);
         hit = new Hit3D(new Box3D(1000,40,1000),8);
         e = Game3DUtils.makeObject(null,new Spatial3D(0,300,150),hit);
         this.addEntity(e);
      }
      
      private function balloonLabelReached(b:Entity, label:String) : void
      {
         var shadow:MovieClip = null;
         if(label == "wobbleEnd")
         {
            (b.get(VariableTimeline) as VariableTimeline).gotoAndStop(0);
            (b.get(ClipReference) as ClipReference).clip.gotoAndStop(0);
         }
         else if(label == "pop")
         {
            shadow = (b.get(ClipReference) as ClipReference).clip;
            shadow.parent.removeChild(shadow);
            b.remove(ClipReference);
         }
      }
      
      private function startDragDart(dart:Entity) : void
      {
         this.dragCoords.length = 0;
         var sp:Spatial3D = dart.get(Spatial3D) as Spatial3D;
         sp.z = 0;
         (dart.get(Spatial) as Spatial).rotation = 0;
         sp.enableScaling = true;
         this.prevX = sp._cx;
         this.prevY = sp._cy;
         var drag:Draggable3D = dart.get(Draggable3D) as Draggable3D;
         drag.onDrag.add(this.dragDart);
         var clip:MovieClip = (dart.get(Display) as Display).displayObject as MovieClip;
         clip.gotoAndStop(this.dartPrefix + "Throw");
         this.setDartSkew(sp,clip.getChildByName("scaleClip") as MovieClip);
         this.curDart = dart;
      }
      
      private function setDartSkew(dartSpatial:Spatial3D, scaleClip:MovieClip) : void
      {
         var ratio:Number = dartSpatial.cx / 350;
         if(ratio > 1)
         {
            ratio = 1;
         }
         else if(ratio < -1)
         {
            ratio = -1;
         }
         if(ratio < 0)
         {
            scaleClip.scaleX = 0.5 - ratio * (1 - 0.5);
         }
         else if(ratio > 0)
         {
            scaleClip.scaleX = -0.5 - ratio * (1 - 0.5);
         }
      }
      
      private function dragDart(dart:Entity, time:Number) : void
      {
         if(this.dragCoords.length > 3)
         {
            this.dragCoords.shift();
            this.dragCoords.shift();
         }
         var loc:Spatial3D = dart.get(Spatial3D) as Spatial3D;
         var dx:Number = loc._cx - this.prevX;
         var dy:Number = loc._cy - this.prevY;
         var sp:Spatial = dart.get(Spatial) as Spatial;
         if(!(dx == 0 && dy == 0))
         {
            this.dragCoords.push(dx);
            this.dragCoords.push(dy);
            this.prevX = loc._cx;
            this.prevY = loc._cy;
            this.setDartSkew(loc,((dart.get(Display) as Display).displayObject as MovieClip).getChildByName("scaleClip") as MovieClip);
         }
      }
      
      private function throwDart(dart:Entity) : void
      {
         var i:int = 0;
         var dx:Number = 0;
         var dy:Number = 0;
         var len:int = int(this.dragCoords.length);
         for(i = len - 1; i >= 0; )
         {
            dy += this.dragCoords[i--];
            dx += this.dragCoords[i];
            i--;
         }
         this.dragCoords.length = 0;
         if(len > 0)
         {
            dx /= len;
            dy /= len;
         }
         var d:Number = Math.sqrt(dx * dx + dy * dy);
         if(d < 100)
         {
            d = 100;
         }
         else if(d > 300)
         {
            dx = 300 * dx / d;
            dy = 300 * dy / d;
            d = 300;
         }
         var motion:Motion3D = new Motion3D(40 * dx,40 * dy,40 * d);
         motion.drag = 0;
         dart.add(new ConstantForce3D(0,2000,0),ConstantForce3D);
         dart.add(motion,Motion3D);
         dart.remove(Draggable3D);
         (dart.get(Hit3D) as Hit3D).hitCheck = 2 | 4 | 8;
         AudioUtils.play(this,"effects/whoosh_08.mp3");
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

