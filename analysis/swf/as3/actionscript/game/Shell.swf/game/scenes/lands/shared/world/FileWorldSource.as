package game.scenes.lands.shared.world
{
   import engine.util.Command;
   import flash.utils.ByteArray;
   import game.scenes.lands.shared.classes.SaveAndLoadFile;
   import game.scenes.lands.shared.tileLib.classes.LandEncoder;
   
   public class FileWorldSource extends WorldDataSource
   {
      
      private var lastSaveFile:String = "myLand.pop";
      
      public function FileWorldSource(galaxy:LandGalaxy)
      {
         super(galaxy);
      }
      
      override public function createNewRealm(galaxy:LandGalaxy, biome:String, seed:uint, size:int, name:String, callback:Function) : void
      {
         var realm:LandRealmData = new LandRealmData(biome,seed,size,name);
         realm.id = galaxy.getUniqueId();
         galaxy.addRealm(realm);
         if(Boolean(callback))
         {
            callback(realm,null);
         }
      }
      
      override public function loadGalaxy(onLoaded:Function = null) : void
      {
         galaxy.loadSource = "local";
         var loader:SaveAndLoadFile = new SaveAndLoadFile();
         loader.browseAndLoad(Command.create(this.diskWorldLoaded,galaxy,onLoaded));
      }
      
      public function saveWorldToDisk(galaxy:LandGalaxy, time:Number = 0, onSaved:Function = null) : XML
      {
         var encoder:LandEncoder = new LandEncoder();
         var xml:XML = encoder.encodeWorld(galaxy,time);
         var saver:SaveAndLoadFile = new SaveAndLoadFile();
         saver.save(xml,this.lastSaveFile,Command.create(this.onFileSaved,onSaved));
         return xml;
      }
      
      private function onFileSaved(savedName:String, error:String, onSaved:Function) : void
      {
         this.lastSaveFile = savedName;
         if(Boolean(onSaved))
         {
            onSaved(error);
         }
      }
      
      private function diskWorldLoaded(data:ByteArray, error:String, galaxy:LandGalaxy, onLoaded:Function) : void
      {
         var encoder:LandEncoder = null;
         if(error == null || error == "")
         {
            encoder = new LandEncoder();
            encoder.decodeFileWorld(galaxy,new XML(data.readUTFBytes(data.length)));
         }
         if(Boolean(onLoaded))
         {
            onLoaded(error);
         }
      }
   }
}

