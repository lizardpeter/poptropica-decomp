package game.scenes.examples.cardChecker
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.creators.ui.ButtonCreator;
   import game.scene.template.PlatformerGameScene;
   import game.util.TextUtils;
   
   public class CardChecker extends PlatformerGameScene
   {
      
      private const MIN_DEAFULT:int = 3000;
      
      private const MAX_DEFAULT:int = 3360;
      
      private var _cardType:String = "store";
      
      private var _cardIdTF:TextField;
      
      private var _cardMinTF:TextField;
      
      private var _cardMaxTF:TextField;
      
      public function CardChecker()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/cardChecker/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         setupExampleButtons();
         super.loaded();
      }
      
      private function setupExampleButtons() : void
      {
         var btnClip:MovieClip = null;
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",20,14017023);
         btnClip = MovieClip(super._hitContainer).range_btn;
         ButtonCreator.createButtonEntity(btnClip,this,getRangeStoreCards);
         ButtonCreator.addLabel(btnClip,"Get Cards",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).single_btn;
         ButtonCreator.createButtonEntity(btnClip,this,getStoreCard);
         ButtonCreator.addLabel(btnClip,"Get Card",labelFormat,"centered");
         _cardIdTF = MovieClip(super._hitContainer).cardId as TextField;
         _cardMinTF = MovieClip(super._hitContainer).cardMinRange as TextField;
         _cardMaxTF = MovieClip(super._hitContainer).cardMaxRange as TextField;
         labelFormat.color = 0;
         _cardIdTF = TextUtils.convertText(_cardIdTF,labelFormat,"3000");
         _cardMinTF = TextUtils.convertText(_cardMinTF,labelFormat,"3000");
         _cardMaxTF = TextUtils.convertText(_cardMaxTF,labelFormat,"3360");
         _cardIdTF.type = "input";
         _cardMinTF.type = "input";
         _cardMaxTF.type = "input";
      }
      
      private function getRangeStoreCards(button:Entity) : void
      {
         var i:int = Number(_cardMaxTF.text);
         var start:int = Number(_cardMinTF.text);
         i;
         while(i >= start)
         {
            shellApi.getItem(String(i),"store");
            i--;
         }
      }
      
      private function getStoreCard(button:Entity) : void
      {
         shellApi.getItem(_cardIdTF.text,"store");
      }
   }
}

