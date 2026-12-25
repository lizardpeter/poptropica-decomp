package game.proxy.browser
{
   import engine.Manager;
   import flash.net.SharedObject;
   import flash.utils.Dictionary;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.proxy.ILegacyDataManager;
   import game.util.DataUtils;
   import game.util.SkinUtils;
   
   public class LegacyDataManager extends Manager implements ILegacyDataManager
   {
      
      private var _sharedObject:SharedObject;
      
      public function LegacyDataManager()
      {
         super();
      }
      
      public function get as2lso() : SharedObject
      {
         if(_sharedObject == null)
         {
            _sharedObject = SharedObject.getLocal("Char","/");
            _sharedObject.objectEncoding = 0;
         }
         return _sharedObject;
      }
      
      public function savePlayerLook(lookData:LookData, callback:Function = null) : void
      {
         var lso:SharedObject = null;
         if(lookData == null)
         {
            lookData = SkinUtils.getLook(shellApi.player,true);
         }
         if(lookData != null)
         {
            lso = this.as2lso;
            if(lso)
            {
               new LookConverter().applyLookDataToAS2LSO(lookData,shellApi.player,lso);
               lso.flush();
            }
         }
      }
      
      public function getUserField(fieldId:String) : *
      {
         var value:* = undefined;
         trace(this,":: getUserField : looking for field: " + fieldId);
         var lso:SharedObject = this.as2lso;
         if(lso.data.userData)
         {
            value = lso.data.userData[fieldId];
            if(!DataUtils.isNull(value))
            {
               trace(this,":: getUserField : filed: " + fieldId + " found in lso : " + value);
               return value;
            }
            trace(this,":: getUserField : fieldValue found in lso was invalid.");
         }
         return null;
      }
      
      public function getUserFields(fieldIds:Array) : Dictionary
      {
         var value:* = undefined;
         var fieldId:String = null;
         var i:int = 0;
         trace(this,":: getUserFields : looking for fields: " + fieldIds);
         var fieldValues:Dictionary = new Dictionary();
         var notInAS2LSO:Boolean = false;
         var lso:SharedObject = this.as2lso;
         if(lso.data.userData)
         {
            i = 0;
            while(i < fieldIds.length)
            {
               fieldId = fieldIds[i];
               value = lso.data.userData[fieldId];
               if(DataUtils.isNull(value))
               {
                  trace(this,":: value for userfield : " + fieldId + " was null");
                  notInAS2LSO = true;
               }
               else
               {
                  fieldValues[fieldId] = value;
               }
               i++;
            }
            if(!notInAS2LSO)
            {
               trace(this,":: getUserField : all fields found in AS2LSO");
               return fieldValues;
            }
         }
         return null;
      }
      
      public function setUserField(fieldId:String, fieldValue:*) : void
      {
         trace(this,":: setUserField : fieldId: " + fieldId + " value: " + fieldValue);
         var lso:SharedObject = this.as2lso;
         var data:Object = lso.data.userData;
         if(!data)
         {
            data = lso.data.userData = {};
         }
         data[fieldId] = fieldValue;
         lso.flush();
      }
   }
}

