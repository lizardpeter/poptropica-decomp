package game.scenes.poptropolis.shared
{
   import engine.ShellApi;
   import flash.utils.Dictionary;
   import game.data.profile.ProfileData;
   import game.scenes.poptropolis.shared.data.Opponent;
   import game.scenes.poptropolis.shared.data.PoptropolisPlayer;
   import game.util.DataUtils;
   import org.osflash.signals.Signal;
   
   public class PoptropolisDataLoader
   {
      
      private const RANK_DATA_FIELD:String = "TribalRanks";
      
      private const NPC_DATA_FIELD:String = "TribalNpcs";
      
      private const LOOKS_PATH:String = "scenes/poptropolis/shared/looks.xml";
      
      private var _looksLoadComplete:Boolean;
      
      private var _npcsLoadComplete:Boolean;
      
      private var _ranksLoadComplete:Boolean;
      
      private var _shellApi:ShellApi;
      
      private var _rankEncoder:RanksEncoder;
      
      private var _rankString:String;
      
      private var _opponents:Vector.<Opponent>;
      
      public var onDataLoaded:Signal;
      
      public function PoptropolisDataLoader(api:ShellApi)
      {
         super();
         this._shellApi = api;
         this.onDataLoaded = new Signal(Vector.<Opponent>,String);
      }
      
      public function doLoad(loadHandler:Function = null) : void
      {
         if(loadHandler != null)
         {
            this.onDataLoaded.addOnce(loadHandler);
         }
         this._looksLoadComplete = false;
         this._npcsLoadComplete = false;
         this._ranksLoadComplete = false;
         this.loadLookData();
         this.loadNpcAndRankData();
         this.checkLoadComplete();
      }
      
      public function loadLookData() : void
      {
         if(Opponent.GirlLooks != null && Opponent.BoyLooks != null)
         {
            this._looksLoadComplete = true;
         }
         else
         {
            this._shellApi.loadFile(this._shellApi.dataPrefix + "scenes/poptropolis/shared/looks.xml",this.looksLoaded);
         }
      }
      
      private function looksLoaded(xmlData:XML) : void
      {
         if(xmlData != null)
         {
            Opponent.InitLooks(xmlData.children());
         }
         else
         {
            trace(" Error : PoptropolisDataLoader : scenes/poptropolis/shared/looks.xml failed to load");
         }
         this._looksLoadComplete = true;
         this.checkLoadComplete();
      }
      
      private function loadNpcAndRankData() : void
      {
         var profile:ProfileData = this._shellApi.profileManager.active;
         this._npcsLoadComplete = decodeOpponents(this._shellApi.getUserField("TribalNpcs",_shellApi.island) as Array);
         var encodedRanks:String = _shellApi.getUserField("TribalRanks",_shellApi.island) as String;
         if(DataUtils.validString(encodedRanks))
         {
            _rankString = encodedRanks;
            this._ranksLoadComplete = true;
         }
         if(!this._npcsLoadComplete && !this._ranksLoadComplete)
         {
            trace(this," :: loadNpcAndRankData : requesting NPC_DATA_FIELD & RANK_DATA_FIELD from external sources.");
            this._shellApi.getUserFields(["TribalNpcs","TribalRanks"],_shellApi.island,this.fieldDataLoaded,true);
         }
         else if(!this._npcsLoadComplete)
         {
            trace(this," :: loadNpcAndRankData : RANK_DATA_FIELD found locally, requesting NPC_DATA_FIELD from external sources.");
            this._shellApi.getUserField("TribalNpcs",_shellApi.island,this.npcsLoaded,true);
         }
         else if(!this._ranksLoadComplete)
         {
            trace(this," :: loadNpcAndRankData : NPC_DATA_FIELD found locally, requesting RANK_DATA_FIELD from external sources.");
            this._shellApi.getUserField("TribalRanks",_shellApi.island,this.ranksLoaded,true);
         }
      }
      
      private function fieldDataLoaded(fieldValues:Dictionary) : void
      {
         if(fieldValues)
         {
            trace(this," :: fieldDataLoaded : fieldValues returned: " + fieldValues);
            this.ranksLoaded(fieldValues["TribalRanks"] as String,false);
            this.npcsLoaded(fieldValues["TribalNpcs"] as Array,false);
         }
         else
         {
            trace(this," :: WARNING :: fieldDataLoaded : userfields were not found, setting to complete regardless ");
            this._ranksLoadComplete = true;
            this._npcsLoadComplete = true;
         }
         this.checkLoadComplete();
      }
      
      private function ranksLoaded(encodedRanks:String, checkComplete:Boolean = true) : void
      {
         trace(this," :: ranksLoaded : " + encodedRanks);
         this._rankString = encodedRanks as String;
         this._ranksLoadComplete = true;
         if(checkComplete)
         {
            this.checkLoadComplete();
         }
      }
      
      private function npcsLoaded(value:*, checkComplete:Boolean = true) : void
      {
         trace(this," :: npcsLoaded : value: " + value);
         decodeOpponents(value as Array);
         this._npcsLoadComplete = true;
         if(checkComplete)
         {
            this.checkLoadComplete();
         }
      }
      
      private function checkLoadComplete() : void
      {
         if(this._looksLoadComplete && this._npcsLoadComplete && this._ranksLoadComplete)
         {
            this.onDataLoaded.dispatch(this._opponents,this._rankString);
            this.onDataLoaded.removeAll();
         }
      }
      
      public function saveNpcData(opponents:Vector.<Opponent>) : void
      {
         trace(this," :: saveNpcData");
         this._shellApi.setUserField("TribalNpcs",encodeOpponents(opponents),_shellApi.island,true);
      }
      
      public function saveRanks(player:PoptropolisPlayer, opponents:Vector.<Opponent>) : void
      {
         trace(this," :: saveRanks");
         if(_rankEncoder == null)
         {
            _rankEncoder = new RanksEncoder();
         }
         this._shellApi.setUserField("TribalRanks",_rankEncoder.encodeRanks(player,opponents),_shellApi.island,true);
      }
      
      private function decodeOpponents(encodedOpponents:Array) : Boolean
      {
         var opponent:* = null;
         var i:int = 0;
         if(encodedOpponents != null)
         {
            _opponents = new Vector.<Opponent>(encodedOpponents.length);
            for(i = encodedOpponents.length - 1; i >= 0; )
            {
               (_opponents[i] = new Opponent()).decode(encodedOpponents[i]);
               i--;
            }
            return true;
         }
         trace(this," :: Warning : decodeOpponents : given array was null");
         return false;
      }
      
      private function encodeOpponents(opponents:Vector.<Opponent>) : Array
      {
         var i:Number = NaN;
         var encodedNPCData:Array = new Array(opponents.length);
         for(i = opponents.length - 1; i >= 0; )
         {
            encodedNPCData[i] = opponents[i].encode();
            i--;
         }
         trace(this," :: encodeOpponents : encodedNPCData is: " + encodedNPCData);
         return encodedNPCData;
      }
   }
}

