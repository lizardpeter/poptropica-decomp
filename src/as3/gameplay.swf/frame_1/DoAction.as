function triggerAction(clip)
{
   var _loc4_ = partsList.length;
   for(var _loc1_ = 0; _loc1_ != _loc4_; _loc1_++)
   {
      _loc2_ = partsList[_loc1_];
      if(_loc2_ == "overshirt")
      {
         clip.body.overshirt.action();
      }
      else
      {
         clip[_loc2_].action();
      }
   }
}
function triggerTracking(clip)
{
   var _loc7_ = partsList.length;
   for(var _loc4_ = 0; _loc4_ != _loc7_; _loc4_++)
   {
      _loc5_ = partsList[_loc4_];
      _loc3_ = clip[_loc5_].tracking;
      if(_loc5_ == "overshirt")
      {
         _loc3_ = clip.body.overshirt.tracking;
      }
      if(_loc3_)
      {
         numPresses++;
         if(getTimer() - spaceBarTimer > 5000)
         {
            _loc2_ = _loc3_.split(",");
            trace("TriggerSpaceBar: " + numPresses);
            if(numPresses == 1)
            {
               _root.trackCampaign(_loc2_[0], "TriggerSpaceBar", _loc2_[1], _loc2_[2]);
            }
            else
            {
               _root.trackCampaign(_loc2_[0], "TriggerSpaceBar", _loc2_[1], _loc2_[2], String(numPresses));
            }
            spaceBarTimer = getTimer();
            numPresses = 0;
         }
         return;
      }
   }
}
function getPrefix()
{
   if(_root.Settings.data.Prefix == undefined)
   {
      loadPrefix();
      return "";
   }
   else
   {
      return _root.Settings.data.Prefix;
   }
}
function loadPrefix()
{
   var _loc4_ = new LoadVars();
   var _loc3_ = new LoadVars();
   _loc3_.onLoad = function()
   {
      if(this.prefix != undefined)
      {
         _root.Settings.data.lastPrefixUpdate = new Date();
         _root.Settings.data.Prefix = this.prefix;
      }
      else
      {
         _root.Settings.data.Prefix = "";
      }
      setTimeout(loadPrefix, 1800000);
   };
   _loc4_.sendAndLoad("/getPrefix.php", _loc3_, "POST");
}
function checkPrefixUpdate()
{
   if(_root.Settings.data.Prefix)
   {
      _loc2_ = new Date() - _root.Settings.data.lastPrefixUpdate;
      if(isNaN(_loc2_) || _loc2_ > 1800000)
      {
         loadPrefix();
      }
      else
      {
         setTimeout(loadPrefix, 1800000 - _loc2_);
      }
   }
   else
   {
      loadPrefix();
   }
}
function loadMMOPrefix()
{
   var _loc4_ = new LoadVars();
   var _loc3_ = new LoadVars();
   _loc3_.onLoad = function()
   {
      if(this.prefix != undefined)
      {
         MMOprefix = this.prefix;
      }
      _root.nextFrame();
   };
   _loc4_.sendAndLoad("/getMMOPrefix.php", _loc3_, "POST");
}
function getMMOPrefix()
{
   return MMOprefix;
}
function bitOR(a, b) /*: 5 4 3 */
{
   var _loc1_ = a & 1 | b & 1;
   var _loc2_ = a >>> 1 | b >>> 1;
   return _loc2_ << 1 | _loc1_;
}
function bitXOR(a, b) /*: 5 4 3 */
{
   var _loc1_ = a & 1 ^ b & 1;
   var _loc2_ = a >>> 1 ^ b >>> 1;
   return _loc2_ << 1 | _loc1_;
}
function bitAND(a, b) /*: 5 4 3 */
{
   var _loc1_ = a & 1 & (b & 1);
   var _loc2_ = a >>> 1 & b >>> 1;
   return _loc2_ << 1 | _loc1_;
}
function addme(x, y) /*: 5 4 3 */
{
   var _loc1_ = (x & 65535) + (y & 65535);
   var _loc2_ = (x >> 16) + (y >> 16) + (_loc1_ >> 16);
   return _loc2_ << 16 | _loc1_ & 65535;
}
function rhex(num)
{
   str = "";
   for(j = 0; j <= 3; j++)
   {
      str += hex_chr.charAt(num >> j * 8 + 4 & 15) + hex_chr.charAt(num >> j * 8 & 15);
   }
   return str;
}
function str2blks_MD5(str)
{
   nblk = (str.length + 8 >> 6) + 1;
   blks = new Array(nblk * 16);
   for(i = 0; i < nblk * 16; i++)
   {
      blks[i] = 0;
   }
   for(i = 0; i < str.length; i++)
   {
      blks[i >> 2] |= str.charCodeAt(i) << (str.length * 8 + i) % 4 * 8;
   }
   blks[i >> 2] |= 128 << (str.length * 8 + i) % 4 * 8;
   var _loc2_ = str.length * 8;
   blks[nblk * 16 - 2] = _loc2_ & 255;
   blks[nblk * 16 - 2] |= (_loc2_ >>> 8 & 255) << 8;
   blks[nblk * 16 - 2] |= (_loc2_ >>> 16 & 255) << 16;
   blks[nblk * 16 - 2] |= (_loc2_ >>> 24 & 255) << 24;
   return blks;
}
function rol(num, cnt)
{
   return num << cnt | num >>> 32 - cnt;
}
function cmn(q, a, b, x, s, t) /*: 7 5 4 2 6 3 1 */
{
   return addme(rol(addme(addme(a, q), addme(x, t)), s), b);
}
function ff(a, b, c, d, x, s, t) /*: 8 6 1 3 2 7 5 4 */
{
   return cmn(bitOR(bitAND(b, c), bitAND(b ^ 4294967295.0, d)), a, b, x, s, t);
}
function gg(a, b, c, d, x, s, t) /*: 8 6 2 3 1 7 5 4 */
{
   return cmn(bitOR(bitAND(b, d), bitAND(c, d ^ 4294967295.0)), a, b, x, s, t);
}
function hh(a, b, c, d, x, s, t) /*: 8 6 1 3 2 7 5 4 */
{
   return cmn(bitXOR(bitXOR(b, c), d), a, b, x, s, t);
}
function ii(a, b, c, d, x, s, t) /*: 8 6 1 3 2 7 5 4 */
{
   return cmn(bitXOR(c, bitOR(b, d ^ 4294967295.0)), a, b, x, s, t);
}
function calcMD5(str)
{
   x = str2blks_MD5(str);
   a = 1732584193;
   b = -271733879;
   c = -1732584194;
   d = 271733878;
   var _loc1_ = undefined;
   for(i = 0; i < x.length; i += 16)
   {
      olda = a;
      oldb = b;
      oldc = c;
      oldd = d;
      _loc1_ = 0;
      a = ff(a, b, c, d, x[i + 0], 7, -680876936);
      d = ff(d, a, b, c, x[i + 1], 12, -389564586);
      c = ff(c, d, a, b, x[i + 2], 17, 606105819);
      b = ff(b, c, d, a, x[i + 3], 22, -1044525330);
      a = ff(a, b, c, d, x[i + 4], 7, -176418897);
      d = ff(d, a, b, c, x[i + 5], 12, 1200080426);
      c = ff(c, d, a, b, x[i + 6], 17, -1473231341);
      b = ff(b, c, d, a, x[i + 7], 22, -45705983);
      a = ff(a, b, c, d, x[i + 8], 7, 1770035416);
      d = ff(d, a, b, c, x[i + 9], 12, -1958414417);
      c = ff(c, d, a, b, x[i + 10], 17, -42063);
      b = ff(b, c, d, a, x[i + 11], 22, -1990404162);
      a = ff(a, b, c, d, x[i + 12], 7, 1804603682);
      d = ff(d, a, b, c, x[i + 13], 12, -40341101);
      c = ff(c, d, a, b, x[i + 14], 17, -1502002290);
      b = ff(b, c, d, a, x[i + 15], 22, 1236535329);
      a = gg(a, b, c, d, x[i + 1], 5, -165796510);
      d = gg(d, a, b, c, x[i + 6], 9, -1069501632);
      c = gg(c, d, a, b, x[i + 11], 14, 643717713);
      b = gg(b, c, d, a, x[i + 0], 20, -373897302);
      a = gg(a, b, c, d, x[i + 5], 5, -701558691);
      d = gg(d, a, b, c, x[i + 10], 9, 38016083);
      c = gg(c, d, a, b, x[i + 15], 14, -660478335);
      b = gg(b, c, d, a, x[i + 4], 20, -405537848);
      a = gg(a, b, c, d, x[i + 9], 5, 568446438);
      d = gg(d, a, b, c, x[i + 14], 9, -1019803690);
      c = gg(c, d, a, b, x[i + 3], 14, -187363961);
      b = gg(b, c, d, a, x[i + 8], 20, 1163531501);
      a = gg(a, b, c, d, x[i + 13], 5, -1444681467);
      d = gg(d, a, b, c, x[i + 2], 9, -51403784);
      c = gg(c, d, a, b, x[i + 7], 14, 1735328473);
      b = gg(b, c, d, a, x[i + 12], 20, -1926607734);
      a = hh(a, b, c, d, x[i + 5], 4, -378558);
      d = hh(d, a, b, c, x[i + 8], 11, -2022574463);
      c = hh(c, d, a, b, x[i + 11], 16, 1839030562);
      b = hh(b, c, d, a, x[i + 14], 23, -35309556);
      a = hh(a, b, c, d, x[i + 1], 4, -1530992060);
      d = hh(d, a, b, c, x[i + 4], 11, 1272893353);
      c = hh(c, d, a, b, x[i + 7], 16, -155497632);
      b = hh(b, c, d, a, x[i + 10], 23, -1094730640);
      a = hh(a, b, c, d, x[i + 13], 4, 681279174);
      d = hh(d, a, b, c, x[i + 0], 11, -358537222);
      c = hh(c, d, a, b, x[i + 3], 16, -722521979);
      b = hh(b, c, d, a, x[i + 6], 23, 76029189);
      a = hh(a, b, c, d, x[i + 9], 4, -640364487);
      d = hh(d, a, b, c, x[i + 12], 11, -421815835);
      c = hh(c, d, a, b, x[i + 15], 16, 530742520);
      b = hh(b, c, d, a, x[i + 2], 23, -995338651);
      a = ii(a, b, c, d, x[i + 0], 6, -198630844);
      d = ii(d, a, b, c, x[i + 7], 10, 1126891415);
      c = ii(c, d, a, b, x[i + 14], 15, -1416354905);
      b = ii(b, c, d, a, x[i + 5], 21, -57434055);
      a = ii(a, b, c, d, x[i + 12], 6, 1700485571);
      d = ii(d, a, b, c, x[i + 3], 10, -1894986606);
      c = ii(c, d, a, b, x[i + 10], 15, -1051523);
      b = ii(b, c, d, a, x[i + 1], 21, -2054922799);
      a = ii(a, b, c, d, x[i + 8], 6, 1873313359);
      d = ii(d, a, b, c, x[i + 15], 10, -30611744);
      c = ii(c, d, a, b, x[i + 6], 15, -1560198380);
      b = ii(b, c, d, a, x[i + 13], 21, 1309151649);
      a = ii(a, b, c, d, x[i + 4], 6, -145523070);
      d = ii(d, a, b, c, x[i + 11], 10, -1120210379);
      c = ii(c, d, a, b, x[i + 2], 15, 718787259);
      b = ii(b, c, d, a, x[i + 9], 21, -343485551);
      a = addme(a, olda);
      b = addme(b, oldb);
      c = addme(c, oldc);
      d = addme(d, oldd);
   }
   return rhex(a) + rhex(b) + rhex(c) + rhex(d);
}
function hex_md5(s)
{
   return binl2hex(core_md5(str2binl(s), s.length * chrsz));
}
function b64_md5(s)
{
   return binl2b64(core_md5(str2binl(s), s.length * chrsz));
}
function str_md5(s)
{
   return binl2str(core_md5(str2binl(s), s.length * chrsz));
}
function hex_hmac_md5(key, data)
{
   return binl2hex(core_hmac_md5(key, data));
}
function b64_hmac_md5(key, data)
{
   return binl2b64(core_hmac_md5(key, data));
}
function str_hmac_md5(key, data)
{
   return binl2str(core_hmac_md5(key, data));
}
function md5_vm_test()
{
   return hex_md5("abc") == "900150983cd24fb0d6963f7d28e17f72";
}
function core_md5(x, len)
{
   x[len >> 5] |= 128 << len % 32;
   x[(len + 64 >>> 9 << 4) + 14] = len;
   var _loc4_ = 1732584193;
   var _loc3_ = -271733879;
   var _loc2_ = -1732584194;
   var _loc1_ = 271733878;
   for(var _loc5_ = 0; _loc5_ < x.length; _loc5_ += 16)
   {
      _loc10_ = _loc4_;
      _loc9_ = _loc3_;
      _loc8_ = _loc2_;
      _loc7_ = _loc1_;
      _loc4_ = md5_ff(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 0], 7, -680876936);
      _loc1_ = md5_ff(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 1], 12, -389564586);
      _loc2_ = md5_ff(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 2], 17, 606105819);
      _loc3_ = md5_ff(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 3], 22, -1044525330);
      _loc4_ = md5_ff(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 4], 7, -176418897);
      _loc1_ = md5_ff(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 5], 12, 1200080426);
      _loc2_ = md5_ff(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 6], 17, -1473231341);
      _loc3_ = md5_ff(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 7], 22, -45705983);
      _loc4_ = md5_ff(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 8], 7, 1770035416);
      _loc1_ = md5_ff(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 9], 12, -1958414417);
      _loc2_ = md5_ff(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 10], 17, -42063);
      _loc3_ = md5_ff(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 11], 22, -1990404162);
      _loc4_ = md5_ff(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 12], 7, 1804603682);
      _loc1_ = md5_ff(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 13], 12, -40341101);
      _loc2_ = md5_ff(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 14], 17, -1502002290);
      _loc3_ = md5_ff(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 15], 22, 1236535329);
      _loc4_ = md5_gg(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 1], 5, -165796510);
      _loc1_ = md5_gg(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 6], 9, -1069501632);
      _loc2_ = md5_gg(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 11], 14, 643717713);
      _loc3_ = md5_gg(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 0], 20, -373897302);
      _loc4_ = md5_gg(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 5], 5, -701558691);
      _loc1_ = md5_gg(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 10], 9, 38016083);
      _loc2_ = md5_gg(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 15], 14, -660478335);
      _loc3_ = md5_gg(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 4], 20, -405537848);
      _loc4_ = md5_gg(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 9], 5, 568446438);
      _loc1_ = md5_gg(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 14], 9, -1019803690);
      _loc2_ = md5_gg(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 3], 14, -187363961);
      _loc3_ = md5_gg(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 8], 20, 1163531501);
      _loc4_ = md5_gg(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 13], 5, -1444681467);
      _loc1_ = md5_gg(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 2], 9, -51403784);
      _loc2_ = md5_gg(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 7], 14, 1735328473);
      _loc3_ = md5_gg(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 12], 20, -1926607734);
      _loc4_ = md5_hh(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 5], 4, -378558);
      _loc1_ = md5_hh(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 8], 11, -2022574463);
      _loc2_ = md5_hh(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 11], 16, 1839030562);
      _loc3_ = md5_hh(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 14], 23, -35309556);
      _loc4_ = md5_hh(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 1], 4, -1530992060);
      _loc1_ = md5_hh(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 4], 11, 1272893353);
      _loc2_ = md5_hh(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 7], 16, -155497632);
      _loc3_ = md5_hh(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 10], 23, -1094730640);
      _loc4_ = md5_hh(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 13], 4, 681279174);
      _loc1_ = md5_hh(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 0], 11, -358537222);
      _loc2_ = md5_hh(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 3], 16, -722521979);
      _loc3_ = md5_hh(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 6], 23, 76029189);
      _loc4_ = md5_hh(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 9], 4, -640364487);
      _loc1_ = md5_hh(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 12], 11, -421815835);
      _loc2_ = md5_hh(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 15], 16, 530742520);
      _loc3_ = md5_hh(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 2], 23, -995338651);
      _loc4_ = md5_ii(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 0], 6, -198630844);
      _loc1_ = md5_ii(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 7], 10, 1126891415);
      _loc2_ = md5_ii(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 14], 15, -1416354905);
      _loc3_ = md5_ii(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 5], 21, -57434055);
      _loc4_ = md5_ii(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 12], 6, 1700485571);
      _loc1_ = md5_ii(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 3], 10, -1894986606);
      _loc2_ = md5_ii(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 10], 15, -1051523);
      _loc3_ = md5_ii(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 1], 21, -2054922799);
      _loc4_ = md5_ii(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 8], 6, 1873313359);
      _loc1_ = md5_ii(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 15], 10, -30611744);
      _loc2_ = md5_ii(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 6], 15, -1560198380);
      _loc3_ = md5_ii(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 13], 21, 1309151649);
      _loc4_ = md5_ii(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 4], 6, -145523070);
      _loc1_ = md5_ii(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 11], 10, -1120210379);
      _loc2_ = md5_ii(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 2], 15, 718787259);
      _loc3_ = md5_ii(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 9], 21, -343485551);
      _loc4_ = safe_add(_loc4_, _loc10_);
      _loc3_ = safe_add(_loc3_, _loc9_);
      _loc2_ = safe_add(_loc2_, _loc8_);
      _loc1_ = safe_add(_loc1_, _loc7_);
   }
   return Array(_loc4_, _loc3_, _loc2_, _loc1_);
}
function md5_cmn(q, a, b, x, s, t) /*: 7 5 4 2 6 3 1 */
{
   return safe_add(bit_rol(safe_add(safe_add(a, q), safe_add(x, t)), s), b);
}
function md5_ff(a, b, c, d, x, s, t) /*: 8 6 1 3 2 7 5 4 */
{
   return md5_cmn(b & c | (b ^ 4294967295.0) & d, a, b, x, s, t);
}
function md5_gg(a, b, c, d, x, s, t) /*: 8 6 2 3 1 7 5 4 */
{
   return md5_cmn(b & d | c & (d ^ 4294967295.0), a, b, x, s, t);
}
function md5_hh(a, b, c, d, x, s, t) /*: 8 6 1 3 2 7 5 4 */
{
   return md5_cmn(b ^ c ^ d, a, b, x, s, t);
}
function md5_ii(a, b, c, d, x, s, t) /*: 8 6 1 3 2 7 5 4 */
{
   return md5_cmn(c ^ (b | d ^ 4294967295.0), a, b, x, s, t);
}
function core_hmac_md5(key, data)
{
   var _loc2_ = str2binl(key);
   if(_loc2_.length > 16)
   {
      _loc2_ = core_md5(_loc2_, key.length * chrsz);
   }
   var _loc3_ = Array(16);
   var _loc4_ = Array(16);
   for(var _loc1_ = 0; _loc1_ < 16; _loc1_++)
   {
      _loc3_[_loc1_] = _loc2_[_loc1_] ^ 909522486;
      _loc4_[_loc1_] = _loc2_[_loc1_] ^ 1549556828;
   }
   var _loc5_ = core_md5(_loc3_.concat(str2binl(data)), 512 + data.length * chrsz);
   return core_md5(_loc4_.concat(_loc5_), 640);
}
function safe_add(x, y) /*: 5 4 3 */
{
   var _loc1_ = (x & 65535) + (y & 65535);
   var _loc2_ = (x >> 16) + (y >> 16) + (_loc1_ >> 16);
   return _loc2_ << 16 | _loc1_ & 65535;
}
function bit_rol(num, cnt)
{
   return num << cnt | num >>> 32 - cnt;
}
function str2binl(str)
{
   var _loc3_ = Array();
   var _loc4_ = (1 << chrsz) - 1;
   for(var _loc1_ = 0; _loc1_ < str.length * chrsz; _loc1_ += chrsz)
   {
      _loc3_[_loc1_ >> 5] |= (str.charCodeAt(_loc1_ / chrsz) & _loc4_) << _loc1_ % 32;
   }
   return _loc3_;
}
function binl2str(bin)
{
   var _loc3_ = "";
   var _loc4_ = (1 << chrsz) - 1;
   for(var _loc1_ = 0; _loc1_ < bin.length * 32; _loc1_ += chrsz)
   {
      _loc3_ += String.fromCharCode(bin[_loc1_ >> 5] >>> _loc1_ % 32 & _loc4_);
   }
   return _loc3_;
}
function binl2hex(binarray)
{
   var _loc3_ = hexcase ? "0123456789ABCDEF" : "0123456789abcdef";
   var _loc4_ = "";
   for(var _loc1_ = 0; _loc1_ < binarray.length * 4; _loc1_++)
   {
      _loc4_ += _loc3_.charAt(binarray[_loc1_ >> 2] >> _loc1_ % 4 * 8 + 4 & 15) + _loc3_.charAt(binarray[_loc1_ >> 2] >> _loc1_ % 4 * 8 & 15);
   }
   return _loc4_;
}
function binl2b64(binarray)
{
   var _loc6_ = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
   var _loc4_ = "";
   for(var _loc2_ = 0; _loc2_ < binarray.length * 4; _loc2_ += 3)
   {
      _loc5_ = (binarray[_loc2_ >> 2] >> 8 * (_loc2_ % 4) & 255) << 16 | (binarray[_loc2_ + 1 >> 2] >> 8 * ((_loc2_ + 1) % 4) & 255) << 8 | binarray[_loc2_ + 2 >> 2] >> 8 * ((_loc2_ + 2) % 4) & 255;
      for(_loc1_ = 0; _loc1_ < 4; _loc1_++)
      {
         if(_loc2_ * 8 + _loc1_ * 6 > binarray.length * 32)
         {
            _loc4_ += b64pad;
         }
         else
         {
            _loc4_ += _loc6_.charAt(_loc5_ >> 6 * (3 - _loc1_) & 63);
         }
      }
   }
   return _loc4_;
}
function initTraceSO(grantAccess)
{
   _root.traceSO = SharedObject.getLocal("trace", "/");
   if(_root.traceSO.data.debug2Access == true || grantAccess)
   {
      _root.traceSO.data.debug2Access = true;
      _root.debugAccess = true;
      if(_root.traceSO.data.commandHistory == undefined)
      {
         _root.traceSO.data.commandHistory = new Array();
         _root.traceSO.data.historyIndex = 0;
         _root.traceSO.data.trcVisible = false;
         _root.traceSO.data.devVisible = false;
         _root.traceSO.data.trcLoading = false;
      }
   }
   _root.traceSO.flush();
}
function trc(msg)
{
   if(!_root.trace_txt)
   {
      _loc3_ = new TextFormat();
      _loc3_.color = 65280;
      _root.trace_txt = this.createTextField("trace_txt", 10000000, 1, 1, 400, 200);
      _root.trace_txt.border = true;
      _root.trace_txt.background = true;
      _root.trace_txt.backgroundColor = 16777215;
      _root.trace_txt.setTextFormat(_loc3_);
      _root.trace_txt._visible = _root.traceSO.data.trcVisible == undefined ? false : _root.traceSO.data.trcVisible;
   }
   else
   {
      _root.trace_txt.text += msg + "\n";
      _root.trace_txt.scroll = _root.trace_txt.maxscroll;
      _proxy.proxySend("traceMethod", substr, String(msg));
   }
}
function mkConsole()
{
   var _loc3_ = this.createTextField("dev_console", 9999999, 125, stageHeight - 30, 400, 20);
   _loc3_.type = "input";
   _loc3_.border = true;
   _loc3_.background = true;
   _loc3_.multiline = true;
   Selection.setFocus(_loc3_);
   _loc3_._visible = _root.traceSO.data.devVisible == undefined ? false : _root.traceSO.data.devVisible;
   var me = this;
   _loc3_.oldText = "";
   _loc3_.onChanged = function(tf)
   {
      if(this.text.indexOf("\r") != -1)
      {
         me.parseCmd(this.oldText);
         this.text = "";
      }
      this.oldText = this.text;
   };
}
function parseCmd(cmd)
{
   _root.traceSO.data.commandHistory.push(cmd);
   _root.traceSO.flush();
   _root.traceSO.data.historyIndex = _root.traceSO.data.commandHistory.length;
   var a = cmd.split(" ");
   for(i in a)
   {
      switch(a[i])
      {
         case "true":
            a[i] = true;
            break;
         case "false":
            a[i] = false;
            break;
      }
   }
   var cmd1 = a.shift();
   if(hex_md5(cmd1) == "208d9a85cdac8289c0a2af5184087e3b")
   {
      _root.debugAccess = true;
      initTraceSO(true);
   }
   if(_root.debugAccess)
   {
      switch(cmd1)
      {
         case "soar":
            if(!_root.camera.scene.char.soaring)
            {
               _root.camera.scene.char.soaring = true;
            }
            else
            {
               _root.camera.scene.char.soaring = false;
            }
            break;
         case "loadScene":
            var scene = a.shift();
            var island = a.shift();
            if(scene)
            {
               if(island)
               {
                  _root.camera.scene.char.loadScene(scene, 100, 400, island);
               }
               else
               {
                  _root.camera.scene.char.loadScene(scene, 100, 400);
               }
            }
            break;
         case "getItem":
            var item = a.shift();
            var itemNum = Number(item);
            if(item > 0)
            {
               _root.camera.scene.char.avatar.getItem(itemNum);
            }
            break;
         case "deleteItem":
            var item = a.shift();
            var itemNum = Number(item);
            _root.camera.scene.char.avatar.deleteItem(itemNum);
            break;
         case "checkEvent":
            var event = a.shift();
            var eventName = String(event);
            _root.trc(_root.camera.scene.char.avatar.checkEvent(eventName) ? eventName + " true\n" : eventName + "false\n");
            break;
         case "deleteEvent":
            var event = a.shift();
            var eventName = String(event);
            _root.camera.scene.char.avatar.deleteEvent(eventName);
            break;
         case "completeEvent":
            var event = a.shift();
            var eventName = String(event);
            if(event)
            {
               _root.camera.scene.char.avatar.completeEvent(eventName);
            }
            break;
         case "createNewPlayer":
            _root.camera.scene.char.createNewPlayer();
            break;
         case "trace":
            var path = a.shift().split(".");
            var trcObj = _root;
            for(var i = 0; i < path.length; i++)
            {
               trcObj = trcObj[path[i]];
            }
            _root.trc(trcObj);
            break;
         case "clear":
            _root.trace_txt.text = "";
            break;
         case "clearHistory":
            delete _root.traceSO.data.commandHistory;
            _root.traceSO.data.commandHistory = new Array();
            _root.traceSO.data.historyIndex = 0;
            _root.traceSO.flush();
            break;
         case "traceHistory":
            for(var i in _root.traceSO.data.commandHistory)
            {
               _root.trc(i + " => " + _root.traceSO.data.commandHistory[i]);
            }
            break;
         case "traceReturn":
            for(var i in _root.consoleReturnVal)
            {
               _root.trc(i + " => " + _root.consoleReturnVal[i]);
            }
            break;
         case "traceLoading":
            _root.traceSO.data.trcLoading = !_root.traceSO.data.trcLoading;
            break;
         case "loadFPS":
            com.lifeztream.debug.FPS.start(31, "right");
            break;
         case "closeFPS":
            com.lifeztream.debug.FPS.stop();
            break;
         case "login":
            var username = a.shift();
            var passhash = a.shift();
            legacyLogin = false;
            tryLogin(username, passhash);
            break;
         case "showVideoOverlay":
            flash.external.ExternalInterface.call("showVideoOverlay");
            break;
         default:
            var obj = eval(cmd1);
            if(obj == null)
            {
               return;
            }
            var varStr = String(a.shift());
            if(obj[varStr] instanceof Function)
            {
               delete _root.consoleReturnVal;
               _root.consoleReturnVal = new Object();
               var func = obj[varStr];
               _root.consoleReturnVal[varStr] = func.apply(obj, a);
               break;
            }
            var v = a.shift();
            if(isNaN(v) != true)
            {
               obj[varStr] = Number(v);
               break;
            }
            obj[varStr] = v;
      }
   }
}
function tryLogin(username, hash)
{
   var _loc3_ = new LoadVars();
   var _loc4_ = new LoadVars();
   _root.takeClick._visible = true;
   _loc4_.onLoad = function()
   {
      if(this.answer == "ok")
      {
         doLogin(this, hash);
      }
      else
      {
         _root.takeClick._visible = false;
         getURL("javascript:alert('Bad username/password hash combination!')");
      }
   };
   _loc3_.login = username;
   _loc3_.pass_hash = hash;
   _loc3_.v = 2;
   var _loc5_ = SharedObject.getLocal("TransitToken", "/");
   _loc5_.clear();
   trace("[trace.as] :: clearing transit token on login!");
   _loc3_.sendAndLoad(_root.getPrefix() + "/login.php", _loc4_, "POST");
}
function checkStatusBeforeLoad(receiver, hash)
{
   var _loc2_ = com.poptropica.util.StatusManager.getInstance();
   _loc2_.checkStatus(Delegate.create(this, doLogin, receiver, hash));
}
function doLogin(receiver, hash)
{
   trace("[trace.as] doLogin");
   trace("the json: " + receiver.json);
   var _loc2_ = SharedObject.getLocal("Char", "/");
   trace("CharLSO");
   for(var _loc6_ in _loc2_.data)
   {
      trace(_loc6_ + " := " + _loc2_.data[_loc6_]);
   }
   var _loc7_ = SharedObject.getLocal("TransitToken", "/");
   trace("TTLSO");
   for(var _loc6_ in _loc7_.data)
   {
      trace(_loc6_ + " := " + _loc7_.data[_loc6_]);
   }
   var _loc4_ = undefined;
   if(receiver.json)
   {
      _loc4_ = jsonLib.parse(receiver.json);
   }
   var _loc9_ = _loc4_.look.split(",");
   _root.camera.scene.char.avatar.gotoAndStop(1);
   _root.camera.scene.char.avatar.saveLook(_loc9_);
   _root.camera.scene.char.avatar.nextFrame();
   _root.camera.scene.char.avatar.saveLogin(_loc4_.login);
   _loc2_.data.password = hash;
   lastIsland = _loc4_.island;
   lastRoom = _loc4_.last_room;
   root.logWWW("returning " + gUserName + " (aka " + _loc4_.login + ") json: " + json);
   trace("Login :: last island : " + lastIsland + " last room : " + lastRoom);
   var _loc11_ = SharedObject.getLocal("TransitToken", "/");
   if(lastIsland.toLowerCase().indexOf("carrot") > -1)
   {
      lastIsland = "Carrot";
      lastRoom = "GlobalAS3Embassy";
      trace("Login :: rerouting to as3 24 carrot");
   }
   if("Poptropolis" == lastIsland)
   {
      if("GlobalAS3Embassy" != lastRoom)
      {
         trace("Player was on AS2 Poptropolis scene (" + lastRoom + ") before, must redirect to AS3 Poptropolis main now");
         lastRoom = "GlobalAS3Embassy";
         _loc11_.data.prevScene = "game.scenes.poptropolis.mainStreet.MainStreet";
      }
   }
   if(lastRoom == undefined || lastRoom == "")
   {
      lastIsland = "Early";
      lastRoom = "City2";
   }
   else
   {
      _loc2_.data[lastRoom + "xPos"] = _loc4_.lastx;
      _loc2_.data[lastRoom + "yPos"] = _loc4_.lasty;
   }
   _root.camera.scene.char.avatar.saveVisited(_loc4_.map);
   _root.camera.scene.char.avatar.saveGames(_loc4_.games);
   _loc2_.data.firstName = _loc4_.firstname;
   _loc2_.data.lastName = _loc4_.lastname;
   _loc2_.data.age = _loc4_.age;
   var _loc8_ = _loc4_.scores.split("*");
   for(var _loc5_ = 0; _loc5_ < _loc8_.length; _loc5_++)
   {
      _loc3_ = _loc8_[_loc5_].split(";");
      _loc2_.data[_loc3_[0] + "Score"] = _loc3_[1];
      _loc2_.data[_loc3_[0] + "Wins"] = _loc3_[2];
      _loc2_.data[_loc3_[0] + "Losses"] = _loc3_[3];
   }
   _loc2_.data.mem_status = _loc4_.memstatus;
   _loc2_.data.mem_date = _loc4_.memdate;
   _loc2_.data.mem_timestamp = new Date().getTime();
   if(_loc4_.userData)
   {
      _loc2_.data.userData = jsonLib.parse(unescape(_loc4_.userData));
   }
   _loc2_.data.pickedItems = _loc4_.pickedItems;
   if(_loc2_.data.pickedItems == undefined)
   {
      _loc2_.data.pickedItems = "";
   }
   _loc2_.data.Registred = true;
   _loc2_.data.dbid = _loc4_.dbid;
   _root.camera.scene.char.avatar.saveCredits(_loc4_.credits);
   _root.camera.scene.char.avatar.saveCreditChange(_loc4_.credit_change);
   _root.camera.scene.char.avatar.saveRecent(_loc4_.recent);
   _root.camera.scene.char.avatar.checkCurrentCampaigns();
   _root.createEmptyMovieClip("exit", 1);
   _root.exit.room = lastRoom;
   _root.exit.island = lastIsland;
   _root.exit.startup_path = "home";
   EventToTrack = "LoginCompleted";
   CharacterGrade = _loc4_.age - 5;
   if(_loc2_.data.gender == 0)
   {
      CharacterGender = "F";
   }
   else
   {
      CharacterGender = "M";
   }
   _loc2_.data.parentEmail = _loc4_.parent_email;
   _loc2_.data.parentEmailStatus = _loc4_.has_parent_email;
   _loc2_.data.dbid = _loc4_.dbid;
   _loc2_.data.last_room = _loc4_.last_room;
   _loc2_.data.last_island = _loc4_.island;
   _loc2_.data.last_x = _loc4_.lastx;
   _loc2_.data.last_y = _loc4_.lasty;
   _loc2_.data.flush();
   com.poptropica.sections.friendsHub.FriendsViewCounter.startNewCounter("hub");
   com.poptropica.sections.friendsHub.FriendsViewCounter.startNewCounter("friends_profile");
   loadBase();
}
function loadBase()
{
   if(utils.Utils.isNull(_root.exit.island))
   {
      trace("perf : island is null!  Setting default island of early...");
      _root.exit.island = "Early";
   }
   trace("perf : loadBase : " + _root.exit.island);
   _root.camera.scene.char.avatar.updateIslandData(_root.exit.island, Delegate.create(this, loadBaseInternal));
}
function loadBaseInternal()
{
   if(legacyLogin)
   {
      _root.exit.getURL("base.php", "_self", "POST");
   }
   else
   {
      legacyLogin = true;
      _root.loadSceneAS3("game.scenes.hub.town.Town", 1650, 0, "left");
   }
}
function getFlashPrefix()
{
   if(_root.flashPrefix == undefined)
   {
      _loc3_ = new LocalConnection();
      _loc2_ = _loc3_.domain();
      if(_loc2_ == "localhost" || _loc2_ == "feta.fen.com")
      {
         _root.flashPrefix = "";
      }
      else
      {
         _root.flashPrefix = "http://" + _loc2_ + "/";
      }
      if(showTraces)
      {
         trc("Prefix: " + _root.flashPrefix);
      }
   }
   return _root.flashPrefix;
}
function wrapLoadClip()
{
   var baseLoadClip = MovieClipLoader.prototype.loadClip;
   var prefix = _root.getFlashPrefix();
   MovieClipLoader.prototype.loadClip = function(uri, tgt)
   {
      if(uri.indexOf("http://") != 0 && uri.indexOf("https://") != 0)
      {
         uri = prefix + uri;
      }
      if(showTraces)
      {
         trc("loadClip(\"" + uri + "\")");
      }
      return baseLoadClip.call(this, uri, tgt);
   };
}
function wrapLoadMovie()
{
   var prefix = _root.getFlashPrefix();
   MovieClip.prototype.loadMovie = function(uri)
   {
      if(uri.indexOf("http://") != 0 && uri.indexOf("https://") != 0)
      {
         uri = prefix + uri;
      }
      if(showTraces)
      {
         trc(typeof this + ".loadMovie(\"" + arguments.toString() + "\")");
      }
      try
      {
         if(arguments.length == 1)
         {
            loadMovie(uri, this);
         }
         else if(showTraces)
         {
            trc("loadMovie called with " + arguments.length + " arguments, ignored");
         }
      }
      catch(e:Error)
      {
         if(showTraces)
         {
            trc("loadMovie raised exception: " + e.message);
         }
      }
      if(showTraces)
      {
         trc("loadMovie returned");
      }
   };
}
function convertToBitmap(vectorArt, useSmoothing)
{
   if(useSmoothing == undefined)
   {
      useSmoothing = false;
   }
   var _loc6_ = vectorArt._name;
   var _loc8_ = vectorArt._rotation;
   var _loc10_ = vectorArt._xscale;
   var _loc9_ = vectorArt._yscale;
   var _loc3_ = 2;
   vectorArt._rotation = 0;
   vectorArt._xscale = vectorArt._yscale = 100;
   vectorArt._name += "VectorArt";
   var _loc5_ = new flash.geom.Matrix();
   _loc5_.translate(_loc3_, _loc3_);
   var _loc4_ = new flash.display.BitmapData(vectorArt._width + _loc3_ * 2, vectorArt._height + _loc3_ * 2, true, 16777215);
   var _loc2_ = vectorArt._parent.createEmptyMovieClip(_loc6_, vectorArt._parent.getNextHighestDepth());
   _loc2_.createEmptyMovieClip("bitmapClip", _loc2_.getNextHighestDepth());
   _loc2_.bm = _loc4_;
   _loc2_.bitmapClip.attachBitmap(_loc4_, 1, "auto", useSmoothing);
   _loc2_.bitmapClip._x = -_loc3_;
   _loc2_.bitmapClip._y = -_loc3_;
   _loc4_.draw(vectorArt, _loc5_);
   _loc2_._x = vectorArt._x;
   _loc2_._y = vectorArt._y;
   _loc2_._rotation = _loc8_;
   _loc2_._xscale = _loc10_;
   _loc2_._yscale = _loc9_;
   _loc2_.swapDepths(vectorArt);
   vectorArt._visible = false;
   vectorArt.removeMovieClip();
}
function makeForeground(source_mc, base, bg, rightLim, downLim)
{
   if(!base)
   {
      base = camera.scene;
   }
   if(!source_mc)
   {
      source_mc = base.fgVector;
   }
   if(!fg)
   {
      fg = base.fg;
   }
   if(!rightLim)
   {
      rightLim = base.rightLimit;
   }
   if(!downLim)
   {
      downLim = base.downLimit;
   }
   makeBitmap(source_mc, base, fg, rightLim, downLim, true, 1286142);
}
function makeBackground(source_mc, base, bg, rightLim, downLim) /*: 6 2 1 4 3 5 */
{
   if(!base)
   {
      base = camera.scene;
   }
   if(!source_mc)
   {
      source_mc = base.bgVector;
   }
   if(!bg)
   {
      bg = base.bg;
   }
   if(!rightLim)
   {
      rightLim = base.rightLimit;
   }
   if(!downLim)
   {
      downLim = base.downLimit;
   }
   makeBitmap(source_mc, base, bg, rightLim, downLim, true, 1286142);
}
function makeBackdrop(source_mc, base, bd, rightLim, downLim) /*: 7 3 2 5 4 6 */
{
   if(!base)
   {
      base = camera.scene;
   }
   if(!source_mc)
   {
      source_mc = base.bdVector;
   }
   if(!bd)
   {
      bd = base.bd;
   }
   if(!rightLim)
   {
      rightLim = base.rightLimit;
   }
   if(!downLim)
   {
      downLim = base.downLimit;
   }
   makeBitmap(source_mc, base, bd, rightLim, downLim, false, 4279476222.0, _root.bdScale);
}
function makeBitmap(source_mc, base, cont, mc_width, mc_height, transparent, fill, scale) /*: 18 11 8 14 17 16 12 13 15 */
{
   if(!scale)
   {
      scale = 1;
   }
   var _loc9_ = Math.ceil(mc_width / 2800);
   var _loc10_ = Math.ceil(mc_height / 2800);
   var _loc5_ = Math.ceil(mc_width / _loc9_);
   var _loc6_ = Math.ceil(mc_height / _loc10_);
   var _loc4_ = new flash.geom.Matrix();
   _loc4_.scale(scale, scale);
   var _loc7_ = undefined;
   var _loc3_ = undefined;
   for(var _loc2_ = 0; _loc2_ < _loc9_; _loc2_++)
   {
      for(_loc1_ = 0; _loc1_ < _loc10_; _loc1_++)
      {
         _loc7_ = base["bm" + _loc2_ + "_" + _loc1_] = new flash.display.BitmapData(_loc5_, _loc6_, transparent, fill);
         _loc3_ = cont.createEmptyMovieClip("mc" + _loc2_ + "_" + _loc1_, _loc2_ + _loc1_ * _loc9_);
         _loc3_.attachBitmap(_loc7_, 1, "auto", base.useSmoothing);
         _loc4_.tx = -_loc2_ * _loc5_;
         _loc4_.ty = -_loc1_ * _loc6_;
         _loc7_.draw(source_mc, _loc4_);
         _loc3_._x = _loc2_ * _loc5_ - _loc2_;
         _loc3_._y = _loc1_ * _loc6_ - _loc1_;
      }
   }
   source_mc._visible = false;
}
function useArrow()
{
   com.poptropica.util.Debug.trace("  gameplay::frame1::useArrow ", com.poptropica.util.Debug.VERBOSE_MESSAGE);
   _popController.setPointerDisplay("click");
}
function saveGame()
{
   com.poptropica.util.Debug.trace("  gameplay::frame1::saveGame ", com.poptropica.util.Debug.VERBOSE_MESSAGE);
   if(camera.scene.red5)
   {
      if(server)
      {
         server.call("changeStatus", null, "busy");
      }
   }
   if(navBar.btnSave.saved)
   {
      trackEvent("LogoutClicked");
      createEmptyMovieClip("popupClip2", popup2Depth);
      popupClip2.loadMovie("popups/logout.swf");
   }
   else
   {
      createEmptyMovieClip("popupClip2", popup2Depth);
      popupClip2.loadMovie("popups/register.swf");
   }
}
function doActiveCardAction()
{
   com.poptropica.util.Debug.trace("  gameplay::frame1::doActiveCardAction ", com.poptropica.util.Debug.VERBOSE_MESSAGE);
   trace("  gameplay::frame1::doActiveCardAction");
   trace("  _popModel.rt_mc=" + _popModel.__get__rt_mc());
   trace("  _popModel.rt_mc.section=" + _popModel.__get__rt_mc().section);
   trace("  _popModel.rt_mc.section.doActiveCardAction=" + _popModel.__get__rt_mc().section.doActiveCardAction);
   if(_popModel.__get__rt_mc().section && _popModel.__get__rt_mc().section.doActiveCardAction)
   {
      _popModel.__get__rt_mc().section.doActiveCardAction();
   }
}
function updateLatestGameplayBitmap()
{
   if(_root.camera.scene.getReturnToGameBitmap)
   {
      _popModel.__set__latest_gameplay_bm(_root.camera.scene.getReturnToGameBitmap());
      return;
   }
   var _loc12_ = _popModel.__get__gameplayMC();
   var _loc3_ = 370;
   var _loc4_ = 210;
   var _loc7_ = 60;
   var _loc10_ = camera.scene.char._x;
   var _loc11_ = camera.scene.char._y;
   var _loc5_ = -_loc10_ + _loc3_ / 2;
   var _loc6_ = -_loc11_ + _loc4_ / 2 + _loc7_;
   if(camera.scene.scaleFactor)
   {
      _loc2_ = 1 / camera.scene.scaleFactor;
   }
   else
   {
      _loc2_ = 1;
   }
   if(_root.camera.scene.char._x - _loc3_ / 2 < _root.camera.scene.leftLimit * _loc2_)
   {
      _loc5_ = _loc5_ - _loc3_ / 2 + (_root.camera.scene.char._x - _root.camera.scene.leftLimit * _loc2_);
   }
   if(_root.camera.scene.char._x + _loc3_ / 2 > _root.camera.scene.rightLimit * _loc2_)
   {
      _loc5_ -= _root.camera.scene.rightLimit * _loc2_ - (_root.camera.scene.char._x + _loc3_ / 2);
   }
   if(_root.camera.scene.char._y - _loc4_ / 2 - _loc7_ < _root.camera.scene.upLimit * _loc2_)
   {
      _loc6_ = _loc6_ - _loc4_ / 2 - _loc7_ + (_root.camera.scene.char._y - _root.camera.scene.upLimit * _loc2_);
   }
   if(_root.camera.scene.char._y + _loc4_ / 2 - _loc7_ > _root.camera.scene.downLimit * _loc2_)
   {
      _loc6_ -= _root.camera.scene.downLimit * _loc2_ - (_root.camera.scene.char._y + _loc4_ / 2 - _loc7_);
   }
   var _loc8_ = new flash.geom.Matrix();
   _loc8_.translate(_loc5_, _loc6_);
   var _loc9_ = new flash.display.BitmapData(_loc3_, _loc4_, false, 4294967295.0);
   _loc9_.draw(camera.scene, _loc8_);
   _popModel.__set__latest_gameplay_bm(_loc9_.clone());
}
function loadStoreItems(usr, msg) /*: 7 0 0 */
{
   var so = _root.camera.scene.char.avatar.FunBrain_so;
   if(so.data.costumeInfo != null)
   {
      msg.call(usr, so.data.costumeInfo, so.data.cardInfo);
      return;
   }
   var _loc5_ = new LoadVars();
   _loc5_.onLoad = function()
   {
      var _loc3_ = new asLib.JSON();
      var _loc2_ = _loc3_.parse(this.items_info);
      so.data.cardInfo = _loc2_["2001"];
      so.data.costumeInfo = _loc2_["2002"];
      msg.call(usr, so.data.costumeInfo, so.data.cardInfo);
   };
   _loc3_ = new LoadVars();
   _loc3_.cats = "2001|2002";
   _loc3_.v = "2";
   _loc3_.gender = _root.camera.scene.char.avatar.FunBrain_so.data.gender == 1 ? "M" : "F";
   _loc3_.member = com.poptropica.models.PopModel.getInstance().isActiveMember() ? "Y" : "N";
   _loc3_.sendAndLoad(_root.getPrefix() + "/list_redeemable_items.php", _loc5_, "POST");
}
function loadSceneChars(char_cnt) /*: 13 12 */
{
   var numChars = char_cnt + 1;
   var Chars = new Array();
   Chars.push(camera.scene.char);
   var _loc5_ = {onLoadError: function(mc, errCode, httpStatus)
   {
      trace("fr1 loadSceneChars: err " + errCode + " loading " + mc);
   }, onLoadStart: function(mc)
   {
   }, onLoadProgress: function(mc, bytesLoaded, bytesTotal) /*: 4 0 3 2 */
   {
      var _loc1_ = Math.round(100 * bytesLoaded / bytesTotal);
   }, onLoadComplete: function(mc, httpStatus)
   {
   }, onLoadInit: function()
   {
   }};
   var _loc4_ = new MovieClipLoader();
   _loc4_.addListener(_loc5_);
   _loc4_.loadClip("char.swf", camera.scene.char);
   var _loc3_ = undefined;
   for(var _loc2_ = 1; _loc2_ < numChars; _loc2_++)
   {
      _loc3_ = camera.scene["char" + _loc2_];
      Chars.push(_loc3_);
      if(_loc3_.isCreature)
      {
         _loc4_.loadClip("creature.swf", _loc3_);
      }
      else
      {
         _loc4_.loadClip("char.swf", _loc3_);
      }
   }
   this.createEmptyMovieClip("loadCheck", getNextHighestDepth());
   loadCheck.onEnterFrame = function()
   {
      for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
      {
         if(Chars[_loc2_].loadingFinished)
         {
            Chars[_loc2_] = null;
            numChars--;
         }
      }
      if(numChars == 0)
      {
         delete this.onEnterFrame;
         camera.scene.initChars();
         this.removeMovieClip();
      }
   };
}
function stopAllEnterFrameEvents(container, init, eventArray)
{
   if(container)
   {
      if(init)
      {
         gEnterFrameEvents[container] = new Array();
         eventArray = gEnterFrameEvents[container];
      }
      _loc2_ = undefined;
      _loc1_ = undefined;
      for(var _loc5_ in container)
      {
         _loc1_ = container[_loc5_];
         if(typeof _loc1_ == "movieclip" && _loc1_._parent == container)
         {
            if(_loc1_.onEnterFrame)
            {
               _loc2_ = new Object();
               _loc2_.clip = _loc1_;
               _loc2_.event = _loc1_.onEnterFrame;
               eventArray.push(_loc2_);
               if(_loc1_._name.indexOf("__tweener_controller__") > -1)
               {
                  caurina.transitions.Tweener.pauseAllTweens();
               }
               else
               {
                  _loc1_.onEnterFrame = placeHolderFunction;
               }
            }
            stopAllEnterFrameEvents(_loc1_, false, eventArray);
         }
      }
   }
}
function startAllEnterFrameEvents(container)
{
   var _loc2_ = gEnterFrameEvents[container];
   for(var _loc1_ = 0; _loc1_ < _loc2_.length; _loc1_++)
   {
      if(_loc2_[_loc1_].clip && _loc2_[_loc1_].clip.onEnterFrame == placeHolderFunction)
      {
         _loc2_[_loc1_].clip.onEnterFrame = _loc2_[_loc1_].event;
      }
      else if(_loc2_[_loc1_].clip._name.indexOf("__tweener_controller__") > -1)
      {
         caurina.transitions.Tweener.resumeAllTweens();
      }
   }
   delete gEnterFrameEvents[container];
}
function placeHolderFunction()
{
}
function pauseGame(fromFramework)
{
   if(fromFramework && popupClip && popupClip.pausedGame != true && !camera.scene.red5)
   {
      if(popupClip.pauseGame != undefined)
      {
         trace("Pause train robbery");
         popupClip.pauseGame();
      }
      popupClip.pausedGame = true;
      stopAllEnterFrameEvents(popupClip, true);
      pointer._visible = true;
   }
   else if(!fromFramework || fromFramework && !camera.scene.pausedGame)
   {
      com.poptropica.util.Debug.trace("  gameplay::frame1 pauseGame() ", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      _loc1_ = new flash.geom.Matrix();
      _loc1_.translate(camera._x, camera._y);
      cameraPaused._visible = true;
      cameraBitmap.draw(camera, _loc1_);
      camera._visible = false;
      camera.scene.pausedGame = true;
      delete camera.onEnterFrame;
      false;
      if(camera.scene.pauseGame)
      {
         camera.scene.pauseGame();
      }
      else if(!camera.scene.red5)
      {
         stopAllEnterFrameEvents(com.poptropica.models.PopModelConst.__get__gameplayMC(), true);
      }
   }
}
function unPauseGame(fromFramework)
{
   com.poptropica.util.Debug.trace("  gameplay::frame1 unPauseGame() ", com.poptropica.util.Debug.VERBOSE_MESSAGE);
   clickToUnPause._visible = false;
   btnPause.gotoAndStop(1);
   if(fromFramework && popupClip && !camera.scene.red5)
   {
      if(popupClip.pauseGame)
      {
         trace("unpause train robbery");
         popupClip.pauseGame();
      }
      popupClip.pausedGame = false;
      startAllEnterFrameEvents(popupClip);
      mcUnpauseLayer._visible = false;
   }
   else
   {
      camera._visible = true;
      cameraPaused._visible = false;
      camera.scene.pausedGame = false;
      if(camera.scene.useScalePan != true)
      {
         camera.onEnterFrame = pan;
      }
      else
      {
         camera.onEnterFrame = scalePan;
      }
      if(camera.scene.unPauseGame)
      {
         camera.scene.unPauseGame();
      }
      else if(camera.scene.resumeGame)
      {
         camera.scene.resumeGame();
      }
      else if(!camera.scene.red5)
      {
         startAllEnterFrameEvents(com.poptropica.models.PopModelConst.__get__gameplayMC());
      }
   }
   pointer._visible = true;
}
function springTo(clip, target, offsetX, offsetY, velX, velY, k, damp) /*: 3 0 0 0 0 2 1 0 0 */
{
   clip.vx = velX;
   clip.vy = velY;
   clip.onEnterFrame = function()
   {
      clip.ax = (target.coordinates.x + offsetX - clip._x) * k;
      clip.ay = (target.coordinates.y + offsetY - clip._y) * k;
      clip.vx += clip.ax;
      clip.vy += clip.ay;
      clip.vx *= damp;
      clip.vy *= damp;
      clip._x += clip.vx;
      clip._y += clip.vy;
   };
}
function setPosition(clip)
{
   clip._x = Math.round(com.poptropica.models.PopModelConst.__get__gameplayWidth() / 2 - clip.scene.char._x);
   clip._y = Math.round(com.poptropica.models.PopModelConst.__get__gameplayHeight() / 2 - (clip.scene.char._y - 90));
   if(clip._x > clip.scene.leftLimit)
   {
      clip._x = clip.scene.leftLimit;
   }
   else if(clip._x < com.poptropica.models.PopModelConst.__get__gameplayWidth() - clip.scene.rightLimit)
   {
      clip._x = com.poptropica.models.PopModelConst.__get__gameplayWidth() - clip.scene.rightLimit;
   }
   if(clip._y > clip.scene.upLimit)
   {
      clip._y = clip.scene.upLimit;
   }
   else if(clip._y < com.poptropica.models.PopModelConst.__get__gameplayHeight() - clip.scene.downLimit)
   {
      clip._y = com.poptropica.models.PopModelConst.__get__gameplayHeight() - clip.scene.downLimit;
   }
}
function scalePan()
{
   delX = Math.round((com.poptropica.models.PopModelConst.__get__gameplayWidth() / 2 - this.scene.panChar._x * this.scene.scaleFactor - this._x) / 4);
   delY = Math.round((com.poptropica.models.PopModelConst.__get__gameplayHeight() / 2 - (this.scene.panChar._y - 90) * this.scene.scaleFactor - this._y) / 4);
   r = Math.sqrt(delX * delX + delY * delY);
   if(r > panMax)
   {
      delX = panMax * (delX / r);
      delY = panMax * (delY / r);
   }
   if(delX > 0)
   {
      if(this._x + delX < this.scene.leftLimit)
      {
         this._x += delX;
      }
      else
      {
         this._x = this.scene.leftLimit;
      }
   }
   else if(delX < 0)
   {
      if(this._x + delX > com.poptropica.models.PopModelConst.__get__gameplayWidth() - this.scene.rightLimit)
      {
         this._x += delX;
      }
      else
      {
         this._x = com.poptropica.models.PopModelConst.__get__gameplayWidth() - this.scene.rightLimit;
      }
   }
   if(delY > 0)
   {
      if(this._y + delY < this.scene.upLimit)
      {
         this._y += delY;
      }
      else
      {
         this._y = this.scene.upLimit;
      }
   }
   else if(delY < 0)
   {
      if(this._y + delY > com.poptropica.models.PopModelConst.__get__gameplayHeight() - this.scene.downLimit)
      {
         this._y += delY;
      }
      else
      {
         this._y = com.poptropica.models.PopModelConst.__get__gameplayHeight() - this.scene.downLimit;
      }
   }
   this.scene.bd._x = -this._x / 5;
   this.scene.bd._y = -this._y / 5;
   coordinate(this.scene);
}
function pan()
{
   delX = Math.round((com.poptropica.models.PopModelConst.__get__gameplayWidth() / 2 - this.scene.panChar._x - this._x) / 4);
   delY = Math.round((com.poptropica.models.PopModelConst.__get__gameplayHeight() / 2 - (this.scene.panChar._y - 90) - this._y) / 4);
   r = Math.sqrt(delX * delX + delY * delY);
   if(r > panMax)
   {
      delX = panMax * (delX / r);
      delY = panMax * (delY / r);
   }
   if(delX > 0)
   {
      if(this._x + delX < this.scene.leftLimit)
      {
         this._x += delX;
      }
      else
      {
         this._x = this.scene.leftLimit;
      }
   }
   else if(delX < 0)
   {
      if(this._x + delX > com.poptropica.models.PopModelConst.__get__gameplayWidth() - this.scene.rightLimit)
      {
         this._x += delX;
      }
      else
      {
         this._x = com.poptropica.models.PopModelConst.__get__gameplayWidth() - this.scene.rightLimit;
      }
   }
   if(delY > 0)
   {
      if(this._y + delY < this.scene.upLimit)
      {
         this._y += delY;
      }
      else
      {
         this._y = this.scene.upLimit;
      }
   }
   else if(delY < 0)
   {
      if(this._y + delY > com.poptropica.models.PopModelConst.__get__gameplayHeight() - this.scene.downLimit)
      {
         this._y += delY;
      }
      else
      {
         this._y = com.poptropica.models.PopModelConst.__get__gameplayHeight() - this.scene.downLimit;
      }
   }
   this.scene.bd._x = -this._x / 5;
   this.scene.bd._y = -this._y / 5;
   coordinate(this.scene);
}
function coordinate(clip)
{
   for(var _loc3_ in clip)
   {
      _loc1_ = clip[_loc3_];
      if(_loc1_.isPlayer || _loc1_.isObject)
      {
         _loc1_.coordinates.x = 0;
         _loc1_.coordinates.y = 0;
         _loc1_.localToGlobal(_loc1_.coordinates);
      }
   }
}
function startSpring()
{
   for(i = 1; i <= 4; i++)
   {
      b = this["b" + i];
      t = this["t" + i];
      b.vX = Math.random() * 60 - 30;
      b.vY = Math.random() * 60 - 30;
      springTo(b, t, b.vX, b.vY, 0.3, 0.8);
   }
}
function loadChat(targetPlayer) /*: 8 5 */
{
   if(_root.char.targetPlayer.campaignName != undefined)
   {
      targetPlayer = _root.char.targetPlayer;
      if(targetPlayer.statement != undefined)
      {
         manualSay(targetPlayer, targetPlayer.statement);
         hideChat();
      }
      else
      {
         chat._alpha = 0;
         chat.nextFrame();
         chat.fld1.htmlText = targetPlayer.q1;
         chat.fld2.htmlText = targetPlayer.q2;
         chat.fld3.htmlText = targetPlayer.q3;
         chat.sizeBubbles();
      }
      trackCampaign(targetPlayer.campaignName, "ChatClicked", targetPlayer.login);
   }
   else if(targetPlayer.interaction == "chat")
   {
      chat._alpha = 0;
      chat.nextFrame();
      chat.fld1.htmlText = targetPlayer.q1;
      chat.fld2.htmlText = targetPlayer.q2;
      chat.fld3.htmlText = targetPlayer.q3;
      chat.sizeBubbles();
   }
   else if(camera.scene.red5)
   {
      _loc7_ = new LoadVars();
      _loc7_.onLoad = function(success)
      {
         chat._alpha = 0;
         chat.nextFrame();
         if(success)
         {
            chat.fld1.htmlText = this.quest1.split("\\n").join("\n");
            chat.fld2.htmlText = this.quest2.split("\\n").join("\n");
            chat.fld3.htmlText = this.quest3.split("\\n").join("\n");
            chat.fld1.quest_id = this.q_id1;
            chat.fld2.quest_id = this.q_id2;
            chat.fld3.quest_id = this.q_id3;
            chat.fld1.ans_id = -1;
            chat.fld2.ans_id = -1;
            chat.fld3.ans_id = -1;
            for(var _loc4_ in this)
            {
               if(_loc4_.indexOf("ans_id") != -1)
               {
                  _loc2_ = _loc4_.substr(6);
                  _loc3_ = "ans" + _loc2_;
                  chat_answers["ans" + this[_loc4_]] = this[_loc3_];
               }
            }
         }
         else
         {
            chat.fld1.htmlText = "The first default question.";
            chat.fld2.htmlText = "This is the second\ndefault question.";
            chat.fld3.htmlText = "And the third.";
         }
         chat.sizeBubbles();
      };
      _loc7_.load(_root.getPrefix() + "/get_questions.php?cache=" + random(10000000));
   }
   else
   {
      _loc7_ = new LoadVars();
      _loc7_.onLoad = function(success)
      {
         chat._alpha = 0;
         chat.nextFrame();
         if(success)
         {
            answArray = this.answer.split("*");
            quesArray = this.question.split("*");
            camera.scene.char.targetPlayer.answ1 = answArray[0].split("\\n").join("\n");
            camera.scene.char.targetPlayer.answ2 = answArray[1].split("\\n").join("\n");
            camera.scene.char.targetPlayer.answ3 = answArray[2].split("\\n").join("\n");
            chat.fld1.htmlText = quesArray[0].split("\\n").join("\n");
            chat.fld2.htmlText = quesArray[1].split("\\n").join("\n");
            chat.fld3.htmlText = quesArray[2].split("\\n").join("\n");
            chat.sizeBubbles();
         }
         else
         {
            chat.fld1.htmlText = "The first default question.";
            chat.fld2.htmlText = "This is the second\ndefault question.";
            chat.fld3.htmlText = "And the third.";
         }
         chat.sizeBubbles();
      };
      _loc7_.load("get_quest.php?cache=" + random(10000000));
   }
}
function loadAnswers(quest_id)
{
   trace("chat load answers: quest id: " + quest_id);
   var _loc4_ = new LoadVars();
   var _loc3_ = new LoadVars();
   _loc3_.onLoad = function(success)
   {
      chat._alpha = 0;
      chat.nextFrame();
      if(success)
      {
         _root.showSay(_root.char.targetPlayer, this.quest.split("\\n").join("\n"));
         chat.fld1.htmlText = this.ans1.split("\\n").join("\n");
         chat.fld2.htmlText = this.ans2.split("\\n").join("\n");
         chat.fld3.htmlText = this.ans3.split("\\n").join("\n");
         chat.fld1.quest_id = -1;
         chat.fld2.quest_id = -1;
         chat.fld3.quest_id = -1;
         chat.fld1.ans_id = this.ans_id1;
         chat.fld2.ans_id = this.ans_id2;
         chat.fld3.ans_id = this.ans_id3;
         chat_answers["ans" + this.ans_id1] = this.ans1;
         chat_answers["ans" + this.ans_id2] = this.ans2;
         chat_answers["ans" + this.ans_id3] = this.ans3;
      }
      else
      {
         chat.fld1.htmlText = "No way!";
         chat.fld2.htmlText = "Sure I would. Why not?";
         chat.fld3.htmlText = "I already have!";
      }
      chat.sizeBubbles();
   };
   _loc4_.quest_id = quest_id;
   _loc4_.sendAndLoad(_root.getPrefix() + "/get_answers.php", _loc3_, "POST");
}
function invited(game)
{
   chat._alpha = 0;
   chat.nextFrame();
   chat.fld1.htmlText = "";
   chat.fld1.quest_id = -1;
   chat.fld2.htmlText = "Sure!";
   chat.fld2.quest_id = -2;
   chat.fld2.game = game;
   chat.fld3.htmlText = noThanksText;
   chat.fld3.quest_id = -1;
   chat.fld3.ans_id = noThanksID;
   chat.battle = true;
   chat.sizeBubbles();
}
function positionChat(clip, target)
{
   if(target.talkHeight != undefined)
   {
      clip._y = target.coordinates.y - clip.clipHeight - (target.talkHeight + 10) - this._y;
      clip.line._y = target.coordinates.y - clip._y - (target.talkHeight - 100) - this._y;
   }
   else if(target.isCreature)
   {
      _loc4_ = 100;
      clip._y = target.coordinates.y - clip.clipHeight - (target.charScale + 10 - _loc4_) - this._y;
      clip.line._y = target.coordinates.y - clip._y - (target.charScale - 100 - _loc4_) - this._y;
   }
   else
   {
      clip._y = target.coordinates.y - clip.clipHeight - (target.charScale + 10) - this._y;
      clip.line._y = target.coordinates.y - clip._y - (target.charScale - 100) - this._y;
   }
   if(target.isCreature)
   {
      clip._x = target.coordinates.x - this._x - target._xscale / 2.5;
   }
   else
   {
      clip._x = target.coordinates.x - this._x;
   }
   clip.line._xscale = 100 * Math.abs(target._xscale) / target._xscale;
   if(clip._y < camera._y + 10)
   {
      clip._y = camera._y + 10;
   }
   if(clip._x > camera.scene.rightLimit + camera._x - clip.txtBox._width / 2 - 10)
   {
      clip._x = camera.scene.rightLimit + camera._x - clip.txtBox._width / 2 - 10;
   }
   else if(clip._x < camera._x + 10 + clip.txtBox._width / 2)
   {
      clip._x = camera._x + 10 + clip.txtBox._width / 2;
   }
   clip.line._x = target.coordinates.x - clip._x - this._x;
   if(clip.line._x > clip.txtBox._width / 2 - 10)
   {
      clip.line._x = clip.txtBox._width / 2 - 10;
      clip.line._xscale = 100;
   }
   else if(clip.line._x < -clip.txtBox._width / 2 + 10)
   {
      clip.line._x = -clip.txtBox._width / 2 + 10;
      clip.line._xscale = -100;
   }
   if(clip.mcTop._width > 0)
   {
      if(clip._x > camera.scene.rightLimit + camera._x - clip.mcTop._width / 2 - 10)
      {
         clip._x = camera.scene.rightLimit + camera._x - clip.mcTop._width / 2 - 10;
      }
      else if(clip._x < camera._x + 10 + clip.mcTop._width / 2)
      {
         clip._x = camera._x + 10 + clip.mcTop._width / 2;
      }
   }
}
function showInfo(infoText, xPos, yPos)
{
   info.fld1.text = infoText;
   info.sizeBubbles();
   info._visible = true;
   info._alpha = 0;
   info.i = 0;
   info.wait = info.fld1.length * 2 + 31;
   info.onEnterFrame = function()
   {
      if(this.i > this.wait)
      {
         this._alpha -= 10;
         if(this._alpha <= 0)
         {
            this._visible = false;
            delete this.onEnterFrame;
         }
      }
      else if(this._alpha < 100)
      {
         this._alpha += 10;
      }
      this._x = xPos + camera._x;
      this._y = yPos + camera._y;
      this.i++;
   };
}
function showStaticInfo(infoText, xPos, yPos) /*: 5 4 3 2 */
{
   info._x = xPos;
   info._y = yPos;
   info.fld1.text = infoText;
   info.sizeBubbles();
   info._visible = true;
   info._alpha = 0;
   info.i = 0;
   info.wait = info.fld1.length * 2 + 31;
   info.onEnterFrame = function()
   {
      if(this.i > this.wait)
      {
         this._alpha -= 10;
         if(this._alpha <= 0)
         {
            this._visible = false;
            delete this.onEnterFrame;
         }
      }
      else if(this._alpha < 100)
      {
         this._alpha += 10;
      }
      this.i++;
   };
}
function showNotification(noteText, clip) /*: 5 4 0 */
{
   note.fld1.text = noteText;
   note.sizeBubbles();
   note._visible = true;
   note.wait = note.fld1.length * 2 + 30;
   note.i = 0;
   note.onEnterFrame = function() /*: 4 */
   {
      doorPoint = {x: 0, y: 0};
      clip.localToGlobal(doorPoint);
      this._x = doorPoint.x;
      this._y = doorPoint.y - clip._height - this._height;
      this.i++;
      if(this.i > this.wait)
      {
         hideNote();
      }
   };
}
function showNote(noteText)
{
   note.fld1.text = noteText;
   note.sizeBubbles();
   note._visible = true;
   positionChat(note, null, camera.scene.char);
   note.onEnterFrame = function()
   {
      followChat(this, null, camera.scene.char);
   };
}
function hideNote()
{
   note._visible = false;
   delete note.onEnterFrame;
}
function showChat(target)
{
   com.poptropica.util.Debug.trace("  gameplay::frame1:showChat()  target=" + target, com.poptropica.util.Debug.VERBOSE_MESSAGE);
   if(camera.scene.red5 && target.targetPlayer.npc != true)
   {
      if(server && camera.scene.char.stat != "thinking")
      {
         server.call("changeStatus", null, "thinking");
      }
   }
   this.attachMovie("Chat", "chat", chatDepth);
   if(camera.scene.char.targetPlayer.isAd)
   {
      chat.adText._visible = true;
   }
   else
   {
      chat.adText._visible = false;
   }
   chat.clipHeight = 36;
   positionChat(chat, target);
   chat.onEnterFrame = function()
   {
      positionChat(this, target);
      if(this._alpha < 100)
      {
         this._alpha += 5;
      }
   };
   hideMenu();
}
function hideChat()
{
   if(!chat)
   {
      return;
   }
   if(camera.scene.red5)
   {
      if(server && camera.scene.char.stat == "thinking")
      {
         if(!chat.battle)
         {
            server.call("changeStatus", null, "none");
         }
      }
   }
   bubbles.removeMovieClip();
   chat.removeMovieClip();
}
function showBattle(char1, char2, game)
{
   sayDepth++;
   say = this.attachMovie("_battleBubble", "say" + sayDepth, sayDepth);
   char1.sayDepth = char2.sayDepth = sayDepth;
   say.Icon.attachMovie("_" + game, "icon", 1);
   say._xscale = say._yscale = 0;
   say.onEnterFrame = function()
   {
      positionBattle(this, char1, char2);
      if(this._xscale < 99)
      {
         this._y += (100 - this._xscale) / 2;
         this._xscale = this._yscale += (100 - this._xscale) / 2;
      }
      else
      {
         this._xscale = this._yscale = 100;
      }
   };
}
function positionBattle(target, char1, char2)
{
   if(char1.coordinates.x < char2.coordinates.x)
   {
      _loc3_ = char1.coordinates.x - this._x;
   }
   else
   {
      _loc3_ = char2.coordinates.x - this._x;
   }
   _loc3_ += Math.abs(char1.coordinates.x - char2.coordinates.x) / 2;
   target._x = _loc3_;
   target._y = char1.coordinates.y - target._height - this._y;
}
function showSay(target, sayText, id)
{
   if(!target || !sayText)
   {
      return;
   }
   hideSay(target);
   target.engaged = true;
   sayDepth++;
   if(target.sayClip)
   {
      sayClip = target.sayClip;
   }
   else
   {
      sayClip = "SayClip";
   }
   say = this.attachMovie(sayClip, "say" + sayDepth, sayDepth);
   if(camera.scene.char.targetPlayer.isAd)
   {
      say.adText._visible = true;
   }
   else
   {
      say.adText._visible = false;
   }
   positionChat(say, target);
   say.fld.htmlText = sayText;
   if(camera.scene.common || target.charState != "stand")
   {
      target.avatar.gotoAndPlay("stand");
      target.charState = "stand";
   }
   target.talking = true;
   target.avatar.head.mouth.gotoAndStop("talk");
   target.avatar.head.eyes.pupils.gotoAndStop(2);
   target.sayDepth = sayDepth;
   say.targetPlayer = target;
   say.i = 0;
   say.wait = say.fld.length * 1.5 + 40;
   say._xscale = say._yscale = 0;
   if(target["askFunction" + id])
   {
      target["askFunction" + id]();
   }
   say.onEnterFrame = function()
   {
      this.sizeBubbles();
      positionChat(this, target);
      if(!camera.scene.pausedGame)
      {
         this.i++;
      }
      if(this.i > this.wait)
      {
         hideSay(target);
         if(!camera.scene.red5 || camera.scene.char.targetPlayer.npc == true)
         {
            if(target == camera.scene.char.targetPlayer && playGame)
            {
               playGame = false;
               _root.game = "sudoku.swf";
               _root.popup("gameLoader.swf", true);
               useArrow();
            }
            if(responding || target.interaction == "phrase")
            {
               if(target["chatFunction" + id])
               {
                  target["chatFunction" + id]();
               }
               responding = false;
            }
            else if(camera.scene.char.targetPlayer.interaction == "chat")
            {
               responding = true;
               showSay(camera.scene.char.targetPlayer, camera.scene.char.targetPlayer["a" + id], id);
            }
            else
            {
               responding = true;
               if(id == -2)
               {
                  showSay(camera.scene.char.targetPlayer, "Sure");
                  playGame = true;
               }
               else
               {
                  showSay(camera.scene.char.targetPlayer, camera.scene.char.targetPlayer["answ" + id]);
               }
            }
         }
      }
      if(this._xscale < 99)
      {
         this._y += (100 - this._xscale) / 2;
         this._xscale = this._yscale += (100 - this._xscale) / 2;
      }
      else
      {
         this._xscale = this._yscale = 100;
      }
   };
}
function manualSay(target, sayText)
{
   hideSay(target.targetPlayer);
   hideSay(target);
   responding = true;
   showSay(target, sayText);
}
function hideSay(target)
{
   this["say" + target.sayDepth].onEnterFrame = shrinkSay;
   target.talking = false;
   target.avatar.head.mouth.gotoAndStop(target.avatar.mouthFrame);
   target.avatar.head.eyes.pupils.gotoAndStop(1);
   target.engaged = false;
   target.targeted = false;
}
function shrinkSay()
{
   if(this._xscale > 10)
   {
      this._y += 10;
      this._xscale = this._yscale += -this._xscale / 2;
   }
   else
   {
      if(this.targetPlayer.sayFunction != null && this.i > this.wait)
      {
         this.targetPlayer.sayFunction();
      }
      this.removeMovieClip();
   }
}
function showMenu(target, friendOnly, npcFriend)
{
   if(camera.scene.red5)
   {
      if(server && camera.scene.char.stat != "thinking")
      {
         server.call("changeStatus", null, "thinking");
      }
   }
   if(npcFriend)
   {
      menu.btn1._visible = menu.btn4._visible = true;
      menu.btn2._visible = false;
      trackCampaign(target.campaignName, "EngagedNPCFriend", target.login);
   }
   else if(friendOnly)
   {
      menu.btn1._visible = menu.btn2._visible = menu.btn4._visible = false;
   }
   else
   {
      menu.btn1._visible = menu.btn2._visible = true;
      menu.btn4._visible = false;
   }
   menu.btn3._visible = true;
   positionChat(menu, target);
   menu.animateIn();
   menu._visible = true;
   menu.onEnterFrame = function()
   {
      positionChat(this, target);
   };
}
function hideMenu()
{
   menu._visible = false;
   delete menu.onEnterFrame;
   menu.mcTop.menu_popup.removeMovieClip();
   gameMenu._visible = false;
   delete gameMenu.onEnterFrame;
}
function showGameMenu(target)
{
   menu._visible = false;
   delete menu.onEnterFrame;
   positionChat(gameMenu, target);
   gameMenu.animateIn();
   gameMenu._visible = true;
   gameMenu.onEnterFrame = function()
   {
      positionChat(this, target);
   };
}
function showMenuPopUp(clipID) /*: 6 5 */
{
   menu._visible = false;
   delete menu.onEnterFrame;
   gameMenu._visible = false;
   delete gameMenu.onEnterFrame;
   menu._visible = true;
   menu.btn1._visible = menu.btn2._visible = menu.btn3._visible = menu.btn4._visible = false;
   var _loc2_ = menu.mcTop.attachMovie(clipID, "menu_popup", 1, {_x: 0, _y: 40});
   positionChat(menu, camera.scene.char);
   menu.onEnterFrame = function()
   {
      positionChat(this, camera.scene.char);
   };
   return _loc2_;
}
function isInventoryActive()
{
   if(popupClip.deckDropDown)
   {
      return true;
   }
   else
   {
      return false;
   }
}
function openInventoryPopup()
{
   com.poptropica.util.Debug.trace("  gameplay::frame1::openInventoryPopup ", com.poptropica.util.Debug.VERBOSE_MESSAGE);
   if(!camera.scene.pausedGame)
   {
      pauseGame();
   }
   pointer.gotoAndStop("loading");
   popupBack._visible = true;
   popupBack.btnClose._visible = false;
   popupClose._visible = false;
   createEmptyMovieClip("popupClip", popupDepth);
   popupClip.loadMovie("popups/inventory.swf");
   turnOffWardrobe();
}
function removeInventoryPopup()
{
   com.poptropica.util.Debug.trace("  gameplay::frame1::removeInventoryPopup ", com.poptropica.util.Debug.VERBOSE_MESSAGE);
   if(popupClip)
   {
      popupClip.removeMovieClip();
   }
   popupBack._visible = false;
}
function popup(popupName, showBack, btnCloseOnTop, hideBtnClose) /*: 5 1 3 4 2 */
{
   com.poptropica.util.Debug.trace("  gameplay::frame1::popup " + popupName, com.poptropica.util.Debug.VERBOSE_MESSAGE);
   if(popupName == "stats.swf")
   {
      _popController.setPath("stats");
      return;
   }
   if(popupName == "multiverse.swf")
   {
      _popController.setPath("friends");
      return;
   }
   if(popupName == "travelmap.swf" && island != "Home")
   {
      loadSceneAS3("game.scenes.map.map.Map");
      return;
   }
   if(_popModel.__get__pathArray()[0] != "gameplay")
   {
      _popController.setPath("gameplay");
   }
   if(popupName == "getcard.swf" || popupName == "givecard.swf" || popupName == "inventory.swf" || popupName == "map.swf" || popupName == "games.swf" || popupName == "wardrobe.swf")
   {
      pointer.gotoAndStop("loading");
   }
   if(!camera.scene.pausedGame)
   {
      pauseGame();
   }
   if(showBack)
   {
      popupBack.btnClose._visible = true;
      popupBack._visible = true;
   }
   if(btnCloseOnTop)
   {
      popupBack.btnClose._visible = false;
      popupClose._visible = true;
   }
   if(hideBtnClose)
   {
      popupBack.btnClose._visible = false;
      popupClose._visible = false;
   }
   createEmptyMovieClip("popupClip", popupDepth);
   popupClip.loadMovie("popups/" + popupName);
   turnOffWardrobe();
}
function closePopup()
{
   if(camera.scene.common)
   {
      if(server)
      {
         server.call("changeStatus", null, "none");
      }
   }
   unPauseGame();
   popupClip.removeMovieClip();
   popupBack._visible = false;
   popupClose._visible = false;
   _level0.ads_mc._visible = true;
   if(closePopupFunction)
   {
      closePopupFunction();
   }
}
function closePopup2()
{
   if(popupClip2 != undefined)
   {
      popupClip2.removeMovieClip();
   }
   else
   {
      closePopup();
   }
}
function emote(what)
{
   if(camera.scene.char.jumping)
   {
      return;
   }
   if(server)
   {
      server.call("emotion", null, what);
   }
   else
   {
      camera.scene.char.action(what);
   }
}
function prepIcon(clip)
{
   clip._visible = false;
   clip.endX = clip._x;
   clip.endY = clip._y;
   clip.onRollOver = useArrow;
}
function clearHud()
{
   _hudAnimating = false;
   navBar.onEnterFrame = null;
   delete navBar.onEnterFrame;
   navBar.btnHudClosed._visible = true;
   navBar.btnHudClosed._rotation = 0;
   navBar.btnHudOpened._visible = false;
   navBar.dimLayer._visible = false;
   unPauseGame();
   for(var _loc1_ = 0; _loc1_ != numIcons; _loc1_++)
   {
      _loc2_ = navBar["btn" + iconList[_loc1_]];
      _loc2_._visible = false;
   }
}
function saveHighscore(game, score, wins, losses, max) /*: 11 2 5 8 10 9 */
{
   if(score)
   {
      if(camera.scene.char.avatar.FunBrain_so.data[game + "Score"] != undefined)
      {
         if(max)
         {
            if(camera.scene.char.avatar.FunBrain_so.data[game + "Score"] < score)
            {
               camera.scene.char.avatar.FunBrain_so.data[game + "Score"] = score;
               saveScore = true;
            }
         }
         else if(camera.scene.char.avatar.FunBrain_so.data[game + "Score"] > score)
         {
            camera.scene.char.avatar.FunBrain_so.data[game + "Score"] = score;
            saveScore = true;
         }
      }
      else
      {
         camera.scene.char.avatar.FunBrain_so.data[game + "Score"] = score;
         saveScore = true;
      }
   }
   if(wins)
   {
      if(camera.scene.char.avatar.FunBrain_so.data[game + "Wins"] != undefined)
      {
         camera.scene.char.avatar.FunBrain_so.data[game + "Wins"]++;
      }
      else
      {
         camera.scene.char.avatar.FunBrain_so.data[game + "Wins"] = 1;
      }
      if(camera.scene.char.avatar.FunBrain_so.data.Registred)
      {
         _loc3_ = new LoadVars();
         _loc7_ = new LoadVars();
         _loc3_.login = camera.scene.char.avatar.loadLogin();
         _loc3_.pass_hash = camera.scene.char.avatar.FunBrain_so.data.password;
         _loc3_.dbid = camera.scene.char.avatar.FunBrain_so.data.dbid;
         _loc3_.game = game;
         _loc3_.battle_ranking = _root.getUserInfo().ranking;
         _loc3_.sendAndLoad(_root.getPrefix() + "/win.php", _loc7_, "POST");
      }
   }
   if(losses)
   {
      if(camera.scene.char.avatar.FunBrain_so.data[game + "Losses"] != undefined)
      {
         camera.scene.char.avatar.FunBrain_so.data[game + "Losses"]++;
      }
      else
      {
         camera.scene.char.avatar.FunBrain_so.data[game + "Losses"] = 1;
      }
      if(camera.scene.char.avatar.FunBrain_so.data.Registred)
      {
         _loc3_ = new LoadVars();
         _loc7_ = new LoadVars();
         _loc3_.login = camera.scene.char.avatar.loadLogin();
         _loc3_.pass_hash = camera.scene.char.avatar.FunBrain_so.data.password;
         _loc3_.dbid = camera.scene.char.avatar.FunBrain_so.data.dbid;
         _loc3_.game = game;
         _loc3_.battle_ranking = _root.getUserInfo().ranking;
         _loc3_.sendAndLoad(_root.getPrefix() + "/lose.php", _loc7_, "POST");
      }
   }
   if(camera.scene.red5)
   {
      if(server)
      {
         sendChangeInfoToServer();
      }
   }
   if(saveScore && camera.scene.char.avatar.FunBrain_so.data.Registred)
   {
      _loc4_ = new LoadVars();
      _loc6_ = new LoadVars();
      _loc6_.onLoad = function()
      {
      };
      _loc4_.login = camera.scene.char.avatar.loadLogin();
      _loc4_.pass_hash = camera.scene.char.avatar.FunBrain_so.data.password;
      _loc4_.dbid = camera.scene.char.avatar.FunBrain_so.data.dbid;
      _loc4_.game = game;
      _loc4_.score = score;
      _loc4_.sendAndLoad(_root.getPrefix() + "/save_highscore.php", _loc6_, "POST");
   }
}
function kick()
{
   var _loc3_ = camera.scene.char.avatar;
   this.createEmptyMovieClip("loader_mc", this.getNextHighestDepth());
   if(_root.camera.scene.PartyRoom)
   {
      loader_mc.room = _root.camera.scene.char.avatar.FunBrain_so.data.lastRoom;
      loader_mc.island = _root.camera.scene.char.avatar.FunBrain_so.data.lastIsland;
   }
   else
   {
      loader_mc.title = roomName[islandMain];
      loader_mc.room = islandMain;
      loader_mc.island = island;
   }
   loader_mc.getURL("base.php", "_self", "POST");
}
function sendChangeInfoToServer()
{
   if(server)
   {
      com.poptropica.util.Debug.trace("[frame1.as] sendChangeInfoToServer:");
      _loc2_ = _root.getUserInfo();
      com.poptropica.util.Debug.trace("[frame1.as] userInfo:");
      com.poptropica.util.Debug.examineContents(_loc2_, "9");
      server.call("changeInfo", null, _loc2_);
   }
}
function saveSceneVisit()
{
}
function sendSceneVisit()
{
   if(camera.scene.char.avatar.FunBrain_so.data.Registred && !camera.scene.ad && !globalScene && desc != "Home" && navBar._visible && navBar.btnSave._visible)
   {
      _loc2_ = new LoadVars();
      _loc3_ = new LoadVars();
      _loc3_.onLoad = function()
      {
      };
      _loc2_.login = camera.scene.char.avatar.loadLogin();
      _loc2_.pass_hash = camera.scene.char.avatar.FunBrain_so.data.password;
      _loc2_.dbid = camera.scene.char.avatar.FunBrain_so.data.dbid;
      if(_loc2_.pass_hash == undefined)
      {
         _loc2_.pass_hash = "";
      }
      _loc2_.lastRoom = desc;
      _loc2_.island = island;
      _loc2_.lastx = camera.scene.char._x;
      _loc2_.lasty = camera.scene.char._y;
      _loc2_.sendAndLoad(_root.getPrefix() + "/visit_scene.php", _loc3_, "POST");
      navBar.savingGame.play();
      com.poptropica.sections.friendsHub.FriendsViewCounter.sendCounterToServer("hub", _loc2_.login, _loc2_.pass_hash, _loc2_.dbid);
      com.poptropica.sections.friendsHub.FriendsViewCounter.sendCounterToServer("friend_profile", _loc2_.login, _loc2_.pass_hash, _loc2_.dbid);
   }
}
function saveChangedLook()
{
   trace("new abilities save changed look: " + camera.scene.char.avatar.FunBrain_so.data.Registred);
   if(camera.scene.char.avatar.FunBrain_so.data.Registred)
   {
      _loc2_ = new LoadVars();
      _loc3_ = new LoadVars();
      _loc3_.onLoad = function()
      {
      };
      _loc2_.login = camera.scene.char.avatar.loadLogin();
      _loc2_.pass_hash = camera.scene.char.avatar.FunBrain_so.data.password;
      _loc2_.dbid = camera.scene.char.avatar.FunBrain_so.data.dbid;
      _loc2_.look = camera.scene.char.avatar.loadLook();
      _loc2_.sendAndLoad(_root.getPrefix() + "/change_look.php", _loc3_, "POST");
   }
   broadcastLookUpdates();
}
function broadcastLookUpdates()
{
   if(camera.scene.red5 && server)
   {
      server.call("changeLook", null, camera.scene.char.avatar.loadLook());
   }
}
function visitPartyRoom(roomName, roomType) /*: 7 5 6 */
{
   _root.camera.scene.char.avatar.FunBrain_so.data.partyRoom = roomName;
   if(!_root.camera.scene.PartyRoom)
   {
      _root.camera.scene.char.avatar.FunBrain_so.data.lastRoom = _root.desc;
      _root.camera.scene.char.avatar.FunBrain_so.data.lastIsland = _root.island;
   }
   var _loc2_ = [roomType];
   _root.camera.scene.char.exitRoom({desc: _loc2_, island: "Party"});
}
function showErrorMessage(errMsg) /*: 6 0 */
{
   clearInterval(errorTimer);
   var _loc3_ = new LoadVars();
   _loc3_.onLoad = function(success)
   {
      if(errMsg)
      {
         _loc3_ = errMsg;
      }
      else
      {
         _loc3_ = "We're sorry, we seem to be experiencing\ntechnical issues. Please try back later.";
      }
      var _loc4_ = 8000;
      if(success)
      {
         _loc3_ = this.errorMessage;
         _loc4_ = parseInt(this.messageTime);
      }
      error.fld1.text = _loc3_.split("\\n").join("\n");
      error.sizeBubbles();
      error._visible = true;
      error.swapDepths(_root.getNextHighestDepth());
      error._x = com.poptropica.models.PopModelConst.__get__gameplayWidth() / 2;
      error._y = com.poptropica.models.PopModelConst.__get__gameplayHeight() / 2 - error._height / 2;
      redirectTimer = setInterval(_root, "gotoMap", 2000);
   };
   _loc3_.load(_root.getPrefix() + "/error_message.php");
}
function gotoHomepage()
{
   clearInterval(redirectTimer);
   if(camera.scene.char.avatar.FunBrain_so.data.Registred)
   {
      popup("travelmap.swf", false);
   }
   else
   {
      popup("travelmap.swf", false);
   }
}
function gotoMap()
{
   clearInterval(redirectTimer);
   error._visible = true;
   _root.trackCampaign("BounceError", "SceneNameError", _root.island, _root.desc);
   var _loc2_ = SharedObject.getLocal("Char", "/");
   flash.external.ExternalInterface.call("dbug", "kicked : login : " + _loc2_.data.login);
   flash.external.ExternalInterface.call("dbug", "kicked : prevScene : " + _loc2_.data.prevScene);
   flash.external.ExternalInterface.call("dbug", "kicked : prevIsland : " + _loc2_.data.prevIsland);
   var _loc3_ = _loc2_.data.login.substr(0, 5);
   if(_loc3_ == "GUEST")
   {
      getURL("index.php", "_self");
   }
   else
   {
      _root.onLoadInit = function()
      {
         _root.gotomap = true;
         _root.camera._visible = false;
         _root.nextFrame();
      };
      loader.loadClip("scenes/islandHome/sceneHome.swf", camera);
      loader.loadClip("scenes/islandEarly/sceneCity.swf", camera);
   }
}
function loadSceneAS3(destScene, destX, destY, destDir) /*: 8 4 6 5 7 */
{
   _root.logWWW("loadSceneAS3() stashing scene |" + destScene + "| x |" + destX + "| y |" + destY + "| dir |" + destDir + "| - rootcharxscale " + _root.char._xscale + " rootcharavatarxscale " + _root.char.avatar._xscale);
   var _loc3_ = SharedObject.getLocal("Char", "/");
   var _loc2_ = SharedObject.getLocal("TransitToken", "/");
   _loc2_.data.login = _loc3_.data.login;
   _loc2_.data.pass_hash = _loc3_.data.password;
   _loc2_.data.dbid = _loc3_.data.dbid;
   _loc2_.data.prevSection = "gameplay";
   _loc2_.data.prevIsland = _root.island;
   _loc2_.data.prevScene = _root.desc;
   _loc2_.data.prevX = _loc3_.data[_root.desc + "xPos"];
   _loc2_.data.prevY = _loc3_.data[_root.desc + "yPos"];
   _loc2_.data.prevDir = _root.char._xscale < 0 ? "left" : "right";
   if("GlobalAS3Embassy" != _root.desc)
   {
      if("Home" != _root.desc)
      {
         _loc3_.data.last_island = _root.island;
         _loc3_.data.last_room = _root.desc;
      }
   }
   if(destScene.indexOf(".custom.") != -1)
   {
      saveCampaignToCustomIsland();
   }
   else if(destScene.indexOf(".photoBoothIsland.") != -1)
   {
      saveCampaignToPBIsland();
   }
   _loc2_.data.nextScene = destScene;
   if(destX)
   {
      _loc2_.data.nextX = destX;
   }
   if(destY)
   {
      _loc2_.data.nextY = destY;
   }
   if(destDir)
   {
      _loc2_.data.nextDir = destDir;
   }
   _loc2_.flush();
   _root.char.loadScene("GlobalAS3Embassy", utils.ProxyUtils.getIslandFromAS3Scene(destScene));
}
function saveCampaignToCustomIsland()
{
   var _loc8_ = _root.campaignVars.campaign_name;
   var _loc9_ = com.poptropica.models.PopModel.getInstance().getCampaignInfo(com.poptropica.models.AdCampaignType.MAIN_STREET, _root.island, 0, false);
   if(_loc9_ != null)
   {
      _loc8_ = _loc9_.campaign_name;
   }
   var _loc7_ = SharedObject.getLocal("campaignData", "/");
   if(_loc7_.data.campaigns == null)
   {
      trace("AdManager: no campaign array found when saving to Custom island.");
      return;
   }
   var _loc5_ = _loc7_.data.campaigns;
   for(var _loc2_ = _loc5_.length - 1; _loc2_ != -1; _loc2_--)
   {
      if(_loc5_[_loc2_].island == "Custom")
      {
         _loc5_.splice(_loc2_, 1);
      }
   }
   for(_loc2_ = _loc5_.length - 1; _loc2_ != -1; _loc2_--)
   {
      _loc4_ = _loc5_[_loc2_];
      if(_loc4_.campaign.campaign_name == _loc8_)
      {
         trace("AdManager: Creating custom island for " + _loc4_.campaign.campaign_name);
         _loc3_ = {};
         _loc3_.type = com.poptropica.models.AdCampaignType.MAIN_STREET;
         _loc3_.island = "Custom";
         _loc3_.offMain = 1;
         _loc3_.campaign = {};
         for(var _loc6_ in _loc4_.campaign)
         {
            _loc3_.campaign[_loc6_] = _loc4_.campaign[_loc6_];
         }
         _loc5_.push(_loc3_);
         _loc7_.flush();
         return;
      }
   }
   trace("AdManager: no campaign match found when saving to Custom island.");
}
function saveCampaignToPBIsland()
{
   var _loc8_ = com.poptropica.models.PopModel.getInstance().getCampaignInfo(com.poptropica.models.AdCampaignType.MAIN_STREET, _root.island, 0, false);
   if(_loc8_ != null)
   {
      campaignName = _loc8_.campaign_name;
   }
   var _loc7_ = SharedObject.getLocal("campaignData", "/");
   if(_loc7_.data.campaigns == null)
   {
      trace("AdManager: no campaign array found when saving to PhotoBooth island.");
      return;
   }
   var _loc5_ = _loc7_.data.campaigns;
   for(var _loc2_ = _loc5_.length - 1; _loc2_ != -1; _loc2_--)
   {
      if(_loc5_[_loc2_].island == "PhotoBoothIsland")
      {
         _loc5_.splice(_loc2_, 1);
      }
   }
   for(_loc2_ = _loc5_.length - 1; _loc2_ != -1; _loc2_--)
   {
      _loc4_ = _loc5_[_loc2_];
      if(_loc4_.campaign.campaign_name == campaignName)
      {
         trace("AdManager: Creating PhotoBooth island for " + _loc4_.campaign.campaign_name);
         _loc3_ = {};
         _loc3_.type = com.poptropica.models.AdCampaignType.PHOTO_BOOTH_INTERIOR;
         _loc3_.island = "PhotoBoothIsland";
         _loc3_.offMain = 1;
         _loc3_.campaign = {};
         for(var _loc6_ in _loc4_.campaign)
         {
            _loc3_.campaign[_loc6_] = _loc4_.campaign[_loc6_];
         }
         _loc5_.push(_loc3_);
         _loc7_.flush();
         return;
      }
   }
   trace("AdManager: no campaign match found when saving to PhotoBooth island.");
}
function trackCampaign(campaignName, event, choice, subChoice, count) /*: 12 5 4 3 9 11 */
{
   if(campaignName == "AdInventory")
   {
      subChoice = _root.island;
   }
   else if(campaignName.indexOf("VendorCart") != -1 && event == "Impression")
   {
      event = "AdImpression";
      choice = "Vendor Cart";
   }
   if(event == "SawBuilding")
   {
      event = "AdImpression";
      if(choice == null || choice == undefined)
      {
         choice = "Main Street";
      }
   }
   else if(event == "BillboardImpression")
   {
      event = "AdImpression";
      if(choice == null || choice == undefined)
      {
         choice = "Billboard";
      }
   }
   if(choice == "Quest")
   {
      _loc7_ = false;
      _loc6_ = SharedObject.getLocal("Popup", "/");
      switch(event)
      {
         case "Start":
            if(_loc6_.data.island)
            {
               if(_loc6_.data.island != ClusterName)
               {
                  _loc6_.data.island = null;
                  delete _loc6_.data.island;
                  _loc7_ = true;
               }
               else
               {
                  event = "Replay";
               }
            }
            break;
         case "Win":
         case "Lose":
            if(!_loc6_.data.island)
            {
               _loc6_.data.island = ClusterName;
               _loc7_ = true;
            }
            break;
      }
      if(_loc7_)
      {
         _loc6_.flush();
      }
   }
   if(campaignName != null && campaignName != undefined && campaignName != "")
   {
      if(campaignName != "AdInventory" && campaignName.indexOf("|Web") == -1)
      {
         campaignName += "|Web";
      }
      trace("AdManager.trackCampaign: campaign: " + campaignName + ", event: " + event + ", choice: " + choice + ", subchoice: " + subChoice);
   }
   var _loc8_ = "/brain/track.php?cluster=" + ClusterName + "&scene=" + SceneName + "&campaign=" + campaignName + "&event=" + event + "&grade=" + CharacterGrade + "&gender=" + CharacterGender + "&lang=" + CharacterLanguage + (choice ? "&choice=" + choice : "") + (subChoice ? "&subchoice=" + subChoice : "") + "&brain=Poptropica&randomNumber=" + random(10000) + "&member=" + (isActiveMember() ? "Y" : "N") + "&login=" + _popModel.__get__poptropica_user().__get__login();
   if(count)
   {
      _loc8_ += "&count=" + count;
   }
   loadVariablesNum(_loc8_, 0);
   if(_root._url.substr(0, _root._url.indexOf(":")) == "file" || _root._url.substr(0, _root._url.indexOf(".")) == "http://feta" || _root._url.substr(0, _root._url.indexOf(".")) == "http://localhost/pop/base")
   {
      _root.trc("trackCampaign c:" + campaignName + " e:" + event + " c:" + choice + " sc:" + subChoice);
   }
   if(gActivityTimer)
   {
      gActivityTimer.checkEvent(arguments);
   }
   if(event == "AdImpression" && choice == "Main Street")
   {
      _loc10_ = "//www.googleadservices.com/pagead/conversion/1071789230/?label=EU3qCM6mg2UQrumI_wM&amp;guid=ON&amp;script=0";
      getURL("javascript: loadTrackingPixels('" + _loc10_ + "')", "");
      trackCampaign("MainStreetConversion", "MainStreetConversion", _root.island);
   }
}
function trackEvent(EventToTrack)
{
   loadVariablesNum("/brain/track.php?cluster=" + ClusterName + "&scene=" + SceneName + "&event=" + EventToTrack + "&grade=" + CharacterGrade + "&gender=" + CharacterGender + "&lang=" + CharacterLanguage + "&brain=Poptropica&randomNumber=" + random(10000) + "&member=" + (isActiveMember() ? "Y" : "N") + "&login=" + _popModel.__get__poptropica_user().__get__login(), 0);
   if(gActivityTimer && EventToTrack == "Loaded")
   {
      gActivityTimer.checkScene(desc);
   }
}
function trackActivityTime(time, campaignName, event, choice, subChoice) /*: 5 2 4 3 0 0 */
{
   trace("ActivityTimer :: trackActivityTime : " + arguments);
   loadVariablesNum("/brain/track.php?cluster=" + ClusterName + "&scene=" + SceneName + "&campaign=" + campaignName + "&event=" + event + "&grade=" + CharacterGrade + "&gender=" + CharacterGender + "&numvals=" + escape("TimeSpent:") + time + "&lang=" + CharacterLanguage + "&brain=Poptropica&randomNumber=" + random(10000) + "&member=" + (isActiveMember() ? "Y" : "N") + "&login=" + camera.scene.char.avatar.loadLogin(), 0);
}
function GATrackEvent(category, action, label_opt, value_opt, dimensions) /*: 6 5 3 2 4 1 */
{
   if(!dimensions)
   {
      dimensions = {};
      dimensions.age = String(camera.scene.char.avatar.FunBrain_so.data.age);
      dimensions.gender = camera.scene.char.avatar.FunBrain_so.data.gender == 1 ? "M" : "F";
      dimensions.isMember = isActiveMember() ? "Y" : "N";
   }
   flash.external.ExternalInterface.call("GATrackEvent", category, action, label_opt, value_opt, dimensions);
}
function GATrackPageView(url, dimensions)
{
   if(!dimensions)
   {
      dimensions = {};
      dimensions.age = String(camera.scene.char.avatar.FunBrain_so.data.age);
      dimensions.gender = camera.scene.char.avatar.FunBrain_so.data.gender == 1 ? "M" : "F";
      dimensions.isMember = isActiveMember() ? "Y" : "N";
   }
   trace("_root.GATrackPageView() " + url);
   flash.external.ExternalInterface.call("GATrackPageView", url, dimensions);
}
function checkBossesBeat()
{
   numBosses = 0;
   for(b = 1; b <= 6; b++)
   {
      curEvent = "beatBoss" + b;
      if(camera.scene.char.avatar.checkEvent(curEvent))
      {
         numBosses++;
      }
   }
   return numBosses;
}
function showSound(frameName, posX, posY, shakeAmount, isPopup) /*: 5 4 3 2 0 0 */
{
   sayDepth++;
   soundDepth = sayDepth;
   if(isPopup)
   {
      soundDepth += popupDepth;
   }
   snd = this.attachMovie("SoundBubble", "snd" + soundDepth, soundDepth);
   snd.gotoAndStop(frameName);
   snd.startX = posX;
   snd.startY = posY;
   if(isPopup)
   {
      snd.isPopup = true;
      snd._x = posX;
      snd._y = posY;
   }
   else
   {
      snd._x = posX + camera._x;
      snd._y = posY + camera._y;
   }
   snd._xscale = snd._yscale = 0;
   snd.scaleSpeed = 25;
   snd.scaleAccel = 0;
   snd.wait = 0;
   if(shakeAmount > 0)
   {
      snd.shakeAmount = shakeAmount;
      snd.shake = true;
      snd.t = 0;
   }
   snd.onEnterFrame = function()
   {
      if(this.isPopup)
      {
         this._x = this.startX;
         this._y = this.startY;
      }
      else
      {
         this._x = this.startX + camera._x;
         this._y = this.startY + camera._y;
      }
      this.wait++;
      if(this.wait > 31)
      {
         this._xscale = this._yscale += -this._xscale / 4;
         if(this._xscale < 25)
         {
            this.removeMovieClip();
         }
      }
      else
      {
         this.scaleAccel = (100 - this._xscale) / 5;
         this.scaleSpeed += this.scaleAccel;
         this.scaleSpeed *= 0.8;
         this._xscale = this._yscale += this.scaleSpeed;
         if(this.shake)
         {
            this.t += 0.8;
            this._rotation = this.shakeAmount * Math.sin(this.t);
         }
      }
   };
}
function setClipColor(clip, newColor)
{
   setColor = new Color(clip);
   setColor.setRGB(newColor);
}
function turnOffWardrobe()
{
   useWardrobe = false;
   usePinkPainter = false;
   useSelectCharacter = false;
   delete camera.scene.char.onPress;
   if(!camera.scene.common)
   {
      delete camera.scene.char.onRollOver;
   }
   navBar.wardrobeSelect._visible = false;
   navBar.wardrobeDim._visible = false;
}
function isActiveMember()
{
   if(camera.scene.char.avatar.FunBrain_so.data.mem_status == "active-renew" || camera.scene.char.avatar.FunBrain_so.data.mem_status == "active-norenew")
   {
      return true;
   }
   else
   {
      return false;
   }
}
function setupCommonRoomExitDoor(defaultDesc, defaultLabelText, defaultAngle) /*: 10 4 9 8 */
{
   var _loc2_ = {desc: defaultDesc, labelText: defaultLabelText, angle: defaultAngle};
   var _loc1_ = SharedObject.getLocal("TransitToken", "/");
   for(var _loc3_ in _loc1_.data)
   {
      trace(_loc3_ + "===" + _loc1_.data[_loc3_]);
   }
   if(_loc1_.data)
   {
      if(_loc1_.data.prevScene)
      {
         if(_loc1_.data.nextScene)
         {
            if(_loc1_.data.nextScene == _loc1_.data.prevScene)
            {
               trace("Token overrides default dest of " + defaultDesc + " with " + _loc1_.data.prevScene);
               _loc2_.desc[0] = _loc1_.data.prevScene;
            }
         }
      }
      if(_loc1_.data.prevX)
      {
         trace(_loc1_.data.prevX == _loc2_.desc[1] ? "Now here's a coincidence: token's prevX same as door's!" : "Probably want to update door's prevX from " + _loc2_.desc[1] + " to " + _loc1_.data.prevX);
      }
      if(_loc1_.data.prevY)
      {
         trace(_loc1_.data.prevY == _loc2_.desc[2] ? "Now here's a coincidence: token's prevY same as door's!" : "Probably want to update door's prevY from " + _loc2_.desc[2] + " to " + _loc1_.data.prevY);
      }
   }
   return _loc2_;
}
function setExitClick(clip)
{
   clip.onRelease = function()
   {
      if(camera.scene.red5 && server)
      {
         server.call("moveTo", null, Math.round(clip._x), Math.round(clip._y));
      }
      this._parent.char.clickClipTarget(this);
   };
   clip.targetFunction = function()
   {
      this._parent.char.exitRoom(this);
   };
   clip.onRollOver = exitClickRollOver;
}
function setBlimpClick(clip)
{
   clip.onRelease = function()
   {
      this._parent.char.clickClipTarget(this);
   };
   clip.targetFunction = function()
   {
      popup("travelmap.swf", false);
   };
   clip.onRollOver = exitClickRollOver;
}
function exitClickRollOver()
{
   if(this.angle == 360)
   {
      pointer.gotoAndStop("exit3D");
   }
   else
   {
      pointer.gotoAndStop("exit");
      pointer.exit._rotation = this.angle;
      pointer.exit._xscale = this.scale;
   }
   pointer.labelFld.text = this.labelText;
}
function anyInteger()
{
   var _loc2_ = getTimer();
   var _loc1_ = Math.random() * 77777 + _loc2_ % 99;
   return Math.round(_loc1_ % 111111);
}
function logWWW(s)
{
   if(flash.external.ExternalInterface.available)
   {
      flash.external.ExternalInterface.call("dbug", s);
   }
   trace(s);
}
function checkNPCFriend(npc, npcName, campaign)
{
   if(camera.scene.red5)
   {
      _root.trackCampaign("AdInventory", "AdImpression", "NPC Friend Common Room");
   }
   var _loc3_ = com.poptropica.models.PopModel.getInstance().getCampaignInfo(com.poptropica.models.AdCampaignType.NPC_FRIEND, _root.island, 0, true);
   var _loc4_ = undefined;
   var _loc5_ = undefined;
   if(npcName && campaign)
   {
      _loc5_ = campaign;
      _loc4_ = "framework/npcfriends/xml/" + npcName + "Setup.xml";
      npc.customAd = true;
   }
   else if(this._url.substr(0, 4) == "file" || this._url.substr(0, 11) == "http://feta")
   {
      _loc5_ = "TestCampaign";
      _loc4_ = "framework/npcfriends/xml/CosmoeSetup.xml";
   }
   else if(_loc3_ != null)
   {
      _loc5_ = _loc3_.campaign_name;
      _loc4_ = "framework/npcfriends/xml/" + _loc3_.__get__campaign_file1();
   }
   else
   {
      trace("npc friend: None in CMS");
      npc._visible = false;
      return;
   }
   if(npcFriend)
   {
      if(npcFriend.customAd)
      {
         npc._visible = false;
         return;
      }
      else
      {
         npcFriend._visible = false;
      }
   }
   npcFriend = npc;
   npcFriend.npcxml = new XML();
   npcFriend.npcxml.ignoreWhite = true;
   npcFriend.npcxml.load(_loc4_);
   npcFriend.npcxml.onData = gotNPCXML;
   npcFriend.campaignName = _loc5_;
}
function gotNPCXML(data)
{
   if(data)
   {
      npcFriend.npcxml.parseXML(data);
      _loc6_ = {};
      _loc5_ = npcFriend.npcxml.firstChild.firstChild;
      for(; _loc5_ != null; _loc5_ = _loc5_.nextSibling)
      {
         _loc8_ = _loc5_.nodeName;
         if(_loc8_.substr(0, 6) == "dialog")
         {
            if(npcFriend._name.substr(0, 3) == "npc")
            {
               continue;
            }
            _loc7_ = false;
            switch(_loc8_)
            {
               case "dialog_main_street":
                  if(npcFriend.avatar.getInitScene(island) == desc)
                  {
                     _loc7_ = true;
                  }
                  break;
               case "dialog_common_room":
                  if(camera.scene.red5)
                  {
                     _loc7_ = true;
                  }
                  break;
            }
            if(_loc7_)
            {
               for(_loc4_ = _loc5_.firstChild; _loc4_ != null; _loc4_ = _loc4_.nextSibling)
               {
                  _loc2_ = _loc4_.firstChild.nodeValue;
                  for(_loc3_ = _loc2_.length - 1; _loc3_ != -1; _loc3_--)
                  {
                     if(_loc2_.charAt(_loc3_) == "|")
                     {
                        _loc2_ = _loc2_.substr(0, _loc3_) + "\n" + _loc2_.substr(_loc3_ + 1);
                     }
                  }
                  npcFriend[_loc4_.nodeName] = _loc2_;
               }
            }
            continue;
         }
         _loc6_[_loc5_.nodeName] = String(_loc5_.firstChild.nodeValue);
      }
      trace("NPC friend: " + _loc6_.display_name);
      if(_loc6_.show_on_main_street == "false" && npcFriend.avatar.getInitScene(island) == desc)
      {
         npcFriend._visible = false;
         trace("NPC friend: suppress on main street");
      }
      else if(_loc6_.show_in_common_room == "false" && camera.scene.red5)
      {
         npcFriend._visible = false;
         trace("NPC friend: suppress in common room");
      }
      else
      {
         npcFriend.login = _loc6_.display_name;
         npcFriend.battleRanking = 100;
         npcFriend.interaction = "friend";
         npcFriend.npcName = _loc6_.user_name;
         if(_loc6_.bitmap == "true")
         {
            _loc12_ = npcFriend.createEmptyMovieClip("custom", npcFriend.getNextHighestDepth());
            _loc13_ = new MovieClipLoader();
            _loc13_.loadClip("externalAssets/" + _loc6_.bitmap_file, _loc12_);
            npcFriend.avatar._alpha = 0;
            npcFriend.talkHeight = Number(_loc6_.bitmap_talk_height);
         }
         else
         {
            npcFriend.createNPC(0, 0, 0, 0, "specific", Number(_loc6_.gender), null, Number(_loc6_.skincolor), Number(_loc6_.haircolor), _loc6_.eyestate, _loc6_.mouth, _loc6_.marks, _loc6_.facial, _loc6_.hair, _loc6_.shirt, _loc6_.pants, _loc6_.pack, _loc6_.item, _loc6_.overshirt, _loc6_.overpants);
            npcFriend.avatar.setParts(false);
            if(_loc6_.logo == "true")
            {
               _loc9_ = npcFriend.avatar.createEmptyMovieClip("logo", npcFriend.avatar.getNextHighestDepth());
               _loc9_._y = 115;
               _loc9_._xscale = _loc9_._yscale = 10000 / npcFriend.avatar._yscale;
               _loc14_ = new MovieClipLoader();
               _loc10_ = _loc6_.user_name.substr(_loc6_.user_name.indexOf(":") + 1);
               _loc11_ = "framework/npcfriends/quidgets/" + _loc10_ + "/" + _loc10_ + "_logo.swf";
               trace("NPC friend: logoClip: " + _loc11_);
               _loc14_.loadClip(_loc11_, _loc9_);
            }
         }
         _root.trackCampaign(npcFriend.campaignName, "AdImpression", "NPC Friend", _loc6_.display_name);
      }
   }
   else
   {
      npcFriend._visible = false;
      trace("error loading NPC friend xml");
      return;
   }
}
function blankNPC(npc)
{
   npc.createNPC(0, 0, 0, 0, "specific", 1, null, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1);
   npc.avatar.nextFrame();
}
function checkForUnansweredQuiz(login, pass_hash, dbid) /*: 10 0 0 0 */
{
   var willAddQuiz = false;
   var _loc6_ = new LoadVars();
   _loc6_.login = login;
   _loc6_.pass_hash = pass_hash;
   _loc6_.dbid = dbid;
   _loc6_.sorting_type = "personality";
   var _loc8_ = new LoadVars();
   _loc8_.onLoad = function()
   {
      if("ok" == this.answer)
      {
         _loc4_ = false;
         _loc6_ = new asLib.JSON();
         trace(this.user_quidget_json);
         _loc5_ = _loc6_.parse(this.user_quidget_json);
         if(_loc5_.total > 0)
         {
            _loc3_ = _loc5_.quidgets;
            for(_loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
            {
               if(_loc3_[_loc2_].hasOwnProperty("score"))
               {
                  if(-1 == _loc3_[_loc2_].score)
                  {
                     _loc4_ = true;
                     break;
                  }
               }
            }
            if(!_loc4_)
            {
               willAddQuiz = true;
               maybeAddAQuizQuidget(login, pass_hash, dbid);
            }
         }
      }
   };
   _loc6_.sendAndLoad(_root.getPrefix() + "/quidgets/get_quidgets.php", _loc8_, "POST");
   return willAddQuiz;
}
function maybeAddAQuizQuidget(login, pass_hash, dbid) /*: 7 0 0 0 */
{
   var _loc3_ = new LoadVars();
   _loc3_.login = login;
   _loc3_.pass_hash = pass_hash;
   _loc3_.dbid = dbid;
   var receiver = new LoadVars();
   receiver.onLoad = function()
   {
      for(var _loc2_ in receiver)
      {
         trace(_loc2_ + " come to " + receiver[_loc2_]);
      }
      if("ok" == this.answer)
      {
         _loc4_ = new asLib.JSON();
         _loc3_ = _loc4_.parse(this.user_quidget_json);
         if(_loc3_ && _loc3_.length)
         {
            awardQuizQuidget(login, pass_hash, dbid, _loc3_[0].id);
         }
      }
   };
   _loc3_.sendAndLoad(_root.getPrefix() + "/quidgets/get_user_quidget.php", receiver, "POST");
}
function awardQuizQuidget(login, pass_hash, dbid, quidgetID) /*: 9 6 7 5 8 */
{
   var _loc3_ = new LoadVars();
   _loc3_.login = login;
   _loc3_.pass_hash = pass_hash;
   _loc3_.dbid = dbid;
   _loc3_.quiz_id = quidgetID;
   _loc3_.score = -1;
   var _loc4_ = new LoadVars();
   _loc4_.onLoad = function()
   {
      trace("awardQuizQuidget(): " + this.answer);
   };
   _loc3_.sendAndLoad(_root.getPrefix() + "/quidgets/submit_quidget.php", _loc4_, "POST");
}
var cntrlIsDown = false;
var shiftIsDown = false;
var partsList = ["item", "head", "pack", "body", "hair", "overshirt"];
var spaceBarTimer = 0;
var numPresses = 0;
var keyListener = new Object();
keyListener.onKeyDown = function()
{
   var _loc2_ = Key.getCode();
   if(_loc2_ == 17)
   {
      ctrlIsDown = true;
   }
   else if(_loc2_ == 16)
   {
      shiftIsDown = true;
   }
   if(ctrlIsDown && shiftIsDown)
   {
      if(_loc2_ == 80)
      {
         if(_root.char.avatar.facialFrame == "pumpkinHead")
         {
            _root.char.avatar.facialFrame = 1;
            _root.char.avatar.savePartsToSO();
            _root.char.avatar.setParts();
         }
         else
         {
            _root.char.avatar.facialFrame = "pumpkinHead";
            _root.char.avatar.savePartsToSO();
            _root.char.avatar.setParts();
         }
      }
      else if(_loc2_ == 82)
      {
         _root.char.avatar.createRandomParts(_root.char.avatar.gender, "both");
         _root.char.changeSkinColor(_root.char.avatar.colors[Math.floor(Math.random() * _root.char.avatar.colors.length)]);
         _root.char.avatar.savePartsToSO();
         _root.char.avatar.setParts();
         _root.char.action("pop");
      }
      else if(_loc2_ == 72)
      {
         _root.char.avatar.hairColor = _root.char.avatar.normalHairColors[Math.floor(Math.random() * _root.char.avatar.normalHairColors.length)];
         _root.char.avatar.savePartsToSO();
         _root.char.avatar.setParts();
         _root.char.action("pop");
      }
      else if(_loc2_ == 83)
      {
         _root.char.changeSkinColor(_root.char.avatar.colors[Math.floor(Math.random() * _root.char.avatar.colors.length)]);
      }
      else if(_loc2_ == 49)
      {
         _root.char.action("laugh");
      }
      else if(_loc2_ == 50)
      {
         _root.char.action("cry");
      }
      else if(_loc2_ == 51)
      {
         _root.char.action("angry");
      }
      else if(_loc2_ == 52)
      {
         if(!jumping)
         {
            _root.char.action("celebrate");
         }
      }
   }
   else if(Key.isDown(115))
   {
      if(_root.traceSO.data.debugAccess == true)
      {
         _root.traceSO.data.trcVisible = _root.trace_txt._visible = !_root.trace_txt._visible;
         _root.traceSO.flush();
      }
   }
   else if(Key.isDown(123) || Key.isDown(192) && ctrlIsDown)
   {
      _root.dev_console._visible = !_root.dev_console._visible;
      if(_root.traceSO.data.debugAccess != undefined)
      {
         _root.traceSO.data.devVisible = _root.dev_console._visible;
      }
      Selection.setFocus(_root.dev_console);
   }
   else if(Key.isDown(38))
   {
      if(_root.dev_console != null && _root.dev_console._visible == true)
      {
         _root.traceSO.data.historyIndex--;
         if(_root.traceSO.data.historyIndex < 0)
         {
            _root.traceSO.data.historyIndex = 0;
         }
         if(_root.traceSO.data.commandHistory[_root.traceSO.data.historyIndex] != undefined)
         {
            _root.dev_console.text = _root.traceSO.data.commandHistory[_root.traceSO.data.historyIndex];
            _root.dev_console.oldText = _root.traceSO.data.commandHistory[_root.traceSO.data.historyIndex];
         }
         Selection.setFocus(_root.dev_console);
         _root.dev_console.id = setInterval(_root, "moveCarot", 5);
      }
   }
   else if(Key.isDown(40))
   {
      if(_root.dev_console != null && _root.dev_console._visible == true)
      {
         _root.traceSO.data.historyIndex++;
         if(_root.traceSO.data.historyIndex >= _root.traceSO.data.commandHistory.length)
         {
            _root.traceSO.data.historyIndex = _root.traceSO.data.commandHistory.length;
            _root.dev_console.text = "";
            _root.dev_console.oldtext = "";
         }
         else
         {
            _root.dev_console.text = _root.traceSO.data.commandHistory[_root.traceSO.data.historyIndex];
            _root.dev_console.oldText = _root.traceSO.data.commandHistory[_root.traceSO.data.historyIndex];
         }
         Selection.setFocus(_root.dev_console);
         _loc3_ = _root.dev_console.text.length - 1;
         Selection.setSelection(_loc3_, _loc3_);
      }
   }
   else if(Key.isDown(83))
   {
      _root.say.wait = 0;
   }
   else if(Key.isDown(119))
   {
      if(com.poptropica.models.PopModelConst.__get__section() == "gameplay")
      {
         btnPause.onRelease();
      }
   }
   else
   {
   }
};
keyListener.onKeyUp = function()
{
   var _loc2_ = Key.getCode();
   if(_loc2_ == 32)
   {
      if(_root.popupClip)
      {
         triggerAction(_root.popupClip.char.avatar);
         triggerAction(_root.popupClip.char1.avatar);
         _loc3_ = _root.popupClip["card" + _root.popupClip.activeCard];
         if(_loc3_)
         {
            triggerAction(_loc3_.container.card.outfit.model.avatar);
         }
      }
      else
      {
         triggerTracking(_root.camera.scene.char.avatar);
         if(_root.camera.scene.red5 && _root.avatar.item.dontBroadcast != true)
         {
            if(_root.server)
            {
               _root.server.call("emotion", null, "specialAction");
            }
         }
         else
         {
            triggerAction(_root.camera.scene.char.avatar);
            trace("Doing action");
            _root.doActiveCardAction();
         }
      }
   }
   else if(_loc2_ == 17)
   {
      ctrlIsDown = false;
   }
   else if(_loc2_ == 16)
   {
      shiftIsDown = false;
   }
};
Key.addListener(keyListener);
var refreshInterval;
var prefix;
var MMOprefix;
_root.Settings = SharedObject.getLocal("settings", "/");
checkPrefixUpdate();
var _proxy = com.poptropica.util.PopCompanionProxy.getInstance();
var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
stop();
var hex_chr = "0123456789abcdef";
var hexcase = 0;
var b64pad = "";
var chrsz = 8;
var jsonLib = new asLib.JSON();
var legacyLogin = true;
if(_root._url.indexOf("?") != -1)
{
   if(_root._url.substr(0, _root._url.indexOf(":")) != "file")
   {
      if(_root._url.substr(0, _root._url.indexOf(".")) == "http://static" || _root._url.substr(0, _root._url.indexOf(".")) == "http://www" || _root._url.indexOf(".poptropica.com") == -1)
      {
         getURL(com.poptropica.models.PopModelConst.__get__prefix(), "");
      }
   }
}
_root.debugAccess = false;
var substr = _root._url.substr(0, _root._url.indexOf("."));
switch(substr)
{
   case "http://www":
      _root.debugAccess = false;
      break;
   case "http://dev":
   case "http://test":
   case "http://cert":
   case "http://feta":
   case "http://surus":
   case "http://localhost/pop/base":
      _root.debugAccess = true;
      break;
   default:
      substr = _root._url.substr(0, _root._url.indexOf(":"));
      if(substr == "file")
      {
         _root.debugAccess = true;
      }
      else
      {
         _root.debugAccess = false;
      }
      break;
}
var scene = camera.scene;
var char = scene.char;
var avatar = char.avatar;
var historyIndex = 0;
var ipCheckComplete = false;
initTraceSO(_root.debugAccess);
mkConsole();
trc("");
var showTraces = _root.traceSO.data.trcLoading == undefined ? false : _root.traceSO.data.trcLoading;
wrapLoadClip();
wrapLoadMovie();
var _popModel = com.poptropica.models.PopModel.getInstance();
var _popController = com.poptropica.controllers.PopController.getInstance(_popModel);
var _adController = com.poptropica.controllers.AdController.getInstance(_popModel);
var _gameplayView = new com.poptropica.views.GameplayView(_popModel, _popController, this);
_popModel.addObserver(_gameplayView);
var _proxy = com.poptropica.util.PopCompanionProxy.getInstance();
_proxy.init("_popCompanionProxy", this);
var LSO;
var gLSOWarningManager;
var gWaitingOnServer = false;
var gServerOperationComplete = null;
var chat_answers = {};
var showSettingsIcon = false;
loadProgress = com.poptropica.models.PopModel.getInstance().__get__rt_mc().loadProgress;
Stage.scaleMode = "noScale";
Stage.align = "TL";
fscommand("allowscale", "false");
this.tabChildren = false;
stop();
logWWW("***gameplay frame 1");
island = _popModel.island;
desc = _popModel.desc;
_proxy.sendSceneData(island, desc);
var gActivityTimer = new ActivityTimer(this);
if(!desc)
{
   desc = "Home";
}
if(!island || desc == "Home")
{
   island = "Home";
}
logWWW("_root.startup_path is " + _root.startup_path + " _root.island is " + island + ", _root.desc is " + desc + ", _popModel.startup_path is " + _popModel.__get__startup_path() + ", _popModel.island is " + _popModel.__get__island() + ", _popModel.desc is " + _popModel.__get__desc() + ", lso lastRoom is " + charLSO.data.lastRoom);
var transitToken = SharedObject.getLocal("TransitToken", "/");
logWWW("tt prev " + transitToken.data.prevScene + ", tt next " + transitToken.data.nextScene);
com.poptropica.util.Debug.getInstance().__set__severity_level(com.poptropica.util.Debug.WARNING);
com.poptropica.util.Debug.trace("  gameplay::frame1 island=" + island, com.poptropica.util.Debug.VERBOSE_MESSAGE);
com.poptropica.util.Debug.trace("  gameplay::frame1 desc=" + desc, com.poptropica.util.Debug.VERBOSE_MESSAGE);
if(island == "FactMonster" || desc == "HomeFM")
{
   navBar.logo.nextFrame();
}
islandMain = String(_popModel.getIslandProperty(island, "island_main"));
if(islandMain == null || islandMain == undefined)
{
   islandMain = "City2";
}
com.poptropica.util.Debug.trace("  gameplay::frame1 islandMain=" + islandMain, com.poptropica.util.Debug.VERBOSE_MESSAGE);
ClusterName = String(_popModel.getIslandProperty(island, "cluster_name"));
com.poptropica.util.Debug.trace("  gameplay::frame1 ClusterName=" + ClusterName, com.poptropica.util.Debug.VERBOSE_MESSAGE);
sceneName = "scene" + desc + ".swf";
logWWW("frame 1 gets a sceneName: " + sceneName);
var loader = new MovieClipLoader();
this.onLoadInit = function()
{
   nextFrame();
};
this.onLoadError = function(target, errorCode, htmlCode)
{
   showErrorMessage();
};
if(desc.substr(0, 6) == "Global")
{
   globalScene = true;
}
loader.addListener(this);
var scenePath = "";
if(globalScene)
{
   scenePath = "scenes/Global/" + sceneName;
}
else
{
   scenePath = "scenes/island" + island + "/" + sceneName;
}
com.poptropica.util.Debug.trace("  gameplay::frame1 scenePath=" + scenePath, com.poptropica.util.Debug.VERBOSE_MESSAGE);
loader.loadClip(scenePath, camera);
chat._visible = false;
menu._visible = false;
bubbles._visible = false;
note._visible = false;
say._visible = false;
sayLine._visible = false;
crosshairs._visible = false;
popupBack._visible = false;
popupClose._visible = false;
blue.onEnterFrame = function()
{
   if(this._alpha > 0)
   {
      this._alpha -= 10;
   }
   else
   {
      this._visible = false;
      delete this.onEnterFrame;
   }
};
blue.onPress = function()
{
};
responding = false;
Chats = new Array();
timeout = 0;
clickWait = 0;
campaignVars = new Object();
_global.baseDrag = 0.7;
_global.slipperyDrag = 0.95;
blueDepth = 900001;
loaderDepth = 900000;
unpauseDepth = 520000;
popup2Depth = 510000;
popupCloseDepth = 500001;
popupDepth = 500000;
popupBackDepth = 490000;
pauseBtnDepth = 480000;
navDepth = 400000;
popunderDepth = 300000;
gameMenuDepth = 10000;
sayDepth = 2000;
chatDepth = 1000;
walkToClipDepth = 900;
pauseDepth = 1;
timeoutInterval = 300000000;
errorInterval = 15000;
var cameraBitmap = new flash.display.BitmapData(com.poptropica.models.PopModelConst.__get__gameplayWidth(), com.poptropica.models.PopModelConst.__get__gameplayHeight(), false, 4294967295.0);
var cameraPaused = this.createEmptyMovieClip("pausedClip", pauseDepth);
cameraPaused.attachBitmap(cameraBitmap, 1);
cameraPaused._visible = false;
navBar.swapDepths(navDepth);
takeClick.swapDepths(navDepth + 1);
popupBack.swapDepths(popupBackDepth);
popupClose.swapDepths(popupCloseDepth);
blue.swapDepths(blueDepth);
mcUnpauseLayer.swapDepths(unpauseDepth);
mcUnpauseLayer._visible = false;
var pointer = com.poptropica.views.PointerView.getInstance().__get__pointer_mc();
var _gameplay_width = _popModel.__get__gameplay_width();
var _gameplay_height = _popModel.__get__gameplay_height();
var gEnterFrameEvents = new Object();
mcUnpauseLayer.onPress = btnPause.onRelease;
panMax = 70;
bdScale = 0.88;
var noThanksText = "No, thank you!";
var noThanksID = 99999;
blue.useHandCursor = false;
blue.onPress = function()
{
};
var _hudAnimating = false;
var iconList = ["Settings", "SettingsDim", "Home", "Realms", "Friends", "Store", "Map", "MapDim", "Wardrobe", "Inventory"];
var numIcons = iconList.length;
navBar.dimLayer._visible = false;
navBar.photoNotification._visible = false;
if(_root.desc == "GlobalAS3Embassy")
{
   navBar._visible = false;
}
navBar.btnHudClosed.onRollOver = useArrow;
navBar.btnHudClosed.onRelease = function() /*: 6 */
{
   if(!_hudAnimating)
   {
      _hudAnimating = true;
      pauseGame();
      this._parent.dimLayer._visible = true;
      for(_loc4_ = 0; _loc4_ != numIcons; _loc4_++)
      {
         _loc3_ = navBar["btn" + iconList[_loc4_]];
         _loc3_._visible = true;
         _loc3_._x = this._x;
         _loc3_.speedY = -7 + (_loc3_.endX - _loc3_._x) / 150;
      }
      navBar.btnMapDim._visible = false;
      if("TribalCommon" == _root.island.slice(0, 12) || "GlobalAS3Embassy" == _root.islandMain)
      {
         showSettingsIcon = false;
      }
      if(showSettingsIcon)
      {
         navBar.btnSettingsDim._visible = false;
      }
      else
      {
         navBar.btnSettings._visible = false;
      }
      var frames = 30;
      this._parent.onEnterFrame = function()
      {
         if(this.btnHudClosed._visible)
         {
            this.btnHudClosed._rotation -= 22.5;
            if(this.btnHudClosed._rotation == -90)
            {
               this.btnHudClosed._visible = false;
               this.btnHudOpened._visible = true;
            }
         }
         frames--;
         if(frames == 0)
         {
            for(_loc3_ = 0; _loc3_ != numIcons; _loc3_++)
            {
               _loc2_ = this["btn" + iconList[_loc3_]];
               _loc2_._x = _loc2_.endX;
               _loc2_._y = _loc2_.endY;
            }
            this.onEnterFrame = null;
            delete this.onEnterFrame;
            _hudAnimating = false;
         }
         else
         {
            for(_loc3_ = 0; _loc3_ != numIcons; _loc3_++)
            {
               _loc2_ = this["btn" + iconList[_loc3_]];
               _loc2_._x += (_loc2_.endX - _loc2_._x) * 0.2;
               _loc2_.speedY += 2;
               _loc4_ = _loc2_._y + _loc2_.speedY;
               if(_loc2_.endY < _loc4_)
               {
                  _loc4_ = _loc2_.endY;
                  _loc2_.speedY = -_loc2_.speedY * 0.75;
               }
               _loc2_._y = _loc4_;
            }
         }
      };
   }
};
navBar.btnHudOpened._visible = false;
navBar.btnHudOpened.onRollOver = useArrow;
navBar.dimLayer.onRelease = navBar.btnHudOpened.onRelease = function() /*: 4 */
{
   if(!_hudAnimating)
   {
      _hudAnimating = true;
      var count = 0;
      this._parent.onEnterFrame = function()
      {
         count++;
         if(this.btnHudOpened._visible)
         {
            for(_loc2_ = 0; _loc2_ != numIcons; _loc2_++)
            {
               _loc3_ = this["btn" + iconList[_loc2_]];
               _loc3_._x += count * 20;
               if(_loc3_._x > 584)
               {
                  _loc3_._visible = false;
                  if(_loc2_ == 0 && !this.btnHudClosed._visible)
                  {
                     this.btnHudClosed._visible = true;
                     this.btnHudOpened._visible = false;
                     this.btnHudClosed._rotation = -90;
                  }
               }
            }
         }
         else
         {
            this.btnHudClosed._rotation += 22.5;
            if(this.btnHudClosed._rotation == 0)
            {
               this.onEnterFrame = null;
               delete this.onEnterFrame;
               _hudAnimating = false;
               this.dimLayer._visible = false;
               unPauseGame();
            }
         }
      };
   }
};
var lsodata = SharedObject.getLocal("Char", "/").data;
if(lsodata.login != "")
{
   if(lsodata.Registred)
   {
      navBar.btnSettings.onRelease = function()
      {
         clearHud();
         if(camera.scene.red5 && server)
         {
            server.call("changeStatus", null, "busy");
         }
         trackEvent("SettingsClicked");
         navBar.attachMovie("ResetIslandPopup", "resetPopup", navBar.getNextHighestDepth());
      };
      showSettingsIcon = true;
   }
}
prepIcon(navBar.btnSettings);
prepIcon(navBar.btnSettingsDim);
navBar.btnHome.onRelease = function()
{
   clearHud();
   var _loc1_ = SharedObject.getLocal("TransitToken", "/");
   for(var _loc2_ in _loc1_.data)
   {
      trace(_loc2_ + " value of " + _loc1_.data[_loc2_]);
   }
   _popController.track("", "NavEvent", "home");
   if(_loc1_.data.nextScene == "game.scenes.hub.town.Town")
   {
      loadSceneAS3(_loc1_.data.nextScene, _loc1_.data.nextX, _loc1_.data.nextY, _loc1_.data.nextDirection);
   }
   else
   {
      loadSceneAS3("game.scenes.hub.town.Town", 0, 0, "right");
   }
};
prepIcon(navBar.btnHome);
navBar.btnRealms.onRelease = function()
{
   trackEvent("RealmsButtonClicked");
   var _loc3_ = navBar.attachMovie("RealmsPopup", "RealmsPopup", navBar.getNextHighestDepth());
   _loc3_.closeBtn.onRelease = function()
   {
      trackEvent("RealmsPopupRemoved");
      clearHud();
      this._parent.removeMovieClip();
   };
   _loc3_.realmsBack.onRelease = function()
   {
      trackEvent("RealmsPopupRemoved");
      navBar.btnHudOpened.onRelease();
      this._parent.removeMovieClip();
   };
   _loc3_.okBtn.onRelease = function()
   {
      trackEvent("RealmsTravel");
      _root.loadSceneAS3("game.scenes.lands.lab1.Lab1", 2100, 1000);
   };
};
prepIcon(navBar.btnRealms);
navBar.btnStore.onRelease = function()
{
   clearHud();
   _popController.track("", "NavEvent", "stats");
   _popController.setPath("stats");
};
prepIcon(navBar.btnStore);
navBar.btnFriends.onRelease = function()
{
   clearHud();
   _popController.track("", "NavEvent", "friendshub");
   _popController.setPath("friendshub");
};
prepIcon(navBar.btnFriends);
navBar.btnInventory.onRelease = function()
{
   clearHud();
   if(camera.scene.red5 && server)
   {
      server.call("changeStatus", null, "busy");
   }
   popup("inventory.swf", true);
};
prepIcon(navBar.btnInventory);
navBar.btnWardrobe.onRelease = function()
{
   clearHud();
   if(camera.scene.red5 && server)
   {
      server.call("changeStatus", null, "busy");
   }
   trackEvent("CostumizerClicked");
   useWardrobe = true;
   usePinkPainter = false;
   useSelectCharacter = false;
   navBar.wardrobeSelect._visible = true;
   navBar.wardrobeSelect.gotoAndPlay(1);
   navBar.wardrobeDim._visible = true;
};
prepIcon(navBar.btnWardrobe);
navBar.btnMap.onRelease = function()
{
   clearHud();
   if(camera.scene.red5 && server)
   {
      server.call("changeStatus", null, "busy");
   }
   trackEvent("TravelMapClicked");
   popup("travelmap.swf", true);
};
prepIcon(navBar.btnMap);
prepIcon(navBar.btnMapDim);
navBar.btnSave.onRelease = function()
{
   if(camera.scene.red5 && server)
   {
      server.call("changeStatus", null, "busy");
   }
   if(this.saved)
   {
      trackEvent("SaveAndQuitClicked");
      sendSceneVisit();
   }
   else
   {
      createEmptyMovieClip("popupClip2", popup2Depth);
      popupClip2.loadMovie("popups/register.swf");
   }
};
navBar.btnTime.onRelease = function()
{
   popup("timemachine.swf", true);
};
navBar.btnVentMap.onRelease = function()
{
   popup("ventmap.swf", true);
};
navBar.btnSuperPower.onRelease = function()
{
   if(this.superGlow._visible)
   {
      this.superGlow._visible = false;
      camera.scene.char.soaring = false;
      camera.scene.char.avatar.FunBrain_so.data.soaring = false;
   }
   else
   {
      this.superGlow._visible = true;
      camera.scene.char.soaring = true;
      camera.scene.char.avatar.FunBrain_so.data.soaring = true;
   }
};
navBar.btnGrapple.onRelease = function()
{
   pointer.gotoAndStop("target");
   camera.scene.char.clearGrapple();
   navBar.grappleHit._visible = true;
};
navBar.area.onRollOver = useArrow;
navBar.btnSave.onRollOver = useArrow;
navBar.btnTime.onRollOver = useArrow;
navBar.btnVentMap.onRollOver = useArrow;
navBar.btnSuperPower.onRollOver = useArrow;
navBar.btnGrapple.onRollOver = useArrow;
var Games = new Array("sudoku", "switch", "hoopshot", "skydive", "paintwar", "dotgame", "balloongame", "boggle", "hex", "Sumo");
var MMOGames = new Array("sudoku", "hoopshot", "skydive", "paintwar", "dotgame", "balloongame", "boggle", "hex");
var MMOGamesNames = new Array("Sudoku", "Hoops", "Sky Dive", "Paint War", "Star Link", "Balloons", "Soupwords", "Pathwise");
var npcFriend;
