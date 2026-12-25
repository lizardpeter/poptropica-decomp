package game.scenes.poptropolis.shared
{
   import engine.ShellApi;
   import engine.group.Scene;
   import flash.external.ExternalInterface;
   import game.data.animation.entity.character.WeightLifting;
   import game.data.animation.entity.character.poptropolis.DiveAnim;
   import game.data.animation.entity.character.poptropolis.HurdleAnim;
   import game.data.animation.entity.character.poptropolis.HurdleJump;
   import game.data.animation.entity.character.poptropolis.HurdleRun;
   import game.data.animation.entity.character.poptropolis.HurdleStart;
   import game.data.animation.entity.character.poptropolis.HurdleStop;
   import game.data.animation.entity.character.poptropolis.JavelinAnim;
   import game.data.animation.entity.character.poptropolis.LongJumpAnim;
   import game.data.animation.entity.character.poptropolis.LongJumpLand;
   import game.data.animation.entity.character.poptropolis.LongJumpRun;
   import game.data.animation.entity.character.poptropolis.PoleVaultAnim;
   import game.data.animation.entity.character.poptropolis.ShotputAnim;
   import game.data.animation.entity.character.poptropolis.WrestleAnim;
   import game.data.profile.TribeData;
   import game.scene.template.CharacterGroup;
   import game.scenes.poptropolis.PoptropolisEvents;
   import game.scenes.poptropolis.coliseum.Coliseum;
   import game.scenes.poptropolis.shared.data.Competitor;
   import game.scenes.poptropolis.shared.data.MatchType;
   import game.scenes.poptropolis.shared.data.Matches;
   import game.scenes.poptropolis.shared.data.Opponent;
   import game.scenes.poptropolis.shared.data.PoptropolisPlayer;
   import game.util.DataUtils;
   import game.util.TribeUtils;
   import org.osflash.signals.Signal;
   
   public class Poptropolis
   {
      
      public static var NUM_OPPONENTS:int = 7;
      
      public const LAST_MATCH_FIELD:String = "last_poptropolis_match";
      
      public var opponents:Vector.<Opponent>;
      
      public var player:PoptropolisPlayer;
      
      public var ranker:Rankings;
      
      public var dataLink:PoptropolisDataLoader;
      
      public var isPractice:Boolean;
      
      public var curMatch:MatchType;
      
      private var shellApi:ShellApi;
      
      private var _poptropolisAnims:Vector.<Class> = new <Class>[DiveAnim,HurdleAnim,HurdleJump,HurdleRun,HurdleStart,HurdleStop,JavelinAnim,LongJumpAnim,LongJumpLand,LongJumpRun,PoleVaultAnim,ShotputAnim,WrestleAnim,WeightLifting];
      
      public var loadComplete:Signal;
      
      public var onResultsDone:Signal;
      
      private var autoLoadColiseum:Boolean;
      
      private var _loaded:Boolean = false;
      
      public function Poptropolis(api:ShellApi, loadHandler:Function = null)
      {
         super();
         Matches.InitTypes();
         this.shellApi = api;
         var scene:Scene = this.shellApi.sceneManager.currentScene;
         var charGroup:CharacterGroup = scene.getGroupById("characterGroup") as CharacterGroup;
         if(charGroup)
         {
            charGroup.preloadAnimations(_poptropolisAnims);
         }
         this.ranker = new Rankings();
         this.loadComplete = new Signal(Poptropolis);
         if(loadHandler != null)
         {
            this.loadComplete.addOnce(loadHandler);
         }
         this.onResultsDone = new Signal();
      }
      
      public static function QuickLog(... args) : void
      {
         if(ExternalInterface.available)
         {
            ExternalInterface.call("dbug",args.join(" "));
         }
      }
      
      public function setup() : void
      {
         var tribeData:TribeData = TribeUtils.getTribeOfPlayer(this.shellApi);
         if(tribeData == null)
         {
            this.displayTribeSelect();
         }
         else
         {
            this.initWithTribe(tribeData);
         }
      }
      
      private function displayTribeSelect() : void
      {
         var scene:Scene = this.shellApi.sceneManager.currentScene;
         var popup:TribeSelectPopup = scene.addChildGroup(new TribeSelectPopup("scenes/poptropolis/shared/tribeSelectPopup.swf",scene.overlayContainer)) as TribeSelectPopup;
         popup.onTribeSelected.add(this.initWithTribe);
      }
      
      private function initWithTribe(tribeData:TribeData) : void
      {
         this.player = new PoptropolisPlayer(tribeData);
         this.dataLink = new PoptropolisDataLoader(this.shellApi);
         this.dataLink.doLoad(this.onGameDataLoaded);
      }
      
      public function onGameDataLoaded(opponentList:Vector.<Opponent>, rankString:String) : void
      {
         var encoder:RanksEncoder = null;
         if(opponentList)
         {
            this.opponents = opponentList;
         }
         else
         {
            this.createOpponents();
            this.dataLink.saveNpcData(this.opponents);
         }
         if(DataUtils.validString(rankString))
         {
            encoder = new RanksEncoder();
            encoder.decodeRanks(this.player,this.opponents,rankString);
         }
         else
         {
            this.createRanks();
            this.dataLink.saveRanks(this.player,this.opponents);
         }
         var lastMatch:String = shellApi.getUserField("last_poptropolis_match",shellApi.island) as String;
         if(lastMatch != null)
         {
            this.curMatch = Matches.ByName[lastMatch];
         }
         this.checkDuplicateTribe();
         _loaded = true;
         loadComplete.dispatch(this);
         loadComplete.removeAll();
      }
      
      public function tribeChanged() : void
      {
         this.player.tribe;
         var ind:Number = this.checkDuplicateTribe();
         if(ind != -1)
         {
            this.dataLink.saveNpcData(this.opponents);
         }
         var changed:Boolean = false;
      }
      
      public function startNewGame() : void
      {
         var i:int = 0;
         this.createOpponents();
         var ranks:Vector.<int> = Matches.MakeRankList();
         for(i = opponents.length - 1; i >= 0; )
         {
            this.opponents[i].setRanks(ranks.slice());
            i--;
         }
         this.player.setRanks(ranks);
         this.dataLink.saveNpcData(this.opponents);
         this.dataLink.saveRanks(this.player,this.opponents);
      }
      
      public function doIslandReset() : void
      {
         this.startNewGame();
         this.shellApi.loadScene(Coliseum);
      }
      
      public function reportScore(matchType:int, pScore:Number, autoLoadColiseum:Boolean = true) : void
      {
         this.autoLoadColiseum = autoLoadColiseum;
         this.curMatch = Matches.getMatchType(matchType);
         pScore = this.curMatch.roundScore(pScore);
         this.player.setMatchScore(this.curMatch.id,pScore);
         this.ranker.assignScores(this.curMatch,this.opponents);
         this.ranker.assignRanks(this.curMatch,this.player,this.opponents);
         this.shellApi.track("GotScore",this.curMatch.eventName,this.player.getRank(matchType));
         this.dataLink.saveRanks(this.player,this.opponents);
         var scene:Scene = this.shellApi.sceneManager.currentScene;
         var popup:TribeResultsPopup = new TribeResultsPopup(this,"scenes/poptropolis/shared/tribeResultsPopup.swf",scene.overlayContainer);
         scene.addChildGroup(popup);
         popup.popupRemoved.addOnce(this.resultsPopupClosed);
      }
      
      public function displayRanksPopup() : TribeRanksPopup
      {
         var scene:Scene = this.shellApi.sceneManager.currentScene;
         var popup:TribeRanksPopup = new TribeRanksPopup(this,"scenes/poptropolis/shared/tribeRanksPopup.swf",scene.overlayContainer);
         scene.addChildGroup(popup);
         return popup;
      }
      
      public function resultsPopupClosed() : void
      {
         var events:PoptropolisEvents = new PoptropolisEvents();
         if(this.curMatch != null)
         {
            this.shellApi.setUserField("last_poptropolis_match",this.curMatch.eventName,shellApi.island);
            this.shellApi.completeEvent(this.curMatch.eventName + "_completed");
            this.shellApi.completeEvent("event_completed");
         }
         onResultsDone.dispatch();
         onResultsDone.removeAll();
         if(autoLoadColiseum)
         {
            shellApi.loadScene(Coliseum);
         }
      }
      
      public function checkDuplicateTribe() : int
      {
         var tribe:TribeData = null;
         var i:int = 0;
         var j:int = 0;
         var k:int = 0;
         for(i = this.opponents.length - 1; i >= 0; )
         {
            if(this.opponents[i].tribe.index == this.player.tribe.index)
            {
               for(j = TribeUtils.tribeTotal - 1; j >= 0; )
               {
                  tribe = TribeUtils.getTribeDataByIndex(j);
                  for(k = this.opponents.length - 1; k >= 0; )
                  {
                     if(tribe == this.opponents[k].tribe)
                     {
                        tribe = null;
                        break;
                     }
                     k--;
                  }
                  if(tribe != null)
                  {
                     this.opponents[i].setTribe(tribe);
                     return i;
                  }
                  j--;
               }
            }
            i--;
         }
         return -1;
      }
      
      private function createRanks() : void
      {
         var i:int = 0;
         var ranks:Vector.<int> = Matches.MakeRankList();
         for(i = opponents.length - 1; i >= 0; )
         {
            this.opponents[i].setRanks(ranks.slice());
            i--;
         }
         this.player.setRanks(ranks);
      }
      
      private function createOpponents() : void
      {
         var opponent:Opponent = null;
         var lookIndex:int = 0;
         var i:int = 0;
         this.opponents = new Vector.<Opponent>();
         var opponentLooks:Vector.<int> = Opponent.SelectLooks(NUM_OPPONENTS);
         var tribeIndex:int = 0;
         for(i = 0; i < NUM_OPPONENTS; )
         {
            if(tribeIndex == player.tribe.index)
            {
               tribeIndex++;
            }
            opponent = new Opponent();
            opponent.tribe = TribeUtils.getTribeDataByIndex(tribeIndex);
            tribeIndex++;
            lookIndex = Math.floor(Math.random() * opponentLooks.length);
            opponent.lookId = opponentLooks[lookIndex];
            opponentLooks.splice(lookIndex,1);
            this.opponents.push(opponent);
            i++;
         }
         this.ranker.assignSkills(this.opponents);
      }
      
      public function getOpponent(obj:Object) : Opponent
      {
         var i:int = 0;
         var type:String = typeof obj;
         if(type == "string")
         {
            for(i = this.opponents.length - 1; i >= 0; )
            {
               if(this.opponents[i].tribe.name == obj)
               {
                  return this.opponents[i];
               }
               i--;
            }
         }
         else if(type == "number")
         {
            return this.opponents[int(obj)];
         }
         return null;
      }
      
      public function initRanks(rankList:Vector.<Vector.<int>>) : void
      {
         var i:int = 0;
         for(i = 0; i < this.opponents.length; )
         {
            this.opponents[i].setRanks(rankList[i]);
            i++;
         }
         this.player.setRanks(rankList[i]);
      }
      
      public function getRankings(matchName:String = null) : Vector.<Competitor>
      {
         var matchType:MatchType = null;
         if(matchName == null)
         {
            matchType = this.curMatch;
            if(matchType == null)
            {
               return null;
            }
         }
         else
         {
            matchType = Matches.ByName[matchName.toLowerCase()];
         }
         return this.ranker.getRankings(matchType.id,this.player,this.opponents);
      }
      
      public function getNpcLeaders(maxReturn:int = 8) : Vector.<Opponent>
      {
         var list:Vector.<Opponent> = this.ranker.getNpcLeaders(opponents);
         if(list.length > maxReturn)
         {
            list.length = maxReturn;
         }
         return list;
      }
      
      public function getLeaders() : Vector.<Competitor>
      {
         return this.ranker.getLeaders(this.player,this.opponents);
      }
      
      public function getCurMatch() : MatchType
      {
         return this.curMatch;
      }
      
      public function getMatchName(id:int) : String
      {
         return Matches.getMatchName(id);
      }
      
      public function getMatchId(s:String) : int
      {
         return Matches.getMatchId(s);
      }
      
      public function getMatchCount() : int
      {
         return 11;
      }
      
      public function get loaded() : Boolean
      {
         return this._loaded;
      }
   }
}

