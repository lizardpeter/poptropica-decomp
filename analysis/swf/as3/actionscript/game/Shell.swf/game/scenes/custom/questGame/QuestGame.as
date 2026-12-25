package game.scenes.custom.questGame
{
   import game.scene.template.ads.AdInteriorScene;
   import game.scene.template.ads.CollectionGame;
   import game.scene.template.ads.RaceGame;
   import game.scene.template.ads.SkyChaseGame;
   import game.util.ClassUtils;
   
   public class QuestGame extends AdInteriorScene
   {
      
      private var _returnX:Number = 0;
      
      private var _returnY:Number = 0;
      
      private var _gameClass:Object;
      
      public function QuestGame()
      {
         var manifest:Array = [RaceGame,CollectionGame,SkyChaseGame];
         super();
      }
      
      override protected function allCharactersLoaded() : void
      {
         var classPath:String = null;
         var vClass:Class = null;
         var vGameXML:XML = super.getData("game.xml",false);
         if(vGameXML != null)
         {
            classPath = String(vGameXML.className);
            if(classPath.indexOf(".") == -1)
            {
               classPath = "game.scene.template.ads." + classPath;
            }
            vClass = ClassUtils.getClassByName(classPath);
            _gameClass = new vClass();
            _gameClass.setupGame(this,vGameXML,_hitContainer);
            _returnX = Number(vGameXML.returnX);
            _returnY = Number(vGameXML.returnY);
         }
         super.allCharactersLoaded();
      }
      
      override public function loaded() : void
      {
         super.shellApi.eventTriggered.add(handleEventTriggered);
         super.shellApi.triggerEvent("initScene",false,false);
         super.loaded();
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var funct:Object = null;
         trace("QuestGame: event: " + event);
         try
         {
            funct = _gameClass[event];
         }
         catch(e:Error)
         {
            trace("QuestGame: no matching function to " + event);
            return;
         }
         funct();
      }
      
      public function loadWinPopup() : void
      {
         super.loadGamePopup("AdWinQuestPopup",null,_returnX,_returnY);
      }
      
      public function loadLosePopup() : void
      {
         super.loadGamePopup("AdLoseQuestPopup",null,_returnX,_returnY);
      }
      
      public function get gameClass() : Object
      {
         return _gameClass;
      }
   }
}

