package game.managers
{
   import com.poptropica.AppConfig;
   import engine.Manager;
   import flash.utils.Dictionary;
   import game.data.ui.card.CardSet;
   import game.managers.interfaces.IItemManager;
   import game.proxy.DataStoreRequest;
   import game.scene.template.ItemGroup;
   import game.scene.template.ui.CardGroup;
   import game.util.DataUtils;
   import game.util.Utils;
   
   public class ItemManager extends Manager implements IItemManager
   {
      
      private var _validCurrentItems:Vector.<String> = new Vector.<String>();
      
      protected var _cardSets:Vector.<CardSet>;
      
      public var _cardGroupClass:Class = CardGroup;
      
      public function ItemManager()
      {
         super();
         _cardSets = new Vector.<CardSet>();
         init();
      }
      
      protected function init() : void
      {
      }
      
      public function getItem(param1:*, param2:String = null, param3:Boolean = false, param4:Function = null) : Boolean
      {
         if(!DataUtils.validString(param2))
         {
            param2 = determineType(param1);
         }
         if(!checkHas(param1,param2))
         {
            if(checkValidItem(param1,param2))
            {
               add(String(param1),param2);
               shellApi.gameEventManager.trigger("getItem_" + param1,param2,false);
               shellApi.gameEventManager.trigger("gotItem_" + param1,param2,true);
               shellApi.gameEventManager.trigger("hasItem_" + param1,param2,true);
               shellApi.track("gotItem_" + param1);
               shellApi.profileManager.inventoryType = param2;
               shellApi.profileManager.active.newInventoryCard = true;
               shellApi.track("GotItem",param1);
               if(AppConfig.storeToExternal)
               {
                  shellApi.siteProxy.store(DataStoreRequest.itemGainedStorageRequest(param1,param2));
               }
               if(param3)
               {
                  showItem(String(param1),param2,param4);
               }
               return true;
            }
         }
         return false;
      }
      
      public function showItem(param1:String, param2:String, param3:Function = null) : void
      {
         var _loc5_:SceneManager = shellApi.sceneManager;
         var _loc4_:ItemGroup = _loc5_.currentScene.getGroupById("itemGroup") as ItemGroup;
         if(!_loc4_)
         {
            _loc4_ = _loc5_.currentScene.addChildGroup(new ItemGroup()) as ItemGroup;
            _loc4_.setupScene(_loc5_.currentScene);
         }
         if(param2 == "store")
         {
            _loc4_.showItem("item" + param1,param2,null,param3);
         }
         else
         {
            _loc4_.showItem(param1,param2,null,param3);
         }
      }
      
      public function add(param1:String, param2:String, param3:Boolean = false) : Boolean
      {
         var _loc4_:CardSet = getSet(param2);
         if(_loc4_ == null)
         {
            _loc4_ = new CardSet(param2);
            _cardSets.push(_loc4_);
         }
         if(_loc4_.add(param1))
         {
            saveItemsToProfile(param2);
            return true;
         }
         return false;
      }
      
      public function remove(param1:String, param2:String) : Boolean
      {
         var _loc3_:CardSet = getSet(param2);
         if(_loc3_ != null)
         {
            if(_loc3_.remove(param1))
            {
               saveItemsToProfile(param2);
               return true;
            }
         }
         return false;
      }
      
      public function checkHas(param1:String, param2:String) : Boolean
      {
         var _loc3_:CardSet = getSet(param2);
         if(_loc3_ != null)
         {
            return _loc3_.has(param1);
         }
         return false;
      }
      
      public function checkValidItem(param1:String, param2:String) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         if(shellApi.island == param2)
         {
            _loc4_ = int(validCurrentItems.length);
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               if(param1 == validCurrentItems[_loc3_])
               {
                  return true;
               }
               _loc3_++;
            }
            return false;
         }
         return true;
      }
      
      public function determineType(param1:String) : String
      {
         return shellApi.island;
      }
      
      public function getMakeSet(param1:String, param2:Boolean = false) : CardSet
      {
         if(param1 == null)
         {
            param1 = shellApi.island;
         }
         var _loc3_:CardSet = getSet(param1,param2);
         if(_loc3_ == null)
         {
            _loc3_ = new CardSet(param1);
            _cardSets.push(_loc3_);
         }
         return _loc3_;
      }
      
      public function getSets() : Vector.<CardSet>
      {
         return _cardSets.concat();
      }
      
      public function reset(param1:String = null, param2:Boolean = true) : void
      {
         var _loc3_:CardSet = null;
         var _loc4_:int = 0;
         if(param1 != null)
         {
            _loc3_ = getSet(param1);
            if(_loc3_ != null)
            {
               _loc3_.reset();
               if(param2)
               {
                  shellApi.profileManager.active.items[_loc3_.id] = [];
               }
            }
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < _cardSets.length)
            {
               _cardSets[_loc4_].reset();
               if(param2)
               {
                  shellApi.profileManager.active.items[_cardSets[_loc4_].id] = [];
               }
               _cardSets[_loc4_] = null;
               _loc4_++;
            }
            _cardSets = new Vector.<CardSet>();
            if(param2)
            {
               shellApi.profileManager.save();
            }
         }
      }
      
      public function restoreSets(param1:Dictionary, param2:String = null) : void
      {
         var _loc3_:String = null;
         if(param2 != null)
         {
            restoreSet(param2,param1[param2]);
         }
         else
         {
            for(_loc3_ in param1)
            {
               restoreSet(_loc3_,param1[_loc3_]);
            }
         }
      }
      
      public function restoreSet(param1:String, param2:Array) : void
      {
         var _loc3_:int = 0;
         var _loc5_:uint = 0;
         var _loc4_:* = undefined;
         if(DataUtils.validString(param1))
         {
            _loc3_ = int(param2.length);
            _loc5_ = 0;
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               _loc4_ = param2[_loc5_];
               if(checkValidItem(_loc4_,param1))
               {
                  add(_loc4_,param1,true);
               }
               _loc5_++;
            }
         }
      }
      
      private function saveItemsToProfile(param1:String) : void
      {
         var _loc2_:CardSet = getSet(param1);
         if(_loc2_)
         {
            shellApi.profileManager.active.items[param1] = Utils.convertVectorToArray(getSet(param1).cardIds);
            shellApi.saveGame();
         }
         else if(shellApi.profileManager.active.items[param1] == null)
         {
            shellApi.profileManager.active.items[param1] = [];
         }
      }
      
      protected function addSet(param1:String) : CardSet
      {
         var _loc2_:CardSet = getSet(param1);
         if(!_loc2_)
         {
            _loc2_ = new CardSet(param1);
            _cardSets.push(_loc2_);
         }
         return _loc2_;
      }
      
      protected function getSet(param1:String, param2:Boolean = false) : CardSet
      {
         var _loc3_:CardSet = null;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _cardSets.length)
         {
            _loc3_ = _cardSets[_loc4_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         trace("ItemManager :: getSet : no CardSet found for id: " + param1);
         return null;
      }
      
      public function get validCurrentItems() : Vector.<String>
      {
         return _validCurrentItems;
      }
      
      public function set validCurrentItems(param1:Vector.<String>) : void
      {
         _validCurrentItems = param1;
      }
      
      public function get cardSets() : Vector.<CardSet>
      {
         return _cardSets;
      }
      
      public function get cardGroupClass() : Class
      {
         return _cardGroupClass;
      }
      
      public function set cardGroupClass(param1:Class) : void
      {
         _cardGroupClass = param1;
      }
   }
}

