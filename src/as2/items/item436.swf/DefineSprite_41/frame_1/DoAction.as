interactive = false;
for(i = 1; i <= 5; i++)
{
   backVector["shard" + i]._visible = false;
   eventToCheck = "woodland_gotShard" + i;
   if(_root.avatar.checkEvent(eventToCheck))
   {
      backVector["shard" + i]._visible = true;
   }
}
