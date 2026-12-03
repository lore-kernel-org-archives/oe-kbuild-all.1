Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301485;
	b=cM5EgOW4klNdH/74Qn+qguRSBf3URfo2OEtpbOElPnTqmMXJ76dwGssWJxSUFa67xg8j
	 8gYM0lEjFSc6QzBct0XwW7KbTRJcl3Xvb8DnAn6M9dzpOHIglClfqZ8xGhPm8w/dH4Urb
	 FoazCiHHZqT7M5NmouWmX2qrOm8cIWBzj6EA39iybkI2/9DCN8UPTEJybVV/w+vZXOl75
	 AZEOodIPGAfXb8/I0wGen+iyzlb1UcJBWXi7APBia2pdBG0TPi+x0OZH+WMK63g8iZo1V
	 ckeeKpud3RJ1WNeXm6Opk6dkAEtCTV0w09wENKUP5F+sSsxg/nrc0srladpbV/yvTFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301485;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bi8PkcEXNDWDCqC1+isnt6HHHLapxuFTG8NN5NSv02E=;
	b=HBs3lZ0qqCgDQz8YRYI2Wmk/JzsFS4M/iDOkwhjM+uqYxirM1XizXy8mch7D2p2GvEsC
	 B1h7kMeGdO135qPpi4/7et0C+4o7y7PrQrE4iQ5N1kHSrD3qWrvzmPKwAir8Nopzo3buM
	 dj8jYqjvB3DnYLrWOed0B6qvHuJtB/9SqDLV51vnnreCCGwhaY/jY/q6Rcu8CgZWQNEuG
	 sMXBmD0u8GfjkQsbCL2YS86+pkjrNhhtO1U02zh3HA2x8/RiTog0hxszdrErAAPrRMDUw
	 vvodUoFIx29TZKRK+IBjjX4o385HElTm+z2LNERuANwIUha/3RaSJdzQJzCyeGDScdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CkjV9FLY;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F0E606A32C
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 12:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F0E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CkjV9FLY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796301484; x=1827837484;
  h=date:from:to:cc:subject:message-id;
  bh=bi8PkcEXNDWDCqC1+isnt6HHHLapxuFTG8NN5NSv02E=;
  b=CkjV9FLYb0yGtXVH4DseEWR9SYKZyNfpG2NyXZoJi7vUOM7N8SVwqkN9
   tK7zx71uSF2W6/NY8RTTcnj0kG8SyvxhNzM0w883MwbBsHk5Iml+P07fN
   sbkVcG9v/bBDfx5lRTRugJXITd/thiLDHjVMsyrxy8c/zhJt6zAOs5Anb
   RYyOtydRYLWB1FkCxhI+w9YUXh+cSOJDq/Z3/acTcCfSRDW4Z2MHFxaXn
   dXdZtrbRNcqGq8Ske6RcmOtGVNoPlYk46UK5mjOH22h7RZTPMKStC97Nu
   yabV40wxIC1qphnQDQcCYQy4CDVLhHOI36A+nNVqGdo041sUt8WAUdYED
   A==;
X-CSE-ConnectionGUID: GCP6/zmgTPWRGQUs9FVZtQ==
X-CSE-MsgGUID: QXsasN/TTmW5IPTDN5YXOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5157896"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5157896"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:38:04 -0800
X-CSE-ConnectionGUID: j6lz5/2qRXqgHv3EPKkfWg==
X-CSE-MsgGUID: F54UrCD8QpKzI0Tb7SDvTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13984491"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 03 Dec 2026 04:38:01 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ64V-000000003ja-2xYi;
	Thu, 03 Dec 2026 12:37:59 +0000
Date: Thu, 03 Dec 2026 13:37:54 +0100
From: kernel test robot <lkp@intel.com>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Nam Cao <namcao@linutronix.de>, Juri Lelli <juri.lelli@redhat.com>
Subject: include/rv/da_monitor.h:343:23: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203133631.LUD9pt2L-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: b133207deb72609ad4da40c4d50128a5e150677b rv: Add nomiss deadline monitor
date:   8 months ago
config: s390-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203133631.LUD9pt2L-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c81a35549c5c976f799dc394e6eaf41da1ff2f64)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203133631.LUD9pt2L-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b133207deb72 ("rv: Add nomiss deadline monitor")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203133631.LUD9pt2L-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   kernel/trace/rv/monitors/nomiss/nomiss.c: note: in included file (through include/rv/ha_monitor.h):
>> include/rv/da_monitor.h:343:23: sparse: sparse: Initializer entry defined twice
   include/rv/da_monitor.h:343:23: sparse:   also defined here
   kernel/trace/rv/monitors/nomiss/nomiss.c: note: in included file:
   kernel/trace/rv/monitors/deadline/deadline.h:115:46: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void *dst @@     got struct sched_attr [noderef] __user * @@
   kernel/trace/rv/monitors/deadline/deadline.h:115:46: sparse:     expected void *dst
   kernel/trace/rv/monitors/deadline/deadline.h:115:46: sparse:     got struct sched_attr [noderef] __user *
   kernel/trace/rv/monitors/deadline/deadline.h:118:21: sparse: sparse: dereference of noderef expression
   kernel/trace/rv/monitors/deadline/deadline.h:120:30: sparse: sparse: dereference of noderef expression

vim +343 include/rv/da_monitor.h

4a24127bd6cbf0 Gabriele Monaco 2026-03-30  335  
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  336  /*
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  337   * da_create_empty_storage - pre-allocate an empty storage
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  338   */
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  339  static inline struct da_monitor_storage *da_create_empty_storage(da_id_type id)
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  340  {
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  341  	struct da_monitor_storage *mon_storage;
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  342  
4a24127bd6cbf0 Gabriele Monaco 2026-03-30 @343  	mon_storage = kmalloc_nolock(sizeof(struct da_monitor_storage),
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  344  				     __GFP_ZERO, NUMA_NO_NODE);
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  345  	if (!mon_storage)
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  346  		return NULL;
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  347  
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  348  	hash_add_rcu(da_monitor_ht, &mon_storage->node, id);
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  349  	mon_storage->id = id;
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  350  	return mon_storage;
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  351  }
4a24127bd6cbf0 Gabriele Monaco 2026-03-30  352  

:::::: The code at line 343 was first introduced by commit
:::::: 4a24127bd6cbf03fb17de8b43f2d8db3f55ca333 rv: Add support for per-object monitors in DA/HA

:::::: TO: Gabriele Monaco <gmonaco@redhat.com>
:::::: CC: Gabriele Monaco <gmonaco@redhat.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
