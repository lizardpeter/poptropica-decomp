package game.scenes.lands.shared.classes
{
   import flash.events.Event;
   import flash.net.FileReference;
   import flash.utils.ByteArray;
   
   public class SaveAndLoadFile
   {
      
      private const OPERATION_LOAD:int = 1;
      
      private const OPERATION_SAVE:int = 2;
      
      private const OPERATION_BROWSE:int = 3;
      
      public var opCallback:Function;
      
      private var fileRef:FileReference;
      
      private var data:ByteArray;
      
      private var curOperation:int;
      
      private var busy:Boolean;
      
      public function SaveAndLoadFile()
      {
         super();
      }
      
      public function browseAndLoad(onComplete:Function) : void
      {
         var success:Boolean = false;
         this.opCallback = onComplete;
         this.fileRef = new FileReference();
         this.addBrowseEvents(this.fileRef);
         try
         {
            success = fileRef.browse();
         }
         catch(e:Error)
         {
            success = false;
         }
         if(!success)
         {
            fileRef.removeEventListener("select",this.fileLoadSelected);
            fileRef.removeEventListener("cancel",this.fileLoadSelected);
            fileRef.removeEventListener("securityError",this.securityError);
            this.dispatchError("unknown");
         }
      }
      
      private function fileLoadSelected(e:Event) : void
      {
         var file:FileReference = e.target as FileReference;
         file.removeEventListener("select",this.fileLoadSelected);
         file.removeEventListener("cancel",this.fileLoadSelected);
         if(e.type == "select")
         {
            this.addLoadEvents(file);
            file.load();
         }
         else
         {
            this.dispatchError(e.type);
         }
      }
      
      private function fileLoaded(e:Event) : void
      {
         var file:FileReference = e.target as FileReference;
         this.removeLoadEvents(file);
         if(e.type == "complete")
         {
            if(file.data)
            {
               if(Boolean(this.opCallback))
               {
                  this.opCallback(file.data,"");
               }
            }
            else
            {
               this.dispatchError(e.type);
            }
         }
         else
         {
            this.dispatchError(e.type);
         }
      }
      
      public function save(data:*, defaultFileName:String, callback:Function = null) : void
      {
         var file:FileReference = new FileReference();
         this.addSaveEvents(file);
         if(Boolean(callback))
         {
            this.opCallback = callback;
         }
         file.save(data,defaultFileName);
      }
      
      private function saveComplete(e:Event) : void
      {
         var file:FileReference = e.target as FileReference;
         this.removeSaveEvents(file);
         if(e.type == "complete")
         {
            if(Boolean(this.opCallback))
            {
               this.opCallback(file.name,"");
            }
         }
         else
         {
            this.dispatchError(e.type);
         }
      }
      
      private function ioError(e:Event) : void
      {
         if(this.curOperation == 1)
         {
            this.removeLoadEvents(e.target as FileReference);
         }
         else if(this.curOperation == 2)
         {
            this.removeSaveEvents(e.target as FileReference);
         }
         else
         {
            this.removeBrowseEvents(e.target as FileReference);
         }
         this.dispatchError(e.type);
      }
      
      private function securityError(e:Event) : void
      {
         if(this.curOperation == 1)
         {
            this.removeLoadEvents(e.target as FileReference);
         }
         else if(this.curOperation == 2)
         {
            this.removeSaveEvents(e.target as FileReference);
         }
         else
         {
            this.removeBrowseEvents(e.target as FileReference);
         }
         this.dispatchError(e.type);
      }
      
      private function dispatchError(type:String) : void
      {
         if(Boolean(this.opCallback))
         {
            this.opCallback(null,type);
         }
      }
      
      private function addSaveEvents(file:FileReference) : void
      {
         file.addEventListener("complete",this.saveComplete);
         file.addEventListener("ioError",this.saveComplete);
         file.addEventListener("securityError",this.securityError);
      }
      
      private function removeSaveEvents(file:FileReference) : void
      {
         file.removeEventListener("complete",this.saveComplete);
         file.removeEventListener("ioError",this.saveComplete);
         file.removeEventListener("securityError",this.securityError);
      }
      
      private function addLoadEvents(file:FileReference) : void
      {
         file.addEventListener("complete",this.fileLoaded);
         file.addEventListener("ioError",this.fileLoaded);
      }
      
      private function removeLoadEvents(file:FileReference) : void
      {
         file.removeEventListener("complete",this.fileLoaded);
         file.removeEventListener("ioError",this.fileLoaded);
         file.removeEventListener("securityError",this.securityError);
      }
      
      private function addBrowseEvents(file:FileReference) : void
      {
         file.addEventListener("select",this.fileLoadSelected);
         file.addEventListener("cancel",this.fileLoadSelected);
         file.addEventListener("securityError",this.securityError);
      }
      
      private function removeBrowseEvents(file:FileReference) : void
      {
         file.removeEventListener("select",this.fileLoadSelected);
         file.removeEventListener("cancel",this.fileLoadSelected);
         file.removeEventListener("securityError",this.securityError);
      }
   }
}

