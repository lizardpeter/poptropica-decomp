package game.creators.ui
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.group.Group;
   import flash.geom.Rectangle;
   import game.components.entity.EntityPoolComponent;
   import game.components.entity.Sleep;
   import game.components.motion.Edge;
   import game.components.ui.GridControlScrollable;
   import game.components.ui.GridSlot;
   import game.components.ui.Ratio;
   import game.managers.EntityPool;
   import game.systems.ui.GridScrollingSystem;
   import game.systems.ui.GridSlotSystem;
   import game.util.GeomUtils;
   
   public class GridScrollableCreator
   {
      
      public static const ACTIVE:String = "active";
      
      public static const INACTIVE:String = "inactive";
      
      public function GridScrollableCreator()
      {
         super();
      }
      
      public function create(param1:Rectangle, param2:Rectangle, param3:int, param4:int, param5:Group = null, param6:Number = 10, param7:Boolean = true, param8:Function = null, param9:Number = 0, param10:String = "gridControl") : Entity
      {
         var _loc14_:Entity = new Entity();
         var _loc13_:GridControlScrollable = new GridControlScrollable();
         _loc13_.frameRect = param1;
         _loc13_.isHorizontal = param7;
         if(param9 > 0)
         {
            if(param7)
            {
               _loc13_.frameRect.x = param9;
               _loc13_.frameRect.width -= param9 * 2;
            }
            else
            {
               _loc13_.frameRect.y = param9;
               _loc13_.frameRect.height -= param9 * 2;
            }
         }
         _loc13_.rows = param4;
         _loc13_.columns = param3;
         _loc13_.slotBuffer = param6;
         _loc13_.slotRect = GeomUtils.getLayoutCellRect(_loc13_.frameRect,param2,param3,param4,param6);
         var _loc12_:EntityPool = new EntityPool();
         var _loc11_:EntityPoolComponent = new EntityPoolComponent(_loc12_);
         if(param8 != null)
         {
            _loc13_.didScroll.add(param8);
         }
         _loc14_.add(_loc11_);
         _loc14_.add(new Id(param10));
         _loc14_.add(_loc13_);
         _loc14_.add(new Ratio());
         _loc14_.name = param10;
         if(param5 != null)
         {
            param5.addEntity(_loc14_);
            param5.addSystem(new GridScrollingSystem());
            param5.addSystem(new GridSlotSystem());
         }
         return _loc14_;
      }
      
      public function addSlotEntity(param1:Entity, param2:Entity, param3:Rectangle, param4:Function = null, param5:Function = null) : Entity
      {
         var _loc7_:EntityPoolComponent = param1.get(EntityPoolComponent);
         if(_loc7_ == null)
         {
            _loc7_ = new EntityPoolComponent(new EntityPool());
            param1.add(_loc7_);
         }
         var _loc9_:EntityPool = _loc7_.pool;
         var _loc6_:GridSlot = param2.get(GridSlot);
         if(!_loc6_)
         {
            _loc6_ = new GridSlot();
            param2.add(_loc6_);
         }
         if(param4 != null)
         {
            _loc6_.onActivated.add(param4);
         }
         if(param5 != null)
         {
            _loc6_.onDeactivated.add(param5);
         }
         var _loc8_:Edge = new Edge();
         _loc8_.unscaled = param3;
         param2.add(_loc8_);
         param2.add(new Sleep(true,true));
         _loc9_.release(param2,"inactive");
         return param2;
      }
   }
}

