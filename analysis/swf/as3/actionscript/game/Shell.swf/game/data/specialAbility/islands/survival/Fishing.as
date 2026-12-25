package game.data.specialAbility.islands.survival
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Parent;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.PlatformCollider;
   import game.components.entity.collider.ZoneCollider;
   import game.components.hit.CurrentHit;
   import game.components.hit.ValidHit;
   import game.components.motion.Edge;
   import game.components.timeline.Timeline;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.survival2.shared.components.Hook;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class Fishing extends SpecialAbility
   {
      
      public static const CAST_LINE:String = "cast_line";
      
      public static const FISHING_HOOK:String = "fishingHook";
      
      private var DEFAULT_LINE_LENGTH:Number = 20;
      
      private var _scene:PlatformerGameScene;
      
      private var _hook:Entity;
      
      private var _hookComponent:Hook;
      
      private var _hookClip:MovieClip;
      
      private var _partDisplay:MovieClip;
      
      public var _defaultLineLength:Number = DEFAULT_LINE_LENGTH;
      
      public var bait:String = "none";
      
      public function Fishing()
      {
         super();
      }
      
      public function get scene() : PlatformerGameScene
      {
         return _scene;
      }
      
      public function get hook() : Entity
      {
         return _hook;
      }
      
      public function get partDisplay() : MovieClip
      {
         return _partDisplay;
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         super.init(node);
         _scene = super.group as PlatformerGameScene;
         if(_scene == null)
         {
            CharUtils.removeSpecialAbility(node.entity,data);
            return;
         }
         _partDisplay = CharUtils.getPart(node.entity,"item").get(Display).displayObject;
         _partDisplay.noLine.visible = false;
         _partDisplay.hasLine.visible = true;
         super.loadAsset("specialAbility/objects/hook.swf",this.hookLoaded);
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var state:String = null;
         var validHits:ValidHit = null;
         var motion:Motion = null;
         var lineStartClip:MovieClip = null;
         var partDisplay:MovieClip = CharUtils.getPart(node.entity,"item").get(Display).displayObject;
         if(!this.data.isActive)
         {
            state = CharUtils.getStateType(node.entity);
            if(state == "stand" || state == "walk" || state == "run" || state == "skid" || state == "duck" || state == "idle")
            {
               _hook = EntityUtils.createSpatialEntity(this._scene,this._hookClip,this._scene.hitContainer);
               _hook.add(new Id("fishingHook"));
               _hookComponent = new Hook(this._scene.hitContainer,_defaultLineLength,bait);
               _hook.add(_hookComponent);
               _hook.add(new ZoneCollider());
               _hook.add(new BitmapCollider());
               _hook.add(new CurrentHit());
               _hook.add(new PlatformCollider());
               _hook.add(new Edge(-10,-10,20,20));
               _hook.add(new MotionBounds(this._scene.sceneData.cameraLimits));
               _hook.add(new Parent(node.entity));
               validHits = new ValidHit();
               validHits.inverse = true;
               _hook.add(validHits);
               motion = new Motion();
               motion.friction = new Point(150,0);
               motion.acceleration.y = 400;
               _hook.add(motion);
               TimelineUtils.convertClip(this._hookClip,super.group,_hook,null,false);
               _hook.get(Timeline).gotoAndStop(bait);
               lineStartClip = partDisplay.lineStart;
               _hookComponent.poleRotation = GeomUtils.radiansBetween(0,0,lineStartClip.x,lineStartClip.y);
               _hookComponent.poleDistance = GeomUtils.dist(0,0,lineStartClip.x,lineStartClip.y) * Spatial(node.entity.get(Spatial)).scale;
               SceneUtil.setCameraTarget(_scene,_hook);
               EntityUtils.visible(_hook,false);
               _hookComponent.line.visible = false;
               this.setActive(true);
               super.shellApi.triggerEvent("cast_line");
            }
         }
         else if(_hookComponent.state == 3)
         {
            _hookComponent.state = 1;
         }
         else
         {
            _hookComponent.state = 3;
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         if(_scene)
         {
            if(this._hook)
            {
               this._scene.removeEntity(this._hook,true);
               _hook = null;
               _hookComponent = null;
            }
            SceneUtil.setCameraTarget(_scene,_scene.player);
         }
         super.deactivate(node);
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var motion:Motion = node.entity.get(Motion);
         if(Math.abs(motion.velocity.x) > 20 || Math.abs(motion.velocity.y) > 20 || _hookComponent.remove)
         {
            this.setActive(false);
            deactivate(node);
         }
      }
      
      private function hookLoaded(clip:MovieClip) : void
      {
         this._hookClip = clip;
      }
   }
}

