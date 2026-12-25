package game.systems.specialAbility
{
   import ash.tools.ListIteratingSystem;
   import engine.ShellApi;
   import engine.util.Command;
   import flash.utils.Dictionary;
   import game.components.specialAbility.SpecialAbilityControl;
   import game.data.specialAbility.SpecialAbility;
   import game.data.specialAbility.SpecialAbilityData;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionChain;
   import game.ui.hud.Hud;
   import game.util.PlatformUtils;
   
   public class SpecialAbilityControlSystem extends ListIteratingSystem
   {
      
      private const TRIGGER_WINDOW:Number = 5;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      private const TRACKING_SPACE_BAR_TRIGGER:String = "TriggerSpaceBar";
      
      private const TRACKING_ACTION_BTN_TRIGGER:String = "TriggerActionBtn";
      
      private var _touchControls:Boolean = false;
      
      public function SpecialAbilityControlSystem()
      {
         super(SpecialAbilityNode,updateNode,null,nodeRemoved);
         super._defaultPriority = 2;
         _touchControls = PlatformUtils.isMobileOS;
      }
      
      private function nodeRemoved(param1:SpecialAbilityNode) : void
      {
         for each(var _loc2_:SpecialAbilityData in param1.specialControl.specials)
         {
            _loc2_.specialAbility.deactivate(param1);
         }
      }
      
      private function updateNode(param1:SpecialAbilityNode, param2:Number) : void
      {
         var _loc9_:SpecialAbilityData = null;
         var _loc3_:Boolean = false;
         var _loc5_:uint = 0;
         var _loc4_:Boolean = false;
         var _loc10_:ActionChain = null;
         var _loc6_:Dictionary = null;
         var _loc8_:* = 0;
         var _loc7_:SpecialAbilityControl = param1.specialControl;
         if(_loc7_ != null)
         {
            if(_loc7_._invalidate)
            {
               if(_loc7_.specials.length > 0)
               {
                  _loc3_ = param1.player != null;
                  _loc5_ = 0;
                  for(; _loc5_ < _loc7_.specials.length; _loc5_++)
                  {
                     _loc9_ = _loc7_.specials[_loc5_];
                     if(_loc9_.triggerable)
                     {
                        if(_loc7_.trigger)
                        {
                           _loc9_.activate = true;
                           if(_loc7_.userActivated)
                           {
                              userTriggered(param1,_loc9_);
                           }
                        }
                     }
                     if(_loc9_.removeFlag)
                     {
                        if(_loc9_.specialAbility)
                        {
                           if(_touchControls && _loc9_.useActionBtn && _loc3_)
                           {
                              removeActionButton(_loc7_,_loc9_);
                           }
                           _loc9_.specialAbility.removeSpecial(param1);
                        }
                        _loc7_.specials.splice(_loc5_,1);
                        _loc5_--;
                     }
                     else if(_loc9_._invalidate)
                     {
                        if(_loc9_.activate)
                        {
                           _loc4_ = false;
                           if(_loc9_.specialAbility == null)
                           {
                              try
                              {
                                 _loc9_.specialAbility = new _loc9_.specialClass();
                                 trace("SpecialAbilityControlSystem: ability: " + _loc9_.specialAbility);
                                 if(_loc9_.specialAbility)
                                 {
                                    _loc4_ = true;
                                 }
                              }
                              catch(error:Error)
                              {
                                 trace("ERROR :: SpecialAbilityControlSystem :: The special ability class " + _loc9_.specialClass + " is either null, doesn\'t exist, or isn\'t being added to a class manifest.");
                              }
                           }
                           if(_loc4_)
                           {
                              if(_touchControls && _loc9_.useActionBtn && _loc3_)
                              {
                                 addActionButton(_loc7_,_loc9_);
                              }
                              _loc9_.specialAbility.data = _loc9_;
                              _loc9_.specialAbility.init(param1);
                           }
                           if(_loc9_.actionsGroup)
                           {
                              _loc9_.actionsGroup.setupGroup(param1.owning.group);
                              _loc6_ = new Dictionary();
                              _loc6_["entity"] = param1.entity;
                              trace("SpecialAbilityControlSystem: has action chain");
                              if(_loc9_.id)
                              {
                                 _loc10_ = _loc9_.actionsGroup.getActionChain("before_actions_" + _loc9_.id,_loc6_);
                              }
                              else
                              {
                                 _loc10_ = _loc9_.actionsGroup.getActionChain("before_actions",_loc6_);
                              }
                           }
                           if(_loc9_.specialAbility)
                           {
                              if(_loc9_.triggerable)
                              {
                                 if(_loc7_.trigger)
                                 {
                                    if(_loc10_)
                                    {
                                       _loc10_.execute(Command.create(activateAbilityAfterActions,_loc9_,param1),param1);
                                       continue;
                                    }
                                    if(!_loc9_.specialAbility.suppressed)
                                    {
                                       _loc9_.specialAbility.activate(param1);
                                    }
                                 }
                              }
                              else
                              {
                                 if(_loc10_)
                                 {
                                    _loc10_.execute(Command.create(activateAbilityAfterActions,_loc9_,param1),param1);
                                    continue;
                                 }
                                 if(!_loc9_.specialAbility.suppressed)
                                 {
                                    _loc9_.specialAbility.activate(param1);
                                 }
                              }
                           }
                           else if(_loc10_)
                           {
                              _loc10_.execute();
                           }
                           if(_loc9_.specialAbility)
                           {
                              if((_loc9_.specialAbility as SpecialAbility).specialClassLoaded)
                              {
                                 (_loc9_.specialAbility as SpecialAbility).specialClassLoaded.addOnce(specialClassLoaded);
                              }
                              else
                              {
                                 _loc9_.fullyLoaded.dispatch(_loc9_);
                              }
                           }
                        }
                        else if(_loc9_.specialAbility)
                        {
                           _loc9_.specialAbility.deactivate(param1);
                        }
                        else
                        {
                           trace("ERROR::  SpecialAbilityControlSystem:: specialAbility shouldn\'t be null");
                        }
                        _loc9_._invalidate = false;
                     }
                  }
               }
               _loc7_.trigger = false;
               _loc7_._invalidate = false;
            }
         }
         if(_loc7_.specials.length > 0)
         {
            while(_loc8_ < _loc7_.specials.length)
            {
               _loc9_ = _loc7_.specials[_loc8_];
               if(_loc9_.isActive)
               {
                  _loc9_.specialAbility.update(param1,param2);
               }
               if(_loc9_.trackPending)
               {
                  trackTrigger(_loc9_,param2);
               }
               _loc8_++;
            }
         }
      }
      
      private function activateAbilityAfterActions(param1:ActionChain, param2:SpecialAbilityData, param3:SpecialAbilityNode) : void
      {
         if(!param2.specialAbility.suppressed)
         {
            param2.specialAbility.activate(param3);
         }
      }
      
      private function addActionButton(param1:SpecialAbilityControl, param2:SpecialAbilityData) : void
      {
         var _loc3_:Hud = super.group.getGroupById("hud") as Hud;
         if(_loc3_)
         {
            if(!param1.hasActionBtnUsers)
            {
               _loc3_.addActionButtonHandler(param1.onTrigger);
            }
            param1.addActionBtnUser(param2.type);
         }
      }
      
      private function removeActionButton(param1:SpecialAbilityControl, param2:SpecialAbilityData) : void
      {
         var _loc3_:Hud = null;
         param1.removeActionBtnUser(param2.type);
         if(!param1.hasActionBtnUsers)
         {
            _loc3_ = super.group.getGroupById("hud") as Hud;
            if(_loc3_)
            {
               _loc3_.removeActionButton();
            }
         }
      }
      
      private function userTriggered(param1:SpecialAbilityNode, param2:SpecialAbilityData) : void
      {
         if(param2.trackData != null)
         {
            param2.numTriggers++;
            param2.trackPending = true;
         }
      }
      
      private function trackTrigger(param1:SpecialAbilityData, param2:Number) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         param1.timeSinceTrigger += param2;
         if(param1.timeSinceTrigger > 5)
         {
            _loc3_ = PlatformUtils.isMobileOS ? "TriggerActionBtn" : "TriggerSpaceBar";
            if(param1.numTriggers > 1)
            {
               _loc4_ = String(param1.numTriggers);
            }
            if(param1.trackData.campaign)
            {
               _shellApi.adManager.track(param1.trackData.campaign,_loc3_,param1.trackData.choice,param1.trackData.subChoice,null,NaN,_loc4_);
            }
            else
            {
               _shellApi.track(_loc3_,param1.trackData.choice,param1.trackData.subChoice,null,null,NaN,_loc4_);
            }
            param1.numTriggers = 0;
            param1.timeSinceTrigger = 0;
            param1.trackPending = false;
         }
      }
      
      private function specialClassLoaded(param1:SpecialAbilityData) : void
      {
         param1.fullyLoaded.dispatch(param1);
      }
   }
}

