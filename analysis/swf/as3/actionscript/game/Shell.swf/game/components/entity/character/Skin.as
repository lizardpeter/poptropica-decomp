package game.components.entity.character
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Display;
   import flash.utils.Dictionary;
   import game.components.entity.State;
   import game.components.entity.character.part.SkinPart;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.util.DataUtils;
   import org.osflash.signals.Signal;
   
   public class Skin extends Component
   {
      
      private var _skinPartEntities:Dictionary;
      
      public var partsLoading:Vector.<String>;
      
      public var lookLoadComplete:Signal;
      
      public var ignoreBitmap:Boolean = false;
      
      public var allowSpecialAbilities:Boolean = true;
      
      public function Skin()
      {
         super();
         _skinPartEntities = new Dictionary();
         lookLoadComplete = new Signal();
         partsLoading = new Vector.<String>();
      }
      
      public function addSkinPartEntity(param1:Entity, param2:String) : void
      {
         if(getSkinPartEntity(param2) == null)
         {
            _skinPartEntities[param2] = param1;
         }
      }
      
      public function getSkinPartEntity(param1:String) : Entity
      {
         var _loc2_:Entity = _skinPartEntities[param1];
         if(_loc2_ != null)
         {
            return _loc2_;
         }
         return null;
      }
      
      public function getSkinPart(param1:String) : SkinPart
      {
         var _loc3_:SkinPart = null;
         var _loc2_:Entity = getSkinPartEntity(param1);
         if(_loc2_)
         {
            _loc3_ = _loc2_.get(SkinPart) as SkinPart;
            if(_loc3_ != null)
            {
               return _loc3_;
            }
            trace("Skin :: getSkinPart :: Entity does not contain SkinPart.");
         }
         return null;
      }
      
      public function confirmAll() : void
      {
         for each(var _loc1_:Entity in _skinPartEntities)
         {
            SkinPart(_loc1_.get(SkinPart)).confirmValue();
         }
      }
      
      public function revertAll() : void
      {
         for each(var _loc1_:Entity in _skinPartEntities)
         {
            SkinPart(_loc1_.get(SkinPart)).revertValue();
         }
      }
      
      public function applyLook(param1:LookData, param2:Boolean = true) : void
      {
         var _loc3_:SkinPart = null;
         if(param1)
         {
            for each(var _loc4_:LookAspectData in param1.lookAspects)
            {
               _loc3_ = getSkinPart(_loc4_.id);
               if(_loc3_)
               {
                  if(DataUtils.isValidStringOrNumber(_loc4_.value))
                  {
                     _loc3_.setValue(_loc4_.value,param2);
                  }
               }
            }
         }
      }
      
      public function revertRemoveLook(param1:LookData, param2:Boolean = true) : void
      {
         var _loc3_:SkinPart = null;
         for each(var _loc4_:LookAspectData in param1.lookAspects)
         {
            _loc3_ = getSkinPart(_loc4_.id);
            if(_loc3_)
            {
               if(!_loc3_.isPermanent())
               {
                  _loc3_.revertValue();
               }
               else
               {
                  _loc3_.remove(param2);
               }
            }
            else
            {
               trace("Error :: Skin :: revertRemoveLook :: LookAspectData id : " + _loc4_.id + " did not find a matching SkinPart within skin.");
            }
         }
      }
      
      public function bitmapSourceVisible(param1:Boolean = true) : void
      {
         var _loc3_:Display = null;
         for each(var _loc2_:Entity in _skinPartEntities)
         {
            _loc3_ = _loc2_.get(Display);
            if(_loc3_ != null && _loc3_.bitmapWrapper != null)
            {
               _loc3_.bitmapWrapper.sourceVisible(param1);
            }
         }
      }
      
      public function partLoaded(param1:SkinPart) : void
      {
         partsLoading.splice(partsLoading.indexOf(param1.id),1);
         if(partsLoading.length == 0)
         {
            partsMetaComplete();
         }
      }
      
      public function partsMetaComplete(param1:Entity = null) : void
      {
         var _loc2_:ColorSet = null;
         var _loc3_:State = null;
         if(lookLoadComplete.numListeners > 0)
         {
            if(partsLoading.length == 0)
            {
               for each(param1 in _skinPartEntities)
               {
                  _loc2_ = param1.get(ColorSet);
                  if(_loc2_)
                  {
                     if(_loc2_.invalidate)
                     {
                        return;
                     }
                  }
                  _loc3_ = param1.get(State);
                  if(_loc3_)
                  {
                     if(_loc3_.invalidate)
                     {
                        if(!_loc3_.hasChanged)
                        {
                           return;
                        }
                     }
                  }
               }
               lookLoadComplete.dispatch();
            }
         }
      }
   }
}

