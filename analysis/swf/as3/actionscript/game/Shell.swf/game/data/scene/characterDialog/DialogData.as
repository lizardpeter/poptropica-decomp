package game.data.scene.characterDialog
{
   import game.data.text.TextStyleData;
   
   public class DialogData
   {
      
      public var dialog:String;
      
      public var type:String;
      
      public var event:String;
      
      public var id:String;
      
      public var link:String;
      
      public var linkEntityId:String;
      
      public var timeOverride:Number;
      
      public var triggerEvent:DialogTriggerEvent;
      
      public var triggeredByEvent:String;
      
      public var entityID:String;
      
      public var style:String;
      
      public var textStyleData:TextStyleData;
      
      public var showDialog:Boolean;
      
      public var forceOnScreen:Boolean = false;
      
      public var audioUrl:String;
      
      public var dialogSet:Vector.<DialogData>;
      
      public var waitingToStart:Boolean = false;
      
      public function DialogData(param1:String = null, param2:String = null)
      {
         super();
         this.dialog = param1;
         this.type = param2;
      }
   }
}

