package game.ui.card
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import game.components.entity.Sleep;
   import game.components.entity.character.Character;
   import game.components.entity.character.Skin;
   import game.components.ui.CardItem;
   import game.data.ParamData;
   import game.data.TimedEvent;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.specialAbility.SpecialAbilityData;
   import game.data.ui.card.CardItemData;
   import game.scene.template.CharacterGroup;
   import game.scene.template.ui.CardGroup;
   import game.util.CharUtils;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class CharacterContentView extends CardContentView
   {
      
      private const LOADER_SPIN_SPEED:Number = 200;
      
      private const Y_OFFSET:Number = 20;
      
      private const CHAR_SIZE:Number = 0.4;
      
      private const CHAR_LOAD_DELAY:uint = 6;
      
      private var _charEntity:Entity;
      
      private var _loadingWheel:Entity;
      
      private var _charContainer:Sprite;
      
      private var _cardItem:CardItem;
      
      private var _clickableIndex:uint = 0;
      
      private var _clickableSpecial:Boolean = false;
      
      public function CharacterContentView(param1:DisplayObjectContainer = null)
      {
         super(param1);
         super.canRefresh = false;
      }
      
      override public function destroy() : void
      {
         _charEntity = null;
         _loadingWheel = null;
         _charContainer = null;
         super.destroy();
      }
      
      override public function create(param1:CardItem, param2:Function = null) : void
      {
         var _loc3_:ParamData = null;
         _cardItem = param1;
         if(super.loadingWrapper)
         {
            _loadingWheel = EntityUtils.createMovingEntity(this,super.loadingWrapper.sprite,super.groupContainer);
            _loadingWheel.add(new Sleep());
            Motion(_loadingWheel.get(Motion)).rotationVelocity = 200;
         }
         if(_cardItem.cardData.cardClassParams)
         {
            _loc3_ = _cardItem.cardData.cardClassParams.getParamId("clickableSpecial");
            if(_loc3_)
            {
               _clickableSpecial = DataUtils.getBoolean(_loc3_.value);
            }
         }
         var _loc4_:CharacterGroup = super.getGroupById("characterGroup") as CharacterGroup;
         _loc4_ = super.getGroupById("characterGroup") as CharacterGroup;
         if(_loc4_ == null)
         {
            _loc4_ = super.addChildGroup(new CharacterGroup()) as CharacterGroup;
         }
         _charContainer = new Sprite();
         super.groupContainer.addChild(_charContainer);
         _charContainer.visible = false;
         _charEntity = _loc4_.createDummy("cardDummy",getLook(_cardItem),"left","",_charContainer,this,Command.create(onCharLoaded,param2),false,NaN);
      }
      
      override public function start() : void
      {
         CharUtils.freeze(_charEntity,false);
      }
      
      override public function stop() : void
      {
         CharUtils.freeze(_charEntity,true);
      }
      
      override public function update(param1:CardItem) : void
      {
         var _loc2_:SpecialAbilityData = null;
         var _loc3_:LookData = param1.cardData.getLook(param1.value);
         if(_loc3_)
         {
            if(_charEntity)
            {
               SkinUtils.applyLook(_charEntity,_loc3_);
            }
         }
         if(param1.cardData.specialIds && param1.value != "0")
         {
            _loc2_ = shellApi.specialAbilityManager.addSpecialAbilityById(_charEntity,param1.value,true);
            if(_clickableSpecial)
            {
               _loc2_.fullyLoaded.addOnce(abilityDataLoaded);
            }
         }
      }
      
      private function abilityDataLoaded(param1:SpecialAbilityData) : void
      {
         if(param1.entity)
         {
            param1.specialAbility.makeContentClickable();
            param1.specialAbility.specialClicked.addOnce(nextSpecial);
         }
      }
      
      private function nextSpecial(param1:SpecialAbilityData) : void
      {
         _clickableIndex = _clickableIndex + 1 < _cardItem.cardData.specialIds.length ? _clickableIndex + 1 : 0;
         var _loc2_:CardGroup = getGroupById("cardGroup") as CardGroup;
         _loc2_.updateValue(_cardItem,_cardItem.cardData.specialIds[_clickableIndex]);
      }
      
      private function onCharLoaded(param1:Entity, param2:Function = null) : void
      {
         var _loc3_:CardItemData = null;
         var _loc4_:TimedEvent = null;
         var _loc6_:SpecialAbilityData = null;
         if(super.groupManager.hasGroup(this))
         {
            super.unpause();
            _loc3_ = _cardItem.cardData;
            CharUtils.setScale(_charEntity,0.4);
            CharUtils.setDirection(_charEntity,true);
            Character(param1.get(Character)).costumizable = false;
            Spatial(_charEntity.get(Spatial)).y = 20;
            CharUtils.freeze(_charEntity,true);
            Display(_charEntity.get(Display)).visible = true;
            _loc4_ = new TimedEvent(6,1,Command.create(onCharComplete,param2));
            _loc4_.countByUpdate = true;
            SceneUtil.addTimedEvent(this,_loc4_);
            if(_loc3_.specialIds)
            {
               if(!_clickableSpecial)
               {
                  for each(var _loc5_:String in _loc3_.specialIds)
                  {
                     shellApi.specialAbilityManager.addSpecialAbilityById(_charEntity,_loc5_,true);
                  }
               }
               else
               {
                  _loc6_ = shellApi.specialAbilityManager.addSpecialAbilityById(_charEntity,_loc3_.specialIds[_clickableIndex],true);
                  _loc6_.fullyLoaded.addOnce(abilityDataLoaded);
               }
            }
         }
      }
      
      private function onCharComplete(param1:Function = null) : void
      {
         if(_loadingWheel)
         {
            Sleep(_loadingWheel.get(Sleep)).sleeping = true;
            _loadingWheel.remove(Motion);
            _loadingWheel.remove(Display);
            _loadingWheel.remove(Spatial);
         }
         _charContainer.visible = true;
         if(param1 != null)
         {
            param1();
         }
      }
      
      protected function getLook(param1:CardItem) : LookData
      {
         var _loc4_:LookData = null;
         var _loc3_:LookData = null;
         _loc4_ = SkinUtils.getPlayerLook(this,true);
         if(param1.cardData.cardClassParams != null)
         {
            if(DataUtils.getBoolean(param1.cardData.cardClassParams.byId("gender")))
            {
               param1.value = _loc4_.getValue("gender");
            }
         }
         var _loc2_:LookData = param1.cardData.getLook(param1.value);
         if(_loc2_)
         {
            _loc3_ = new LookData();
            _loc3_.fill(_loc2_);
            _loc3_.applyBaseLook(_loc4_);
            _loc3_.applyAspect(new LookAspectData("eyeState","casual_still"));
         }
         else
         {
            _loc3_ = _loc4_;
         }
         return _loc3_;
      }
      
      override public function bitmapSourceVisible(param1:Boolean = true) : void
      {
         var _loc2_:Skin = _charEntity.get(Skin);
         _loc2_.bitmapSourceVisible();
         super.bitmapSourceVisible(param1);
      }
   }
}

