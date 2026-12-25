package game.data.character
{
   import flash.geom.Point;
   import game.data.animation.AnimationSequence;
   import game.data.scene.labels.LabelData;
   
   public class CharacterData
   {
      
      public static const TYPE_NPC:String = "npc";
      
      public static const TYPE_PLAYER:String = "player";
      
      public static const TYPE_DUMMY:String = "dummy";
      
      public static const VARIANT_APE:String = "ape";
      
      public static const VARIANT_CREATURE:String = "creature";
      
      public static const VARIANT_HEAD:String = "head";
      
      public static const VARIANT_HUMAN:String = "human";
      
      public var id:String;
      
      public var type:String;
      
      public var variant:String;
      
      public var dynamicParts:Boolean;
      
      public var bitmap:String;
      
      public var movieClip:String;
      
      public var randomSkin:Boolean;
      
      public var costumizable:Boolean = true;
      
      public var position:Point;
      
      public var range:Point;
      
      public var look:LookData;
      
      public var direction:String;
      
      public var faceSpeaker:Boolean;
      
      public var ignoreDepth:Boolean;
      
      public var scale:Number = NaN;
      
      public var animSequence:AnimationSequence;
      
      public var event:String;
      
      public var proximity:Number = -1;
      
      public var addToolTip:Boolean = false;
      
      public var label:LabelData;
      
      public var talkMouth:String;
      
      public function CharacterData()
      {
         super();
         position = new Point();
      }
      
      public function init(param1:String, param2:Point = null, param3:LookData = null, param4:String = "right", param5:String = "npc", param6:String = "default") : void
      {
         this.id = param1;
         this.type = param5;
         if(param2)
         {
            this.position = param2;
         }
         if(param3)
         {
            this.look = param3;
         }
         this.direction = param4;
         this.event = param6;
      }
      
      public function fillData(param1:CharacterData) : void
      {
         position = position ? position : param1.position;
         range = range ? range : param1.range;
         direction = direction ? direction : param1.direction;
         scale = scale ? scale : param1.scale;
         ignoreDepth = ignoreDepth ? ignoreDepth : param1.ignoreDepth;
         animSequence = animSequence ? animSequence : param1.animSequence;
         proximity = proximity ? proximity : param1.proximity;
         if(look)
         {
            look.fill(param1.look);
         }
         else
         {
            look = new LookData();
            look = param1.look;
         }
      }
      
      public function duplicate() : CharacterData
      {
         var _loc1_:CharacterData = new CharacterData();
         _loc1_.id = this.id;
         _loc1_.type = this.type;
         _loc1_.variant = this.variant;
         _loc1_.dynamicParts = this.dynamicParts;
         if(this.bitmap)
         {
            _loc1_.bitmap = this.bitmap;
         }
         _loc1_.randomSkin = this.randomSkin;
         _loc1_.costumizable = this.costumizable;
         if(this.position)
         {
            _loc1_.position = this.position.clone();
         }
         if(this.range)
         {
            _loc1_.range = this.range.clone();
         }
         if(this.look)
         {
            _loc1_.look = this.look.duplicate();
         }
         _loc1_.direction = this.direction;
         _loc1_.faceSpeaker = this.faceSpeaker;
         _loc1_.ignoreDepth = this.ignoreDepth;
         _loc1_.scale = this.scale;
         if(this.animSequence)
         {
            _loc1_.animSequence = this.animSequence.duplicate();
         }
         _loc1_.event = this.event;
         _loc1_.label = this.label;
         if(this.proximity)
         {
            _loc1_.proximity = this.proximity;
         }
         return _loc1_;
      }
   }
}

