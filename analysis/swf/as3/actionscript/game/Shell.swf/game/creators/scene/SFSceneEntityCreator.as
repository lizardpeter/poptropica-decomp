package game.creators.scene
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import com.smartfoxserver.v2.entities.User;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import com.smartfoxserver.v2.entities.variables.UserVariable;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.Sprite;
   import game.components.entity.Sleep;
   import game.components.entity.character.Character;
   import game.components.render.PlatformDepthCollider;
   import game.components.smartFox.SFScenePlayer;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.scene.template.CharacterGroup;
   import game.scene.template.GameScene;
   import game.scene.template.SFSceneGroup;
   import game.util.EntityUtils;
   
   public class SFSceneEntityCreator
   {
      
      private var _lookConverter:LookConverter;
      
      public function SFSceneEntityCreator()
      {
         super();
         _lookConverter = new LookConverter();
      }
      
      public function createSFPlayerEntity(param1:GameScene, param2:User, param3:Entity = null, param4:ISFSObject = null, param5:Function = null) : Entity
      {
         var _loc13_:Sprite = null;
         var _loc10_:Entity = null;
         var _loc11_:Array = null;
         if(AppConfig.debug)
         {
            trace("   ----------------------------------");
            trace("   [ ... Creating SFSceneEntity ... ]");
            trace("   ----------------------------------");
         }
         if(SFSceneGroup.DEBUG)
         {
            _loc13_ = new Sprite();
            _loc13_.mouseEnabled = false;
            _loc13_.mouseChildren = false;
            _loc13_.graphics.clear();
            if(param2.isItMe)
            {
               _loc13_.graphics.beginFill(3394815,0.7);
            }
            else
            {
               _loc13_.graphics.beginFill(6750105,0.7);
            }
            _loc13_.graphics.drawCircle(0,0,30);
            param1.hitContainer.addChild(_loc13_);
            _loc10_ = EntityUtils.createMovingEntity(param1,_loc13_,param1.hitContainer);
         }
         var _loc14_:CharacterGroup = param1.getGroupById("characterGroup") as CharacterGroup;
         var _loc9_:UserVariable = param2.getVariable("char_look");
         var _loc8_:LookData = _lookConverter.lookDataFromLookString(_loc9_.getStringValue());
         var _loc7_:Object = {};
         _loc7_.scene = param1;
         var _loc6_:UserVariable = param2.getVariable("char_abilities");
         if(_loc6_)
         {
            _loc11_ = _loc6_.getStringValue().split(",");
            _loc7_.abilities = _loc11_;
         }
         var _loc15_:Entity = _loc14_.createNpc(param2.name,_loc8_,0,0,"right","",null,Command.create(npcLoaded,_loc7_,param5));
         var _loc12_:SFScenePlayer = new SFScenePlayer(param2);
         _loc12_.state_obj = param4;
         if(SFSceneGroup.DEBUG)
         {
            _loc12_.spatial_debug = _loc10_;
         }
         _loc15_.add(_loc12_);
         return _loc15_;
      }
      
      private function npcLoaded(param1:Entity, param2:Object, param3:Function = null) : void
      {
         var _loc4_:SFScenePlayer = param1.get(SFScenePlayer);
         var _loc5_:User = _loc4_.user;
         if(!_loc5_.isItMe || SFSceneGroup.DEBUG)
         {
            Sleep(param1.get(Sleep)).sleeping = false;
            Sleep(param1.get(Sleep)).ignoreOffscreenSleep = true;
         }
         else
         {
            Sleep(param1.get(Sleep)).sleeping = true;
            Sleep(param1.get(Sleep)).ignoreOffscreenSleep = true;
            Character(param1.get(Character)).costumizable = false;
         }
         if(param3 != null)
         {
            param3(param1);
         }
         param1.add(new PlatformDepthCollider(-1));
         if(AppConfig.debug)
         {
            trace("   ---------------------------------");
            trace("   [ ... SFSceneEntity Created ... ]");
            trace("   ---------------------------------");
         }
      }
      
      public function createSFObjectEntity(param1:Group, param2:Entity = null) : Entity
      {
         return new Entity();
      }
   }
}

