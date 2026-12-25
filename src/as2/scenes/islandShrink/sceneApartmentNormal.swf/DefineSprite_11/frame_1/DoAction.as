function LIMIT()
{
   if(particleSKIN._xscale >= LIMIT_Xscale)
   {
      particleSKIN._xscale = LIMIT_Xscale;
   }
   if(particleSKIN._xscale <= 0)
   {
      particleSKIN._xscale = 0;
   }
   if(scale_Proportionate)
   {
      particleSKIN._yscale = particleSKIN._xscale;
   }
   else if(!scale_Proportionate)
   {
      if(particleSKIN._yscale >= LIMIT_Yscale)
      {
         particleSKIN._yscale = LIMIT_Yscale;
      }
      if(particleSKIN._yscale <= 0)
      {
         particleSKIN._yscale = 0;
      }
   }
}
function TIME_values()
{
   SPAWN_DELAY = SpawnDelay_MIN + Math.random() * SpawnDelay_MAX;
   ACTIVE_DELAY = ActiveDelay_MIN + Math.random() * ActiveDelay_MAX;
   LIFE_SPAN = LifeSpan_MIN + Math.random() * LifeSpan_MAX;
   if(LIFE_SPAN == 0)
   {
      LIFE_SPAN = 900000;
   }
}
function blurIT()
{
   Blur_X = ini_x_BLUR + blurRateX / 10;
   Blur_Y = ini_y_BLUR + blurRateY / 10;
   BLUR_A = new flash.filters.BlurFilter(Blur_X, Blur_Y, _BLUR_quality);
   var _loc2_ = new Array();
   _loc2_.push(BLUR_A);
   this.filters = _loc2_;
}
function color_SPAWN()
{
   _Rm_shiftRate = 0;
   _Rm = (_REDm_MIN + Math.random() * _REDm_MAX) / 100;
   _Gm_shiftRate = 0;
   _Gm = (_GRNm_MIN + Math.random() * _GRNm_MAX) / 100;
   _Bm_shiftRate = 0;
   _Bm = (_BLUm_MIN + Math.random() * _BLUm_MAX) / 100;
   _Ros_shiftRate = 0;
   _Ros = _REDos_MIN + Math.random() * _REDos_MAX;
   _Gos_shiftRate = 0;
   _Gos = _GRNos_MIN + Math.random() * _GRNos_MAX;
   _Bos_shiftRate = 0;
   _Bos = _BLUos_MIN + Math.random() * _BLUos_MAX;
   var _loc2_ = new flash.geom.ColorTransform(_Rm, _Gm, _Bm, _alpha / 100, _Ros, _Gos, _Bos, 0);
   var _loc3_ = new flash.geom.Transform(this);
   _loc3_.colorTransform = _loc2_;
}
function color_LIVE()
{
   _Rm_shiftRate += _REDm_shiftRate / 1000;
   _Gm_shiftRate += _GRNm_shiftRate / 1000;
   _Bm_shiftRate += _BLUm_shiftRate / 1000;
   _Ros_shiftRate += _REDos_shiftRate / 10;
   _Gos_shiftRate += _GRNos_shiftRate / 10;
   _Bos_shiftRate += _BLUos_shiftRate / 10;
   var _loc2_ = new flash.geom.ColorTransform(_Rm + _Rm_shiftRate, _Gm + _Gm_shiftRate, _Bm + _Bm_shiftRate, _alpha / 100, _Ros + _Ros_shiftRate, _Gos + _Gos_shiftRate, _Bos + _Bos_shiftRate, 0);
   var _loc3_ = new flash.geom.Transform(this);
   _loc3_.colorTransform = _loc2_;
}
function spawn()
{
   _visible = true;
   _parent.blendMode = COLOR_blendMode;
   particleSKIN.gotoAndStop(particle_SKIN);
   color_SPAWN();
   _parent._x = origin_X_coord;
   particleSKIN._x = ini_X_coord_MIN / 2 + Math.random() * ini_X_coord_MAX;
   xAccel = 0;
   X_Accel = X_Accel_MIN / 2 + Math.random() * X_Accel_MAX;
   X_Vel = X_Vel_MIN / 2 + Math.random() * X_Vel_MAX;
   X_FluctuantFreq = X_FluctuantFreq_MIN / 2 + Math.random() * X_FluctuantFreq_MAX;
   X_FluctuantAmp = X_FluctuantAmp_MIN / 2 + Math.random() * X_FluctuantAmp_MAX;
   xFLUX = 0;
   _parent._y = origin_Y_coord;
   particleSKIN._y = ini_Y_coord_MIN / 2 + Math.random() * ini_Y_coord_MAX;
   yAccel = 0;
   Y_Accel = Y_Accel_MIN / 2 + Math.random() * Y_Accel_MAX;
   Y_Vel = Y_Vel_MIN / 2 + Math.random() * Y_Vel_MAX;
   Y_FluctuantFreq = Y_FluctuantFreq_MIN / 2 + Math.random() * Y_FluctuantFreq_MAX;
   Y_FluctuantAmp = Y_FluctuantAmp_MIN / 2 + Math.random() * Y_FluctuantAmp_MAX;
   yFLUX = 0;
   LIMIT_Xscale = LIMIT_Xscale_MIN + Math.random() * LIMIT_Xscale_MAX;
   LIMIT_Yscale = LIMIT_Yscale_MIN + Math.random() * LIMIT_Yscale_MAX;
   particleSKIN._xscale = ini_X_scale_MIN + Math.random() * ini_X_scale_MAX;
   xScale_Accel = 0;
   xScale_Vel = Xscale_Vel_MIN / 2 + Math.random() * Xscale_Vel_MAX;
   if(scale_Proportionate)
   {
      particleSKIN._yscale = particleSKIN._xscale;
   }
   else if(!scale_Proportionate)
   {
      yScale_Vel = Yscale_Vel_MIN / 2 + Math.random() * Yscale_Vel_MAX;
      particleSKIN._yscale = ini_Y_scale_MIN + Math.random() * ini_Y_scale_MAX;
   }
   ini_OPACITY = ini_OPACITY_MIN + Math.random() * ini_OPACITY_MAX;
   _alpha = ini_OPACITY;
   fadeIN = true;
   fadeIN_rate = fadeINrate_MIN / 2 + Math.random() * fadeINrate_MAX;
   fadeOUT_rate = fadeOUTrate_MIN / 2 + Math.random() * fadeOUTrate_MAX;
   LIMIT_alpha = LIMIT_alpha_MIN + Math.random() * LIMIT_alpha_MAX;
   ini_ROT = ini_ROT_MIN + Math.random() * (ini_ROT_MAX * 2);
   particleSKIN._rotation = ini_ROT;
   ROT_Vel = ROT_Vel_MIN + Math.random() * ROT_Vel_MAX * 2;
   ini_REV = ini_REV_MIN + Math.random() * (ini_REV_MAX * 2);
   REV_Vel = REV_Vel_MIN + Math.random() * REV_Vel_MAX * 2;
   _rotation = ini_REV;
   xo_N = 0;
   yo_N = 0;
   _x = X_offset_MIN + Math.random() * (X_offset_MAX * 2);
   _y = Y_offset_MIN + Math.random() * (Y_offset_MAX * 2);
   Xoffset_Vel = X_offset_Vel_MIN / 2 + Math.random() * X_offset_Vel_MAX;
   Yoffset_Vel = Y_offset_Vel_MIN / 2 + Math.random() * Y_offset_Vel_MAX;
   if(randomize_LifeTime)
   {
      TIME_values();
   }
   if(BLUR_particle)
   {
      blurRateX = 0;
      blurRateY = 0;
      blurIT();
   }
   LIMIT();
}
function live()
{
   color_LIVE();
   if(FLICKER_particle)
   {
      randVisibility = [true, false];
      particleSKIN.particleANI._visible = randVisibility[Math.round(Math.random() * 2)];
   }
   if(SCALE_particle)
   {
      Xs_N = particleSKIN._xscale;
      particleSKIN._xscale = Xs_N += xScale_Vel / 10;
      if(scale_Proportionate)
      {
         particleSKIN._yscale = particleSKIN._xscale;
      }
      else if(!scale_Proportionate)
      {
         Ys_N = particleSKIN._yscale;
         particleSKIN._yscale = Ys_N += yScale_Vel / 10;
      }
   }
   if(Xmove_particle)
   {
      if(speed_Xscale_Relative)
      {
         XscaleSPEED = _width * (speed_Xscale_Strength / 1000);
      }
      else
      {
         XscaleSPEED = 1;
      }
      x_N = particleSKIN._x;
      xAccel += X_Accel / 100;
      x_FLUX = Math.sin((xFLUX += X_FluctuantFreq / 100)) * (X_FluctuantAmp / 10);
      particleSKIN._x = x_N += (X_Vel / 10 + xAccel + x_FLUX) * XscaleSPEED;
   }
   if(Ymove_particle)
   {
      if(speed_Yscale_Relative)
      {
         YscaleSPEED = _height * (speed_Yscale_Strength / 1000);
      }
      else
      {
         YscaleSPEED = 1;
      }
      y_N = particleSKIN._y;
      yAccel += Y_Accel / 100;
      y_FLUX = Math.cos((yFLUX += Y_FluctuantFreq / 100)) * (Y_FluctuantAmp / 10);
      particleSKIN._y = y_N += (Y_Vel / 10 + yAccel + y_FLUX) * YscaleSPEED;
   }
   if(FADE_particle)
   {
      if(fadeIN)
      {
         alpha_N = _alpha;
         _alpha = alpha_N += fadeIN_rate / 10;
         if(_alpha >= LIMIT_alpha)
         {
            fadeIN = false;
         }
      }
      else if(!fadeIN)
      {
         alpha_N = _alpha;
         _alpha = alpha_N -= fadeOUT_rate / 10;
         if(_alpha <= 1 && cycleFade)
         {
            fadeIN = 1;
            _alpha = ini_OPACITY;
         }
      }
   }
   if(ROTATE_particle)
   {
      rot_N = particleSKIN._rotation;
      particleSKIN._rotation = rot_N += ROT_Vel / 10;
   }
   if(REVOLVE_particle)
   {
      rev_N = _rotation;
      _rotation = rev_N += REV_Vel / 10;
      xo_N = _x;
      _x = xo_N += Xoffset_Vel / 10;
      yo_N = _y;
      _y = yo_N += Yoffset_Vel / 10;
   }
   if(BLUR_particle)
   {
      blurRateX += _x_BLUR_rate / 10;
      blurRateY += _y_BLUR_rate / 10;
      blurIT();
   }
   LIMIT();
}
function pre_Exist()
{
   _visible = false;
   preExist = 1;
   _level0.resetTIMELINE = 0;
}
function LifeTime_FUNCTIONS()
{
   if(preExist && life_TICKER++ < SPAWN_DELAY)
   {
      pre_Exist();
   }
   else if(preExist && life_TICKER++ >= SPAWN_DELAY)
   {
      preExist = 0;
      spawn();
      spawned = 1;
   }
   else if(spawned && life_TICKER++ >= SPAWN_DELAY + ACTIVE_DELAY)
   {
      live();
      living = 1;
      if(_alpha <= 0 && resetTime_afterAlpha)
      {
         pre_Exist();
         life_TICKER = 0;
      }
      if(living && life_TICKER++ >= SPAWN_DELAY + ACTIVE_DELAY + LIFE_SPAN)
      {
         if(cycleTIMELINE)
         {
            pre_Exist();
            life_TICKER = 0;
         }
      }
   }
}
TIME_values();
color_SPAWN();
this.cacheAsBitmap = true;
_parent.cacheAsBitmap = true;
pre_Exist();
life_TICKER = 0;
onEnterFrame = function()
{
   LifeTime_FUNCTIONS();
};
