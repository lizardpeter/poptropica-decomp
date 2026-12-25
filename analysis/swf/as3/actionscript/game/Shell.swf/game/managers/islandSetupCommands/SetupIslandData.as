package game.managers.islandSetupCommands
{
   import engine.ShellApi;
   import engine.command.CommandStep;
   import flash.utils.Dictionary;
   import game.data.island.IslandEvents;
   import game.data.scene.DoorParser;
   import game.managers.ItemManager;
   import game.managers.LanguageManager;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.ProxyUtils;
   
   public class SetupIslandData extends CommandStep
   {
      
      private var _island:String;
      
      private var _shellApi:ShellApi;
      
      private var _newIsland:Boolean;
      
      private var DEFAULT_ISLAND_NAME:String = "The Island";
      
      public function SetupIslandData(param1:String, param2:ShellApi, param3:Boolean = true)
      {
         super();
         _island = param1;
         _shellApi = param2;
         _newIsland = param3;
      }
      
      override public function execute() : void
      {
         var _loc1_:String = null;
         var _loc12_:String = null;
         var _loc9_:XML = null;
         var _loc4_:LanguageManager = null;
         var _loc5_:XML = null;
         var _loc13_:String = null;
         var _loc10_:Class = null;
         var _loc11_:DoorParser = null;
         var _loc8_:XMLList = null;
         var _loc2_:XMLList = null;
         var _loc14_:XML = null;
         var _loc3_:ItemManager = null;
         var _loc7_:String = null;
         var _loc6_:XML = null;
         if(_newIsland)
         {
            _loc1_ = _shellApi.preferredLanguage;
            _loc12_ = _shellApi.dataPrefix + "languages/" + _loc1_ + "/islands/" + _island + "/language.xml";
            _loc9_ = _shellApi.getFile(_loc12_,true);
            if(_loc9_)
            {
               _loc4_ = _shellApi.languageManager;
               _loc4_.remove("island");
               _loc4_.addXML(_loc9_);
            }
            _loc5_ = _shellApi.getFile(_shellApi.dataPrefix + "scenes/" + _island + "/island.xml") as XML;
            _shellApi.islandEvents = new IslandEvents();
            if(_loc5_ != null)
            {
               if(_loc5_.hasOwnProperty("eventsClass"))
               {
                  try
                  {
                     _loc10_ = ClassUtils.getClassByName(_loc5_.eventsClass);
                     _shellApi.islandEvents = new _loc10_();
                  }
                  catch(error:Error)
                  {
                     trace(this," :: ERROR :: class defining island events was not valid: " + DataUtils.getString(_loc5_.eventsClass));
                  }
               }
               if(_loc5_.hasOwnProperty("firstScene"))
               {
                  _loc11_ = new DoorParser();
                  _shellApi.islandEvents.sceneEntrance = _loc11_.parseDoor(_loc5_.firstScene);
               }
               _shellApi.islandName = _loc5_.name[0] ? _loc5_.name[0] : DEFAULT_ISLAND_NAME;
               if(_loc5_.hasOwnProperty("permanentEvents"))
               {
                  ProxyUtils.permanentEvents = [];
                  _loc8_ = _loc5_.permanentEvents.event;
                  for(_loc13_ in _loc8_)
                  {
                     ProxyUtils.permanentEvents.push(DataUtils.getString(_loc8_[_loc13_]));
                  }
               }
               if(_loc5_.hasOwnProperty("itemIdMap"))
               {
                  if(ProxyUtils.itemToIdMap[_island] == null)
                  {
                     trace(this," :: creating new item name (frontEnd) to item numeric (server) mapping for island: ",_island);
                     ProxyUtils.itemToIdMap[_island] = new Dictionary();
                  }
                  if(ProxyUtils.idToItemMap[_island] == null)
                  {
                     trace(this," :: creating new item numeric (server) to item name (frontEnd) mapping for island: ",_island);
                     ProxyUtils.idToItemMap[_island] = new Dictionary();
                  }
                  _loc2_ = _loc5_.itemIdMap.item;
                  _loc3_ = _shellApi.itemManager as ItemManager;
                  _loc3_.validCurrentItems = new Vector.<String>();
                  for(_loc13_ in _loc2_)
                  {
                     _loc14_ = _loc2_[_loc13_];
                     _loc7_ = DataUtils.getString(_loc14_.attribute("id"));
                     ProxyUtils.itemToIdMap[_island][_loc7_] = DataUtils.getNumber(_loc14_.toString());
                     ProxyUtils.idToItemMap[_island][DataUtils.getNumber(_loc14_.toString()) as int] = DataUtils.getString(_loc14_.attribute("id"));
                     _loc3_.validCurrentItems.push(_loc7_);
                  }
               }
            }
            else
            {
               trace(this," :: WARNING : failed to retrieve island.xml at: " + _shellApi.dataPrefix + "scenes/" + _island + "/island.xml");
            }
            _loc6_ = _shellApi.getFile(_shellApi.dataPrefix + "scenes/" + _island + "/eventGroups.xml");
            if(_loc6_ != null)
            {
               _shellApi.gameEventManager.createEventGroups(_loc6_,_island);
            }
         }
         super.complete();
      }
   }
}

