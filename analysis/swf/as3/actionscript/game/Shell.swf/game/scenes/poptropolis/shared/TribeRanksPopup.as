package game.scenes.poptropolis.shared
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.creators.ui.ButtonCreator;
   import game.scenes.poptropolis.shared.data.Competitor;
   import game.ui.popup.Popup;
   import game.util.TextUtils;
   
   public class TribeRanksPopup extends Popup
   {
      
      private const UNDEFINED_SYMBOL:String = "-";
      
      private const HILITE_MIN_Y:int = 166;
      
      private var _useCloseButton:Boolean = true;
      
      private var _poptropolis:Poptropolis;
      
      public function TribeRanksPopup(popInfo:Poptropolis, fileName:String, container:DisplayObjectContainer = null)
      {
         super(container);
         super.screenAsset = fileName;
         this._poptropolis = popInfo;
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = true;
         super.darkenAlpha = 0.6;
         super.init(container);
         this.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         this.fillDimensions(this.screen.background);
         this.centerWithinDimensions(this.screen.content);
         if(this._useCloseButton)
         {
            super.closeButton = ButtonCreator.loadCloseButton(this,super.container,super.handleCloseClicked,"topRight");
         }
         TextUtils.refreshText(TextField(this.screen.content["tribes_tf"]),"ExpletiveDeleted");
         TextUtils.refreshText(TextField(this.screen.content["overall_tf"]),"ExpletiveDeleted");
         TextUtils.refreshText(TextField(this.screen.content["rank_tf"]),"ExpletiveDeleted");
         seedFields();
      }
      
      private function seedFields() : void
      {
         var competitor:Competitor = null;
         var ranks:Vector.<int> = undefined;
         var matchRank:int = 0;
         var rowClip:MovieClip = null;
         var rankString:String = null;
         var i:int = 0;
         var j:int = 0;
         var leaders:Vector.<Competitor> = this._poptropolis.getLeaders();
         var len:int = int(leaders.length);
         this.shellApi.logWWW("LEADER COUNT: " + len);
         for(i = leaders.length - 1; i >= 0; )
         {
            competitor = leaders[i];
            ranks = competitor.getRanks();
            rowClip = super.screen.content["row" + i];
            this.shellApi.logWWW("RANKS" + i + ": " + ranks);
            if(competitor.isNpc() == false)
            {
               rowClip.hilite.visible = true;
               super.screen.content["playerArrow"].y = rowClip.y + rowClip.height / 2;
            }
            else
            {
               rowClip.hilite.visible = false;
            }
            TextUtils.convertText(rowClip.tribe_tf,new TextFormat("ExpletiveDeleted"),competitor.tribe.name);
            for(j = ranks.length - 1; j >= 0; )
            {
               matchRank = ranks[j];
               rankString = matchRank == -1 ? "-" : (matchRank + 1).toString();
               TextUtils.convertText(rowClip["rank_tf_" + j],new TextFormat("ExpletiveDeleted",18),rankString);
               j--;
            }
            i--;
         }
      }
   }
}

