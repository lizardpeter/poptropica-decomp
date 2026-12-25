package game.ui.card
{
   import engine.ShellApi;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   
   public class EpisodicIslandData
   {
      
      private static const MEDAL:String = "medal_";
      
      private static const INCOMPLETE:String = "_incomplete";
      
      private static const ICON:String = "_icon";
      
      private static const HAIR:String = "hair";
      
      private static const BOY:String = "Boy";
      
      private static const GIRL:String = "Girl";
      
      public var island:String;
      
      public var completed:Boolean;
      
      public function EpisodicIslandData(island:String, completed:Boolean)
      {
         super();
         this.island = island;
         this.completed = completed;
      }
      
      public static function generateIslandData(shellApi:ShellApi, island:String, episodes:uint) : Vector.<EpisodicIslandData>
      {
         var hasMedal:Boolean = false;
         var items:Array = null;
         var radioButtonData:* = null;
         var value:String = null;
         var i:int = 0;
         var islandsCompleted:Vector.<EpisodicIslandData> = new Vector.<EpisodicIslandData>();
         for(i = 1; i <= episodes; )
         {
            hasMedal = false;
            value = island + i;
            items = shellApi.profileManager.active.items[value];
            if(items != null)
            {
               if(items.indexOf("medal_" + value) != -1)
               {
                  hasMedal = true;
               }
            }
            trace("EpisodicIslandData :: has medalion for " + value + ": " + hasMedal);
            islandsCompleted.push(new EpisodicIslandData(value,hasMedal));
            i++;
         }
         return islandsCompleted;
      }
      
      public static function configureContent(content:DisplayObjectContainer, islandData:Vector.<EpisodicIslandData>, isMale:Boolean = true) : void
      {
         var data:EpisodicIslandData = null;
         var clip:MovieClip = null;
         var icon:MovieClip = null;
         var i:int = 0;
         for(i = 0; i < islandData.length; )
         {
            data = islandData[i];
            if(data.completed)
            {
               clip = content[data.island + "_incomplete"];
               if(clip != null)
               {
                  clip.visible = false;
               }
            }
            else
            {
               clip = content[data.island];
               clip.visible = false;
               icon = content[data.island + "_icon"];
               if(icon != null)
               {
                  icon.visible = false;
               }
            }
            i++;
         }
         clip = content["hair" + "Girl"];
         if(clip != null)
         {
            if(isMale)
            {
               clip.visible = false;
            }
            else
            {
               content["hair" + "Boy"].visible = false;
            }
         }
      }
   }
}

