Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028453;
	b=FOWK8c9YkzWNYRe7PUGgD48fDpwcI5iyc1Jex1Z/YkL3JMQY88w76sSZmmp+zQu5lt92
	 7KiA6Tg1OYdAHUK80voPcm61DXQYUvEJ5aWezPmVNcGExwNkrW3/niZbgjVw9I9wIRq4w
	 ntWcfFw5Lksv6pUpWIdpkyrqyryiUWi9uQzJhQu5JFriadsOyRUxIu11aDYp13SrALjxC
	 G5yNP6ozt+2k7u0bYbOjjQehcgdGD21c9U0z7lGR5PdpxDwypk3KbeXRGkldvOx/Qy0hI
	 LRa39Z2jz7AEuESShwOwoXqG/MFa0TqEURaluE4tpzgfWdCsU1ao8up2dPIcH37NYRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028453;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DDmy6Hn5M0f6JO8h70ct81s5qvFXqCkhsyIho5JnkCI=;
	b=tIpWqxV1gHi9ebNbiYWN465vHN03lbn9NhvhiWVGPMQHQ3iQlEQZC9DOXI0DCDz5b1Yz
	 gCWluaFVjWaejdlK5YH9ZUJdYvqYt7RRQ1olgUmGGyw5Uj00Tlz80bZxUC/fXows9kUcI
	 YO8j/A+hGS5yEpNeG8Vl+o6Mwj9JL0NOuMYYs1ObggY+0YbI5JE/mNaeL4SFfSsPOoSx5
	 OeGu2fnvYRixgaD6+6Em0/JDpRhrI8BTQMxWIgJMv7r4sBPkDTWTPlQEQnSuF2yTMMWX6
	 Yf4Ucr/I7oGNC043msOzQ3GXzH5Zjqv0EJalxzABnAWHveTwbF0eEi5adG2tgifTKTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HcNQh+0z;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01434606A33A
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 08:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01434606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HcNQh+0z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796028450; x=1827564450;
  h=date:from:to:cc:subject:message-id;
  bh=DDmy6Hn5M0f6JO8h70ct81s5qvFXqCkhsyIho5JnkCI=;
  b=HcNQh+0z4hiaNq8xAqCe001LmW+6kaBf3mxJiI94XFJio6WHRnWaFRvr
   0SXcNxO5SanJA1OmMz2abC8O1QjtvGbp2akraN0bl+xgACs1afixBhM9X
   QgpGcnEDjhRHdlNjVBNdwb4JAJnYN1rDm7uob5x+EPtZx4v+DcqGHmpff
   nmtcw2g4ID7i0BQbs334+N4MHodBpQGXitk9BT5iGjllM868F90Vt2ymM
   lJgXu2G1lZ+AcDp2MgfSPYaPcDjooXFxAEpXzp587cn8HymtNr4X6rCQ0
   dG3e7x/r2tILSRcsYdtqnK7/cDYB4RyS8ledQEJBUGvK+BIrZh9lNO6i9
   g==;
X-CSE-ConnectionGUID: MHk8Fa63QUioBxhscTtC8A==
X-CSE-MsgGUID: ecgMzidXRpebKkYutef73A==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4737648"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4737648"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:47:30 -0800
X-CSE-ConnectionGUID: EM7IAiVNRiuY7xEwjAD9Pw==
X-CSE-MsgGUID: DMkt9ESGRv+HF8EOsX5iEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12866289"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 30 Nov 2026 00:47:28 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXx2k-00000001aLj-0UbT;
	Mon, 30 Nov 2026 08:47:26 +0000
Date: Mon, 30 Nov 2026 16:47:20 +0800
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android12-5.10 1/1] mm/swap_slots.c:95:6:
 warning: no previous prototype for 'is_swap_slot_cache_enabled'
Message-ID: <20261130163550.1KfQZUHi-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Bing,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android12-5.10
head:   4c7c54d5282535632ad82a459d9a58e130a0452c
commit: e064059673798b931f95f724c7e377fa8cd15df7 [1/1] ANDROID: create and export is_swap_slot_cache_enabled
config: arm-allyesconfig (https://download.01.org/0day-ci/archive/20261130/20261130163550.1KfQZUHi-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130163550.1KfQZUHi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130163550.1KfQZUHi-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> mm/swap_slots.c:95:6: warning: no previous prototype for 'is_swap_slot_cache_enabled' [-Wmissing-prototypes]
      95 | bool is_swap_slot_cache_enabled(void)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
   mm/swap_slots.c:101:6: warning: no previous prototype for 'check_cache_active' [-Wmissing-prototypes]
     101 | bool check_cache_active(void)
         |      ^~~~~~~~~~~~~~~~~~


vim +/is_swap_slot_cache_enabled +95 mm/swap_slots.c

    94	
  > 95	bool is_swap_slot_cache_enabled(void)
    96	{
    97		return swap_slot_cache_enabled;
    98	}
    99	EXPORT_SYMBOL_GPL(is_swap_slot_cache_enabled);
   100	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
