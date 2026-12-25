class code.AppleBobbing.utils.FrameTweenObject
{
   var _parameters;
   var _tweenType;
   var _tweeningMovieClip;
   function FrameTweenObject(tweeningMovieClip, tweenType, parameters)
   {
      this._tweeningMovieClip = tweeningMovieClip;
      this._tweenType = tweenType;
      this._parameters = parameters;
   }
   function get tweeningMovieClip()
   {
      return this._tweeningMovieClip;
   }
   function get tweenType()
   {
      return this._tweenType;
   }
   function get parameters()
   {
      return this._parameters;
   }
}
