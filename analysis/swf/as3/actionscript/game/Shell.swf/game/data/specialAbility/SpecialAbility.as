package game.data.specialAbility
{
   import ash.core.Component;
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import engine.managers.SoundManager;
   import flash.display.MovieClip;
   import flash.filters.GlowFilter;
   import flash.net.SharedObject;
   import flash.utils.Dictionary;
   import game.data.ParamData;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.ActionsGroup;
   import game.systems.actionChain.ActionChain;
   import game.util.ClassUtils;
   import game.util.PlatformUtils;
   import game.util.SkinUtils;
   import org.osflash.signals.Signal;
   
   public class SpecialAbility extends Group
   {
      
      public var _id:Number = 0;
      
      public var _campaignId:Number = 0;
      
      public var data:SpecialAbilityData;
      
      public var suppressed:Boolean = false;
      
      protected var components:Array;
      
      protected var entity:Entity;
      
      protected var group:Group;
      
      protected var theNode:SpecialAbilityNode;
      
      public var specialClassLoaded:Signal;
      
      public var specialClicked:Signal;
      
      public function SpecialAbility()
      {
         super();
         super.id = "specialAbilityGroup";
         components = [];
      }
      
      public function init(param1:SpecialAbilityNode) : void
      {
         if(SkinUtils.getLook(param1.entity,false) == null)
         {
            suppressed = true;
         }
         else
         {
            this.entity = param1.entity;
            this.group = param1.owning.group;
            this.group.addChildGroup(this);
            super.shellApi = param1.owning.group.shellApi;
            this.theNode = param1;
            setPropsFromParams();
            if(PlatformUtils.inBrowser && this.data.id && this.data.id.indexOf("limited") == 0)
            {
               checkExpired();
            }
         }
      }
      
      private function setPropsFromParams() : void
      {
         var _loc4_:int = 0;
         var _loc3_:ParamData = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:Number = NaN;
         var _loc1_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:Vector.<ParamData> = this.data.params.params;
         var _loc2_:int = int(_loc6_.length);
         _loc4_ = 0;
         while(_loc4_ != _loc2_)
         {
            _loc3_ = _loc6_[_loc4_];
            _loc7_ = String(_loc3_.value);
            _loc8_ = "_" + _loc3_.id;
            trace("special ability property id: " + _loc8_ + " value: " + _loc3_.value);
            try
            {
               _loc9_ = Number(_loc7_);
               if(_loc7_.toLowerCase() == "true")
               {
                  this[_loc8_] = true;
               }
               else if(_loc7_.toLowerCase() == "false")
               {
                  this[_loc8_] = false;
               }
               else if(isNaN(_loc9_))
               {
                  if(_loc7_.indexOf(",") != -1)
                  {
                     _loc1_ = _loc7_.split(",");
                     _loc5_ = _loc1_.lenghth - 1;
                     while(_loc5_ != -1)
                     {
                        _loc9_ = Number(_loc1_[_loc5_]);
                        if(!isNaN(_loc9_))
                        {
                           _loc1_[_loc5_] = _loc9_;
                        }
                        _loc5_--;
                     }
                     this[_loc8_] = _loc1_;
                  }
                  else if(_loc7_.indexOf("game.") == 0)
                  {
                     this[_loc8_] = ClassUtils.getClassByName(_loc7_);
                  }
                  else
                  {
                     this[_loc8_] = _loc7_;
                  }
               }
               else
               {
                  this[_loc8_] = _loc9_;
               }
            }
            catch(e:Error)
            {
               trace("special ability public property " + _loc8_ + " does not exist in class!");
            }
            _loc4_++;
         }
      }
      
      private function checkExpired() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:String = null;
         var _loc1_:SharedObject = null;
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         if(_campaignId != 0)
         {
            _id = _campaignId;
         }
         if(_id == 0)
         {
            trace("SpecialAbility: missing id param for " + this.data.id);
            suppressed = true;
         }
         else
         {
            _loc2_ = false;
            _loc3_ = String(_id);
            _loc1_ = SharedObject.getLocal("Char","/");
            _loc1_.objectEncoding = 0;
            _loc5_ = _loc1_.data.currentcampaigns;
            trace("SpecialAbility: active campaigns: " + _loc5_);
            if(_loc5_ == null)
            {
               _loc2_ = true;
            }
            else
            {
               _loc4_ = _loc5_.length - 1;
               while(_loc4_ != -1)
               {
                  if(String(_loc5_[_loc4_]) == _loc3_)
                  {
                     _loc2_ = true;
                     break;
                  }
                  _loc4_--;
               }
            }
            if(!_loc2_)
            {
               trace("SpecialAbility: remove " + this.data.id);
               super.shellApi.specialAbilityManager.removeSpecialAbility(super.shellApi.player,this.data.id);
               suppressed = true;
            }
         }
      }
      
      public function activate(param1:SpecialAbilityNode) : void
      {
      }
      
      protected function setActive(param1:Boolean = false) : void
      {
         if(data)
         {
            data.isActive = param1;
         }
      }
      
      public function update(param1:SpecialAbilityNode, param2:Number) : void
      {
      }
      
      protected function actionCall(param1:String = "after_actions", param2:Dictionary = null, param3:Function = null) : Boolean
      {
         var _loc5_:ActionChain = null;
         if(data.id)
         {
            param1 += "_" + data.id;
         }
         var _loc4_:ActionsGroup = this.data.actionsGroup;
         if(_loc4_)
         {
            _loc5_ = _loc4_.getActionChain(param1,param2);
            if(_loc5_)
            {
               _loc5_.execute(param3,theNode);
               return true;
            }
         }
         trace("Special Ability:: Could not find action chain specified as " + param1);
         return false;
      }
      
      protected function addComponentsTo(param1:Entity) : void
      {
      }
      
      protected function cacheSound(param1:String) : void
      {
         var _loc3_:Boolean = AppConfig.loadMissingPartsFromServer && PlatformUtils.isMobileOS;
         var _loc2_:SoundManager = super.shellApi.getManager(SoundManager) as SoundManager;
         _loc2_.cache(param1,_loc3_);
      }
      
      protected function loadData(param1:String, param2:Function = null) : void
      {
         if(AppConfig.loadMissingPartsFromServer && PlatformUtils.isMobileOS)
         {
            super.shellApi.loadFileWithServerFallback(super.shellApi.dataPrefix + param1,param2);
         }
         else
         {
            super.shellApi.loadFile(super.shellApi.dataPrefix + param1,param2);
         }
      }
      
      protected function loadAsset(param1:String, param2:Function = null, ... rest) : void
      {
         var _loc4_:Function = null;
         if(AppConfig.loadMissingPartsFromServer && PlatformUtils.isMobileOS)
         {
            _loc4_ = super.shellApi.loadFileWithServerFallback;
         }
         else
         {
            _loc4_ = super.shellApi.loadFile;
         }
         switch(int(rest.length))
         {
            case 0:
               _loc4_(super.shellApi.assetPrefix + param1,param2);
               break;
            case 1:
               _loc4_(super.shellApi.assetPrefix + param1,param2,rest[0]);
               break;
            case 2:
               _loc4_(super.shellApi.assetPrefix + param1,param2,rest[0],rest[1]);
               break;
            case 3:
               _loc4_(super.shellApi.assetPrefix + param1,param2,rest[0],rest[1],rest[2]);
         }
      }
      
      protected function loadAssets(param1:Array, param2:Function = null, ... rest) : void
      {
         var _loc6_:int = 0;
         var _loc5_:Function = null;
         var _loc4_:Array = param1.slice();
         _loc6_ = _loc4_.length - 1;
         while(_loc6_ != -1)
         {
            _loc4_[_loc6_] = super.shellApi.assetPrefix + _loc4_[_loc6_];
            _loc6_--;
         }
         if(AppConfig.loadMissingPartsFromServer && PlatformUtils.isMobileOS)
         {
            _loc5_ = super.shellApi.loadFilesWithServerFallback;
         }
         else
         {
            _loc5_ = super.shellApi.loadFiles;
         }
         switch(int(rest.length))
         {
            case 0:
               _loc5_(_loc4_,param2);
               break;
            case 1:
               _loc5_(_loc4_,param2,rest[0]);
               break;
            case 2:
               _loc5_(_loc4_,param2,rest[0],rest[1]);
               break;
            case 3:
               _loc5_(_loc4_,param2,rest[0],rest[1],rest[2]);
         }
      }
      
      protected function loadAssetsReturn(param1:Array, param2:Function = null, ... rest) : void
      {
         var _loc6_:int = 0;
         var _loc5_:Function = null;
         var _loc4_:Array = param1.slice();
         _loc6_ = _loc4_.length - 1;
         while(_loc6_ != -1)
         {
            _loc4_[_loc6_] = super.shellApi.assetPrefix + _loc4_[_loc6_];
            _loc6_--;
         }
         if(AppConfig.loadMissingPartsFromServer && PlatformUtils.isMobileOS)
         {
            _loc5_ = super.shellApi.loadFilesReturnWithServerFallback;
         }
         else
         {
            _loc5_ = super.shellApi.loadFilesReturn;
         }
         switch(int(rest.length))
         {
            case 0:
               _loc5_(_loc4_,param2);
               break;
            case 1:
               _loc5_(_loc4_,param2,rest[0]);
               break;
            case 2:
               _loc5_(_loc4_,param2,rest[0],rest[1]);
               break;
            case 3:
               _loc5_(_loc4_,param2,rest[0],rest[1],rest[2]);
         }
      }
      
      public function deactivate(param1:SpecialAbilityNode) : void
      {
      }
      
      public function removeSpecial(param1:SpecialAbilityNode) : void
      {
         if(data.actionsGroup)
         {
            this.data.actionsGroup.revertAllChains();
         }
         deactivate(param1);
         removeComponents(param1.entity);
      }
      
      protected function removeComponents(param1:Entity) : void
      {
         var _loc2_:Component = null;
         var _loc3_:Class = null;
         var _loc4_:Number = NaN;
         if(components != null)
         {
            _loc4_ = 0;
            while(_loc4_ < components.length)
            {
               _loc3_ = components[_loc4_];
               _loc2_ = param1.get(_loc3_);
               if(_loc2_ != null)
               {
                  if(_loc2_.nodesAddedTo <= 1)
                  {
                     param1.remove(_loc3_);
                  }
               }
               _loc4_++;
            }
         }
      }
      
      public function makeContentClickable() : void
      {
         specialClicked = new Signal(SpecialAbilityData);
         var _loc1_:Interaction = InteractionCreator.addToEntity(data.entity,["click","over","out"]);
         _loc1_.click.add(clickedContent);
         if(!PlatformUtils.isMobileOS)
         {
            _loc1_.over.add(hoverContent);
            _loc1_.out.add(outContent);
         }
      }
      
      private function clickedContent(param1:Entity) : void
      {
         specialClicked.dispatch(data);
      }
      
      private function hoverContent(param1:Entity) : void
      {
         var _loc2_:MovieClip = param1.get(Display).displayObject as MovieClip;
         _loc2_.filters = [new GlowFilter(16777215,1,10,10,2,1)];
      }
      
      private function outContent(param1:Entity) : void
      {
         var _loc2_:MovieClip = param1.get(Display).displayObject as MovieClip;
         _loc2_.filters = [];
      }
   }
}

