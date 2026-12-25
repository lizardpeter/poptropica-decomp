package game.ui.card
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import game.components.entity.Sleep;
   import game.components.entity.character.Character;
   import game.components.ui.CardItem;
   import game.data.ParamData;
   import game.data.TimedEvent;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.ui.card.CardItemData;
   import game.scene.template.CharacterGroup;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class CharacterHeadContentView extends CardContentView
   {
      
      private const LOADER_SPIN_SPEED:Number = 200;
      
      private const Y_OFFSET:Number = 15;
      
      private const CHAR_SIZE:Number = 1;
      
      private const CHAR_LOAD_DELAY:uint = 6;
      
      private var _loadingWheel:Entity;
      
      private var _charContainer:Sprite;
      
      private var _fitHead:Boolean = true;
      
      private var _widthConstraint:Number = 200;
      
      private var _heightConstraint:Number = 200;
      
      public function CharacterHeadContentView(param1:DisplayObjectContainer = null)
      {
         super(param1);
      }
      
      override public function create(param1:CardItem, param2:Function = null) : void
      {
         var _loc3_:ParamData = null;
         if(param1.cardData.cardClassParams)
         {
            _loc3_ = param1.cardData.cardClassParams.getParamId("fitHead");
            if(_loc3_)
            {
               _fitHead = DataUtils.getBoolean(_loc3_.value);
            }
         }
         if(super.loadingWrapper)
         {
            _loadingWheel = EntityUtils.createMovingEntity(this,super.loadingWrapper.sprite,super.groupContainer);
            _loadingWheel.add(new Sleep());
            Motion(_loadingWheel.get(Motion)).rotationVelocity = 200;
         }
         var _loc5_:CharacterGroup = getGroupById("characterGroup") as CharacterGroup;
         if(_loc5_ == null)
         {
            _loc5_ = addChildGroup(new CharacterGroup()) as CharacterGroup;
         }
         _charContainer = new Sprite();
         groupContainer.addChild(_charContainer);
         _charContainer.visible = false;
         var _loc4_:LookData = getLook(param1);
         _loc4_.setValue("eyeState","closed");
         _loc5_.createDummy("painted_dummy_head",_loc4_,"right","head",_charContainer,this,Command.create(onCharLoaded,param1.cardData,param2),false,1);
      }
      
      private function onCharLoaded(param1:Entity, param2:CardItemData, param3:Function = null) : void
      {
         var _loc8_:DisplayObject = null;
         var _loc7_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:TimedEvent = null;
         if(groupManager.hasGroup(this))
         {
            this.unpause();
            Character(param1.get(Character)).costumizable = false;
            param1.get(Spatial).y = 15;
            param1.get(Display).visible = true;
            if(_fitHead)
            {
               _loc8_ = param1.get(Display).displayObject;
               _loc10_ = 0;
               _loc9_ = 0;
               if(_loc8_.width > _widthConstraint || _loc8_.height > _heightConstraint)
               {
                  _loc7_ = _loc8_.width - _widthConstraint;
                  _loc6_ = _loc8_.height - _heightConstraint;
                  if(_loc7_ > 0)
                  {
                     _loc10_ = _loc7_ / _loc8_.width;
                  }
                  if(_loc6_ > 0)
                  {
                     _loc9_ = _loc6_ / _loc8_.height;
                  }
                  _loc4_ = (_loc10_ + _loc9_) / 2;
                  Spatial(param1.get(Spatial)).scale = Spatial(param1.get(Spatial)).scale - _loc4_;
                  param1.get(Spatial).y = 15 + 15 * _loc4_;
               }
            }
            _loc5_ = new TimedEvent(6,1,Command.create(onCharComplete,param3));
            _loc5_.countByUpdate = true;
            SceneUtil.addTimedEvent(this,_loc5_);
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
         _loc4_ = SkinUtils.getPlayerLook(this,true).duplicate();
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
   }
}

