package developerComputerPopup_fla
{
   import adobe.utils.*;
   import fl.motion.AnimatorFactory3D;
   import fl.motion.MotionBase;
   import fl.motion.motion_internal;
   import flash.accessibility.*;
   import flash.desktop.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.globalization.*;
   import flash.media.*;
   import flash.net.*;
   import flash.net.drm.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.sampler.*;
   import flash.sensors.*;
   import flash.system.*;
   import flash.text.*;
   import flash.text.engine.*;
   import flash.text.ime.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol239")]
   public dynamic class IslandEditor_102 extends MovieClip
   {
      
      public var eButton4:MovieClip;
      
      public var eButton2:MovieClip;
      
      public var coconut_half:MovieClip;
      
      public var eButton3:MovieClip;
      
      public var eButton0:MovieClip;
      
      public var eButton1:MovieClip;
      
      public var menuDim:MovieClip;
      
      public var pineapple_shadow:MovieClip;
      
      public var coconut:MovieClip;
      
      public var __animFactory_menuDimaf1:AnimatorFactory3D;
      
      public var __animArray_menuDimaf1:Array;
      
      public var ____motion_menuDimaf1_mat3DVec__:Vector.<Number>;
      
      public var ____motion_menuDimaf1_matArray__:Array;
      
      public var __motion_menuDimaf1:MotionBase;
      
      public function IslandEditor_102()
      {
         super();
         if(this.__animFactory_menuDimaf1 == null)
         {
            this.__animArray_menuDimaf1 = new Array();
            this.__motion_menuDimaf1 = new MotionBase();
            this.__motion_menuDimaf1.duration = 1;
            this.__motion_menuDimaf1.overrideTargetTransform();
            this.__motion_menuDimaf1.addPropertyArray("visible",[true]);
            this.__motion_menuDimaf1.addPropertyArray("cacheAsBitmap",[false]);
            this.__motion_menuDimaf1.addPropertyArray("blendMode",["normal"]);
            this.__motion_menuDimaf1.addPropertyArray("opaqueBackground",[null]);
            this.__motion_menuDimaf1.is3D = true;
            this.__motion_menuDimaf1.motion_internal::spanStart = 0;
            this.____motion_menuDimaf1_matArray__ = new Array();
            this.____motion_menuDimaf1_mat3DVec__ = new Vector.<Number>(16);
            this.____motion_menuDimaf1_mat3DVec__[0] = 1;
            this.____motion_menuDimaf1_mat3DVec__[1] = 0;
            this.____motion_menuDimaf1_mat3DVec__[2] = 0;
            this.____motion_menuDimaf1_mat3DVec__[3] = 0;
            this.____motion_menuDimaf1_mat3DVec__[4] = 0;
            this.____motion_menuDimaf1_mat3DVec__[5] = 1;
            this.____motion_menuDimaf1_mat3DVec__[6] = 0;
            this.____motion_menuDimaf1_mat3DVec__[7] = 0;
            this.____motion_menuDimaf1_mat3DVec__[8] = 0;
            this.____motion_menuDimaf1_mat3DVec__[9] = 0;
            this.____motion_menuDimaf1_mat3DVec__[10] = 1;
            this.____motion_menuDimaf1_mat3DVec__[11] = 0;
            this.____motion_menuDimaf1_mat3DVec__[12] = 0;
            this.____motion_menuDimaf1_mat3DVec__[13] = 0;
            this.____motion_menuDimaf1_mat3DVec__[14] = 0;
            this.____motion_menuDimaf1_mat3DVec__[15] = 1;
            this.____motion_menuDimaf1_matArray__.push(new Matrix3D(this.____motion_menuDimaf1_mat3DVec__));
            this.__motion_menuDimaf1.addPropertyArray("matrix3D",this.____motion_menuDimaf1_matArray__);
            this.__animArray_menuDimaf1.push(this.__motion_menuDimaf1);
            this.__animFactory_menuDimaf1 = new AnimatorFactory3D(null,this.__animArray_menuDimaf1);
            this.__animFactory_menuDimaf1.addTargetInfo(this,"menuDim",0,true,0,true,null,-1);
         }
      }
   }
}

