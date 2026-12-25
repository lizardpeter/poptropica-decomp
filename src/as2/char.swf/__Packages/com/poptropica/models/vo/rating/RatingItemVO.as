class com.poptropica.models.vo.rating.RatingItemVO
{
   function RatingItemVO(pId, pRating) /*: 4 3 2 */
   {
      this._id = pId;
      this._rating = pRating;
   }
   function get id()
   {
      return this._id;
   }
   function get rating()
   {
      return this._rating;
   }
}
