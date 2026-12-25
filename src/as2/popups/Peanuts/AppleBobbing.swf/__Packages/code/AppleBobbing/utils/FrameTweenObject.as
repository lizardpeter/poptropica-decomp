class code.AppleBobbing.utils.FrameTweenObject
{
   function FrameTweenObject(tweeningMovieClip, tweenType, parameters) /*: 5 4 3 2 */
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
