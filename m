Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295180;
	b=PsiSpeUJHgQOngClY7e6NpTijH2s9ddudB6tgtrXFryabCCkO9KkbFdSkhWLYLTJiBh/
	 bDGHRJuz1sGkLmNPb29NVDkuEw7tZUb5fKkuI6WxHKKjXFNnOm6HR8RmPbDjs4ztdiZfQ
	 6XGwPuygAlE0/a7nxbHNxtrmYyeIoXx9D1CGPa7FNKwDIh04MwctUfWtMPxc0hpbFzP6B
	 2DZnPWbsvrkKbeb/fmC3h56nVtNp5AUPgRmD13+TTFzJRDepbEReP+zdr3A/FsX279Ksc
	 /GMATovPOGKe1wWgHq2UrNCopAECTHcBOU8kI2mjM2ndqCYMcWctPU+E5M2SLac5V3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295180;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vP8WT0mkS1+x/nO5bGKJlb4EP+AWg0h57ISz1dLlUYQ=;
	b=SnAMd2CYgSP2pF6F0aET/17iFVmbLR4nvaz298tcyPOoK2crWhXufg1Mr8fFIApXablc
	 hqDa3qP6uq1yHF/vsjd773Qd7JqL6I4bWZ3FnqBO0B0Ve5h64eldVXiRl2A/bgd+QXgyb
	 xTaZRLi0k+RpeevF2dFtQZf1rvi2WtkC8fSc0mmwVCW4Gj0Em+MxDHajCSQ0Uy2zahgWt
	 tMRqEt05r+fbkKIiiv7lLkbGaOWoO2p7orG8TF7Z4eJqxUp9itBKsq0rWQg+qi4+UBZiL
	 AISNOWMBz6c3Hd+E6U846IPkm/O+u7w1slL+vUe8J5fVZLEQ0NRVdvfTSc9ncnoNsYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ft60nXvc;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F06C606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 10:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F06C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ft60nXvc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796295181; x=1827831181;
  h=date:from:to:cc:subject:message-id;
  bh=vP8WT0mkS1+x/nO5bGKJlb4EP+AWg0h57ISz1dLlUYQ=;
  b=ft60nXvcMB48ptjCFejgNxj/50znA7WI9ZEoGRzqzdMF3SxeXRtNi1/K
   uwyW2BF3CyoEt1SsLkrAbHVKEfWWC7uQ1AlRKgRCpmz6HA3kTHL8IdljQ
   /Q8Pd0ASbHNKv0wyN+u8TNtO85I1MUZBpc9BrJC3MSo8SgCTl1KHMW1ZL
   3PnvDw/13xw4dkoyW6MKgf7g3gmErX7N/k75RPoct01JDfNJC+bzLNNxV
   LUKHNYAlCnwRVVagodcztFhKj4NSsdcLLRIwGQx9Q0CoX3XzbStGuCJlj
   AznmD9YTM0eL9kT5ZQDCne6H1WVLB+RuicJ/BSEuWfPp44VS2yVt24E8N
   Q==;
X-CSE-ConnectionGUID: viwjQObZSYGbnZULFsaHzg==
X-CSE-MsgGUID: FizOGQ/iRh++oDLkIgMO+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5149849"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5149849"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:53:00 -0800
X-CSE-ConnectionGUID: aDLq2dtrSDmCLIb1BtgGKA==
X-CSE-MsgGUID: 0LWz25K9TIuudDub27ewNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13916426"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 03 Dec 2026 02:52:58 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ4Qq-000000003h0-2ExP;
	Thu, 03 Dec 2026 10:52:56 +0000
Date: Thu, 03 Dec 2026 11:52:34 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-kiwi-6.1 550/550]
 arch/arm64/kvm/hyp_trace.c:245:6: warning: no previous prototype for
 'hyp_poke_tracing'
Message-ID: <20261203114747.V4PdydTS-lkp@intel.com>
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

