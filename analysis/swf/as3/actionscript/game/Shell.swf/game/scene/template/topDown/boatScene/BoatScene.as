package game.scene.template.topDown.boatScene
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.creators.CameraLayerCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import game.managers.EntityPool;
   import game.scene.template.topDown.TopDownScene;
   
   public class BoatScene extends TopDownScene
   {
      
      private var _pool:EntityPool;
      
      private var _waterEffectsCreator:WaterEffectsCreator;
      
      protected const WATER_LAYER:String = "waterLayer";
      
      protected const WAVE_ASSET:String = "wave.swf";
      
      protected const WAKE_ASSET:String = "waterRipple.swf";
      
      protected var _waveAsset:String;
      
      public function BoatScene()
      {
         super();
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.init(param1);
         _waveAsset = super.groupPrefix + "wave.swf";
      }
      
      override protected function addGroups() : void
      {
         var _loc2_:Display = null;
         super.addGroups();
         var _loc1_:CameraLayerCreator = new CameraLayerCreator();
         var _loc5_:Sprite = new Sprite();
         super.addEntity(_loc1_.create(_loc5_,1,"waterLayer"));
         var _loc4_:Number = super.groupContainer.getChildIndex(super.hitContainer);
         var _loc3_:Entity = super.getEntityById("background");
         if(_loc3_)
         {
            _loc2_ = _loc3_.get(Display);
            _loc4_ = _loc2_.container.getChildIndex(_loc2_.displayObject);
         }
         super.groupContainer.addChildAt(_loc5_,_loc4_);
         _loc5_.mouseChildren = false;
         _loc5_.mouseEnabled = false;
         _waterEffectsCreator = new WaterEffectsCreator();
         _waterEffectsCreator.createWaves(_waveAsset,this,_loc5_,10);
         _pool = new EntityPool();
         super.addSystem(new BoatWakeSystem(_pool),15);
         super.addSystem(new WaterWaveSystem(),15);
         super.addSystem(new WaterRippleSystem(_pool),15);
      }
      
      protected function addWake(param1:*, param2:String = null, param3:Number = 1.2, param4:Number = 1.2) : void
      {
         if(param2 == null)
         {
            param2 = super.groupPrefix + "waterRipple.swf";
         }
         var _loc6_:Entity = super.getEntityById("waterLayer");
         var _loc5_:Sprite = Display(_loc6_.get(Display)).displayObject as Sprite;
         _waterEffectsCreator.addWake(param1,_loc5_,param2,param3,param4);
      }
   }
}

