package game.creators.ui
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.motion.FollowTarget;
   import game.components.ui.ProgressBar;
   import game.systems.ui.ProgressBarSystem;
   import game.util.EntityUtils;
   
   public class ProgressBarCreator
   {
      
      public function ProgressBarCreator()
      {
         super();
      }
      
      public function createFromDisplay(param1:DisplayObjectContainer, param2:Group = null) : Entity
      {
         var _loc5_:Entity = new Entity();
         var _loc3_:ProgressBar = new ProgressBar();
         _loc3_.percent = 0;
         _loc3_.hideWhenInactive = false;
         var _loc4_:Display = new Display(param1);
         _loc5_.add(_loc3_);
         _loc5_.add(_loc4_);
         if(param2 != null)
         {
            param2.addEntity(_loc5_);
            if(!param2.hasSystem(ProgressBarSystem))
            {
               param2.addSystem(new ProgressBarSystem(),114);
            }
         }
         return _loc5_;
      }
      
      public function create(param1:Group, param2:DisplayObjectContainer, param3:Entity = null, param4:String = "ui/general/progressBar.swf", param5:Point = null) : Entity
      {
         var _loc6_:FollowTarget = null;
         var _loc8_:Entity = new Entity();
         var _loc7_:ProgressBar = new ProgressBar();
         _loc7_.percent = 0;
         _loc8_.add(_loc7_);
         _loc8_.add(new Spatial());
         if(param3)
         {
            EntityUtils.addParentChild(_loc8_,param3);
            _loc6_ = new FollowTarget(param3.get(Spatial),0.3,false);
            _loc6_.offset = param5;
            _loc8_.add(_loc6_);
         }
         param1.addEntity(_loc8_);
         if(!param1.hasSystem(ProgressBarSystem))
         {
            param1.addSystem(new ProgressBarSystem(),114);
         }
         param1.shellApi.loadFile(param1.shellApi.assetPrefix + param4,loaded,param2,_loc8_);
         return _loc8_;
      }
      
      private function loaded(param1:MovieClip, param2:DisplayObjectContainer, param3:Entity) : void
      {
         var _loc4_:Display = new Display(param1);
         var _loc5_:ProgressBar = param3.get(ProgressBar);
         if(_loc5_.hideWhenInactive)
         {
            param1.alpha = _loc4_.alpha = 0;
         }
         param2.addChild(param1);
         param3.add(_loc4_);
      }
   }
}

