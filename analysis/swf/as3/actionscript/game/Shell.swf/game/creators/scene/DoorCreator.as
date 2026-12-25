package game.creators.scene
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Sleep;
   import game.components.hit.Door;
   import game.components.scene.SceneInteraction;
   import game.creators.ui.ToolTipCreator;
   import game.data.scene.DoorData;
   import game.data.scene.labels.LabelData;
   import game.scene.template.AudioGroup;
   import game.util.EntityUtils;
   
   public class DoorCreator
   {
      
      private const DEFAULT_DELTA_X:int = 30;
      
      private const DEFAULT_DELTA_Y:int = 100;
      
      public function DoorCreator()
      {
         super();
      }
      
      public function create(param1:DisplayObjectContainer, param2:DoorData, param3:AudioGroup = null, param4:Group = null, param5:Door = null) : Entity
      {
         var _loc12_:Door = null;
         var _loc10_:Rectangle = null;
         var _loc6_:Entity = new Entity();
         var _loc7_:LabelData = param2.label;
         var _loc8_:Display = new Display();
         _loc8_.displayObject = param1;
         _loc8_.isStatic = true;
         _loc8_.alpha = 0;
         param1.mouseEnabled = true;
         var _loc9_:Spatial = new Spatial();
         EntityUtils.syncSpatial(_loc9_,param1);
         if(param5 != null)
         {
            _loc12_ = param5;
         }
         else
         {
            _loc12_ = new Door();
            _loc12_.data = param2;
         }
         _loc6_.add(_loc9_);
         _loc6_.add(_loc8_);
         _loc6_.add(new Id(param2.id));
         _loc6_.add(_loc12_);
         _loc6_.add(new Sleep());
         if(param3 != null)
         {
            param3.addAudioToEntity(_loc6_);
         }
         var _loc11_:SceneInteraction = new SceneInteraction();
         _loc11_.offsetX = 0;
         _loc11_.offsetY = 0;
         if(!isNaN(param2.minDistanceX))
         {
            _loc11_.minTargetDelta.x = param2.minDistanceX;
         }
         else
         {
            _loc11_.minTargetDelta.x = 30;
         }
         if(!isNaN(param2.minDistanceY))
         {
            _loc11_.minTargetDelta.y = param2.minDistanceY;
         }
         else
         {
            _loc11_.minTargetDelta.y = 100;
         }
         _loc6_.add(_loc11_);
         InteractionCreator.addToEntity(_loc6_,["click"]);
         if(param4 != null)
         {
            param4.addEntity(_loc6_);
            if(_loc7_ == null)
            {
               _loc7_ = new LabelData();
               _loc7_.type = "exit3D";
            }
            if(_loc7_.offset == null)
            {
               _loc7_.offset = new Point();
            }
            _loc10_ = param1.getBounds(param1.parent);
            _loc7_.offset.x += _loc10_.x - param1.x + _loc10_.width * 0.5;
            _loc7_.offset.y += _loc10_.y - param1.y + _loc10_.height * 0.5;
            if(_loc7_.id == null)
            {
               _loc7_.id = param2.id;
            }
            ToolTipCreator.addToEntity(_loc6_,_loc7_.type,_loc7_.text,_loc7_.offset);
         }
         return _loc6_;
      }
   }
}

