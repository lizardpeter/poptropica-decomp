package com.poptropica.shells.shared.steps
{
   import engine.managers.FileManager;
   import game.data.character.part.PartKeyLibrary;
   import game.proxy.DataStoreProxyPop;
   import game.util.SkinUtils;
   
   public class CreatePartKeys extends ShellStep
   {
      
      private const PATH:String = "entity/character/partKeys/";
      
      public function CreatePartKeys()
      {
         super();
         stepDescription = "Setting up avatar parts";
      }
      
      override protected function build() : void
      {
         var i:int = 0;
         var fileManager:FileManager = shellApi.getManager(FileManager) as FileManager;
         var partKeyFiles:Array = [];
         for(i = 0; i < SkinUtils.PARTS.length; )
         {
            if(SkinUtils.PARTS[i] != "eyes")
            {
               partKeyFiles.push(fileManager.dataPrefix + "entity/character/partKeys/" + SkinUtils.PARTS[i] + ".xml");
            }
            i++;
         }
         trace("Shell :: CreatePartKeys :: load keys for parts: " + partKeyFiles);
         fileManager.loadFiles(partKeyFiles,onPartKeysLoaded);
      }
      
      private function onPartKeysLoaded() : void
      {
         (shellApi.siteProxy as DataStoreProxyPop).partKeyLibrary = createPartKeyLibrary();
         built();
      }
      
      private function createPartKeyLibrary() : PartKeyLibrary
      {
         var partType:String = null;
         var i:int = 0;
         var fileManager:FileManager = null;
         var partKeyLibrary:PartKeyLibrary = new PartKeyLibrary();
         for(i = 0; i < SkinUtils.PARTS.length; )
         {
            fileManager = shellApi.getManager(FileManager) as FileManager;
            partType = SkinUtils.PARTS[i];
            if(partType != "eyes")
            {
               partKeyLibrary.addKeySet(partType,XML(fileManager.getFile(fileManager.dataPrefix + "entity/character/partKeys/" + SkinUtils.PARTS[i] + ".xml")));
            }
            i++;
         }
         return partKeyLibrary;
      }
   }
}

