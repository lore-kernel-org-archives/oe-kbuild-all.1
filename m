Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352399;
	b=SmLQuWVm2+L9nakxe4ug7oTqDzw4uNtevAi1uSJXBdwj88KuykR5ULbv/yWQicpUWZTl
	 I8uURmncLiOyQnQcT0DPyqllQXwW1zdmu/IbqVyiVPjH3hoBPfPfJ5o5VEeZjzQ52Q6wh
	 f3UAXUsC5I3izWW6/UFq/BXfzThZ3go5zi91bNA4zVT/2LKt/DhSvAvXCVdGNw/ImK6Fb
	 mMGbShZv/RdUEbSHiFMb0bmhhSmbGC47hNYUicGaudT7RWbJBj74gk8XDZk7kNnH7sGaA
	 3knd45LhskBjYLia31YsuCkL7CuNthVqQEftrQpNMLLBMHf7J78WUEamv8GdLKnv8Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352399;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=phx27IJyGi30sBVEkQZWwWA3dmeuiAFFGaxVlUDHP34=;
	b=zVUIjjId1io+WJh7oDqt5BWPJXWyl4iF7iQrDTximlzd4KQsUzXGlrlaEyDMlpMZYl+d
	 iIv000nlm5eDImEq0+djnPcleaAHCfxaAuGMP2a53wUgWN9TB3EBjMWzL1natOBrE6yTT
	 h+GZ0V9L3Av5QPAWp4zGgAVdlBcyYiSxNZOWAKxWIcRgt5LN8NJNaEFvGlOJPqXhS33Zb
	 RJOq4pQSPrYsQFusBrLCUSUFOHluaVDkxe1GZVPwwhMIN7K9JEiWzVlcG/PTm28R5m6Ua
	 EAuWEp+afkIP5YMDChmcFptaEY99oyBkxlOsY5mlC/AjbHNZHUFRbVx585xY/bPXL0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DNWwBOXo;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D69606A322
	for <oe-kbuild-all@lists.linux.dev>; Fri,  4 Dec 2026 02:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D69606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DNWwBOXo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796352399; x=1827888399;
  h=date:from:to:cc:subject:message-id;
  bh=5GmHYHW/LeopW2r/cgdfK+wIrQdEaZNUdBjWbQl5esQ=;
  b=DNWwBOXof5t9v5up/57zF75MKEidCa0tkzMxjIBvEGFvYKwP2hMi+kbm
   TmJuwYffffFlO62QQnvta6CDgPMSHeU5JtLNcTxYqlQTMoRT6R4rfqkdw
   47O7Sl5uJrRNE2TJjb6lchr+SmfO4LqXry4e1yDwivigel60PzRIvmypB
   DX+KHRqL27SUjAfUoa3cI+/dVB+TfM/NJuMkWCwDljxEgyaxFTMGSwoO+
   fnHWRe3vsOKnFgGMxAQzmxJrxUtn6VoS+cwin4HQVUUb37NUBsF9f2LL0
   KPA770+JHV4bLTP5tPRORtkn2fTKXw1zs4ETcc4vL75wAmqjYwEf2Hxdr
   w==;
X-CSE-ConnectionGUID: tvmlmldPTWidNzV9OiE7uQ==
X-CSE-MsgGUID: vJVw7QUVRB2gR6XIWRvdCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="81029"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="81029"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:46:39 -0800
X-CSE-ConnectionGUID: dwKMiEdFTb+r+C4j7Lf2yg==
X-CSE-MsgGUID: dcnUlRZxSpOdXVCJF2zKDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15925999"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 03 Dec 2026 18:46:37 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZJJj-0000000048w-0PY1;
	Fri, 04 Dec 2026 02:46:35 +0000
Date: Fri, 04 Dec 2026 03:46:26 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 6/6]
 arch/arm64/kvm/hyp_events.c:134:6: warning: no previous prototype for
 'hyp_trace_init_event_early'
Message-ID: <20261204034150.jLzlzHSA-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Vincent,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   79b0613b1469034890f89c55eca1f22691874e5b
commit: 898e4d2aa33bd70705040b7c2f485c968cc3d594 [6/6] ANDROID: KVM: arm64: add support for early enablement nVHE hyp events
config: arm64-randconfig-r2110-20261202 (https://download.01.org/0day-ci/archive/20261204/20261204034150.jLzlzHSA-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204034150.jLzlzHSA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204034150.jLzlzHSA-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from arch/arm64/kvm/hyp_events.c:9:
   arch/arm64/include/asm/kvm_define_hypevents.h:17:14: warning: no previous prototype for 'hyp_event_trace_hyp_enter' [-Wmissing-prototypes]
      17 |         void hyp_event_trace_##__name(struct ht_iterator *iter)                 \
         |              ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:14:1: note: in expansion of macro 'HYP_EVENT'
      14 | HYP_EVENT(hyp_enter,
         | ^~~~~~~~~
   arch/arm64/include/asm/kvm_define_hypevents.h:17:14: warning: no previous prototype for 'hyp_event_trace_hyp_exit' [-Wmissing-prototypes]
      17 |         void hyp_event_trace_##__name(struct ht_iterator *iter)                 \
         |              ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:23:1: note: in expansion of macro 'HYP_EVENT'
      23 | HYP_EVENT(hyp_exit,
         | ^~~~~~~~~
>> arch/arm64/kvm/hyp_events.c:134:6: warning: no previous prototype for 'hyp_trace_init_event_early' [-Wmissing-prototypes]
     134 | bool hyp_trace_init_event_early(void)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp_events.c:169:6: warning: no previous prototype for 'hyp_trace_init_event_tracefs' [-Wmissing-prototypes]
     169 | void hyp_trace_init_event_tracefs(struct dentry *parent)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp_events.c:199:19: warning: no previous prototype for 'hyp_trace_find_event' [-Wmissing-prototypes]
     199 | struct hyp_event *hyp_trace_find_event(int id)
         |                   ^~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp_events.c:212:5: warning: no previous prototype for 'hyp_trace_init_events' [-Wmissing-prototypes]
     212 | int hyp_trace_init_events(void)
         |     ^~~~~~~~~~~~~~~~~~~~~


vim +/hyp_trace_init_event_early +134 arch/arm64/kvm/hyp_events.c

   133	
 > 134	bool hyp_trace_init_event_early(void)
   135	{
   136		char *token, *buf = early_events;
   137		bool enabled = false;
   138	
   139		while (true) {
   140			token = strsep(&buf, ",");
   141	
   142			if (!token)
   143				break;
   144	
   145			if (*token) {
   146				struct hyp_event *event;
   147				int ret;
   148	
   149				event = find_hyp_event(token);
   150				if (event) {
   151					ret = enable_hyp_event(event, true);
   152					if (ret)
   153						pr_warn("Couldn't enable hyp event %s:%d\n",
   154							token, ret);
   155					else
   156						enabled = true;
   157				} else {
   158					pr_warn("Couldn't find hyp event %s\n", token);
   159				}
   160			}
   161	
   162			if (buf)
   163				*(buf - 1) = ',';
   164		}
   165	
   166		return enabled;
   167	}
   168	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
