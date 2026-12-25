package game.data.character
{
   import game.data.animation.AnimationSequenceParser;
   import game.util.DataUtils;
   
   public class CharacterDataParser
   {
      
      private var _partDefaults:PartDefaults;
      
      public function CharacterDataParser()
      {
         super();
      }
      
      public function parse(param1:XML) : CharacterData
      {
         var _loc2_:String = null;
         var _loc3_:CharacterData = new CharacterData();
         var _loc4_:String = DataUtils.getString(param1.attribute("event"));
         _loc4_ = _loc4_ == null ? "default" : _loc4_;
         _loc3_.event = _loc4_;
         _loc3_.id = DataUtils.getString(param1.attribute("id"));
         _loc3_.type = DataUtils.useString(param1.attribute("type"),"npc");
         _loc3_.dynamicParts = DataUtils.getBoolean(param1.attribute("dynamicParts"));
         _loc3_.bitmap = param1.hasOwnProperty("bitmap") ? DataUtils.getString(param1.bitmap) : null;
         _loc3_.movieClip = param1.hasOwnProperty("movieClip") ? DataUtils.getString(param1.movieClip) : null;
         _loc3_.variant = DataUtils.useString(param1.attribute("variant"),"human");
         _loc3_.animSequence = param1.hasOwnProperty("animations") ? AnimationSequenceParser.parse(XML(param1.animations)) : null;
         _loc3_.position = param1.hasOwnProperty("position") ? DataUtils.getPoint(param1.position) : null;
         _loc3_.direction = param1.hasOwnProperty("direction") ? DataUtils.getString(param1.direction) : "left";
         _loc3_.ignoreDepth = param1.hasOwnProperty("ignoreDepth") ? DataUtils.getBoolean(param1.ignoreDepth) : false;
         _loc3_.costumizable = param1.hasOwnProperty("costumizable") ? DataUtils.getBoolean(param1.costumizable) : true;
         _loc3_.scale = param1.hasOwnProperty("scale") ? DataUtils.getNumber(param1.scale) : NaN;
         _loc3_.look = param1.hasOwnProperty("skin") ? LookParser.parseChar(XML(param1.skin)) : null;
         if(param1.hasOwnProperty("skin"))
         {
            if(DataUtils.getBoolean(param1.skin.attribute("random")))
            {
               _loc2_ = DataUtils.getString(param1.skin.gender);
               if(!_partDefaults)
               {
                  _partDefaults = new PartDefaults();
               }
               _loc3_.look = _partDefaults.randomLookData(_loc3_.look,_loc2_);
            }
         }
         _loc3_.range = param1.hasOwnProperty("range") ? DataUtils.getPoint(param1.range) : null;
         _loc3_.faceSpeaker = DataUtils.useBoolean(param1.faceSpeaker,true);
         _loc3_.proximity = param1.hasOwnProperty("proximity") ? DataUtils.getNumber(param1.proximity) : -1;
         _loc3_.talkMouth = param1.hasOwnProperty("talkMouth") ? DataUtils.getString(param1.talkMouth) : null;
         return _loc3_;
      }
   }
}

