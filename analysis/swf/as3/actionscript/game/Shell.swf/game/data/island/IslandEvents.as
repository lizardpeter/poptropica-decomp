package game.data.island
{
   import game.data.scene.DoorData;
   
   public class IslandEvents
   {
      
      public var popups:Array;
      
      public var scenes:Array;
      
      public var sceneEntrance:DoorData;
      
      public var removeIslandParts:Vector.<Vector.<String>>;
      
      public var island:String;
      
      public var nextEpisodeEvents:Class;
      
      public var accessible:Boolean = false;
      
      public var earlyAccess:Boolean = false;
      
      public var canReset:Boolean = true;
      
      public var canSaveIslandLocation:Boolean = true;
      
      public function IslandEvents()
      {
         super();
         removeIslandParts = new Vector.<Vector.<String>>();
      }
   }
}

