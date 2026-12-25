package game.scene.template
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Tween;
   import engine.group.Group;
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import game.creators.scene.SceneItemCreator;
   import game.data.item.SceneItemData;
   import game.data.item.SceneItemParser;
   import game.data.scene.labels.LabelData;
   import game.systems.hit.ItemHitSystem;
   import game.ui.showItem.ShowItem;
   import game.util.DataUtils;
   import org.osflash.signals.Signal;
   
   public class ItemGroup extends Group
   {
      
      public static const ITEM_PREFIX:String = "item";
      
      public static const GROUP_ID:String = "itemGroup";
      
      private var _cardInTransition:Boolean = false;
      
      private var _cardQueue:Vector.<Object>;
      
      private var _sceneItemCreator:SceneItemCreator;
      
      private var _overlayContainer:DisplayObjectContainer;
      
      private var _itemContainer:DisplayObjectContainer;
      
      private var _showItemGroup:ShowItem;
      
      private var _itemsLoading:Number = 0;
      
      private var _itemsLoaded:Signal;
      
      private var _allItemData:Dictionary;
      
      private const SHOW:String = "show";
      
      private const TAKE:String = "take";
      
      private const REFRESH:String = "refresh";
      
      public function ItemGroup()
      {
         super();
         this.id = "itemGroup";
         _cardQueue = new Vector.<Object>();
         _itemsLoaded = new Signal();
      }
      
      override public function destroy() : void
      {
         _itemContainer = null;
         _overlayContainer = null;
         super.destroy();
      }
      
      public function setupScene(param1:Scene, param2:XML = null, param3:DisplayObjectContainer = null, param4:Function = null) : void
      {
         _overlayContainer = param1.overlayContainer;
         _itemContainer = param3;
         param1.addChildGroup(this);
         _showItemGroup = super.addChildGroup(new ShowItem(_overlayContainer)) as ShowItem;
         addItems(param2,param4);
         super.shellApi.eventTriggered.add(onEventTriggered);
      }
      
      public function addItems(param1:XML, param2:Function = null) : void
      {
         var _loc5_:SceneItemParser = null;
         var _loc3_:String = null;
         if(param1 != null)
         {
            _loc5_ = new SceneItemParser();
            _allItemData = _loc5_.parse(param1);
            for each(var _loc4_:SceneItemData in _allItemData)
            {
               if(_loc4_.event == "default" && _loc4_.triggeredByEvent == null || super.shellApi.checkEvent(_loc4_.event))
               {
                  if(!super.shellApi.checkItemEvent(_loc4_.id))
                  {
                     if(_loc4_.collection)
                     {
                        _loc3_ = shellApi.getUserField(_loc4_.collection,shellApi.island);
                        if(!DataUtils.validString(_loc3_) || _loc3_.indexOf(_loc4_.id) != -1)
                        {
                           continue;
                        }
                     }
                     addSceneItemByData(_loc4_,false);
                  }
               }
            }
         }
         if(param2 != null)
         {
            if(_itemsLoading < 1)
            {
               param2();
            }
            else
            {
               _itemsLoaded.addOnce(param2);
            }
         }
      }
      
      public function addSceneItemByData(param1:SceneItemData, param2:Boolean = false) : void
      {
         var _loc3_:String = super.shellApi.assetPrefix + "scenes/" + super.shellApi.island + "/items/";
         if(_sceneItemCreator == null)
         {
            _sceneItemCreator = new SceneItemCreator();
         }
         super.shellApi.loadFile(_loc3_ + param1.asset,sceneItemLoaded,param1,param2);
         addItemHitSystem();
         _itemsLoading = _itemsLoading + 1;
      }
      
      public function addSceneItemFromDisplay(param1:DisplayObjectContainer, param2:String, param3:LabelData = null, param4:Boolean = false, param5:Boolean = false) : Entity
      {
         var _loc8_:Display = null;
         var _loc6_:Tween = null;
         if(_sceneItemCreator == null)
         {
            _sceneItemCreator = new SceneItemCreator();
         }
         var _loc7_:SceneItemData = new SceneItemData();
         if(param3 == null)
         {
            _loc7_.label = new LabelData("click");
         }
         _loc7_.x = param1.x;
         _loc7_.y = param1.y;
         _loc7_.id = param2;
         var _loc9_:Entity = _sceneItemCreator.create(param1,_loc7_,super.parent,param4);
         if(param5)
         {
            _loc8_ = _loc9_.get(Display);
            _loc8_.alpha = 0;
            _loc6_ = new Tween();
            _loc9_.add(_loc6_);
            _loc6_.to(_loc8_,1,{"alpha":1});
         }
         return _loc9_;
      }
      
      public function addItemHitSystem() : void
      {
         var _loc1_:ItemHitSystem = null;
         if(!super.parent.getSystem(ItemHitSystem))
         {
            _loc1_ = new ItemHitSystem();
            super.parent.addSystem(_loc1_,12);
            _loc1_.gotItem.add(itemHit);
         }
      }
      
      public function itemHit(param1:Entity) : void
      {
         showAndGetItem(param1.get(Id).id,null,null,null,param1);
      }
      
      private function sceneItemLoaded(param1:DisplayObjectContainer, param2:SceneItemData, param3:Boolean = false) : void
      {
         var _loc5_:Display = null;
         var _loc4_:Tween = null;
         _itemContainer.addChild(param1);
         var _loc6_:Entity = _sceneItemCreator.create(param1,param2,super.parent);
         if(param3)
         {
            _loc5_ = _loc6_.get(Display);
            _loc5_.alpha = 0;
            _loc4_ = new Tween();
            _loc6_.add(_loc4_);
            _loc4_.to(_loc5_,1,{"alpha":1});
         }
         _itemsLoading = _itemsLoading - 1;
         if(_itemsLoading < 1)
         {
            _itemsLoaded.dispatch();
         }
      }
      
      public function showAndGetItem(param1:String, param2:String = null, param3:Function = null, param4:DisplayObjectContainer = null, param5:Entity = null) : void
      {
         if(super.shellApi.getItem(param1,param2))
         {
            showItem(param1,param2,null,param3,param4);
         }
      }
      
      public function showItem(param1:String, param2:String = "", param3:Function = null, param4:Function = null, param5:DisplayObjectContainer = null) : void
      {
         var _loc6_:Object = null;
         param2 = DataUtils.validString(param2) ? param2 : shellApi.island;
         if(_cardInTransition)
         {
            _loc6_ = {};
            _loc6_.method = "show";
            _loc6_.itemId = param1;
            _loc6_.setId = param2;
            _loc6_.handler = param3;
            _loc6_.cardContainer = param5;
            _cardQueue.push(_loc6_);
         }
         else
         {
            _cardInTransition = true;
            super.parent.pause(true,true);
            this.unpause(true,true);
            _showItemGroup.reset();
            _showItemGroup.transitionComplete.addOnce(this.cardTransitionComplete);
            if(param4 != null)
            {
               _showItemGroup.transitionComplete.addOnce(param4);
            }
            _showItemGroup.showCard(param1,param2,param3,param5);
         }
      }
      
      public function takeItem(param1:String, param2:String, param3:String = "", param4:Function = null, param5:Function = null) : void
      {
         var _loc7_:Object = null;
         var _loc6_:Entity = null;
         param3 = DataUtils.validString(param3) ? param3 : shellApi.island;
         if(_cardInTransition)
         {
            _loc7_ = {};
            _loc7_.method = "take";
            _loc7_.itemId = param1;
            _loc7_.setId = param3;
            _loc7_.charID = param2;
            _loc7_.handler = param4;
            _loc7_.transitionCompleteHandler = param5;
            _cardQueue.push(_loc7_);
         }
         else
         {
            _cardInTransition = true;
            super.parent.pause(true,true);
            this.unpause(true,true);
            _showItemGroup.reset();
            _loc6_ = super.parent.getEntityById(param2);
            _showItemGroup.transitionComplete.addOnce(this.cardTransitionComplete);
            if(param5 != null)
            {
               _showItemGroup.transitionComplete.addOnce(param5);
            }
            _showItemGroup.takeItem(param1,param3,_loc6_);
         }
      }
      
      public function refreshItem(param1:String, param2:String = "", param3:Function = null, param4:Function = null) : void
      {
         var _loc5_:Object = null;
         param2 = DataUtils.validString(param2) ? param2 : shellApi.island;
         if(_cardInTransition)
         {
            _loc5_ = {};
            _loc5_.method = "refresh";
            _loc5_.itemId = param1;
            _loc5_.setId = param2;
            _loc5_.handler = param3;
            _cardQueue.push(_loc5_);
         }
         else
         {
            _cardInTransition = true;
            super.parent.pause(true,true);
            this.unpause(true,true);
            _showItemGroup.reset();
            _showItemGroup.transitionComplete.addOnce(this.cardTransitionComplete);
            if(param4 != null)
            {
               _showItemGroup.transitionComplete.addOnce(param4);
            }
            _showItemGroup.refreshItem(param1,param2);
         }
      }
      
      private function cardTransitionComplete() : void
      {
         var _loc1_:Object = null;
         _cardInTransition = false;
         if(_cardQueue.length > 0)
         {
            _loc1_ = _cardQueue.shift();
            if(_loc1_.method == "show")
            {
               showItem(_loc1_.itemId,_loc1_.setId,_loc1_.handler,null,_loc1_.cardContainer);
            }
            else if(_loc1_.method == "take")
            {
               takeItem(_loc1_.itemId,_loc1_.charID,_loc1_.setId,_loc1_.handler,_loc1_.transitionCompleteHandler);
            }
            else if(_loc1_.method == "refresh")
            {
               refreshItem(_loc1_.itemId,_loc1_.setId,_loc1_.handler);
            }
         }
         else
         {
            super.parent.unpause(true,true);
         }
      }
      
      private function onEventTriggered(param1:String, param2:Boolean = true, param3:Boolean = false, param4:String = null) : void
      {
         addNewItems(param1);
      }
      
      private function addNewItems(param1:String) : void
      {
         if(_allItemData != null)
         {
            for each(var _loc2_:SceneItemData in _allItemData)
            {
               if(_loc2_.triggeredByEvent == param1)
               {
                  if(!super.parent.getEntityById(_loc2_.id) && !super.shellApi.checkItemEvent(_loc2_.id))
                  {
                     addSceneItemByData(_loc2_,false);
                  }
               }
            }
         }
      }
   }
}

