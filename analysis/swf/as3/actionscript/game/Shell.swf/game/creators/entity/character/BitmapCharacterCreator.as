package game.creators.entity.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.OwningGroup;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.character.BitmapCharacter;
   import game.components.entity.character.Npc;
   import game.components.entity.character.Talk;
   import game.components.motion.Edge;
   import game.components.render.PlatformDepthCollider;
   import game.components.scene.SceneInteraction;
   import game.creators.ui.ToolTipCreator;
   import game.data.character.CharacterData;
   import game.data.character.CharacterSceneData;
   import game.util.TimelineUtils;
   
   public class BitmapCharacterCreator
   {
      
      private var _scene:Group;
      
      public function BitmapCharacterCreator()
      {
         super();
      }
      
      public function createFromCharSceneData(param1:Group, param2:CharacterSceneData, param3:DisplayObjectContainer = null) : Entity
      {
         var _loc4_:Npc = null;
         var _loc7_:String = null;
         var _loc10_:Boolean = false;
         _scene = param1;
         var _loc6_:Entity = new Entity();
         var _loc9_:BitmapCharacter = new BitmapCharacter();
         _loc9_.id = param2.charId;
         _loc9_._charSceneData = param2;
         if(_loc9_.type != "dummy")
         {
            _loc4_ = new Npc();
            _loc4_.ignoreDepth = true;
            _loc6_.add(_loc4_);
            _loc6_.add(new PlatformDepthCollider());
            param1.shellApi.setupEventTrigger(_loc9_);
         }
         var _loc5_:CharacterData = _loc9_.nextCharData;
         _loc6_.add(_loc9_);
         var _loc8_:Display = new Display(new MovieClip(),param3);
         _loc6_.add(_loc8_);
         var _loc11_:Spatial = new Spatial();
         _loc11_.scaleX = _loc11_.scaleY = 1;
         if(_loc5_)
         {
            _loc11_.x = _loc5_.position.x;
            _loc11_.y = _loc5_.position.y;
         }
         _loc6_.add(_loc11_);
         _loc6_.add(new Dialog());
         _loc6_.add(new Id(param2.charId));
         if(_loc5_)
         {
            _loc10_ = false;
            if(_loc5_.bitmap == "Blank.swf")
            {
               _loc10_ = true;
            }
            else if(_loc5_.bitmap.indexOf("limited") != -1)
            {
               _loc7_ = param1.shellApi.assetPrefix + _loc5_.bitmap;
            }
            else
            {
               _loc7_ = param1.shellApi.assetPrefix + "npcs/" + _loc5_.bitmap;
            }
            if(!_loc10_)
            {
               param1.shellApi.loadFile(_loc7_,NPCLoaded,_loc6_);
            }
         }
         _loc6_.add(new OwningGroup(param1));
         param1.addEntity(_loc6_);
         if(_loc10_)
         {
            NPCLoaded(new MovieClip(),_loc6_);
         }
         return _loc6_;
      }
      
      private function NPCLoaded(param1:MovieClip, param2:Entity) : void
      {
         var _loc10_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc5_:BitmapCharacter = param2.get(BitmapCharacter);
         if(param1 == null)
         {
            _loc5_.loadComplete.dispatch();
            return;
         }
         var _loc3_:Display = param2.get(Display);
         _loc3_.displayObject = param1;
         _loc3_.setContainer(_loc3_.container);
         var _loc12_:Spatial = param2.get(Spatial);
         param1.x = _loc12_.x;
         param1.y = _loc12_.y;
         var _loc14_:Boolean = _loc5_.nextCharData.direction == "right";
         if(_loc14_)
         {
            Spatial(param2.get(Spatial)).scaleX = Spatial(param2.get(Spatial)).scaleX * -1;
         }
         var _loc9_:Edge = new Edge();
         _loc9_.unscaled = param1.getBounds(param1);
         param2.add(_loc9_);
         var _loc8_:Dialog = param2.get(Dialog);
         _loc8_.faceSpeaker = false;
         param2.add(new Talk());
         var _loc4_:MovieClip = MovieClip(_loc3_.displayObject).bubble;
         if(_loc4_ != null)
         {
            _loc10_ = _loc4_.x / _loc9_.rectangle.width;
            if(_loc14_)
            {
               _loc10_ *= -1;
            }
            _loc7_ = (-_loc4_.y + 12) / -_loc9_.rectangle.top;
            _loc8_.dialogPositionPercents = new Point(_loc10_,_loc7_);
         }
         else
         {
            _loc8_.dialogPositionPercents = new Point(0,1);
         }
         var _loc6_:MovieClip = MovieClip(_loc3_.displayObject).npc;
         if(_loc6_)
         {
            if(_loc6_.totalFrames != 1)
            {
               TimelineUtils.convertClip(_loc6_,_scene,param2);
            }
         }
         var _loc11_:Interaction = InteractionCreator.addToEntity(param2,["click"]);
         var _loc13_:SceneInteraction = new SceneInteraction();
         _loc13_.offsetX = _loc9_.rectangle.width / 2 + 30;
         _loc13_.offsetY = 0;
         _loc13_.offsetDirection = true;
         param2.add(_loc13_);
         ToolTipCreator.addToEntity(param2,"click");
         _loc5_.loadComplete.dispatch();
      }
   }
}

