package game.data.character.part
{
   import ash.core.Component;
   import game.data.StateData;
   import game.data.character.LookAspectData;
   import game.data.specialAbility.SpecialAbilityData;
   
   public class PartMetaData
   {
      
      public static const BOTH:String = "";
      
      public static const NONE:String = "none";
      
      public var hiddenParts:Vector.<String>;
      
      public var colorAspects:Vector.<ColorAspectData>;
      
      public var retrieveColors:Vector.<ColorByPartData>;
      
      public var applyColors:Vector.<ColorByPartData>;
      
      public var colorables:Vector.<ColorableData>;
      
      public var state:StateData;
      
      public var applyStates:Vector.<StateByPartData>;
      
      public var changeParts:Vector.<LookAspectData>;
      
      public var components:Vector.<Component>;
      
      public var layer:LayerData;
      
      public var direction:DirectionData;
      
      public var ignoreTimelines:Boolean = false;
      
      public var convertAllTimelines:Boolean = false;
      
      public var ignoreBitmap:Boolean = false;
      
      public var id:String;
      
      public var pendingId:String;
      
      public var partId:String;
      
      public var asset:String;
      
      public var gender:String = "";
      
      public var costumizable:Boolean = true;
      
      public var notPrintable:Boolean = false;
      
      public var membersOnly:Boolean = false;
      
      public var sponsor:Boolean = false;
      
      public var special:SpecialAbilityData;
      
      public var campaignID:Number;
      
      public var island:String;
      
      public function PartMetaData()
      {
         super();
      }
      
      public function reset() : void
      {
         id = "";
         pendingId = "";
         asset = "";
         gender = "";
         costumizable = true;
         notPrintable = false;
         membersOnly = false;
         sponsor = false;
         campaignID = NaN;
         if(hiddenParts)
         {
            hiddenParts.length = 0;
         }
         if(colorAspects)
         {
            colorAspects.length = 0;
         }
         if(retrieveColors)
         {
            retrieveColors.length = 0;
         }
         if(applyColors)
         {
            applyColors.length = 0;
         }
         if(colorables)
         {
            colorables.length = 0;
         }
         if(changeParts)
         {
            changeParts.length = 0;
         }
         if(applyStates)
         {
            applyStates.length = 0;
         }
         layer = null;
         state = null;
         direction = null;
      }
   }
}

