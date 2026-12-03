Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338350;
	b=m5wwNq8QdoOBxUoynrsS758p0rKvHJVZOTmKXL87vHv6Ry+Ukw6KQv/mXrvWlZF2mzcD
	 dSpqarWPslma0FgHeF6OZiGj6JGVfnCuxQ6vMujNcc7XSdqorCSqcLs1E4jOVUyLCDKfr
	 Ot0sCQY75wEFDhW4TY+r6m9cK9dT7RVEaVloZKKfG/s7WSkTYP0YTZjOrtMICJWiSVFlX
	 DiuJvFkA23fq25ZWaKqLn1W9K6WDyKGu+LliQuI9qb50+92kgL5Bc+DD5033HAOofc1nd
	 Ksq5802IMYmNVeO4a0rko7bueq4NYBg6knJau+jZwbDYYPOnFdKRYUVSxCuSVOKo57w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338350;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QKYR3tIlRIw8cYzehmEr1oEzy5L5UvgOgiQ/nXTsOqk=;
	b=OupzIaQhkd5JJQ5VFpM/I8ukTQ5IZDnjFuGvGW4O29+LPtOqDavduVMks1b9B/05oKHL
	 Xy0+M3QkWNlelpJHEo2mP9zUoa3FG0Tin8A9yskAxHPbkDz2MyMkf42hS1X5UmGS/WH3s
	 NFf1s+CpmiK0eLJbaNhbaVT0gOwPYHVHmWaQc3JdGAG0xUvphGG2p9bv2I+mAL0o/y9xI
	 WEs8hyMjnnObYTKj0zTGg5iHk4InqU8kicEqv0lB7TmRrHLFBB7utbQ4k1aPwD5afsKIx
	 fnn5Iz4YSAM7hGvZMwbYOshRYrZ6AWUMiMUC6jyS1pD3E4siVFymWnHzgzc4I6XROnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YVmUChqI;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEBB606A332
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 22:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EEBB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YVmUChqI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796338350; x=1827874350;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=QKYR3tIlRIw8cYzehmEr1oEzy5L5UvgOgiQ/nXTsOqk=;
  b=YVmUChqIj229bEOGYj3/wl2BrJyWYzNsSlTdCGbEjxenaLXw4w0h94VE
   c9x3IZDNzrU5lgrFn0J5CR8sDRi5B34J7yTwJk6pl5rJMlgyaZmfBGkgp
   FPrY1ZJOOu2wp1gM8BVlk23jWU2+fcfvEpnFFZ19hZnQLHbzckBDmFS2j
   1sv4/bD/yACMO2AxzRN5QvDNS6DydY+phhPLY1ANlWACp5bTem3Pc8PM2
   2wBpfX+uFtFw0hBnV+2dTDmGuvdSL77jvNE5LO8w9E9gb/yTk2w3bT+Gk
   kN54bbZxkYt0jn3jlD/2jKHU9ZTduOyXON7F1RyKkM//4Gg9dOJZJ8bt5
   w==;
X-CSE-ConnectionGUID: VDlj+zePT0SYOyksTWp7Wg==
X-CSE-MsgGUID: tItaTHTjRHiOlbzaZbiRGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5332383"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5332383"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 14:52:29 -0800
X-CSE-ConnectionGUID: 9vjnsGHGTvSxCmw+S0WaWA==
X-CSE-MsgGUID: F4thBWPdQvW6bZ8DzwHxtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15577783"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 03 Dec 2026 14:52:28 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFf7-0000000040A-44ch;
	Thu, 03 Dec 2026 22:52:25 +0000
Date: Thu, 03 Dec 2026 23:51:57 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1]
 drivers/gpu/drm/i915/display/intel_color.c:785:15: sparse: sparse: unsigned
 value that used to be signed checked against zero?
Message-ID: <20261203234037.pOzMSJM0-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   79b0613b1469034890f89c55eca1f22691874e5b
commit: 26c3d697becf32cc4331c9f74fa1b6d0f261cc8c [1/1] minmax.h: use BUILD_=
BUG_ON_MSG() for the lo < hi test in clamp()
config: x86_64-randconfig-r2303-20261203 (https://download.01.org/0day-ci/a=
rchive/20261203/20261203234037.pOzMSJM0-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261203/20261203234037.pOzMSJM0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203234037.pOzMSJM0-lkp=
@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/i915/display/intel_color.c:785:15: sparse: sparse: unsig=
ned value that used to be signed checked against zero?
   drivers/gpu/drm/i915/display/intel_color.c:783:35: sparse: signed value =
source

vim +785 drivers/gpu/drm/i915/display/intel_color.c

29dc3739e50da357 drivers/gpu/drm/i915/intel_color.c         Lionel Landwerl=
in 2016-03-16  779 =20
0ff3b23f0c9b85df drivers/gpu/drm/i915/display/intel_color.c Ville Syrj=C3=
=A4l=C3=A4     2020-03-03  780  /* convert hw value with given bit_precisio=
n to lut property val */
0ff3b23f0c9b85df drivers/gpu/drm/i915/display/intel_color.c Ville Syrj=C3=
=A4l=C3=A4     2020-03-03  781  static u32 intel_color_lut_pack(u32 val, in=
t bit_precision)
0ff3b23f0c9b85df drivers/gpu/drm/i915/display/intel_color.c Ville Syrj=C3=
=A4l=C3=A4     2020-03-03  782  {
0ff3b23f0c9b85df drivers/gpu/drm/i915/display/intel_color.c Ville Syrj=C3=
=A4l=C3=A4     2020-03-03  783  	u32 max =3D 0xffff >> (16 - bit_precision);
0ff3b23f0c9b85df drivers/gpu/drm/i915/display/intel_color.c Ville Syrj=C3=
=A4l=C3=A4     2020-03-03  784 =20
0ff3b23f0c9b85df drivers/gpu/drm/i915/display/intel_color.c Ville Syrj=C3=
=A4l=C3=A4     2020-03-03 @785  	val =3D clamp_val(val, 0, max);
0ff3b23f0c9b85df drivers/gpu/drm/i915/display/intel_color.c Ville Syrj=C3=
=A4l=C3=A4     2020-03-03  786 =20
0ff3b23f0c9b85df drivers/gpu/drm/i915/display/intel_color.c Ville Syrj=C3=
=A4l=C3=A4     2020-03-03  787  	if (bit_precision < 16)
0ff3b23f0c9b85df drivers/gpu/drm/i915/display/intel_color.c Ville Syrj=C3=
=A4l=C3=A4     2020-03-03  788  		val <<=3D 16 - bit_precision;
0ff3b23f0c9b85df drivers/gpu/drm/i915/display/intel_color.c Ville Syrj=C3=
=A4l=C3=A4     2020-03-03  789 =20
0ff3b23f0c9b85df drivers/gpu/drm/i915/display/intel_color.c Ville Syrj=C3=
=A4l=C3=A4     2020-03-03  790  	return val;
0ff3b23f0c9b85df drivers/gpu/drm/i915/display/intel_color.c Ville Syrj=C3=
=A4l=C3=A4     2020-03-03  791  }
0ff3b23f0c9b85df drivers/gpu/drm/i915/display/intel_color.c Ville Syrj=C3=
=A4l=C3=A4     2020-03-03  792 =20

:::::: The code at line 785 was first introduced by commit
:::::: 0ff3b23f0c9b85df195a97277963b9a834389b50 drm/i915: Refactor LUT read=
 functions

:::::: TO: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
:::::: CC: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