tree:   https://android.googlesource.com/kernel/common android14-kiwi-6.1
head:   da0e0cddfd9341660528569376d78f0b57cd8871
commit: a262be0c417b3b3b6c6390f34b468049fab254e1 [550/550] ANDROID: KVM: arm64: Flush hyp trace pipe when tracing stops
config: arm64-randconfig-2001-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203114747.V4PdydTS-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203114747.V4PdydTS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203114747.V4PdydTS-lkp@intel.com/

All warnings (new ones prefixed by >>):

   arch/arm64/kvm/hyp_trace.c: In function 'bpage_backing_setup':
   arch/arm64/kvm/hyp_trace.c:44:24: error: 'STRUCT_HYP_BUFFER_PAGE_SIZE' undeclared (first use in this function); did you mean 'STRUCT_HYP_PAGE_SIZE'?
      44 |         backing_size = STRUCT_HYP_BUFFER_PAGE_SIZE *
         |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                        STRUCT_HYP_PAGE_SIZE
   arch/arm64/kvm/hyp_trace.c:44:24: note: each undeclared identifier is reported only once for each function it appears in
   arch/arm64/kvm/hyp_trace.c: At top level:
>> arch/arm64/kvm/hyp_trace.c:245:6: warning: no previous prototype for 'hyp_poke_tracing' [-Wmissing-prototypes]
     245 | void hyp_poke_tracing(int cpu, const struct cpumask *cpus)
         |      ^~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp_trace.c:713:5: warning: no previous prototype for 'hyp_trace_release' [-Wmissing-prototypes]
     713 | int hyp_trace_release(struct inode *inode, struct file *file)
         |     ^~~~~~~~~~~~~~~~~

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for PHYLINK
   Depends on [n]: NETDEVICES [=n]
   Selected by [y]:
   - GKI_HIDDEN_ETHERNET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_ELD
   Depends on [n]: SOUND [=n] && !UML && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for WEXT_PROC
   Depends on [n]: NET [=n] && WIRELESS [=n] && PROC_FS [=y] && WEXT_CORE [=y]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for PAGE_POOL
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_NET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for WEXT_PRIV
   Depends on [n]: NET [=n] && WIRELESS [=n]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for BALLOON_COMPACTION
   Depends on [n]: COMPACTION [=n] && MEMORY_BALLOON [=y]
   Selected by [y]:
   - GKI_HIDDEN_MM_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for WEXT_SPY
   Depends on [n]: NET [=n] && WIRELESS [=n]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for WIRELESS_EXT
   Depends on [n]: NET [=n] && WIRELESS [=n]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for WEXT_CORE
   Depends on [n]: NET [=n] && WIRELESS [=n] && (CFG80211_WEXT [=n] || WIRELESS_EXT [=y])
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for NET_PTP_CLASSIFY
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_NET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_JACK
   Depends on [n]: SOUND [=n] && !UML && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_VMASTER
   Depends on [n]: SOUND [=n] && !UML && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for CAN_RX_OFFLOAD
   Depends on [n]: NETDEVICES [=n] && CAN_DEV [=n] && CAN_NETLINK [=n]
   Selected by [y]:
   - GKI_HIDDEN_MCP251XFD_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_IEC958
   Depends on [n]: SOUND [=n] && !UML && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_SOC_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_JACK_INPUT_DEV
   Depends on [n]: SOUND [=n] && !UML && SND [=n] && SND_JACK [=y]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]


vim +/hyp_poke_tracing +245 arch/arm64/kvm/hyp_trace.c

   244	
 > 245	void hyp_poke_tracing(int cpu, const struct cpumask *cpus)
   246	{
   247		if (cpu == RING_BUFFER_ALL_CPUS) {
   248			for_each_cpu(cpu, cpus)
   249				WARN_ON_ONCE(ring_buffer_poke(hyp_trace_buffer, cpu));
   250		} else {
   251			WARN_ON_ONCE(ring_buffer_poke(hyp_trace_buffer, cpu));
   252		}
   253	}
   254	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
