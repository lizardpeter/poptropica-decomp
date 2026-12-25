package game.scenes.carrot.factory
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.group.TransportGroup;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.OriginPoint;
   import game.components.entity.Sleep;
   import game.components.hit.Door;
   import game.components.motion.Edge;
   import game.components.motion.Threshold;
   import game.components.motion.WaveMotion;
   import game.components.scene.SceneInteraction;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.Crowbar;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carrot.CarrotEvents;
   import game.scenes.carrot.sewer.Sewer;
   import game.systems.motion.SceneObjectMotionSystem;
   import game.systems.motion.ThresholdSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import org.osflash.signals.Signal;
   
   public class Factory extends PlatformerGameScene
   {
      
      private var _leaf:Entity;
      
      private var _grate:Entity;
      
      private var _events:CarrotEvents;
      
      private var _oldDoorClicked:Signal;
      
      private var transportGroup:TransportGroup;
      
      public function Factory()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carrot/factory/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var _transportGroup:TransportGroup = null;
         super.loaded();
         super.addSystem(new ThresholdSystem());
         _events = super.events as CarrotEvents;
         setupGrate();
         setupBarrels();
         setupLeaf();
         if(super.shellApi.checkEvent("teleport"))
         {
            _transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player);
         }
      }
      
      override public function destroy() : void
      {
         _leaf = null;
         _grate = null;
         _events = null;
         if(_oldDoorClicked != null)
         {
            _oldDoorClicked.removeAll();
         }
         this.transportGroup = null;
         super.destroy();
      }
      
      private function setupGrate() : void
      {
         var audioGroup:AudioGroup = null;
         var sewerDoor:Entity = super.getEntityById("doorSewer");
         var sewerDoorInteraction:SceneInteraction = sewerDoor.get(SceneInteraction);
         var sewerDoorInt:Interaction = sewerDoor.get(Interaction);
         sewerDoorInteraction.offsetX = 0;
         if(super.shellApi.checkEvent("sewer_opened"))
         {
            super._hitContainer["grate"].visible = false;
         }
         else
         {
            _grate = EntityUtils.createMovingEntity(this,super._hitContainer["grate"]);
            _grate.add(new Id("grate"));
            audioGroup = super.getGroupById("audioGroup") as AudioGroup;
            audioGroup.addAudioToEntity(_grate);
            _oldDoorClicked = sewerDoorInt.click;
            sewerDoorInt.click = new Signal();
            sewerDoorInt.click.add(doorReached);
         }
      }
      
      private function setupBarrels() : void
      {
         var parent:Entity = super.getEntityById("water");
         parent.remove(Sleep);
         parent.sleeping = false;
         setupBarrel(1,0,parent);
         setupBarrel(2,3.141592653589793 / 4,parent);
         setupBarrel(3,3.141592653589793 / 2,parent);
         super.addSystem(new WaveMotionSystem(),10);
         super.addSystem(new SceneObjectMotionSystem());
      }
      
      private function setupBarrel(id:int, angle:Number, parent:Entity) : void
      {
         var spatialAddition:SpatialAddition = new SpatialAddition();
         var barrelVisual:Entity = EntityUtils.createSpatialEntity(this,this._hitContainer["barrel" + id]);
         barrelVisual.remove(Sleep);
         barrelVisual.sleeping = false;
         barrelVisual.add(spatialAddition);
         var display:Display = barrelVisual.get(Display);
         var barrelHit:Entity = super.getEntityById("barrelHit" + id);
         barrelHit.remove(Sleep);
         barrelHit.sleeping = false;
         var edge:Edge = new Edge();
         edge.unscaled = display.displayObject.getBounds(display.displayObject);
         barrelHit.add(edge);
         var waveMotion:WaveMotion = new WaveMotion();
         waveMotion.data.push(new WaveMotionData("rotation",2,0.05,"sin",angle));
         waveMotion.data.push(new WaveMotionData("y",3,0.02,"sin",0.5 * id));
         barrelHit.add(waveMotion);
         barrelHit.add(spatialAddition);
         EntityUtils.addParentChild(barrelVisual,barrelHit);
      }
      
      private function doorReached(door:Entity) : void
      {
         var path:Vector.<Point> = undefined;
         var doorSpatial:Spatial = door.get(Spatial);
         if(!super.shellApi.checkEvent("gotItem_" + "crowbar"))
         {
            super.shellApi.triggerEvent("sewer_attempt_open");
         }
         else if(!super.shellApi.checkEvent("sewer_opened"))
         {
            path = new Vector.<Point>();
            path.push(new Point(3100,1490));
            path.push(new Point(3045,1545));
            CharUtils.followPath(super.shellApi.player,path,openSewer,false,false,new Point(25,25)).setDirectionOnReached("right");
         }
         else
         {
            Door(door.get(Door)).open = true;
         }
      }
      
      public function openSewer(character:Entity = null) : void
      {
         CharUtils.setState(super.player,"stand");
         SceneUtil.lockInput(this,true,false);
         CharUtils.lockControls(super.player,true,true);
         CharUtils.getTimeline(super.player).labelReached.add(onCrowbarLabels);
         CharUtils.setAnim(super.player,Crowbar);
      }
      
      public function onCrowbarLabels(label:String) : void
      {
         var motion:Motion = null;
         if(label == "beginning")
         {
            super.shellApi.triggerEvent("grate_openning");
         }
         else if(label == "trigger")
         {
            motion = _grate.get(Motion);
            motion.velocity.x += 250;
            motion.acceleration.y = 750;
            super.shellApi.triggerEvent("grate_open");
            motion.friction = new Point(1.5,0);
         }
         else if(label == "ending")
         {
            super.shellApi.completeEvent("sewer_opened");
            super.shellApi.loadScene(Sewer);
         }
      }
      
      private function setupLeaf() : void
      {
         var start:Point = null;
         var spatial:Spatial = null;
         var rotation:Number = NaN;
         _leaf = EntityUtils.createMovingEntity(this,super._hitContainer["leaf"]);
         spatial = _leaf.get(Spatial);
         rotation = spatial.rotation;
         start = new Point(spatial.x,spatial.y);
         _leaf.add(new OriginPoint(spatial.x,spatial.y,rotation));
         dropLeaf();
      }
      
      private function dropLeaf() : void
      {
         var motion:Motion = _leaf.get(Motion);
         var spatial:Spatial = _leaf.get(Spatial);
         var spatialAddition:SpatialAddition = new SpatialAddition();
         motion.acceleration.y = 12;
         motion.maxVelocity = new Point(5,40);
         var wave:WaveMotion = new WaveMotion();
         wave.add(new WaveMotionData("x",15,0.05));
         wave.add(new WaveMotionData("rotation",-30,0.05));
         var threshold:Threshold = new Threshold("y",">");
         threshold.threshold = 1596;
         threshold.entered.addOnce(leafWait);
         _leaf.add(threshold).add(spatialAddition).add(wave);
      }
      
      private function leafWait() : void
      {
         var motion:Motion = _leaf.get(Motion);
         motion.velocity.y = 0;
         motion.acceleration.y = 0;
         motion.rotationAcceleration = 0;
         motion.rotationVelocity = 0;
         var tween:Tween = new Tween();
         var display:Display = _leaf.get(Display);
         tween.to(display,3,{"alpha":0});
         _leaf.remove(WaveMotion);
         _leaf.add(tween);
         SceneUtil.addTimedEvent(this,new TimedEvent(3,1,resetLeaf));
      }
      
      private function resetLeaf() : void
      {
         _leaf.remove(SpatialAddition);
         var spatial:Spatial = _leaf.get(Spatial);
         var display:Display = _leaf.get(Display);
         var origin:OriginPoint = _leaf.get(OriginPoint);
         spatial.x = origin.x;
         spatial.y = origin.y;
         spatial.rotation = origin.rotation;
         var tween:Tween = _leaf.get(Tween);
         tween.to(display,1,{"alpha":100});
         SceneUtil.addTimedEvent(this,new TimedEvent(3,1,dropLeaf));
      }
   }
}

