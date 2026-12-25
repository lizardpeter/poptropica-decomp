package game.managers
{
   import com.poptropica.AppConfig;
   import engine.Manager;
   import flash.utils.Dictionary;
   import game.data.character.LookData;
   import game.proxy.DataStoreRequest;
   import game.util.Utils;
   
   public class PhotoManager extends Manager
   {
      
      private var _takenPhotos:Dictionary;
      
      public function PhotoManager()
      {
         super();
         reset();
      }
      
      public function take(param1:String, param2:String, param3:LookData = null) : Boolean
      {
         if(_takenPhotos[param2] == null)
         {
            reset(param2);
         }
         var _loc4_:Vector.<String> = _takenPhotos[param2];
         if(_loc4_.indexOf(param1) == -1)
         {
            _loc4_.push(param1);
            savePhoto(param1,param2,param3);
            return true;
         }
         return false;
      }
      
      public function remove(param1:String, param2:String) : void
      {
         var _loc4_:Vector.<String> = undefined;
         var _loc3_:Number = NaN;
         if(_takenPhotos[param2] != null)
         {
            _loc4_ = _takenPhotos[param2];
            _loc3_ = _loc4_.indexOf(param1);
            if(_loc3_ > -1)
            {
               _loc4_.splice(_loc3_,1);
               shellApi.profileManager.active.photos[param2] = Utils.convertVectorToArray(_loc4_);
               shellApi.profileManager.save();
            }
         }
      }
      
      public function checkIsTaken(param1:String, param2:String) : Boolean
      {
         var _loc4_:Vector.<String> = undefined;
         var _loc3_:Boolean = false;
         if(_takenPhotos[param2] != null)
         {
            _loc4_ = _takenPhotos[param2];
            _loc3_ = _loc4_.indexOf(param1) > -1;
         }
         trace("PhotoManager::check() found",param1,"has",_loc3_ ? "already" : "not yet","been taken");
         return _loc3_;
      }
      
      public function restore(param1:Dictionary, param2:String = null) : void
      {
         var _loc3_:Number = NaN;
         var _loc6_:Array = null;
         var _loc4_:String = null;
         var _loc5_:uint = 0;
         if(param2 != null)
         {
            _loc6_ = param1[param2];
            _loc3_ = _loc6_.length;
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               take(_loc6_[_loc5_],param2);
               _loc5_++;
            }
         }
         else
         {
            for(_loc4_ in param1)
            {
               _loc6_ = param1[_loc4_];
               _loc3_ = _loc6_.length;
               _loc5_ = 0;
               while(_loc5_ < _loc3_)
               {
                  take(_loc6_[_loc5_],_loc4_);
                  _loc5_++;
               }
            }
         }
      }
      
      public function reset(param1:String = null) : void
      {
         if(null == param1)
         {
            _takenPhotos = new Dictionary();
         }
         else
         {
            _takenPhotos[param1] = new Vector.<String>();
         }
      }
      
      private function savePhoto(param1:String, param2:String, param3:LookData) : void
      {
         if(shellApi.profileManager.active.photos[param2] == null)
         {
            shellApi.profileManager.active.photos[param2] = [];
         }
         shellApi.profileManager.active.photos[param2] = Utils.convertVectorToArray(_takenPhotos[param2]);
         shellApi.profileManager.save();
         if(AppConfig.storeToExternal)
         {
            shellApi.siteProxy.store(DataStoreRequest.scenePhotoStorageRequest(param1,param2,param3));
         }
      }
      
      private function removePhoto(param1:String, param2:String) : void
      {
      }
   }
}

