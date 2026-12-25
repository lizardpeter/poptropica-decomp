_global.$createTweenController = function()
{
   var _loc3_ = _root.createEmptyMovieClip("__tweenController__", 123432);
   _loc3_.$_tweenPropList = new Array();
   _loc3_.$_tTime = getTimer();
   _loc3_.onEnterFrame = _global.$updateTweens;
};
ASSetPropFlags(_global, "$createTweenController", 1, 0);
_global.$removeTweenController = function()
{
   delete _root.__tweenController__.$_tweenPropList;
   delete _root.__tweenController__.$_tTime;
   delete _root.__tweenController__.onEnterFrame;
   _root.__tweenController__.removeMovieClip();
};
ASSetPropFlags(_global, "$removeTweenController", 1, 0);
_global.$addTween = function(mtarget, prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2, extras) /*: 35 5 6 13 29 28 10 30 33 31 34 */
{
   if(timeSeconds == undefined)
   {
      timeSeconds = 0;
   }
   if(animType == undefined || animType == "")
   {
      animType = "easeOutExpo";
   }
   if(delay == undefined)
   {
      delay = 0;
   }
   if(typeof prop == "string")
   {
      _loc7_ = [prop];
      _loc11_ = [mtarget[prop]];
      _loc9_ = [propDest];
   }
   else
   {
      _loc7_ = [];
      _loc11_ = [];
      _loc9_ = [];
      for(var _loc32_ in prop)
      {
         _loc11_.push(mtarget[prop[_loc32_]]);
      }
      for(var _loc32_ in prop)
      {
         _loc7_.push(prop[_loc32_]);
      }
      for(var _loc32_ in propDest)
      {
         _loc9_.push(propDest[_loc32_]);
      }
   }
   var _loc12_ = false;
   if(_root.__tweenController__ == undefined)
   {
      _global.$createTweenController();
   }
   var _loc4_ = _root.__tweenController__.$_tweenPropList;
   var _loc8_ = _root.__tweenController__.$_tTime;
   for(var _loc32_ in _loc11_)
   {
      if(_loc9_[_loc32_] != undefined && !mtarget.$_isTweenLocked)
      {
         if(mtarget.$_tweenCount > 0)
         {
            for(_loc3_ = 0; _loc3_ < _loc4_.length; _loc3_++)
            {
               if(_loc4_[_loc3_]._targ == mtarget && _loc4_[_loc3_]._prop == _loc7_[_loc32_])
               {
                  if(_loc8_ + delay * 1000 < _loc4_[_loc3_]._timeDest)
                  {
                     _loc4_.splice(_loc3_, 1);
                     _loc3_--;
                     mtarget.$_tweenCount--;
                  }
               }
            }
         }
         _loc4_.push({_prop: _loc7_[_loc32_], _targ: mtarget, _propStart: undefined, _propDest: _loc9_[_loc32_], _timeStart: _loc8_, _timeDest: _loc8_ + timeSeconds * 1000, _animType: animType, _extra1: extra1, _extra2: extra2, _extras: extras, _delay: delay, _isPaused: false, _timePaused: 0, _callback: _loc12_ ? undefined : callback});
         mtarget.$_tweenCount = mtarget.$_tweenCount > 0 ? mtarget.$_tweenCount + 1 : 1;
         _loc12_ = true;
      }
   }
   ASSetPropFlags(mtarget, "$_tweenCount", 1, 0);
};
ASSetPropFlags(_global, "$addTween", 1, 0);
_global.$updateTweens = function() /*: 20 */
{
   var _loc8_ = this.$_tTime = getTimer();
   for(var _loc6_ = 0; _loc6_ < this.$_tweenPropList.length; _loc6_++)
   {
      _loc3_ = this.$_tweenPropList[_loc6_];
      if(_loc3_._targ.toString() == undefined)
      {
         this.$_tweenPropList.splice(_loc6_, 1);
         _loc6_--;
      }
      else if(_loc3_._timeStart + _loc3_._delay * 1000 <= _loc8_ && !_loc3_._isPaused)
      {
         if(_loc3_._propStart == undefined)
         {
            if(_loc3_._prop.substr(0, 10) == "__special_")
            {
               if(_loc3_._prop == "__special_mc_frame__")
               {
                  _loc3_._propStart = _loc3_._targ._currentframe;
               }
               else if(_loc3_._prop == "__special_mc_ra__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().ra;
               }
               else if(_loc3_._prop == "__special_mc_rb__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().rb;
               }
               else if(_loc3_._prop == "__special_mc_ga__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().ga;
               }
               else if(_loc3_._prop == "__special_mc_gb__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().gb;
               }
               else if(_loc3_._prop == "__special_mc_ba__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().ba;
               }
               else if(_loc3_._prop == "__special_mc_bb__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().bb;
               }
               else if(_loc3_._prop == "__special_mc_aa__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().aa;
               }
               else if(_loc3_._prop == "__special_mc_ab__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().ab;
               }
               else if(_loc3_._prop == "__special_text_r__")
               {
                  _loc3_._propStart = _loc3_._targ.textColor >> 16;
               }
               else if(_loc3_._prop == "__special_text_g__")
               {
                  _loc3_._propStart = (_loc3_._targ.textColor & 65280) >> 8;
               }
               else if(_loc3_._prop == "__special_text_b__")
               {
                  _loc3_._propStart = _loc3_._targ.textColor & 255;
               }
               else if(_loc3_._prop == "__special_sound_volume__")
               {
                  _loc3_._propStart = _loc3_._targ.getVolume();
               }
               else if(_loc3_._prop == "__special_sound_pan__")
               {
                  _loc3_._propStart = _loc3_._targ.getPan();
               }
               else if(_loc3_._prop == "__special_bst_t__")
               {
                  _loc3_._propStart = 0;
                  _loc3_._extras.__special_bst_ix__ = _loc3_._targ._x;
                  _loc3_._extras.__special_bst_iy__ = _loc3_._targ._y;
               }
               else if(_loc3_._prop == "__special_blur_x__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BlurFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurX;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_blur_y__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BlurFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurY;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_glow_color__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].color;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 16777215;
                  }
               }
               else if(_loc3_._prop == "__special_glow_alpha__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].alpha;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else if(_loc3_._prop == "__special_glow_blurX__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurX;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_glow_blurY__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurY;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_glow_strength__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].strength;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_distance__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].distance;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_angle__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].angle;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 45;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_highlightColor__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].highlightColor;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 16777215;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_highlightAlpha__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].highlightAlpha;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_shadowColor__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].shadowColor;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_shadowAlpha__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].shadowAlpha;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_blurX__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurX;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_blurY__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurY;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_strength__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].strength;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else
               {
                  _loc3_._propStart = _loc3_._targ[_loc3_._prop];
               }
            }
            else
            {
               _loc3_._propStart = _loc3_._targ[_loc3_._prop];
            }
         }
         _loc10_ = _loc3_._timeDest + _loc3_._delay * 1000;
         if(_loc10_ <= _loc8_)
         {
            _loc4_ = _loc3_._propDest;
         }
         else
         {
            _loc4_ = _global.findTweenValue(_loc3_._propStart, _loc3_._propDest, _loc3_._timeStart, _loc8_ - _loc3_._delay * 1000, _loc3_._timeDest, _loc3_._animType, _loc3_._extra1, _loc3_._extra2);
         }
         _loc3_._targ[_loc3_._prop] = _loc3_._extras.mustRound ? Math.round(_loc4_) : _loc4_;
         if(_loc3_._prop == "__special_mc_frame__")
         {
            _loc3_._targ.gotoAndStop(Math.round(_loc4_));
         }
         else if(_loc3_._prop == "__special_mc_ra__")
         {
            new Color(_loc3_._targ).setTransform({ra: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_rb__")
         {
            new Color(_loc3_._targ).setTransform({rb: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_ga__")
         {
            new Color(_loc3_._targ).setTransform({ga: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_gb__")
         {
            new Color(_loc3_._targ).setTransform({gb: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_ba__")
         {
            new Color(_loc3_._targ).setTransform({ba: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_bb__")
         {
            new Color(_loc3_._targ).setTransform({bb: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_aa__")
         {
            new Color(_loc3_._targ).setTransform({aa: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_ab__")
         {
            new Color(_loc3_._targ).setTransform({ab: _loc4_});
         }
         if(_loc3_._prop == "__special_bst_t__")
         {
            _loc7_ = _loc3_._extras;
            _loc9_ = _global.findPointOnCurve(_loc7_.__special_bst_ix__, _loc7_.__special_bst_iy__, _loc7_.__special_bst_cx__, _loc7_.__special_bst_cy__, _loc7_.__special_bst_dx__, _loc7_.__special_bst_dy__, _loc4_);
            if(_loc3_._extras.mustRound)
            {
               _loc3_._targ._x = Math.round(_loc9_.x);
               _loc3_._targ._y = Math.round(_loc9_.y);
            }
            else
            {
               _loc3_._targ._x = _loc9_.x;
               _loc3_._targ._y = _loc9_.y;
            }
         }
         if(typeof _loc3_._targ != "movieclip" && _loc3_._prop == "__special_text_b__")
         {
            _loc3_._targ.textColor = (_loc3_._targ.__special_text_r__ << 16) + (_loc3_._targ.__special_text_g__ << 8) + _loc3_._targ.__special_text_b__;
         }
         if(_loc3_._prop == "__special_sound_volume__")
         {
            _loc3_._targ.setVolume(_loc4_);
         }
         if(_loc3_._prop == "__special_sound_pan__")
         {
            _loc3_._targ.setPan(_loc4_);
         }
         if(_loc3_._prop == "__special_blur_x__")
         {
            _global.$setFilterProperty(_loc3_._targ, "blur_blurX", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_blur_y__")
         {
            _global.$setFilterProperty(_loc3_._targ, "blur_blurY", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_color__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_color", _global.findTweenColor(_loc3_, _loc8_), _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_alpha__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_alpha", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_blurX__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_blurX", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_blurY__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_blurY", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_strength__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_strength", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_distance__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_distance", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_angle__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_angle", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_highlightColor__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_highlightColor", _global.findTweenColor(_loc3_, _loc8_), _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_highlightAlpha__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_highlightAlpha", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_shadowColor__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_shadowColor", _global.findTweenColor(_loc3_, _loc8_), _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_shadowAlpha__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_shadowAlpha", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_blurX__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_blurX", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_blurY__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_blurY", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_strength__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_strength", _loc4_, _loc3_._extras);
         }
         if(_loc3_._targ.onTweenUpdate != undefined)
         {
            _loc3_._targ.onTweenUpdate(_loc3_._prop);
         }
         if(_loc10_ <= _loc8_)
         {
            if(_loc3_._targ.onTweenComplete != undefined)
            {
               _loc3_._targ.onTweenComplete(_loc3_._prop);
            }
            _global.$stopTween(_loc3_._targ, [_loc3_._prop], false);
            _loc6_--;
            if(_loc3_._callback != undefined)
            {
               if(_global.backwardCallbackTweening)
               {
                  _loc11_ = _loc3_._targ.createEmptyMovieClip("__child__", 122344);
                  _loc3_._callback.apply(_loc11_, null);
                  _loc11_.removeMovieClip();
               }
               else
               {
                  _loc3_._callback.apply(_loc3_._targ, null);
               }
            }
         }
      }
   }
   if(this.$_tweenPropList.length == 0)
   {
      _global.$removeTweenController();
   }
};
ASSetPropFlags(_global, "$updateTween", 1, 0);
_global.$stopTween = function(mtarget, props, wipeFuture)
{
   var _loc4_ = _root.__tweenController__.$_tweenPropList;
   var _loc7_ = undefined;
   for(var _loc9_ in _loc4_)
   {
      _loc7_ = _loc4_[_loc9_]._prop;
      for(_loc5_ = 0; _loc5_ < props.length || _loc5_ < 1 && props == undefined; _loc5_++)
      {
         if(_loc4_[_loc9_]._targ == mtarget && (_loc7_ == props[_loc5_] || props == undefined) && (wipeFuture || _loc4_[_loc9_]._timeDest + _loc4_[_loc9_]._delay * 1000 <= getTimer()))
         {
            switch(_loc7_)
            {
               case "__special_mc_frame__":
               case "__special_mc_ra__":
               case "__special_mc_rb__":
               case "__special_mc_ga__":
               case "__special_mc_gb__":
               case "__special_mc_ba__":
               case "__special_mc_bb__":
               case "__special_mc_aa__":
               case "__special_mc_ab__":
               case "__special_sound_volume__":
               case "__special_bst_t__":
                  delete mtarget[_loc7_];
                  break;
               case "__special_text_b__":
                  delete mtarget.__special_text_r__;
                  delete mtarget.__special_text_g__;
                  delete mtarget.__special_text_b__;
                  break;
            }
            _loc4_.splice(_loc9_, 1);
         }
      }
   }
   if(props == undefined)
   {
      delete mtarget.$_tweenCount;
   }
   else
   {
      mtarget.$_tweenCount = 0;
      for(var _loc9_ in _loc4_)
      {
         if(_loc4_[_loc9_]._targ == mtarget)
         {
            mtarget.$_tweenCount++;
         }
      }
      if(mtarget.$_tweenCount == 0)
      {
         delete mtarget.$_tweenCount;
      }
   }
   if(_loc4_.length == 0)
   {
      _global.$removeTweenController();
   }
};
ASSetPropFlags(_global, "$stopTween", 1, 0);
_global.$setFilterProperty = function(mtarget, propName, propValue, extras)
{
   var _loc1_ = undefined;
   var _loc7_ = false;
   var _loc3_ = [];
   for(_loc1_ = 0; _loc1_ < mtarget.filters.length; _loc1_++)
   {
      _loc3_.push(mtarget.filters[_loc1_]);
   }
   if(propName.substr(0, 5) == "blur_")
   {
      for(_loc1_ = 0; _loc1_ < mtarget.filters.length; _loc1_++)
      {
         if(_loc3_[_loc1_] instanceof flash.filters.BlurFilter)
         {
            _loc3_[_loc1_][propName.substr(5)] = propValue;
            if(extras.__special_blur_quality__ != undefined)
            {
               _loc3_[_loc1_].quality = extras.__special_blur_quality__;
            }
            _loc7_ = true;
            break;
         }
      }
      if(!_loc7_)
      {
         _loc9_ = undefined;
         _loc8_ = extras.__special_blur_quality__ == undefined ? 2 : extras.__special_blur_quality__;
         if(propName == "blur_blurX")
         {
            _loc9_ = new flash.filters.BlurFilter(propValue, 0, _loc8_);
         }
         if(propName == "blur_blurY")
         {
            _loc9_ = new flash.filters.BlurFilter(0, propValue, _loc8_);
         }
         _loc3_.push(_loc9_);
      }
   }
   else if(propName.substr(0, 5) == "glow_")
   {
      for(_loc1_ = 0; _loc1_ < mtarget.filters.length; _loc1_++)
      {
         if(_loc3_[_loc1_] instanceof flash.filters.GlowFilter)
         {
            _loc3_[_loc1_][propName.substr(5)] = propValue;
            if(extras.__special_glow_quality__ != undefined)
            {
               _loc3_[_loc1_].quality = extras.__special_glow_quality__;
            }
            if(extras.__special_glow_inner__ != undefined)
            {
               _loc3_[_loc1_].inner = extras.__special_glow_inner__;
            }
            if(extras.__special_glow_knockout__ != undefined)
            {
               _loc3_[_loc1_].knockout = extras.__special_glow_knockout__;
            }
            _loc7_ = true;
            break;
         }
      }
      if(!_loc7_)
      {
         _loc8_ = extras.__special_glow_quality__ == undefined ? 2 : extras.__special_glow_quality__;
         _loc12_ = extras.__special_glow_inner__ == undefined ? false : extras.__special_glow_inner__;
         _loc10_ = extras.__special_glow_knockout__ == undefined ? false : extras.__special_glow_knockout__;
         if(propName == "glow_color")
         {
            _loc9_ = new flash.filters.GlowFilter(propValue, 1, 0, 0, 1, _loc8_, _loc12_, _loc10_);
         }
         if(propName == "glow_alpha")
         {
            _loc9_ = new flash.filters.GlowFilter(16777215, propValue, 0, 0, 1, _loc8_, _loc12_, _loc10_);
         }
         if(propName == "glow_blurX")
         {
            _loc9_ = new flash.filters.GlowFilter(16777215, 1, propValue, 0, 1, _loc8_, _loc12_, _loc10_);
         }
         if(propName == "glow_blurY")
         {
            _loc9_ = new flash.filters.GlowFilter(16777215, 1, 0, propValue, 1, _loc8_, _loc12_, _loc10_);
         }
         if(propName == "glow_strength")
         {
            _loc9_ = new flash.filters.GlowFilter(16777215, 1, 0, 0, propValue, _loc8_, _loc12_, _loc10_);
         }
         _loc3_.push(_loc9_);
      }
   }
   else if(propName.substr(0, 6) == "bevel_")
   {
      for(_loc1_ = 0; _loc1_ < mtarget.filters.length; _loc1_++)
      {
         if(_loc3_[_loc1_] instanceof flash.filters.BevelFilter)
         {
            _loc3_[_loc1_][propName.substr(6)] = propValue;
            if(extras.__special_bevel_quality__ != undefined)
            {
               _loc3_[_loc1_].quality = extras.__special_bevel_quality__;
            }
            if(extras.__special_bevel_type__ != undefined)
            {
               _loc3_[_loc1_].inner = extras.__special_bevel_type__;
            }
            if(extras.__special_bevel_knockout__ != undefined)
            {
               _loc3_[_loc1_].knockout = extras.__special_bevel_knockout__;
            }
            _loc7_ = true;
            break;
         }
      }
      if(!_loc7_)
      {
         _loc8_ = extras.__special_bevel_quality__ == undefined ? 2 : extras.__special_bevel_quality__;
         _loc11_ = extras.__special_bevel_type__ == undefined ? "inner" : extras.__special_bevel_type__;
         _loc10_ = extras.__special_bevel_knockout__ == undefined ? false : extras.__special_bevel_knockout__;
         if(propName == "bevel_distance")
         {
            _loc9_ = new flash.filters.BevelFilter(propValue, 45, 16777215, 1, 0, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_angle")
         {
            _loc9_ = new flash.filters.BevelFilter(0, propValue, 16777215, 1, 0, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_highlightColor")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, propValue, 1, 0, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_highlightAlpha")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, propValue, 0, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_shadowColor")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, propValue, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_shadowAlpha")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, 0, propValue, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_blurX")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, 0, 1, propValue, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_blurY")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, 0, 1, 0, propValue, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_strength")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, 0, 1, 0, 0, propValue, _loc8_, _loc11_, _loc10_);
         }
         _loc3_.push(_loc9_);
      }
   }
   else
   {
      return;
   }
   mtarget.filters = _loc3_;
};
MovieClip.prototype.tween = TextField.prototype.tween = Sound.prototype.tween = function(prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 3 5 6 9 7 4 10 8 */
{
   _global.$addTween(this, prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "tween", 1, 0);
ASSetPropFlags(TextField.prototype, "tween", 1, 0);
ASSetPropFlags(Sound.prototype, "tween", 1, 0);
MovieClip.prototype.roundedTween = TextField.prototype.roundedTween = Sound.prototype.roundedTween = function(prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 4 6 7 10 8 5 11 9 */
{
   _global.$addTween(this, prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2, {mustRound: true});
};
ASSetPropFlags(MovieClip.prototype, "roundedTween", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedTween", 1, 0);
ASSetPropFlags(Sound.prototype, "roundedTween", 1, 0);
MovieClip.prototype.stopTween = TextField.prototype.stopTween = Sound.prototype.stopTween = function(props)
{
   if(typeof props == "string")
   {
      props = [props];
   }
   if(props != undefined)
   {
      for(_loc4_ = 1; _loc4_ < arguments.length; _loc4_++)
      {
         props.push(arguments[_loc4_]);
      }
   }
   _global.$stopTween(this, props, true);
};
ASSetPropFlags(MovieClip.prototype, "stopTween", 1, 0);
ASSetPropFlags(TextField.prototype, "stopTween", 1, 0);
ASSetPropFlags(Sound.prototype, "stopTween", 1, 0);
MovieClip.prototype.pauseTween = TextField.prototype.pauseTween = Sound.prototype.pauseTween = function(props)
{
   if(props != undefined)
   {
      if(typeof props == "string")
      {
         props = [props];
      }
      for(_loc6_ = 1; _loc6_ < Arguments.length; _loc6_++)
      {
         props.push(Arguments[_loc6_]);
      }
   }
   var _loc4_ = _root.__tweenController__.$_tweenPropList;
   var _loc5_ = undefined;
   for(var _loc7_ in _loc4_)
   {
      if(_loc4_[_loc7_]._targ == this && !_loc4_[_loc7_]._isPaused)
      {
         if(props != undefined)
         {
            _loc5_ = false;
            for(var _loc6_ in props)
            {
               if(props[_loc6_] == _loc4_[_loc7_]._prop)
               {
                  _loc5_ = true;
                  break;
               }
            }
         }
         if(props == undefined || _loc5_)
         {
            _loc4_[_loc7_]._isPaused = true;
            _loc4_[_loc7_]._timePaused = _root.__tweenController__.$_tTime;
         }
      }
   }
};
ASSetPropFlags(MovieClip.prototype, "pauseTween", 1, 0);
ASSetPropFlags(TextField.prototype, "pauseTween", 1, 0);
ASSetPropFlags(Sound.prototype, "pauseTween", 1, 0);
MovieClip.prototype.resumeTween = TextField.prototype.resumeTween = Sound.prototype.resumeTween = function(props)
{
   if(props != undefined)
   {
      if(typeof props == "string")
      {
         props = [props];
      }
      for(_loc7_ = 1; _loc7_ < Arguments.length; _loc7_++)
      {
         props.push(Arguments[_loc7_]);
      }
   }
   var _loc3_ = _root.__tweenController__.$_tweenPropList;
   var _loc5_ = undefined;
   var _loc6_ = undefined;
   for(var _loc8_ in _loc3_)
   {
      if(_loc3_[_loc8_]._targ == this && _loc3_[_loc8_]._isPaused)
      {
         if(props != undefined)
         {
            _loc5_ = false;
            for(var _loc7_ in props)
            {
               if(props[_loc7_] == _loc3_[_loc8_]._prop)
               {
                  _loc5_ = true;
                  break;
               }
            }
         }
         if(props == undefined || _loc5_)
         {
            _loc3_[_loc8_]._isPaused = false;
            _loc6_ = _root.__tweenController__.$_tTime - _loc3_[_loc8_]._timePaused;
            _loc3_[_loc8_]._timeStart += _loc6_;
            _loc3_[_loc8_]._timeDest += _loc6_;
            _loc3_[_loc8_]._timePaused = 0;
         }
      }
   }
};
ASSetPropFlags(MovieClip.prototype, "resumeTween", 1, 0);
ASSetPropFlags(TextField.prototype, "resumeTween", 1, 0);
ASSetPropFlags(Sound.prototype, "resumeTween", 1, 0);
MovieClip.prototype.lockTween = TextField.prototype.lockTween = Sound.prototype.lockTween = function()
{
   this.$_isTweenLocked = true;
   ASSetPropFlags(this, "this.$_isTweenLocked", 1, 0);
};
ASSetPropFlags(MovieClip.prototype, "lockTween", 1, 0);
ASSetPropFlags(TextField.prototype, "lockTween", 1, 0);
ASSetPropFlags(Sound.prototype, "lockTween", 1, 0);
MovieClip.prototype.unlockTween = TextField.prototype.unlockTween = Sound.prototype.unlockTween = function()
{
   delete this.$_isTweenLocked;
};
ASSetPropFlags(MovieClip.prototype, "unlockTween", 1, 0);
ASSetPropFlags(TextField.prototype, "unlockTween", 1, 0);
ASSetPropFlags(Sound.prototype, "unlockTween", 1, 0);
MovieClip.prototype.getTweens = TextField.prototype.getTweens = Sound.prototype.getTweens = function()
{
   return this.$_tweenCount;
};
ASSetPropFlags(MovieClip.prototype, "getTweens", 1, 0);
ASSetPropFlags(TextField.prototype, "getTweens", 1, 0);
ASSetPropFlags(Sound.prototype, "getTweens", 1, 0);
MovieClip.prototype.isTweening = TextField.prototype.isTweening = Sound.prototype.isTweening = function()
{
   return this.$_tweenCount > 0 ? true : false;
};
ASSetPropFlags(MovieClip.prototype, "isTweening", 1, 0);
ASSetPropFlags(TextField.prototype, "isTweening", 1, 0);
ASSetPropFlags(Sound.prototype, "isTweening", 1, 0);
MovieClip.prototype.alphaTo = TextField.prototype.alphaTo = function(propDest_a, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 5 4 8 6 3 9 7 */
{
   _global.$addTween(this, "_alpha", propDest_a, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "alphaTo", 1, 0);
ASSetPropFlags(TextField.prototype, "alphaTo", 1, 0);
MovieClip.prototype.frameTo = function(propDest_frame, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 9 4 7 5 3 8 6 */
{
   _global.$addTween(this, "__special_mc_frame__", propDest_frame, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "frameTo", 1, 0);
MovieClip.prototype.resizeTo = TextField.prototype.resizeTo = function(propDest_width, propDest_height, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 8 6 4 9 5 3 10 7 */
{
   _global.$addTween(this, ["_width", "_height"], [propDest_width, propDest_height], timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "resizeTo", 1, 0);
ASSetPropFlags(TextField.prototype, "resizeTo", 1, 0);
MovieClip.prototype.rotateTo = TextField.prototype.rotateTo = function(propDest_rotation, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, "_rotation", propDest_rotation, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "rotateTo", 1, 0);
ASSetPropFlags(TextField.prototype, "rotateTo", 1, 0);
MovieClip.prototype.scaleTo = TextField.prototype.scaleTo = function(propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, ["_xscale", "_yscale"], [propDest_scale, propDest_scale], timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "scaleTo", 1, 0);
ASSetPropFlags(TextField.prototype, "scaleTo", 1, 0);
MovieClip.prototype.xScaleTo = TextField.prototype.xScaleTo = function(propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, "_xscale", propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "xScaleTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xScaleTo", 1, 0);
MovieClip.prototype.yScaleTo = TextField.prototype.yScaleTo = function(propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, "_yscale", propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "yScaleTo", 1, 0);
ASSetPropFlags(TextField.prototype, "yScaleTo", 1, 0);
TextField.prototype.scrollTo = function(propDest_scroll, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 5 4 8 6 3 9 7 */
{
   _global.$addTween(this, "scroll", propDest_scroll, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(TextField.prototype, "scrollTo", 1, 0);
MovieClip.prototype.slideTo = TextField.prototype.slideTo = function(propDest_x, propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 5 3 6 9 7 4 10 8 */
{
   _global.$addTween(this, ["_x", "_y"], [propDest_x, propDest_y], timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "slideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "slideTo", 1, 0);
MovieClip.prototype.roundedSlideTo = TextField.prototype.roundedSlideTo = function(propDest_x, propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 6 4 7 10 8 5 11 9 */
{
   _global.$addTween(this, ["_x", "_y"], [propDest_x, propDest_y], timeSeconds, animType, delay, callback, extra1, extra2, {mustRound: true});
};
ASSetPropFlags(MovieClip.prototype, "roundedSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedSlideTo", 1, 0);
MovieClip.prototype.xSlideTo = TextField.prototype.xSlideTo = function(propDest_x, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 4 5 8 6 3 9 7 */
{
   _global.$addTween(this, "_x", propDest_x, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "xSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xSlideTo", 1, 0);
MovieClip.prototype.roundedXSlideTo = TextField.prototype.roundedXSlideTo = function(propDest_x, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 5 6 9 7 4 10 8 */
{
   _global.$addTween(this, "_x", propDest_x, timeSeconds, animType, delay, callback, extra1, extra2, {mustRound: true});
};
ASSetPropFlags(MovieClip.prototype, "roundedXSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedXSlideTo", 1, 0);
MovieClip.prototype.ySlideTo = TextField.prototype.ySlideTo = function(propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, "_y", propDest_y, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "ySlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "ySlideTo", 1, 0);
MovieClip.prototype.roundedYSlideTo = TextField.prototype.roundedYSlideTo = function(propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 4 6 9 7 5 10 8 */
{
   _global.$addTween(this, "_y", propDest_y, timeSeconds, animType, delay, callback, extra1, extra2, {mustRound: true});
};
ASSetPropFlags(MovieClip.prototype, "roundedYSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedYSlideTo", 1, 0);
MovieClip.prototype.bezierSlideTo = TextField.prototype.bezierSlideTo = function(cpoint_x, cpoint_y, propDest_x, propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 14 9 8 6 4 7 12 10 5 13 11 */
{
   var _loc3_ = new Object();
   _loc3_.__special_bst_ix__ = undefined;
   _loc3_.__special_bst_iy__ = undefined;
   _loc3_.__special_bst_cx__ = cpoint_x;
   _loc3_.__special_bst_cy__ = cpoint_y;
   _loc3_.__special_bst_dx__ = propDest_x;
   _loc3_.__special_bst_dy__ = propDest_y;
   _global.$addTween(this, "__special_bst_t__", 1, timeSeconds, animType, delay, callback, extra1, extra2, _loc3_);
};
ASSetPropFlags(MovieClip.prototype, "bezierSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "bezierSlideTo", 1, 0);
MovieClip.prototype.roundedBezierSlideTo = TextField.prototype.roundedBezierSlideTo = function(cpoint_x, cpoint_y, propDest_x, propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 14 9 8 6 4 7 12 10 5 13 11 */
{
   var _loc3_ = new Object();
   _loc3_.__special_bst_ix__ = undefined;
   _loc3_.__special_bst_iy__ = undefined;
   _loc3_.__special_bst_cx__ = cpoint_x;
   _loc3_.__special_bst_cy__ = cpoint_y;
   _loc3_.__special_bst_dx__ = propDest_x;
   _loc3_.__special_bst_dy__ = propDest_y;
   _loc3_.mustRound = true;
   _global.$addTween(this, "__special_bst_t__", 1, timeSeconds, animType, delay, callback, extra1, extra2, _loc3_);
};
ASSetPropFlags(MovieClip.prototype, "roundedBezierSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedBezierSlideTo", 1, 0);
Sound.prototype.volumeTo = function(propDest_volume, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 4 5 8 6 3 9 7 */
{
   _global.$addTween(this, "__special_sound_volume__", propDest_volume, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(Sound.prototype, "volumeTo", 1, 0);
Sound.prototype.panTo = function(propDest_volume, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 4 5 8 6 3 9 7 */
{
   _global.$addTween(this, "__special_sound_pan__", propDest_volume, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(Sound.prototype, "panTo", 1, 0);
MovieClip.prototype.colorTo = function(propDest_color, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 2 7 10 8 6 11 9 */
{
   if(propDest_color == null)
   {
      this.colorTransformTo(100, 0, 100, 0, 100, 0, undefined, undefined, timeSeconds, animType, delay, callback, extra1, extra2);
   }
   else
   {
      _loc3_ = propDest_color >> 16;
      _loc5_ = (propDest_color & 65280) >> 8;
      _loc4_ = propDest_color & 255;
      this.colorTransformTo(0, _loc3_, 0, _loc5_, 0, _loc4_, undefined, undefined, timeSeconds, animType, delay, callback, extra1, extra2);
   }
};
ASSetPropFlags(MovieClip.prototype, "colorTo", 1, 0);
TextField.prototype.colorTo = function(propDest_color, timeSeconds, animType, delay, callback, extra1, extra2) /*: 13 5 8 11 9 7 12 10 */
{
   var _loc3_ = propDest_color >> 16;
   var _loc6_ = (propDest_color & 65280) >> 8;
   var _loc4_ = propDest_color & 255;
   _global.$addTween(this, ["__special_text_r__", "__special_text_g__", "__special_text_b__"], [_loc3_, _loc6_, _loc4_], timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(TextField.prototype, "colorTo", 1, 0);
MovieClip.prototype.colorTransformTo = function()
{
   if(typeof arguments[0] == "object" && arguments[0] != undefined)
   {
      _global.$addTween(this, ["__special_mc_ra__", "__special_mc_rb__", "__special_mc_ga__", "__special_mc_gb__", "__special_mc_ba__", "__special_mc_bb__", "__special_mc_aa__", "__special_mc_ab__"], [arguments[0].ra, arguments[0].rb, arguments[0].ga, arguments[0].gb, arguments[0].ba, arguments[0].bb, arguments[0].aa, arguments[0].ab], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6]);
   }
   else
   {
      _global.$addTween(this, ["__special_mc_ra__", "__special_mc_rb__", "__special_mc_ga__", "__special_mc_gb__", "__special_mc_ba__", "__special_mc_bb__", "__special_mc_aa__", "__special_mc_ab__"], [arguments[0], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], arguments[7]], arguments[8], arguments[9], arguments[10], arguments[11], arguments[12], arguments[13]);
   }
};
ASSetPropFlags(MovieClip.prototype, "colorTransformTo", 1, 0);
MovieClip.prototype.blurTo = TextField.prototype.blurTo = function() /*: 5 */
{
   if(typeof arguments[0] == "object" && arguments[0] != undefined)
   {
      _global.$addTween(this, ["__special_blur_x__", "__special_blur_y__"], [arguments[0].blurX, arguments[0].blurY], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], {__special_blur_quality__: arguments[0].quality});
   }
   else
   {
      _global.$addTween(this, ["__special_blur_x__", "__special_blur_y__"], [arguments[0], arguments[0]], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], arguments[7], {__special_blur_quality__: arguments[1]});
   }
};
ASSetPropFlags(MovieClip.prototype, "blurTo", 1, 0);
ASSetPropFlags(TextField.prototype, "blurTo", 1, 0);
MovieClip.prototype.xyBlurTo = TextField.prototype.xyBlurTo = function(propDest_blurX, propDest_blurY, quality, timeSeconds, animType, delay, callback, extra1, extra2) /*: 13 8 7 4 6 11 9 5 12 10 */
{
   _global.$addTween(this, ["__special_blur_x__", "__special_blur_y__"], [propDest_blurX, propDest_blurY], timeSeconds, animType, delay, callback, extra1, extra2, {__special_blur_quality__: quality});
};
ASSetPropFlags(MovieClip.prototype, "xyBlurTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xyBlurTo", 1, 0);
MovieClip.prototype.xBlurTo = TextField.prototype.xBlurTo = function(propDest_blur, quality, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 4 5 7 10 8 6 11 9 */
{
   _global.$addTween(this, "__special_blur_x__", propDest_blur, timeSeconds, animType, delay, callback, extra1, extra2, {__special_blur_quality__: quality});
};
ASSetPropFlags(MovieClip.prototype, "xBlurTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xBlurTo", 1, 0);
MovieClip.prototype.yBlurTo = TextField.prototype.yBlurTo = function(propDest_blur, quality, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 4 5 7 10 8 6 11 9 */
{
   _global.$addTween(this, "__special_blur_y__", propDest_blur, timeSeconds, animType, delay, callback, extra1, extra2, {__special_blur_quality__: quality});
};
ASSetPropFlags(MovieClip.prototype, "yBlurTo", 1, 0);
ASSetPropFlags(TextField.prototype, "yBlurTo", 1, 0);
MovieClip.prototype.glowTo = TextField.prototype.glowTo = function() /*: 7 */
{
   if(typeof arguments[0] == "object" && arguments[0] != undefined)
   {
      _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurX__", "__special_glow_blurY__", "__special_glow_strength__"], [arguments[0].color, arguments[0].alpha, arguments[0].blurX, arguments[0].blurY, arguments[0].strength], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], {__special_glow_quality__: arguments[0].quality, __special_glow_inner__: arguments[0].inner, __special_glow_knockout__: arguments[0].knockout});
   }
   else
   {
      _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurX__", "__special_glow_blurY__", "__special_glow_strength__"], [arguments[0], arguments[1], arguments[2], arguments[2], arguments[3]], arguments[7], arguments[8], arguments[9], arguments[10], arguments[11], arguments[12], {__special_glow_quality__: arguments[4], __special_glow_inner__: arguments[5], __special_glow_knockout__: arguments[6]});
   }
};
ASSetPropFlags(MovieClip.prototype, "glowTo", 1, 0);
ASSetPropFlags(TextField.prototype, "glowTo", 1, 0);
MovieClip.prototype.xyGlowTo = TextField.prototype.xyGlowTo = function(propDest_color, propDest_alpha, propDest_blurX, propDest_blurY, propDest_strength, quality, inner, knockout, timeSeconds, animType, delay, callback, extra1, extra2) /*: 20 18 19 12 11 8 6 9 14 10 16 13 7 17 15 */
{
   _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurX__", "__special_glow_blurY__", "__special_glow_strength__"], [propDest_color, propDest_alpha, propDest_blurX, propDest_blurY, propDest_strength], timeSeconds, animType, delay, callback, extra1, extra2, {__special_glow_quality__: quality, __special_glow_inner__: inner, __special_glow_knockout__: knockout});
};
ASSetPropFlags(MovieClip.prototype, "xyGlowTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xyGlowTo", 1, 0);
MovieClip.prototype.xGlowTo = TextField.prototype.xGlowTo = function(propDest_color, propDest_alpha, propDest_blur, propDest_strength, quality, inner, knockout, timeSeconds, animType, delay, callback, extra1, extra2) /*: 19 17 18 6 9 7 10 13 11 15 12 8 16 14 */
{
   _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurX__", "__special_glow_strength__"], [propDest_color, propDest_alpha, propDest_blur, propDest_strength], timeSeconds, animType, delay, callback, extra1, extra2, {__special_glow_quality__: quality, __special_glow_inner__: inner, __special_glow_knockout__: knockout});
};
ASSetPropFlags(MovieClip.prototype, "xGlowTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xGlowTo", 1, 0);
MovieClip.prototype.yGlowTo = TextField.prototype.yGlowTo = function(propDest_color, propDest_alpha, propDest_blur, propDest_strength, quality, inner, knockout, timeSeconds, animType, delay, callback, extra1, extra2) /*: 19 17 18 6 9 7 10 13 11 15 12 8 16 14 */
{
   _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurY__", "__special_glow_strength__"], [propDest_color, propDest_alpha, propDest_blur, propDest_strength], timeSeconds, animType, delay, callback, extra1, extra2, {__special_glow_quality__: quality, __special_glow_inner__: inner, __special_glow_knockout__: knockout});
};
ASSetPropFlags(MovieClip.prototype, "yGlowTo", 1, 0);
ASSetPropFlags(TextField.prototype, "yGlowTo", 1, 0);
MovieClip.prototype.bevelTo = TextField.prototype.bevelTo = function() /*: 7 */
{
   if(typeof arguments[0] == "object" && arguments[0] != undefined)
   {
      _global.$addTween(this, ["__special_bevel_distance__", "__special_bevel_angle__", "__special_bevel_highlightColor__", "__special_bevel_highlightAlpha__", "__special_bevel_shadowColor__", "__special_bevel_shadowAlpha__", "__special_bevel_blurX__", "__special_bevel_blurY__", "__special_bevel_strength__"], [arguments[0].distance, arguments[0].angle, arguments[0].highlightColor, arguments[0].highlightAlpha * 100, arguments[0].shadowColor, arguments[0].shadowAlpha * 100, arguments[0].blurX, arguments[0].blurY, arguments[0].strength], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], {__special_bevel_quality__: arguments[0].quality, __special_bevel_type__: arguments[0].type, __special_bevel_knockout__: arguments[0].knockout});
   }
   else
   {
      _global.$addTween(this, ["__special_bevel_distance__", "__special_bevel_angle__", "__special_bevel_highlightColor__", "__special_bevel_highlightAlpha__", "__special_bevel_shadowColor__", "__special_bevel_shadowAlpha__", "__special_bevel_blurX__", "__special_bevel_blurY__", "__special_bevel_strength__"], [arguments[0], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], arguments[6], arguments[7]], arguments[11], arguments[12], arguments[13], arguments[14], arguments[15], arguments[16], {__special_bevel_quality__: arguments[8], __special_bevel_type__: arguments[9], __special_bevel_knockout__: arguments[10]});
   }
};
ASSetPropFlags(MovieClip.prototype, "bevelTo", 1, 0);
ASSetPropFlags(TextField.prototype, "bevelTo", 1, 0);
MovieClip.prototype.xyBevelTo = TextField.prototype.xyBevelTo = function(propDest_distance, propDest_angle, propDest_highlightColor, propDest_highlightAlpha, propDest_shadowColor, propDest_shadowAlpha, propDest_blurX, propDest_blurY, propDest_strength, quality, type, knockout, timeSeconds, animType, delay, callback, extra1, extra2) /*: 22 15 18 9 12 6 11 0 0 10 7 21 16 13 19 14 8 20 17 */
{
   _global.$addTween(this, ["__special_bevel_distance__", "__special_bevel_angle__", "__special_bevel_highlightColor__", "__special_bevel_highlightAlpha__", "__special_bevel_shadowColor__", "__special_bevel_shadowAlpha__", "__special_bevel_blurX__", "__special_bevel_blurY__", "__special_bevel_blurY__", "__special_bevel_strength__"], [propDest_distance, propDest_angle, propDest_highlightColor, propDest_highlightAlpha, propDest_shadowColor, propDest_shadowAlpha, propDest_blur, propDest_blur, propDest_strength], timeSeconds, animType, delay, callback, extra1, extra2, {__special_bevel_quality__: quality, __special_bevel_type__: type, __special_bevel_knockout__: knockout});
};
ASSetPropFlags(MovieClip.prototype, "xyBevelTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xyBevelTo", 1, 0);
_global.findPointOnCurve = function(p1x, p1y, cx, cy, p2x, p2y, t) /*: 10 3 2 8 7 6 9 1 */
{
   return {x: p1x + t * (2 * (1 - t) * (cx - p1x) + t * (p2x - p1x)), y: p1y + t * (2 * (1 - t) * (cy - p1y) + t * (p2y - p1y))};
};
ASSetPropFlags(_global, "findPointOnCurve", 1, 0);
_global.findTweenColor = function(objProp, tTime)
{
   var _loc8_ = objProp._propStart >> 16;
   var _loc4_ = objProp._propDest >> 16;
   var _loc5_ = objProp._propStart >> 8 & 255;
   var _loc6_ = objProp._propDest >> 8 & 255;
   var _loc9_ = objProp._propStart & 255;
   var _loc7_ = objProp._propDest & 255;
   var _loc12_ = Math.round(_global.findTweenValue(_loc8_, _loc4_, objProp._timeStart, tTime - objProp._delay * 1000, objProp._timeDest, objProp._animType, objProp._extra1, objProp._extra2));
   var _loc10_ = Math.round(_global.findTweenValue(_loc5_, _loc6_, objProp._timeStart, tTime - objProp._delay * 1000, objProp._timeDest, objProp._animType, objProp._extra1, objProp._extra2));
   var _loc3_ = Math.round(_global.findTweenValue(_loc9_, _loc7_, objProp._timeStart, tTime - objProp._delay * 1000, objProp._timeDest, objProp._animType, objProp._extra1, objProp._extra2));
   return (_loc12_ << 16) + (_loc10_ << 8) + _loc3_;
};
_global.findTweenValue = function(_propStart, _propDest, _timeStart, _timeNow, _timeDest, _animType, _extra1, _extra2) /*: 16 8 14 10 13 12 9 11 15 */
{
   var _loc1_ = _timeNow - _timeStart;
   var _loc4_ = _propStart;
   var _loc2_ = _propDest - _propStart;
   var _loc3_ = _timeDest - _timeStart;
   var _loc6_ = _extra1;
   var _loc7_ = _extra2;
   var _loc5_ = _extra1;
   switch(_animType.toLowerCase())
   {
      case "linear":
         return _loc2_ * _loc1_ / _loc3_ + _loc4_;
      case "easeinquad":
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ + _loc4_;
      case "easeoutquad":
         return -_loc2_ * (_loc1_ /= _loc3_) * (_loc1_ - 2) + _loc4_;
      case "easeinoutquad":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * _loc1_ * _loc1_ + _loc4_;
         }
         return -_loc2_ / 2 * (--_loc1_ * (_loc1_ - 2) - 1) + _loc4_;
      case "easeoutinquad":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutQuad") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInQuad") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeincubic":
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ * _loc1_ + _loc4_;
      case "easeoutcubic":
         return _loc2_ * ((_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_ * _loc1_ + 1) + _loc4_;
      case "easeinoutcubic":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * _loc1_ * _loc1_ * _loc1_ + _loc4_;
         }
         return _loc2_ / 2 * ((_loc1_ -= 2) * _loc1_ * _loc1_ + 2) + _loc4_;
      case "easeoutincubic":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutCubic") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInCubic") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinquart":
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ * _loc1_ * _loc1_ + _loc4_;
      case "easeoutquart":
         return -_loc2_ * ((_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_ * _loc1_ * _loc1_ - 1) + _loc4_;
      case "easeinoutquart":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * _loc1_ * _loc1_ * _loc1_ * _loc1_ + _loc4_;
         }
         return -_loc2_ / 2 * ((_loc1_ -= 2) * _loc1_ * _loc1_ * _loc1_ - 2) + _loc4_;
      case "easeoutinquart":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutQuart") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInQuart") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinquint":
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ * _loc1_ * _loc1_ * _loc1_ + _loc4_;
      case "easeoutquint":
         return _loc2_ * ((_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_ * _loc1_ * _loc1_ * _loc1_ + 1) + _loc4_;
      case "easeinoutquint":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * _loc1_ * _loc1_ * _loc1_ * _loc1_ * _loc1_ + _loc4_;
         }
         return _loc2_ / 2 * ((_loc1_ -= 2) * _loc1_ * _loc1_ * _loc1_ * _loc1_ + 2) + _loc4_;
      case "easeoutinquint":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutQuint") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInQuint") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinsine":
         return -_loc2_ * Math.cos(_loc1_ / _loc3_ * 1.5707963267948966) + _loc2_ + _loc4_;
      case "easeoutsine":
         return _loc2_ * Math.sin(_loc1_ / _loc3_ * 1.5707963267948966) + _loc4_;
      case "easeinoutsine":
         return -_loc2_ / 2 * (Math.cos(3.141592653589793 * _loc1_ / _loc3_) - 1) + _loc4_;
      case "easeoutinsine":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutSine") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInSine") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinexpo":
         return _loc1_ == 0 ? _loc4_ : _loc2_ * Math.pow(2, 10 * (_loc1_ / _loc3_ - 1)) + _loc4_;
      case "easeoutexpo":
         return _loc1_ == _loc3_ ? _loc4_ + _loc2_ : _loc2_ * (-Math.pow(2, -10 * _loc1_ / _loc3_) + 1) + _loc4_;
      case "easeinoutexpo":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if(_loc1_ == _loc3_)
         {
            return _loc4_ + _loc2_;
         }
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * Math.pow(2, 10 * (_loc1_ - 1)) + _loc4_;
         }
         return _loc2_ / 2 * (-Math.pow(2, -10 * --_loc1_) + 2) + _loc4_;
      case "easeoutinexpo":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if(_loc1_ == _loc3_)
         {
            return _loc4_ + _loc2_;
         }
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * (-Math.pow(2, -10 * _loc1_ / 1) + 1) + _loc4_;
         }
         return _loc2_ / 2 * (Math.pow(2, 10 * (_loc1_ - 2) / 1) + 1) + _loc4_;
      case "easeincirc":
         return -_loc2_ * (Math.sqrt(1 - (_loc1_ /= _loc3_) * _loc1_) - 1) + _loc4_;
      case "easeoutcirc":
         return _loc2_ * Math.sqrt(1 - (_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_) + _loc4_;
      case "easeinoutcirc":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return -_loc2_ / 2 * (Math.sqrt(1 - _loc1_ * _loc1_) - 1) + _loc4_;
         }
         return _loc2_ / 2 * (Math.sqrt(1 - (_loc1_ -= 2) * _loc1_) + 1) + _loc4_;
      case "easeoutincirc":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutCirc") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInCirc") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinelastic":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if((_loc1_ /= _loc3_) == 1)
         {
            return _loc4_ + _loc2_;
         }
         if(!_loc7_)
         {
            _loc7_ = _loc3_ * 0.3;
         }
         if(!_loc6_ || _loc6_ < Math.abs(_loc2_))
         {
            _loc6_ = _loc2_;
            _loc5_ = _loc7_ / 4;
         }
         else
         {
            _loc5_ = _loc7_ / 6.283185307179586 * Math.asin(_loc2_ / _loc6_);
         }
         return 0 - _loc6_ * Math.pow(2, 10 * (_loc1_ -= 1)) * Math.sin((_loc1_ * _loc3_ - _loc5_) * 6.283185307179586 / _loc7_) + _loc4_;
      case "easeoutelastic":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if((_loc1_ /= _loc3_) == 1)
         {
            return _loc4_ + _loc2_;
         }
         if(!_loc7_)
         {
            _loc7_ = _loc3_ * 0.3;
         }
         if(!_loc6_ || _loc6_ < Math.abs(_loc2_))
         {
            _loc6_ = _loc2_;
            _loc5_ = _loc7_ / 4;
         }
         else
         {
            _loc5_ = _loc7_ / 6.283185307179586 * Math.asin(_loc2_ / _loc6_);
         }
         return _loc6_ * Math.pow(2, -10 * _loc1_) * Math.sin((_loc1_ * _loc3_ - _loc5_) * 6.283185307179586 / _loc7_) + _loc2_ + _loc4_;
      case "easeinoutelastic":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if((_loc1_ /= _loc3_ / 2) == 2)
         {
            return _loc4_ + _loc2_;
         }
         if(!_loc7_)
         {
            _loc7_ = _loc3_ * 0.44999999999999996;
         }
         if(!_loc6_ || _loc6_ < Math.abs(_loc2_))
         {
            _loc6_ = _loc2_;
            _loc5_ = _loc7_ / 4;
         }
         else
         {
            _loc5_ = _loc7_ / 6.283185307179586 * Math.asin(_loc2_ / _loc6_);
         }
         if(_loc1_ < 1)
         {
            return -0.5 * (_loc6_ * Math.pow(2, 10 * (_loc1_ -= 1)) * Math.sin((_loc1_ * _loc3_ - _loc5_) * 6.283185307179586 / _loc7_)) + _loc4_;
         }
         return _loc6_ * Math.pow(2, -10 * (_loc1_ -= 1)) * Math.sin((_loc1_ * _loc3_ - _loc5_) * 6.283185307179586 / _loc7_) * 0.5 + _loc2_ + _loc4_;
      case "easeoutinelastic":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutElastic") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInElastic") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinback":
         if(_loc5_ == undefined)
         {
            _loc5_ = 1.70158;
         }
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ * ((_loc5_ + 1) * _loc1_ - _loc5_) + _loc4_;
      case "easeoutback":
         if(_loc5_ == undefined)
         {
            _loc5_ = 1.70158;
         }
         return _loc2_ * ((_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_ * ((_loc5_ + 1) * _loc1_ + _loc5_) + 1) + _loc4_;
      case "easeinoutback":
         if(_loc5_ == undefined)
         {
            _loc5_ = 1.70158;
         }
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * (_loc1_ * _loc1_ * (((_loc5_ *= 1.525) + 1) * _loc1_ - _loc5_)) + _loc4_;
         }
         return _loc2_ / 2 * ((_loc1_ -= 2) * _loc1_ * (((_loc5_ *= 1.525) + 1) * _loc1_ + _loc5_) + 2) + _loc4_;
      case "easeoutinback":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutBack") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInBack") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinbounce":
         return _loc2_ - findTweenValue(0, _loc2_, 0, _loc3_ - _loc1_, _loc3_, "easeOutBounce") + _loc4_;
      case "easeoutbounce":
         if((_loc1_ /= _loc3_) < 0.36363636363636365)
         {
            return _loc2_ * (7.5625 * _loc1_ * _loc1_) + _loc4_;
         }
         else if(_loc1_ < 0.7272727272727273)
         {
            return _loc2_ * (7.5625 * (_loc1_ -= 0.5454545454545454) * _loc1_ + 0.75) + _loc4_;
         }
         else if(_loc1_ < 0.9090909090909091)
         {
            return _loc2_ * (7.5625 * (_loc1_ -= 0.8181818181818182) * _loc1_ + 0.9375) + _loc4_;
         }
         else
         {
            return _loc2_ * (7.5625 * (_loc1_ -= 0.9545454545454546) * _loc1_ + 0.984375) + _loc4_;
         }
      case "easeinoutbounce":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeInBounce") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeOutBounce") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeoutinbounce":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutBounce") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInBounce") * 0.5 + _loc2_ * 0.5 + _loc4_;
   }
   trace("MC TWEEN ### Error on transition: there's no \"" + _animType + "\" animation type.");
   return 0;
};
ASSetPropFlags(_global, "findTweenValue", 1, 0);
numRounds = 3;
numContestants = 3;
curRound = _root.camera.scene.curRound;
curContestant = _root.camera.scene.curContestant;
player1Points = _root.camera.scene.player1Points;
player2Points = _root.camera.scene.player2Points;
player3Points = _root.camera.scene.player3Points;
wheel_mc.WArm03.arrow_mc._alpha = 0;
arrow_mc._alpha = 0;
tv_mc.TV_Center.closebtn._visible = false;
tv_mc.TV_Center.wheelbtn._visible = false;
tv_mc.TV_Center.btn.enabled = false;
tv_mc.TV_Center.btn._alpha = 50;
Array.prototype.shuffle = function()
{
   for(i = 0; i < this.length; i++)
   {
      _loc3_ = this[i];
      _loc2_ = random(this.length);
      this[i] = this[_loc2_];
      this[_loc2_] = _loc3_;
   }
};
player1.char._xscale = player2.char._xscale = -150;
player1.char._yscale = player2.char._yscale = 150;
player3.char._xscale = -250;
player3.char._yscale = 250;
player1.slideTo(71, 462, 1, "easeOutBack", 0);
contestant2.slideTo(598, 428, 1, "easeOutBack", 0.5);
contestant3.slideTo(563, 362, 1, "easeOutBack", 0.25);
playerNames = [player1.char.avatar.loadName(), "Albertron", "Punkbot"];
clueArray = ["Advice You’d Give to a Frog", "A Movie About Disco or a Weekend Text to a Friend When You’re Sick", "The Band, Not the Bugs", "When You Hear It, You Should Be on Your Feet", "Maybe This Song Was Dedicated to Darth Vader", "George Washington and Thomas Jefferson, but Not John Adams", "Better Come Inside If You See These", "A Cat and a U.S. President", "Spaceman Spiff’s Alter Ego", "According to the Tee Shirt, a Man with Many Emotions", "He Invented the Moonwalk, Not Michael Jackson!", "He’s Not a Fan of Lady GaGa’s Wardrobe", "No One Can Call Him a Blockhead", "Their Life Is Sweet", "Two Great Tastes That Taste Great Together"];
phraseArray = ["LOOK BEFORE YOU LEAP", " SATURDAY NIGHT FEVER", "JOHN PAUL GEORGE AND     RINGO", "THE NATIONAL     ANTHEM", "EVERY BREATH   YOU TAKE", "VIRGINIANS", "CUMULONIMBUS    CLOUDS", " GARFIELD", "  CALVIN", "CHUCK NORRIS", "   NEIL      ARMSTRONG", "    HER       DRYCLEANER", "  PHINEAS", " ZACK AND       CODY", "  PEANUT    BUTTER AND     JELLY"];
init = function()
{
   var _loc2_ = _root.camera.scene.cluePhraseArray[curRound - 1];
   clue = clueArray[_loc2_];
   phrase = phraseArray[_loc2_];
   keyboard_mc.KeyboardCenter.clue_mc.cluetext = clue;
   count = 0;
   phraseLen = 0;
   thePhrase = "";
   lets = "";
   hide_btn._visible = 0;
   showInit = false;
   selectedLetters_Array = new Array();
   newPhrase_Array = new Array();
   phrase_Array = new Array();
   available_Array = letters_Array = ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"];
   spacesArray = [1, 2, 3, 2, 3, 2, 3, 2, 3, 2, 3, 3];
   finalPhraseLen = 0;
   for(i = 0; i < phrase.length; i++)
   {
      if(phrase.charAt(i) != " ")
      {
         phrase_Array.push(phrase.charAt(i).toUpperCase());
         finalPhraseLen++;
      }
   }
   lettersLeft = startphraseLen = phraseLen = phrase.length;
   trace(phrase);
   tv_mc.TV_Center.wheelbtn.onRollOver = tv_mc.TV_Center.closebtn.onRollOver = tv_mc.TV_Center.btn.onRollOver = keyboard_mc.KeyboardCenter.finish_btn.onRollOver = function()
   {
      _root.pointer.gotoAndStop("click");
   };
   tv_mc.TV_Center.wheelbtn.onRollOut = tv_mc.TV_Center.closebtn.onRollOut = tv_mc.TV_Center.btn.onRollOut = keyboard_mc.KeyboardCenter.finish_btn.onRollOut = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   tv_mc.TV_Center.btn.onPress = function()
   {
      tv_mc.TV_Center.btn._visible = false;
      if(wheelin == true)
      {
         tv_mc.TV_Center.wheelbtn._visible = true;
         wheel_mc.gotoAndPlay("out");
         keyboard_mc.gotoAndPlay(2);
         keyboard_mc.KeyboardCenter.clue_mc.slideTo(0, -2.75, 0);
      }
      else
      {
         tv_mc.TV_Center.closebtn._visible = true;
         keyboard_mc.KeyboardCenter.clue_mc.slideTo(0, -2.75, 1);
      }
   };
   tv_mc.TV_Center.wheelbtn.onPress = tv_mc.TV_Center.closebtn.onPress = function()
   {
      tv_mc.TV_Center.btn._visible = true;
      tv_mc.TV_Center.closebtn._visible = false;
      tv_mc.TV_Center.wheelbtn._visible = false;
      if(wheelin == true)
      {
         wheel_mc.gotoAndPlay(2);
         keyboard_mc.gotoAndPlay("out");
         keyboard_mc.KeyboardCenter.clue_mc.slideTo(0, -200.75, 0.5, "linear", 1);
      }
      else
      {
         keyboard_mc.KeyboardCenter.clue_mc.slideTo(0, -200.75, 1);
      }
   };
};
dragLetter = function(let, xp, yp) /*: 4 0 3 2 */
{
   keyboard_mc.KeyboardCenter["letter_" + let].gotoAndStop(3);
   letterFloat.attachMovie("letter_mc", "letter_" + let, letterFloat.getNextHighestDepth());
   letterFloat["letter_" + let].let = let;
   letterFloat["letter_" + let]._x = xp;
   letterFloat["letter_" + let]._y = yp;
   letterFloat["letter_" + let].startDrag();
   letterFloat["letter_" + let].onMouseUp = function()
   {
      stopDrag();
      _root.pointer.gotoAndStop("arrow");
      for(i = 0; i < phraseLen; i++)
      {
         if(letterFloat["letter_" + let].hit.hitTest(letterFloat["tile" + i].hit) && checking != true)
         {
            letterFloat["tile" + i].gotoAndStop(3);
            letterFloat["tile" + i].letter = let;
            placedLetters.push(i);
            checkAllDrug();
            delete letterFloat["letter_" + let].onMouseUp;
            break;
         }
      }
      letterFloat["letter_" + let].removeMovieClip();
      keyboard_mc.KeyboardCenter["letter_" + let].gotoAndStop(1);
   };
};
setLetterKeys = function(doSolve)
{
   if(doSolve == true)
   {
      for(i = 0; i < letters_Array.length; i++)
      {
         keyboard_mc.KeyboardCenter["letter_" + letters_Array[i]].onPress = function()
         {
            dragLetter(this.let, this._x, this._y);
         };
      }
   }
   else
   {
      for(i = 0; i < letters_Array.length; i++)
      {
         keyboard_mc.KeyboardCenter["letter_" + letters_Array[i]].onPress = function()
         {
            _root.pointer.gotoAndStop("arrow");
            checkLetter(this.let);
         };
      }
   }
   for(i = 0; i < letters_Array.length; i++)
   {
      keyboard_mc.KeyboardCenter["letter_" + letters_Array[i]].onRollOver = function()
      {
         _root.pointer.gotoAndStop("click");
      };
      keyboard_mc.KeyboardCenter["letter_" + letters_Array[i]].onRollOut = function()
      {
         _root.pointer.gotoAndStop("arrow");
      };
   }
};
findSpaces = function()
{
   numSpaces = 0;
   for(i = 0; i < phraseLen; i++)
   {
      if(phrase.charAt(i) == " ")
      {
         numSpaces++;
         set("theSpace" + numSpaces, i);
      }
   }
   set("theSpace" + (numSpaces + 1), phraseLen);
   buildPhrase();
};
setBegin = function()
{
   tv_mc.applause_mc.gotoAndStop("p1turn");
   tv_mc.applause_mc.txt = playerNames[0];
   tv_mc.applause_mc.alphaTo(100, 1);
};
buildPhrase = function()
{
   numlines = 1;
   phraseLen = phrase.length;
   curspace = 1;
   lineInc = 1;
   tv_mc.applause_mc.gotoAndStop("clue");
   tv_mc.applause_mc.rnd = "ROUND #" + curRound + " CLUE:";
   tv_mc.applause_mc.txt = clue;
   tv_mc.applause_mc.alphaTo(100, 1);
   var cnt = 0;
   tv_mc.onEnterFrame = function()
   {
      if(cnt == 120)
      {
         tv_mc.applause_mc.alphaTo(0, 0.5, "linear", 0, setBegin);
      }
      if(cnt == 140)
      {
         startWheelSpin();
      }
      if(cnt == 180)
      {
         tv_mc.applause_mc.alphaTo(0, 1);
         letterFloat.alphaTo(100, 1);
         for(i = 0; i < phraseLen; i++)
         {
            if(i == 0)
            {
               if(phrase.charAt(i) == " " || phrase.charAt(i) == "")
               {
                  thisSpace = parseInt(eval("theSpace" + curspace));
                  nextSpace = parseInt(eval("theSpace" + (curspace + 1)));
                  newPhrase_Array[i] = "";
                  curspace++;
                  lastXpos = -21;
                  lastYpos = -234.2;
                  lineInc++;
               }
               else
               {
                  letterFloat.attachMovie("base_mc", "tile" + i, i + 100);
                  curClip = letterFloat["tile" + i];
                  curClip._x = -21;
                  curClip._y = -234.2;
                  newPhrase_Array[i] = phrase.charAt(i).toUpperCase();
                  lastXpos = curClip._x;
                  lastYpos = curClip._y;
                  lineInc++;
               }
            }
            else if(phrase.charAt(i) == " " || phrase.charAt(i) == "")
            {
               thisSpace = parseInt(eval("theSpace" + curspace));
               nextSpace = parseInt(eval("theSpace" + (curspace + 1)));
               if(lineInc + (nextSpace - thisSpace) > 13)
               {
                  numlines++;
                  if(numlines % 2 == 1)
                  {
                     lastXpos = -63.2;
                  }
                  else
                  {
                     lastXpos = -83.55;
                  }
                  lastYpos += 44.5;
                  lineInc = 1;
                  trace("linebreak");
               }
               else
               {
                  lastXpos += 41;
                  lineInc++;
                  trace("space");
               }
               newPhrase_Array[i] = "";
               curspace++;
            }
            else
            {
               letterFloat.attachMovie("base_mc", "tile" + i, i + 100);
               curClip = letterFloat["tile" + i];
               curClip._x = lastXpos + 41;
               curClip._y = lastYpos;
               lastXpos = curClip._x;
               lastYpos = curClip._y;
               newPhrase_Array[i] = phrase.charAt(i).toUpperCase();
               lineInc++;
            }
            curClip._alpha = 0;
            curClip.alphaTo(100, 0.5, "easeOutSine", 0.03 * i);
         }
         firstDone = true;
         if(curContestant == 1)
         {
            tv_mc.TV_Center.btn.enabled = true;
            wheel_mc.WArm03.spinbtn.enabled = true;
            wheel_mc.WArm03.btn.enabled = true;
            keyboard_mc.KeyboardCenter.finish_btn.enabled = true;
         }
         delete tv_mc.onEnterFrame;
      }
      cnt++;
   };
};
removeLetters = function()
{
   for(i = 0; i < phraseLen; i++)
   {
      curClip = letterFloat["tile" + i];
      removeMovieClip(curClip);
   }
   for(i = 0; i < letters_Array.length; i++)
   {
      curClip = keyboard_mc.KeyboardCenter["letter_" + letters_Array[i]];
      curClip.gotoAndStop(1);
   }
};
happyArray = ["surprise", "laugh", "laughevil"];
angryArray = ["cry", "sad", "rant", "angry"];
checkLetter = function(let)
{
   checking = false;
   points_mc._xscale = points_mc._yscale = 0;
   for(i = 0; i < letters_Array.length; i++)
   {
      keyboard_mc.KeyboardCenter["letter_" + letters_Array[i]].enabled = false;
      keyboard_mc.KeyboardCenter["letter_" + letters_Array[i]].tileOn.enabled = false;
   }
   hasLetter = false;
   letterCount = 0;
   for(i = 0; i < phrase.length; i++)
   {
      if(let == phrase.charAt(i).toUpperCase())
      {
         hasLetter = true;
         curClip = letterFloat["tile" + i];
         curClip.letter = let.toUpperCase();
         curClip.gotoAndStop(2);
         letterCount++;
         for(n = 0; n < phrase_Array.length; n++)
         {
            if(phrase_Array[n] == let)
            {
               phrase_Array.splice(n, 1);
               lettersLeft--;
               _root.camera.scene["player" + curContestant + "Points"] += 100;
            }
         }
      }
   }
   trace(available_Array);
   for(j = 0; j < available_Array.length; j++)
   {
      if(available_Array[j] == let)
      {
         available_Array.splice(j, 1);
      }
   }
   trace(available_Array);
   if(letterCount > 0)
   {
      points_mc.txt = "+" + letterCount * 100;
      points_mc.scaleTo(100, 1, "easeOutBack", 0.5);
      points_mc.alphaTo(100, 1, "linear", 0.5);
      points_mc.scaleTo(300, 0.5, "easeInBack", 3);
      points_mc.alphaTo(0, 0.5, "linear", 3);
   }
   if(hasLetter == true)
   {
      if(curContestant == 1)
      {
         num = random(angryArray.length);
         host_mc.gotoAndPlay(angryArray[num]);
      }
      else
      {
         num = random(happyArray.length);
         host_mc.gotoAndPlay(happyArray[num]);
      }
      keyboard_mc.KeyboardCenter["letter_" + let].gotoAndStop(2);
      tv_mc.applause_mc.gotoAndStop("congrats");
      if(letterCount == 1)
      {
         tv_mc.applause_mc.txt = "There is 1 letter \"" + let + "\" in this phrase.";
      }
      else
      {
         tv_mc.applause_mc.txt = "There are " + letterCount + " letter \"" + let + "\"s in this phrase.";
      }
      var num = random(3);
      if(num == 0)
      {
         this["player" + curContestant].char.avatar.gotoAndPlay("celebrate");
      }
      else if(num == 1)
      {
         this["player" + curContestant].char.avatar.gotoAndPlay("score");
      }
      else if(num == 2)
      {
         this["player" + curContestant].char.avatar.gotoAndPlay("proud");
      }
   }
   else
   {
      if(curContestant != 1)
      {
         num = random(angryArray.length);
         host_mc.gotoAndPlay(angryArray[num]);
      }
      else
      {
         num = random(happyArray.length);
         host_mc.gotoAndPlay(happyArray[num]);
      }
      tv_mc.applause_mc.gotoAndStop("sosorry");
      keyboard_mc.KeyboardCenter["letter_" + let].gotoAndStop(2);
      trace("turn over");
      tv_mc.applause_mc.txt = "There are no letter \"" + let + "\"s in this phrase.";
      var num = random(2);
      if(num == 0)
      {
         this["player" + curContestant].char.avatar.gotoAndPlay("grief");
      }
      else if(num == 1)
      {
         this["player" + curContestant].char.avatar.gotoAndPlay("stomp");
      }
   }
   if(keyboard_mc._currentframe > 1)
   {
      keyboard_mc.gotoAndPlay("out");
   }
   if(phrase_Array.length < 1)
   {
      trace("we have a winner -- Contestant number " + curContestant);
      doRoundFinished();
   }
   else
   {
      tv_mc.applause_mc.alphaTo(100, 1);
      letterFloat.alphaTo(0, 1);
      showHost(hasLetter, 375, 175);
   }
};
showHost = function(typ, xp, yp) /*: 3 0 2 1 */
{
   host_mc.slideTo(xp, yp, 1, "easeOutBack");
   var cnt = 0;
   host_mc.onEnterFrame = function()
   {
      if(cnt == 60)
      {
         if(typ == true)
         {
            startWheelSpin();
            host_mc.slideTo(415, 500, 1);
            letterFloat.alphaTo(100, 1);
            tv_mc.applause_mc.alphaTo(0, 1);
         }
         else if(typ == false)
         {
            tv_mc.applause_mc.alphaTo(0, 0.5, "linear", 0, doEndTurn);
            host_mc.slideTo(415, 500, 1);
         }
         delete host_mc.onEnterFrame;
      }
      cnt++;
   };
};
keyboard_mc.KeyboardCenter.finish_btn.onPress = function()
{
   checkPhrase();
   _root.pointer.gotoAndStop("arrow");
};
keyboard_mc.KeyboardCenter.finish_btn.onRollOver = function()
{
   _root.pointer.gotoAndStop("click");
};
keyboard_mc.KeyboardCenter.finish_btn.onRollOut = function()
{
   if(allDrug != true)
   {
      _root.pointer.gotoAndStop("arrow");
   }
};
checkAllDrug = function()
{
   var _loc1_ = 0;
   for(i = 0; i < phraseLen; i++)
   {
      if(phrase.charAt(i) != " ")
      {
         if(letterFloat["tile" + i].letter != "" && letterFloat["tile" + i].letter != undefined)
         {
            _loc1_++;
         }
      }
   }
   if(_loc1_ == finalPhraseLen)
   {
      trace("all letters placed");
      keyboard_mc.KeyboardCenter.finish_btn._visible = true;
      allDrug = true;
   }
};
checkPhrase = function()
{
   for(i = 0; i < letters_Array.length; i++)
   {
      keyboard_mc.KeyboardCenter["letter_" + letters_Array[i]].enabled = false;
      keyboard_mc.KeyboardCenter["letter_" + letters_Array[i]].tileOn.enabled = false;
   }
   arrow_mc.alphaTo(0, 0.5);
   checking = true;
   var _loc2_ = 0;
   for(i = 0; i < phraseLen; i++)
   {
      if(phrase.charAt(i) != " ")
      {
         if(letterFloat["tile" + i].letter == phrase.charAt(i))
         {
            _loc2_++;
         }
         trace(letterFloat["tile" + i].letter + " : " + phrase.charAt(i));
         trace(letterFloat["tile" + i].letter == phrase.charAt(i));
         trace(_loc2_);
      }
   }
   if(_loc2_ == finalPhraseLen)
   {
      trace("YOU WIN");
      this["player" + curContestant].char.avatar.gotoAndPlay("celebrate");
      keyboard_mc.play();
      doRoundFinished();
   }
   else
   {
      trace("NO match");
      _loc3_ = random(2);
      if(_loc3_ == 0)
      {
         this["player" + curContestant].char.avatar.gotoAndPlay("grief");
      }
      else if(_loc3_ == 1)
      {
         this["player" + curContestant].char.avatar.gotoAndPlay("stomp");
      }
      for(i = 0; i < placedLetters.length; i++)
      {
         letterFloat["tile" + placedLetters[i]].gotoAndStop(1);
      }
      tv_mc.applause_mc.gotoAndStop("sorry");
      tv_mc.applause_mc.alphaTo(100, 1);
      letterFloat.alphaTo(0, 1);
      if(curContestant != 1)
      {
         _loc3_ = random(angryArray.length);
         host_mc.gotoAndPlay(angryArray[_loc3_]);
      }
      else
      {
         _loc3_ = random(happyArray.length);
         host_mc.gotoAndPlay(happyArray[_loc3_]);
      }
      showHost(false, 375, 175);
   }
};
checkAutoPick = function()
{
   if(curContestant != 1)
   {
      var cnt = 0;
      this.onEnterFrame = function()
      {
         if(cnt == 30)
         {
            vari = random(10) + curRound - curRound;
            trace("vari= " + vari);
            if(vari > 5)
            {
               getLetter = phrase_Array[random(phrase_Array.length)];
            }
            else
            {
               getLetter = available_Array[random(available_Array.length)];
            }
            trace("getLetter: " + getLetter);
            checkLetter(getLetter);
            delete this.onEnterFrame;
         }
         cnt++;
      };
   }
   else
   {
      tv_mc.TV_Center.btn.enabled = true;
      tv_mc.TV_Center.btn._alpha = 100;
   }
};
checkWheelNext = function()
{
   var cnt = 0;
   keyboard_mc.onEnterFrame = function()
   {
      if(cnt > 30)
      {
         wheel_mc.WArm03.spinWheel_mc["s" + curSlice].slice.highlite.alphaTo(0, 1);
         switch(sliceFrame)
         {
            case 1:
               trace("lose turn");
               tv_mc.applause_mc.txt = "Ahhh, too bad. You lose your turn.";
               tv_mc.applause_mc.gotoAndStop("loseturn");
               tv_mc.applause_mc.alphaTo(100, 1);
               letterFloat.alphaTo(0, 1);
               this["player" + curContestant].char.avatar.gotoAndPlay("grief");
               if(curContestant != 1)
               {
                  num = random(angryArray.length);
                  host_mc.gotoAndPlay(angryArray[num]);
               }
               else
               {
                  num = random(happyArray.length);
                  host_mc.gotoAndPlay(happyArray[num]);
               }
               showHost(false, 375, 175);
               break;
            case 2:
               trace("????");
               keyboard_mc.play();
               checkAutoPick();
               break;
            case 3:
               trace(wheel_mc.WArm03.spinWheel_mc["s" + curSlice].slice.let);
               checkLetter(wheel_mc.WArm03.spinWheel_mc["s" + curSlice].slice.let);
               break;
         }
         delete keyboard_mc.onEnterFrame;
      }
      cnt++;
   };
};
checkSpinValue = function()
{
   for(i = 0; i < spacesArray.length; i++)
   {
      if(wheel_mc.WArm03.spinWheel_mc["s" + i].hit.hitTest(wheel_mc.WArm03.hit))
      {
         curSlice = i;
         break;
      }
   }
   sliceFrame = wheel_mc.WArm03.spinWheel_mc["s" + curSlice].slice._currentframe;
   wheel_mc.WArm03.spinWheel_mc["s" + curSlice].slice.highlite.alphaTo(100, 1);
   var cnt = 0;
   wheel_mc.onEnterFrame = function()
   {
      if(cnt > 30)
      {
         wheelin = false;
         wheel_mc.gotoAndPlay("out");
         checkWheelNext();
         delete wheel_mc.onEnterFrame;
      }
      cnt++;
   };
};
doWheelSpin = function()
{
   setLetterKeys(false);
   doType = "spin";
   wheel_mc.WArm03.btn.enabled = false;
   wheel_mc.WArm03.spinbtn.enabled = false;
   tv_mc.TV_Center.btn.enabled = false;
   tv_mc.TV_Center.btn._alpha = 50;
   arrow_mc._alpha = 0;
   rotnum = 0;
   maxspeed = 20;
   rotationcount = 0;
   stopcount = random(25) + 25;
   wheel_mc.WArm03.spinWheel_mc.onEnterFrame = function()
   {
      if(rotnum < maxspeed && rotationcount < stopcount)
      {
         rotnum += 0.5;
         this._rotation += rotnum;
      }
      else if(rotnum >= maxspeed && rotationcount < stopcount)
      {
         this._rotation += maxspeed;
      }
      else
      {
         if(rotnum >= 2)
         {
            rotnum -= 0.25;
         }
         this._rotation += rotnum;
         if(rotnum < 2 && int(this._rotation) % 30 == 0)
         {
            checkSpinValue();
            delete this.onEnterFrame;
         }
      }
      rotationcount++;
   };
};
timeUp = function()
{
   checkPhrase();
};
startTimer = function()
{
   timer_mc.Timer_Red.gotoAndPlay(2);
};
doWheelSolve = function()
{
   allDrug = false;
   doType = "solve";
   placedLetters = new Array();
   setLetterKeys(true);
   wheel_mc.WArm03.spinWheel_mc.enabled = false;
   wheel_mc.WArm03.btn.enabled = false;
   wheel_mc.gotoAndPlay("out");
   wheelin = false;
   var cnt = 0;
   tv_mc.applause_mc.gotoAndStop("solve");
   tv_mc.applause_mc.alphaTo(100, 1);
   letterFloat.alphaTo(0, 1);
   keyboard_mc.KeyboardCenter.finish_btn._visible = true;
   var cnt = 0;
   tv_mc.onEnterFrame = function()
   {
      if(cnt == 80)
      {
         tv_mc.applause_mc.alphaTo(0, 1);
         letterFloat.alphaTo(100, 1);
         keyboard_mc.play();
         arrow_mc.alphaTo(100, 0.5, "linear", 2);
         delete tv_mc.onEnterFrame;
      }
      cnt++;
   };
};
startWheelSpin = function()
{
   keyboard_mc.KeyboardCenter.finish_btn._visible = false;
   available_Array.shuffle();
   spacesArray.shuffle();
   for(i = 0; i < spacesArray.length; i++)
   {
      num = spacesArray[i];
      wheel_mc.WArm03.spinWheel_mc["s" + i].slice.gotoAndStop(num);
      if(num != 3)
      {
         trace("wheel" + i + ": " + num);
      }
      if(num == 3)
      {
         if(available_Array[i] != undefined)
         {
            wheel_mc.WArm03.spinWheel_mc["s" + i].slice.let = available_Array[i];
            trace("wheel" + i + ": " + num + " : " + available_Array[i]);
         }
         else
         {
            wheel_mc.WArm03.spinWheel_mc["s" + i].slice.gotoAndStop(2);
            trace("wheel" + i + ": 2 forced");
         }
      }
   }
   wheel_mc.gotoAndPlay(2);
   wheelin = true;
   tv_mc.TV_Center.btn._visible = true;
   tv_mc.TV_Center.closebtn._visible = false;
   tv_mc.TV_Center.wheelbtn._visible = false;
   keyboard_mc.KeyboardCenter.clue_mc.slideTo(0, -200.75, 1);
   if(curContestant == 1)
   {
      tv_mc.TV_Center.btn._alpha = 100;
      wheel_mc.WArm03.spinbtn.onRollOver = function()
      {
         _root.pointer.gotoAndStop("click");
      };
      wheel_mc.WArm03.spinbtn.onRollOut = function()
      {
         _root.pointer.gotoAndStop("arrow");
      };
      wheel_mc.WArm03.spinbtn.onPress = function()
      {
         doWheelSpin();
         _root.pointer.gotoAndStop("arrow");
      };
      wheel_mc.WArm03.btn.onRollOver = function()
      {
         _root.pointer.gotoAndStop("click");
      };
      wheel_mc.WArm03.btn.onRollOut = function()
      {
         _root.pointer.gotoAndStop("arrow");
      };
      wheel_mc.WArm03.btn.onPress = function()
      {
         doWheelSolve();
         _root.pointer.gotoAndStop("arrow");
      };
      for(i = 0; i < letters_Array.length; i++)
      {
         keyboard_mc.KeyboardCenter["letter_" + letters_Array[i]].enabled = true;
         keyboard_mc.KeyboardCenter["letter_" + letters_Array[i]].tileOn.enabled = true;
      }
      if(firstDone == true)
      {
         tv_mc.TV_Center.btn.enabled = true;
         wheel_mc.WArm03.spinbtn.enabled = true;
         wheel_mc.WArm03.btn.enabled = true;
         keyboard_mc.KeyboardCenter.finish_btn.enabled = true;
      }
      else
      {
         tv_mc.TV_Center.btn.enabled = false;
         wheel_mc.WArm03.spinbtn.enabled = false;
         wheel_mc.WArm03.btn.enabled = false;
         keyboard_mc.KeyboardCenter.finish_btn.enabled = false;
      }
   }
   else
   {
      tv_mc.TV_Center.btn.enabled = false;
      tv_mc.TV_Center.btn._alpha = 50;
      wheel_mc.WArm03.spinbtn.enabled = false;
      var cnt = 0;
      this.onEnterFrame = function()
      {
         if(cnt == 60)
         {
            doWheelSpin();
            delete this.onEnterFrame;
         }
         cnt++;
      };
      keyboard_mc.KeyboardCenter.finish_btn.enabled = false;
      for(i = 0; i < letters_Array.length; i++)
      {
         keyboard_mc.KeyboardCenter["letter_" + letters_Array[i]].enabled = false;
         keyboard_mc.KeyboardCenter["letter_" + letters_Array[i]].tileOn.enabled = false;
      }
   }
   player1.char.avatar.gotoAndPlay("stand");
   contestant1.char.avatar.gotoAndPlay("stand");
   player2.char.avatar.gotoAndPlay("stand");
   contestant2.char.avatar.gotoAndPlay("stand");
   player3.char.avatar.gotoAndPlay("stand");
   contestant3.char.avatar.gotoAndPlay("stand");
};
doRoundFinished = function()
{
   tv_mc.applause_mc.gotoAndStop("applause");
   tv_mc.applause_mc.alphaTo(100, 1);
   removeLetters();
   if(curContestant == 1)
   {
      num = random(angryArray.length);
      host_mc.gotoAndPlay(angryArray[num]);
   }
   else
   {
      num = random(happyArray.length);
      host_mc.gotoAndPlay(happyArray[num]);
   }
   host_mc.slideTo(375, 175, 1, "easeOutBack");
   points_mc._xscale = points_mc._yscale = 0;
   points_mc.txt = "+1000";
   points_mc.scaleTo(100, 1, "easeOutBack", 0.5);
   points_mc.alphaTo(100, 1, "linear", 0.5);
   points_mc.scaleTo(300, 1, "easeInBack", 3);
   points_mc.alphaTo(0, 1, "linear", 3);
   var cnt = 0;
   tv_mc.onEnterFrame = function()
   {
      if(cnt == 120)
      {
         if(curRound == 4)
         {
            doGameFinished();
         }
         else
         {
            _root.camera.scene.finishRound(curContestant);
         }
         delete tv_mc.onEnterFrame;
      }
      cnt++;
   };
};
setPlayers = function()
{
   if(curContestant == 1)
   {
      player1.slideTo(71, 462, 1, "easeOutBack", 0);
      contestant2.slideTo(598, 428, 1, "easeOutBack", 0.5);
      contestant3.slideTo(563, 362, 1, "easeOutBack", 0.25);
      player2.slideTo(-145, 371, 1);
      player3.slideTo(-145, 371, 1);
   }
   else if(curContestant == 2)
   {
      player2.slideTo(71, 462, 1, "easeOutBack", 0);
      contestant2.slideTo(598, 428, 1, "easeOutBack", 0.5);
      contestant3.slideTo(563, 362, 1, "easeOutBack", 0.25);
      player1.slideTo(-145, 371, 1);
      player3.slideTo(-145, 371, 1);
   }
   else
   {
      player3.slideTo(71, 462, 1, "easeOutBack", 0);
      contestant1.slideTo(598, 428, 1, "easeOutBack", 0.5);
      contestant3.slideTo(563, 362, 1, "easeOutBack", 0.25);
      player2.slideTo(-145, 371, 1);
      player1.slideTo(-145, 371, 1);
   }
};
doEndTurn = function()
{
   player1.slideTo(-145, 371, 1);
   player2.slideTo(-145, 371, 1);
   player3.slideTo(-145, 371, 1);
   contestant1.slideTo(825, 371, 1);
   contestant2.slideTo(825, 371, 1);
   contestant3.slideTo(825, 371, 1);
   if(keyboard_mc._currentframe > 1)
   {
      keyboard_mc.gotoAndPlay("out");
   }
   if(curContestant == 1)
   {
      curContestant = 2;
      tv_mc.applause_mc.gotoAndStop("p1turn");
      tv_mc.applause_mc.txt = playerNames[1];
      player2.slideTo(71, 462, 1, "easeOutBack", 0);
      contestant1.slideTo(598, 428, 1, "easeOutBack", 0.5);
      contestant3.slideTo(563, 362, 1, "easeOutBack", 0.25);
   }
   else if(curContestant == 2)
   {
      curContestant = 3;
      tv_mc.applause_mc.gotoAndStop("p1turn");
      tv_mc.applause_mc.txt = playerNames[2];
      player3.slideTo(71, 462, 1, "easeOutBack", 0);
      contestant1.slideTo(598, 428, 1, "easeOutBack", 0.5);
      contestant2.slideTo(563, 362, 1, "easeOutBack", 0.25);
   }
   else
   {
      curContestant = 1;
      tv_mc.applause_mc.gotoAndStop("p1turn");
      tv_mc.applause_mc.txt = playerNames[0];
      player1.slideTo(71, 462, 1, "easeOutBack", 0);
      contestant2.slideTo(598, 428, 1, "easeOutBack", 0.5);
      contestant3.slideTo(563, 362, 1, "easeOutBack", 0.25);
   }
   tv_mc.applause_mc.alphaTo(100, 1);
   letterFloat.alphaTo(0, 1);
   var cnt = 0;
   tv_mc.onEnterFrame = function()
   {
      if(cnt == 20)
      {
         startWheelSpin();
      }
      if(cnt == 60)
      {
         tv_mc.applause_mc.alphaTo(0, 1);
         letterFloat.alphaTo(100, 1);
         delete tv_mc.onEnterFrame;
      }
      cnt++;
   };
};
player1.char.avatar.gotoAndPlay("stand");
contestant1.char.avatar.gotoAndPlay("stand");
player2.char.avatar.gotoAndPlay("stand");
contestant2.char.avatar.gotoAndPlay("stand");
player3.char.avatar.gotoAndPlay("stand");
contestant3.char.avatar.gotoAndPlay("stand");
init();
stop();
