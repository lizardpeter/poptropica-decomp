package game.creators.scene
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Collection;
   import game.components.entity.Sleep;
   import game.components.hit.Item;
   import game.components.scene.SceneInteraction;
   import game.creators.ui.ToolTipCreator;
   import game.data.item.SceneItemData;
   import game.data.scene.labels.LabelData;
   
   public class SceneItemCreator
   {
      
      public function SceneItemCreator()
      {
         super();
      }
      
      public function create(param1:DisplayObjectContainer, param2:SceneItemData, param3:Group = null, param4:Boolean = false, param5:Number = NaN, param6:Number = NaN) : Entity
      {
         var _loc8_:BitmapData = null;
         var _loc14_:Rectangle = null;
         var _loc11_:Entity = new Entity();
         var _loc7_:LabelData = param2.label;
         var _loc12_:Spatial = new Spatial();
         _loc12_.x = param2.x;
         _loc12_.y = param2.y;
         if(_loc7_ == null)
         {
            _loc7_ = new LabelData();
            _loc7_.text = "Examine";
            _loc7_.type = "exitDown";
         }
         _loc11_.add(_loc12_);
         _loc11_.add(new Sleep());
         var _loc10_:Display = new Display();
         var _loc13_:Id = new Id();
         _loc13_.id = param2.id;
         _loc11_.add(_loc13_);
         if(param2.collection)
         {
            _loc11_.add(new Collection(param2.collection));
         }
         var _loc15_:SceneInteraction = new SceneInteraction();
         _loc15_.offsetX = 0;
         _loc15_.offsetY = 0;
         _loc11_.add(_loc15_);
         if(param4)
         {
            if(isNaN(param5))
            {
               param5 = param1.width;
            }
            if(isNaN(param6))
            {
               param6 = param1.height;
            }
            _loc8_ = new BitmapData(param5,param6,true,0);
            _loc8_.draw(param1);
            _loc10_.displayObject = new Bitmap(_loc8_);
         }
         else
         {
            _loc10_.displayObject = param1;
         }
         _loc11_.add(_loc10_);
         var _loc9_:Item = new Item();
         if(_loc10_.displayObject.width / 2 > _loc9_.minRangeX)
         {
            _loc9_.minRangeX = _loc10_.displayObject.width / 2;
         }
         if(_loc10_.displayObject.height / 2 > _loc9_.minRangeY)
         {
            _loc9_.minRangeY = _loc10_.displayObject.height / 2;
         }
         _loc11_.add(_loc9_);
         _loc15_.minTargetDelta.x = _loc9_.minRangeX;
         _loc15_.minTargetDelta.y = _loc9_.minRangeY;
         InteractionCreator.addToEntity(_loc11_,["click"]);
         if(param3 != null)
         {
            param3.addEntity(_loc11_);
            _loc14_ = param1.getBounds(param1.parent);
            if(_loc7_.offset == null)
            {
               _loc7_.offset = new Point();
               _loc7_.offset.x = _loc14_.x - param1.x + _loc14_.width * 0.5;
               _loc7_.offset.y = _loc14_.y - param1.y + _loc14_.height;
            }
            ToolTipCreator.addToEntity(_loc11_,"click",_loc7_.text,_loc7_.offset);
         }
         return _loc11_;
      }
      
      public function make(param1:Entity, param2:Point = null, param3:Boolean = true) : void
      {
         var _loc4_:Display = null;
         var _loc5_:SceneInteraction = new SceneInteraction();
         _loc5_.minTargetDelta = param2;
         param1.add(_loc5_);
         ToolTipCreator.addToEntity(param1);
         param1.add(new Item());
         if(param3)
         {
            InteractionCreator.addToEntity(param1,["click"]);
         }
         else
         {
            _loc4_ = param1.get(Display);
            if(_loc4_)
            {
               if(_loc4_.displayObject != null)
               {
                  _loc4_.displayObject.mouseEnabled = false;
                  _loc4_.displayObject.mouseChildren = false;
               }
            }
         }
      }
   }
}

