package game.data
{
   import game.util.DataUtils;
   
   public class DialogBoxData
   {
      
      public static const AD:String = "ad";
      
      public static const CONTEST:String = "contest";
      
      public static const DEV:String = "dev";
      
      public static const CONTEST_WARNING_GENERIC:String = "If you win, your Poptropican will be added to the Photo Booth for a limited time. We may also share your creation on social media!";
      
      public static const AD_WARNING_GENERIC:String = "You are now leaving Poptropica.";
      
      public static const DEV_WARNING_GENERIC:String = "Save this scene to xml?";
      
      public var type:String;
      
      public var asset:String;
      
      public var prefix:String;
      
      public var text:String;
      
      public var confirmText:String;
      
      public var cancelText:String;
      
      public var numBtns:uint = 2;
      
      public function DialogBoxData(xml:XML = null)
      {
         super();
         parse(xml);
      }
      
      public function parse(xml:XML) : void
      {
         if(xml == null)
         {
            return;
         }
         if(type == null)
         {
            type = DataUtils.getString(xml.attribute("type")[0]);
         }
         if(xml.hasOwnProperty("asset"))
         {
            asset = DataUtils.getString(xml.child("asset")[0]);
         }
         if(xml.hasOwnProperty("prefix"))
         {
            prefix = DataUtils.getString(xml.child("prefix")[0]);
         }
         if(xml.hasOwnProperty("confirmText"))
         {
            confirmText = DataUtils.getString(xml.child("confirmText")[0]);
         }
         if(xml.hasOwnProperty("cancelText"))
         {
            cancelText = DataUtils.getString(xml.child("cancelText")[0]);
         }
         if(xml.hasOwnProperty("numBtns"))
         {
            numBtns = DataUtils.getUint(xml.child("numBtns")[0]);
         }
         if(xml.hasOwnProperty("warning"))
         {
            text = DataUtils.getString(xml.child("warning")[0]);
         }
         else
         {
            switch(type)
            {
               case "ad":
                  text = "You are now leaving Poptropica.";
                  break;
               case "contest":
                  text = "If you win, your Poptropican will be added to the Photo Booth for a limited time. We may also share your creation on social media!";
                  break;
               case "dev":
                  text = "Save this scene to xml?";
            }
         }
      }
   }
}

