class game.scene.location.Seat extends game.scene.location.VirtualLocation
{
   var _occupied = false;
   var _dirtyClip = null;
   var _orderClip = null;
   function Seat(x, y) /*: 4 3 2 */
   {
      super(null);
      super.__set__type(game.scene.location.LocationType.SEAT);
      super.__set__x(x);
      super.__set__y(y);
   }
   function destroy()
   {
      this._dirtyClip.removeMovieClip();
      this._orderClip.removeMovieClip();
      this._dirtyClip = null;
      this._orderClip = null;
      this._occupied = false;
   }
   function set occupied(occupied)
   {
      this._occupied = occupied;
   }
   function get occupied()
   {
      return this._occupied;
   }
   function set dirtyClip(dirtyClip)
   {
      this._dirtyClip = dirtyClip;
   }
   function get dirtyClip()
   {
      return this._dirtyClip;
   }
   function set orderClip(orderClip)
   {
      this._orderClip = orderClip;
   }
   function get orderClip()
   {
      return this._orderClip;
   }
}
