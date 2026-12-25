package game.scene.template
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import game.components.entity.character.Skin;
   import game.components.motion.Proximity;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.photos.PhotoData;
   import game.managers.PhotoManager;
   import game.systems.motion.ProximitySystem;
   import game.ui.hud.Hud;
   import game.util.DataUtils;
   import game.util.SkinUtils;
   
   public class PhotoGroup extends Group
   {
      
      public static const GROUP_ID:String = "photoGroup";
      
      public static const PROXIMITY_ID_PREFIX:String = "PhotoTrigger";
      
      private var _photoDatas:Vector.<PhotoData>;
      
      private var _photoTriggersRemaining:Dictionary;
      
      public var photoLook:LookData;
      
      public var photoEntity:Entity;
      
      public function PhotoGroup()
      {
         super();
         this.id = "photoGroup";
         _photoTriggersRemaining = new Dictionary();
      }
      
      public function setupScene(param1:Scene, param2:XML, param3:DisplayObjectContainer) : void
      {
         param1.addChildGroup(this);
         if(addPhotos(param2))
         {
            shellApi.eventTriggered.add(onEventTriggered);
         }
      }
      
      private function addPhotos(param1:XML) : uint
      {
         var _loc4_:PhotoManager = null;
         var _loc2_:PhotoData = null;
         var _loc5_:uint = 0;
         if(param1 != null)
         {
            _photoDatas = new Vector.<PhotoData>();
            _loc4_ = shellApi.getManager(PhotoManager) as PhotoManager;
            if(_loc4_)
            {
               for each(var _loc3_:XML in param1.photo)
               {
                  _loc2_ = new PhotoData(_loc3_);
                  if(!_loc4_.checkIsTaken(_loc2_.id,shellApi.island))
                  {
                     trace("PhotoGroup::addPhotos(): adding photoData",_loc2_);
                     addScenePhoto(_loc2_);
                     _loc5_++;
                  }
                  else
                  {
                     trace("PhotoGroup::addPhotos(): skipping over photo ID",_loc2_.id,"since it has already been snapped");
                  }
                  _photoDatas.push(_loc2_);
               }
            }
         }
         return _loc5_;
      }
      
      public function shouldTakePhotoByEvent(param1:String) : Boolean
      {
         var _loc3_:String = null;
         var _loc2_:PhotoManager = shellApi.getManager(PhotoManager) as PhotoManager;
         if(_loc2_)
         {
            _loc3_ = this.photoIDByEvent(param1);
            if(DataUtils.validString(_loc3_))
            {
               return !_loc2_.checkIsTaken(_loc3_,shellApi.island);
            }
         }
         return false;
      }
      
      public function shouldTakePhoto(param1:String) : Boolean
      {
         var _loc2_:PhotoManager = shellApi.getManager(PhotoManager) as PhotoManager;
         if(_loc2_)
         {
            if(this.checkValidPhoto(param1))
            {
               return !_loc2_.checkIsTaken(param1,shellApi.island);
            }
         }
         return false;
      }
      
      public function photoIDByEvent(param1:String) : String
      {
         return _photoTriggersRemaining[param1];
      }
      
      public function checkValidPhoto(param1:String) : Boolean
      {
         var _loc2_:int = 0;
         if(_photoDatas)
         {
            _loc2_ = 0;
            while(_loc2_ < _photoDatas.length)
            {
               if(_photoDatas[_loc2_].id == param1)
               {
                  return true;
               }
               _loc2_++;
            }
         }
         return false;
      }
      
      public function onEventTriggered(param1:String, param2:Boolean = true, param3:Boolean = false, param4:String = null, param5:Function = null) : void
      {
         takePhotoByEvent(param1,param5);
      }
      
      public function takePhotoByEvent(param1:String, param2:Function = null, param3:Boolean = true, param4:LookData = null) : Boolean
      {
         var _loc5_:String = _photoTriggersRemaining[param1];
         if(DataUtils.validString(_loc5_))
         {
            delete _photoTriggersRemaining[param1];
            return takePhoto(_loc5_,super.shellApi.island,param2,param3,param4);
         }
         if(param3 && param2 != null)
         {
            param2();
         }
         return false;
      }
      
      public function takePhoto(param1:String, param2:* = null, param3:Function = null, param4:Boolean = true, param5:LookData = null) : Boolean
      {
         if(this.checkValidPhoto(param1))
         {
            if(param2 == null)
            {
               param2 = super.shellApi.island;
            }
            if(param5 == null)
            {
               param5 = this.getPhotoLook();
            }
            if((shellApi.getManager(PhotoManager) as PhotoManager).take(param1,param2,param5))
            {
               displayPhotoTaken(param3);
               return true;
            }
         }
         if(param4 && param3 != null)
         {
            param3();
         }
         return false;
      }
      
      private function displayPhotoTaken(param1:Function = null) : void
      {
         var _loc2_:SceneUIGroup = super.getGroupById("ui") as SceneUIGroup;
         if(_loc2_ != null)
         {
            (_loc2_.hud as Hud).showPhotoNotification(param1);
         }
         else
         {
            trace(this," :: Error :: takePhoto : SceneUIGroup should be available, so that photo notification can be displayed.");
            if(param1 != null)
            {
               param1();
            }
         }
      }
      
      private function getPhotoLook() : LookData
      {
         var _loc1_:Entity = null;
         var _loc2_:LookData = this.photoLook;
         if(_loc2_ == null)
         {
            _loc1_ = this.photoEntity != null ? this.photoEntity : shellApi.player;
            if(_loc1_ && _loc1_.get(Skin))
            {
               _loc2_ = SkinUtils.getLook(_loc1_,false);
            }
            else
            {
               _loc2_ = new LookConverter().lookDataFromPlayerLook(shellApi.profileManager.active.look);
            }
         }
         return _loc2_;
      }
      
      private function addScenePhoto(param1:PhotoData) : void
      {
         switch(param1.trigger)
         {
            case "location":
               shellApi.player.add(createProximityTrigger(param1,onProximityEntered));
               addSystem(new ProximitySystem(),14);
               break;
            case "event":
               _photoTriggersRemaining[param1.params.eventName] = param1.id;
               break;
            case "item":
               trace("PhotoGroup::addScenePhoto() adds photo",param1.id,"for item",param1.params.itemID);
               _photoTriggersRemaining["gotItem_" + param1.params.itemID] = param1.id;
         }
      }
      
      private function createProximityTrigger(param1:PhotoData, param2:Function) : Proximity
      {
         var _loc3_:Proximity = new Proximity(param1.params.proximity,new Spatial(param1.params.xpos,param1.params.ypos));
         _loc3_.id = "PhotoTrigger" + param1.id;
         _loc3_.entered.addOnce(param2);
         return _loc3_;
      }
      
      private function onProximityEntered(param1:Entity) : void
      {
         var _loc2_:Proximity = null;
         var _loc3_:String = null;
         if(param1 == shellApi.player)
         {
            _loc2_ = param1.get(Proximity) as Proximity;
            _loc3_ = _loc2_.id;
            if(0 == _loc3_.indexOf("PhotoTrigger"))
            {
               _loc3_ = _loc3_.substr("PhotoTrigger".length);
            }
            takePhoto(_loc3_);
         }
      }
   }
}

