package game.systems.entity
{
   import ash.core.Component;
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import com.poptropica.AppConfig;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import game.components.entity.Parent;
   import game.components.entity.State;
   import game.components.entity.character.ColorSet;
   import game.components.entity.character.Profile;
   import game.components.entity.character.part.MetaPart;
   import game.components.entity.character.part.SkinPart;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineClip;
   import game.components.timeline.TimelineMaster;
   import game.data.StateData;
   import game.data.character.part.ColorAspectData;
   import game.data.character.part.ColorByPartData;
   import game.data.character.part.ColorableData;
   import game.data.character.part.PartMetaData;
   import game.data.character.part.PartMetaDataParser;
   import game.data.character.part.SkinPartId;
   import game.data.character.part.StateByPartData;
   import game.data.display.BitmapWrapper;
   import game.nodes.entity.SkinNode;
   import game.util.CharUtils;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.ProxyUtils;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class SkinSystem extends System
   {
      
      [Inject]
      public var _shellApi:ShellApi;
      
      protected var _nodes:NodeList;
      
      protected var _metaDataParser:PartMetaDataParser;
      
      protected var _dataPath:String = "entity/character/parts/";
      
      protected var _assetPath:String = "entity/character/";
      
      public var errorSignal:Signal;
      
      public var ignoreCameraScale:Boolean = false;
      
      public function SkinSystem()
      {
         super();
         super._defaultPriority = 92;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = param1.getNodeList(SkinNode);
         super.addToEngine(param1);
         _metaDataParser = new PartMetaDataParser();
         errorSignal = new Signal(String);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(SkinNode);
         _nodes = null;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:SkinNode = null;
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            updateNode(_loc2_,param1);
            _loc2_ = _loc2_.next;
         }
      }
      
      private function updateNode(param1:SkinNode, param2:Number) : void
      {
         var _loc5_:Boolean = false;
         var _loc9_:Boolean = false;
         var _loc3_:Entity = null;
         var _loc13_:Spatial = null;
         var _loc11_:Boolean = false;
         var _loc8_:Number = NaN;
         var _loc10_:Rectangle = null;
         var _loc6_:BitmapWrapper = null;
         var _loc7_:SkinPart = param1.skinPart;
         var _loc12_:MetaPart = param1.metaPart;
         var _loc4_:Display = param1.display;
         if(_loc7_._invalidate)
         {
            _loc7_._invalidate = false;
            updateSkinValue(param1);
         }
         if(_loc4_)
         {
            if(_loc7_.refreshDisplay)
            {
               if(_loc7_.isEmpty || _loc12_.nextData && _loc12_.nextData.asset == "none")
               {
                  _loc4_.empty();
                  _loc4_.disposeBitmaps();
               }
               else
               {
                  _loc4_.visible = !_loc7_.hidden;
                  if(_loc7_.reload)
                  {
                     loadAsset(param1);
                     _loc7_.reload = false;
                  }
               }
               _loc7_.refreshDisplay = false;
            }
            if(_loc4_.invalidate)
            {
               _loc5_ = true;
               if(!_loc7_.isEmpty && _loc12_.nextData != null)
               {
                  if(!_loc12_.nextData.ignoreTimelines)
                  {
                     if(_loc12_.nextData.convertAllTimelines)
                     {
                        _loc9_ = TimelineUtils.convertAllClips(_loc4_.displayObject,param1.entity,null,true) != null;
                     }
                     else
                     {
                        _loc9_ = TimelineUtils.convertFirstTimeline(_loc4_.displayObject,param1.entity) != null;
                     }
                     _loc5_ = !_loc9_;
                     if(PlatformUtils.isMobileOS && !_loc12_.nextData.ignoreBitmap && !param1.skin.ignoreBitmap)
                     {
                        _loc3_ = param1.entity.get(Parent).parent;
                        _loc13_ = _loc3_.get(Spatial);
                        if(_loc13_.scale < 1)
                        {
                           _loc11_ = DisplayUtils.hasInstances(DisplayObjectContainer(_loc4_.displayObject));
                           _loc8_ = _loc13_.scale * _shellApi.viewportScale;
                           if(_shellApi.camera && !ignoreCameraScale)
                           {
                              _loc8_ *= _shellApi.camera.scale;
                           }
                           _loc10_ = _loc4_.displayObject.getBounds(_loc4_.displayObject);
                           _loc10_.inflate(1,1);
                           if(!_loc9_ && !_loc11_)
                           {
                              _loc6_ = DisplayUtils.convertToBitmapSprite(_loc4_.displayObject,_loc10_,_loc8_,true);
                              if(_loc6_)
                              {
                                 if(_loc4_.bitmapWrapper)
                                 {
                                    _loc4_.bitmapWrapper.destroy();
                                 }
                                 _loc4_.bitmapWrapper = _loc6_;
                                 _loc4_.displayObject = _loc6_.sprite;
                              }
                           }
                           else
                           {
                              _loc4_.convertToBitmaps(_loc8_);
                           }
                        }
                     }
                  }
               }
               if(_loc5_)
               {
                  param1.entity.remove(Timeline);
                  param1.entity.remove(TimelineClip);
                  param1.entity.remove(TimelineMaster);
               }
               _loc12_.replace = true;
               _loc4_.invalidate = false;
            }
         }
         if(_loc12_.replace)
         {
            if(!_loc7_.isEmpty)
            {
               updateMetaData(param1);
            }
            else if(_loc12_.currentData)
            {
               updateMetaData(param1,true,false);
               _loc12_.currentData.reset();
            }
            _loc12_.replace = false;
            loadComplete(param1);
         }
      }
      
      private function updateSkinValue(param1:SkinNode) : void
      {
         var _loc6_:String = null;
         var _loc3_:ColorSet = null;
         var _loc4_:State = null;
         var _loc2_:SkinPart = param1.skinPart;
         var _loc5_:MetaPart = param1.metaPart;
         if(_loc5_.currentData)
         {
            if(_loc5_.nextData)
            {
               if(_loc5_.nextData.id == _loc2_.value)
               {
                  return;
               }
               if(DataUtils.validString(_loc5_.currentData.pendingId))
               {
                  if(_loc5_.currentData.pendingId == _loc2_.value)
                  {
                     return;
                  }
               }
            }
            else if(DataUtils.validString(_loc5_.currentData.pendingId))
            {
               if(_loc5_.currentData.pendingId == _loc2_.value)
               {
                  return;
               }
            }
            else if(_loc5_.currentData.id == _loc2_.value)
            {
               resetTimeline(param1);
               loadComplete(param1);
               return;
            }
         }
         if(_loc2_.isEmpty)
         {
            _loc2_.refreshDisplay = true;
            return;
         }
         if(_loc5_.hasPart)
         {
            if(_loc5_.currentData)
            {
               _loc5_.currentData.pendingId = _loc2_.value;
            }
            _loc2_.reload = true;
            _loc2_.refreshDisplay = false;
            _loc6_ = _shellApi.dataPrefix + _dataPath + _loc5_.type + "/" + _loc2_.value + ".xml";
            if(AppConfig.loadMissingPartsFromServer && PlatformUtils.isMobileOS)
            {
               _shellApi.loadFileWithServerFallback(_loc6_,onDataLoaded,_loc2_.value,_loc5_,_loc2_,_loc6_,param1.entity);
            }
            else
            {
               _shellApi.loadFile(_loc6_,onDataLoaded,_loc2_.value,_loc5_,_loc2_,_loc6_,param1.entity);
            }
         }
         else
         {
            _loc3_ = param1.colorSet;
            _loc4_ = param1.entity.get(State);
            if(!_loc5_.currentData)
            {
               _loc5_.currentData = _loc5_.nextData;
               _loc5_.nextData = null;
               if(_loc3_)
               {
                  applyMetaDataToColor(param1,_loc3_);
               }
               if(_loc4_)
               {
                  applyMetaDataToState(param1,_loc4_);
               }
            }
            if(_loc3_)
            {
               _loc3_.setColorAspect(_loc2_.value,_loc2_.id);
            }
            if(_loc4_)
            {
               _loc4_.setState(_loc2_.id,_loc2_.value);
            }
            saveLook(param1);
         }
      }
      
      private function resetTimeline(param1:SkinNode) : void
      {
         if(param1.metaPart.hasPart)
         {
            TimelineUtils.resetAll(param1.entity);
         }
      }
      
      public function onDataLoaded(param1:XML, param2:String, param3:MetaPart, param4:SkinPart, param5:String, param6:Entity) : void
      {
         var _loc7_:PartMetaData = null;
         var _loc8_:String = null;
         try
         {
            if(param1 == null)
            {
               _loc8_ = " SkinSystem :: Part XML not found at : " + param5;
               throw new Error(_loc8_);
            }
            _loc7_ = _metaDataParser.parseMetaData(param1,param2);
            if(!AppConfig.mobile && !isNaN(_loc7_.campaignID) && EntityUtils.getParent(param6).get(Profile) != null && ProxyUtils.as2lso.data.currentcampaigns && AppConfig.adsFromCMS)
            {
               trace("Check expiring part for campaign ID: " + _loc7_.campaignID);
               if(ProxyUtils.as2lso.data.currentcampaigns.indexOf(String(_loc7_.campaignID)) == -1)
               {
                  trace("Expiring part: remove expired item: " + param2);
                  param4.setValue(SkinUtils.getDefaultPart(param4.id),true);
                  return;
               }
               trace("Expiring part: item still active: " + param2);
            }
            if(param3.currentData)
            {
               if(DataUtils.validString(param3.currentData.pendingId))
               {
                  if(_loc7_.id != param3.currentData.pendingId)
                  {
                     trace("WARNING :: SkinSystem :: onDataLoaded : xml loaded out of order, part id: " + _loc7_.id + " not the same as pendingId: " + param3.currentData.pendingId);
                     return;
                  }
               }
            }
            param3.nextData = _loc7_;
            param4.refreshDisplay = true;
         }
         catch(e:Error)
         {
            "SkinSystem : onDataLoaded : xml for part not found, error: " + e;
            param4.reload = false;
            if(param4.revertValue())
            {
               if(param4.value == "empty" && SkinUtils.PARTS_REQUIRED.indexOf(param4.id) != -1)
               {
                  trace("SkinSystem :: onDataLoaded : attempting to revert to \'empty\' for a require part, reload with a default part.");
                  param4.setValue(SkinUtils.getDefaultPart(param4.id),true);
                  return;
               }
               trace("SkinSystem :: onDataLoaded : leave skinPart with current value.");
               param4._invalidate = false;
               param4.loaded.dispatch(param4);
            }
            else if(param3.currentData != null)
            {
               trace("SkinSystem :: onDataLoaded : set skinPart value back to current value, does not require a reload.");
               param4.setValue(param3.currentData.id,true);
               param4._invalidate = false;
               param4.loaded.dispatch(param4);
            }
            else
            {
               trace("SkinSystem :: onDataLoaded : there is no current value, reload with a default part.");
               param4.setValue(SkinUtils.getDefaultPart(param4.id),true);
            }
         }
      }
      
      private function loadComplete(param1:SkinNode) : void
      {
         saveLook(param1);
         param1.skinPart.loaded.dispatch(param1.skinPart);
      }
      
      private function saveLook(param1:SkinNode) : void
      {
         var _loc2_:Entity = null;
         if(param1.skinPart.saveValue)
         {
            _loc2_ = EntityUtils.getParent(param1.entity);
            if(_loc2_)
            {
               SkinUtils.saveLook(_loc2_);
            }
            param1.skinPart.saveComplete();
         }
      }
      
      private function loadAsset(param1:SkinNode) : void
      {
         var _loc3_:String = null;
         var _loc2_:MetaPart = param1.metaPart;
         if(_loc2_.nextData != null)
         {
            _loc3_ = _shellApi.assetPrefix + _assetPath + _loc2_.nextData.partId + "/" + _loc2_.nextData.asset + ".swf";
            if(AppConfig.loadMissingPartsFromServer && PlatformUtils.isMobileOS)
            {
               _shellApi.loadFileWithServerFallback(_loc3_,onAssetLoaded,param1.entity,_loc3_);
            }
            else
            {
               _shellApi.loadFile(_loc3_,onAssetLoaded,param1.entity,_loc3_);
            }
         }
      }
      
      private function onAssetLoaded(param1:MovieClip, param2:Entity, param3:String) : void
      {
         var _loc5_:Display = null;
         var _loc6_:String = null;
         var _loc4_:SkinPart = null;
         try
         {
            if(param1 == null)
            {
               _loc6_ = " PartSystem :: Part asset not found at : " + param3;
               throw new Error(_loc6_);
            }
            _loc5_ = Display(param2.get(Display));
            param1.x = _loc5_.displayObject.x;
            param1.y = _loc5_.displayObject.y;
            _loc5_.swapDisplayObject(param1);
            _loc5_.displayObject.mouseEnabled = false;
            _loc5_.displayObject.mouseChildren = false;
         }
         catch(e:Error)
         {
            trace(e);
            _loc4_ = param2.get(SkinPart);
            if(_loc4_)
            {
               _loc4_.loaded.dispatch(_loc4_);
               if(errorSignal)
               {
                  if(errorSignal.numListeners > 0)
                  {
                     errorSignal.dispatch("Missing " + _loc4_.value + ".swf of type: " + _loc4_.id + " with url: " + param3);
                  }
               }
            }
            else if(errorSignal)
            {
               if(errorSignal.numListeners > 0)
               {
                  errorSignal.dispatch("Missing SkinPart component, Entity has likely already been removed by time handler is called.");
               }
            }
         }
      }
      
      private function updateMetaData(param1:SkinNode, param2:Boolean = true, param3:Boolean = true) : void
      {
         var _loc12_:SkinPart = null;
         var _loc14_:Entity = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc13_:Component = null;
         var _loc4_:Class = null;
         var _loc10_:Entity = null;
         var _loc5_:* = null;
         var _loc11_:MetaPart = null;
         var _loc7_:Component = null;
         var _loc16_:State = null;
         var _loc9_:PartMetaData = param1.metaPart.currentData;
         var _loc15_:ColorSet = param1.entity.get(ColorSet);
         if(param2)
         {
            if(_loc9_)
            {
               if(_loc9_.hiddenParts)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _loc9_.hiddenParts.length)
                  {
                     _loc10_ = param1.skin.getSkinPartEntity(_loc9_.hiddenParts[_loc6_]);
                     if(_loc10_ != null)
                     {
                        _loc12_ = _loc10_.get(SkinPart);
                        _loc12_.hidden = false;
                        _loc12_.refreshDisplay = true;
                        _loc11_ = _loc10_.get(MetaPart);
                        if(_loc11_)
                        {
                           if(_loc11_.currentData)
                           {
                              if(_loc11_.currentData.hiddenParts)
                              {
                                 _loc8_ = 0;
                                 while(_loc8_ < _loc11_.currentData.hiddenParts.length)
                                 {
                                    _loc10_ = param1.skin.getSkinPartEntity(_loc11_.currentData.hiddenParts[_loc8_]);
                                    if(_loc10_ != null)
                                    {
                                       _loc12_ = _loc10_.get(SkinPart);
                                       _loc12_.hidden = true;
                                       _loc12_.refreshDisplay = true;
                                    }
                                    _loc8_++;
                                 }
                              }
                           }
                        }
                     }
                     _loc6_++;
                  }
               }
               if(_loc9_.components)
               {
                  _loc6_ = _loc9_.components.length - 1;
                  while(_loc6_ >= 0)
                  {
                     _loc13_ = _loc9_.components[_loc6_];
                     _loc4_ = ClassUtils.getClassByObject(_loc13_);
                     param1.entity.remove(_loc4_);
                     _loc6_--;
                  }
               }
               if(_loc9_.special)
               {
                  _loc14_ = param1.entity.get(Parent).parent;
                  CharUtils.removeSpecialAbility(_loc14_,_loc9_.special);
               }
               if(_loc15_)
               {
                  removeMetaDataToColor(param1,_loc15_);
               }
            }
         }
         if(param3)
         {
            param1.metaPart.currentData = param1.metaPart.nextData;
            param1.metaPart.nextData = null;
            _loc9_ = param1.metaPart.currentData;
            if(_loc9_ == null)
            {
               return;
            }
            if(_loc9_.id != "empty")
            {
               if(_loc9_.hiddenParts)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _loc9_.hiddenParts.length)
                  {
                     _loc10_ = param1.skin.getSkinPartEntity(_loc9_.hiddenParts[_loc6_]);
                     if(_loc10_ != null)
                     {
                        _loc12_ = _loc10_.get(SkinPart);
                        _loc12_.hidden = true;
                        _loc12_.refreshDisplay = true;
                        _loc11_ = _loc10_.get(MetaPart);
                        if(_loc11_)
                        {
                           if(_loc11_.currentData)
                           {
                              if(_loc11_.currentData.hiddenParts)
                              {
                                 _loc8_ = 0;
                                 while(_loc8_ < _loc11_.currentData.hiddenParts.length)
                                 {
                                    if(_loc9_.hiddenParts.indexOf(_loc11_.currentData.hiddenParts[_loc8_]) == -1)
                                    {
                                       _loc10_ = param1.skin.getSkinPartEntity(_loc11_.currentData.hiddenParts[_loc8_]);
                                       if(_loc10_ != null)
                                       {
                                          _loc12_ = _loc10_.get(SkinPart);
                                          _loc12_.hidden = false;
                                          _loc12_.refreshDisplay = true;
                                       }
                                    }
                                    _loc8_++;
                                 }
                              }
                           }
                        }
                     }
                     _loc6_++;
                  }
               }
               if(_loc9_.components)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _loc9_.components.length)
                  {
                     _loc7_ = _loc9_.components[_loc6_];
                     if(_loc7_)
                     {
                        param1.entity.add(_loc7_);
                     }
                     _loc6_++;
                  }
               }
               if(param1.skin.allowSpecialAbilities)
               {
                  if(_loc9_.special)
                  {
                     if(!_loc14_)
                     {
                        _loc14_ = param1.entity.get(Parent).parent;
                     }
                     if(_loc9_.special.isValidIsland(super.group.shellApi.island))
                     {
                        CharUtils.addSpecialAbility(_loc14_,_loc9_.special,true);
                     }
                  }
               }
               if(_loc15_)
               {
                  applyMetaDataToColor(param1,_loc15_);
               }
               _loc16_ = param1.entity.get(State);
               if(_loc16_)
               {
                  applyMetaDataToState(param1,_loc16_);
               }
            }
         }
      }
      
      private function removeMetaDataToColor(param1:SkinNode, param2:ColorSet) : void
      {
         var _loc5_:ColorAspectData = null;
         var _loc3_:int = 0;
         var _loc4_:SkinPartId = new SkinPartId(param1.metaPart.currentData.partId,param1.metaPart.currentData.id);
         if(param2.colorAspects.length > 0)
         {
            _loc3_ = param2.colorAspects.length - 1;
            _loc3_;
            while(_loc3_ >= 0)
            {
               _loc5_ = param2.colorAspects[_loc3_];
               if(_loc5_.skinPartId.equals(_loc4_))
               {
                  _loc5_.remove();
               }
               _loc3_--;
            }
         }
      }
      
      private function applyMetaDataToColor(param1:SkinNode, param2:ColorSet) : void
      {
         var _loc14_:Entity = null;
         var _loc6_:ColorableData = null;
         var _loc15_:ColorAspectData = null;
         var _loc5_:ColorAspectData = null;
         var _loc11_:ColorAspectData = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc16_:ColorAspectData = null;
         var _loc9_:ColorByPartData = null;
         var _loc13_:ColorSet = null;
         var _loc3_:ColorByPartData = null;
         var _loc4_:ColorSet = null;
         param2.invalidate = true;
         var _loc10_:PartMetaData = param1.metaPart.currentData;
         var _loc12_:SkinPartId = new SkinPartId(_loc10_.partId,_loc10_.id);
         param2.colorableClips.length = 0;
         if(_loc10_.colorables)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc10_.colorables.length)
            {
               _loc6_ = _loc10_.colorables[_loc7_];
               param2.colorableClips.push(_loc6_);
               _loc7_++;
            }
         }
         if(_loc10_.colorAspects)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc10_.colorAspects.length)
            {
               _loc16_ = _loc10_.colorAspects[_loc7_];
               param2.addColorAspect(_loc12_.clone(),_loc16_.id,_loc16_.value);
               _loc7_++;
            }
         }
         if(_loc10_.retrieveColors)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc10_.retrieveColors.length)
            {
               _loc9_ = _loc10_.retrieveColors[_loc7_];
               _loc14_ = param1.skin.getSkinPartEntity(_loc9_.partId);
               if(_loc14_ != null)
               {
                  _loc13_ = _loc14_.get(ColorSet) as ColorSet;
                  if(DataUtils.validString(_loc9_.partColorId))
                  {
                     _loc11_ = _loc13_.getColorAspect(_loc9_.partColorId);
                  }
                  else
                  {
                     _loc11_ = _loc13_.getColorAspectLast();
                  }
                  if(_loc11_)
                  {
                     if(DataUtils.validString(_loc9_.colorId))
                     {
                        _loc15_ = param2.getColorAspect(_loc9_.colorId);
                     }
                     if(_loc15_ == null)
                     {
                        _loc15_ = param2.addColorAspect(new SkinPartId(_loc9_.partId),_loc11_.id);
                     }
                     _loc15_.parentColor = _loc11_;
                     _loc15_.invalidate = true;
                  }
               }
               _loc7_++;
            }
         }
         if(_loc10_.applyColors)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc10_.applyColors.length)
            {
               _loc3_ = _loc10_.applyColors[_loc7_];
               if(DataUtils.validString(_loc3_.colorId))
               {
                  _loc15_ = param2.getColorAspect(_loc3_.colorId);
               }
               else
               {
                  _loc15_ = param2.getColorAspectLast();
               }
               if(_loc15_ == null)
               {
                  _loc15_ = param2.addColorAspect(_loc12_.clone(),_loc3_.colorId);
               }
               _loc14_ = param1.skin.getSkinPartEntity(_loc3_.partId);
               if(_loc14_ != null)
               {
                  _loc4_ = _loc14_.get(ColorSet) as ColorSet;
                  if(DataUtils.validString(_loc3_.partColorId))
                  {
                     _loc5_ = _loc4_.getColorAspect(_loc3_.partColorId);
                     if(_loc5_ == null)
                     {
                        _loc5_ = _loc4_.addColorAspect(_loc12_.clone(),_loc3_.partColorId);
                     }
                  }
                  else
                  {
                     _loc5_ = _loc4_.getColorAspectLast();
                     if(!_loc5_)
                     {
                        _loc5_ = _loc4_.addColorAspect(_loc12_.clone());
                     }
                  }
                  _loc15_.addChildColor(_loc5_);
                  _loc5_.invalidate = true;
               }
               _loc7_++;
            }
         }
      }
      
      private function applyMetaDataToState(param1:SkinNode, param2:State) : void
      {
         var _loc6_:StateData = null;
         var _loc5_:StateByPartData = null;
         var _loc8_:State = null;
         var _loc4_:StateData = null;
         var _loc9_:Entity = null;
         var _loc7_:int = 0;
         var _loc3_:PartMetaData = param1.metaPart.currentData;
         if(_loc3_.state)
         {
            _loc6_ = param2.addStateData(_loc3_.state);
            if(_loc3_.applyStates)
            {
               _loc7_ = 0;
               while(_loc7_ < _loc3_.applyStates.length)
               {
                  _loc5_ = _loc3_.applyStates[_loc7_];
                  _loc9_ = param1.skin.getSkinPartEntity(_loc5_.partId);
                  if(_loc9_ != null)
                  {
                     _loc8_ = _loc9_.get(State);
                     if(!_loc8_)
                     {
                        _loc8_ = new State();
                        _loc9_.add(_loc8_);
                     }
                     _loc4_ = _loc8_.getState(_loc5_.partStateId);
                     if(_loc4_ == null)
                     {
                        _loc4_ = _loc8_.addState(_loc5_.partStateId);
                     }
                     _loc6_.addChildState(_loc4_);
                     _loc4_.value = _loc6_.value;
                     _loc8_.invalidate = true;
                  }
                  _loc7_++;
               }
            }
         }
      }
   }
}

