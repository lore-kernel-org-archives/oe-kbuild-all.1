Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981722;
	b=YIaYyUsC+5X2KhKE0Z/ssTTLIGmzXiOJyR1SHqfhCy0k59Q0thUl3bcKQmK+focV3COP
	 VnCcLvxjPIWLMQ30Ohw1GzUYsR+8hVcgbsuRpRapBlmuZ4nZtvTTBHPYnMUHGf6N2+yek
	 MvmiEeLcTqpnVcR5v9JVDIf8kETQX0jiNKAVdIU7M9CWtoqzx6aBg3NcJ7oFoqsuxocA2
	 ptEh1HA3a8tctW8kHssdsFU7YB/Y9IWSHrLThyQGPjDGMeuB7dVgu37r1nHJ0SMaRHlVA
	 MUSfynexuM33FysOkBURibcd9NHpkNLLyQxWQoalU1bkGKvTieqvQ8A2f1ZkmfqBWJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981722;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=KGJL4by31qjhtFOXdz+mC7RxkuJGHOgmQu6UEuZVq/M=;
	b=eA+HQevU1+2W5Rj7jDGzG43yoXNhjnaTifTRAhAx5vy96tBPb1b7dCd2sGwNyCRIjy5N
	 N2fYEMiUykII5ANTMvJ4Ke1E94IKCkcYhdsXJw56TyadhZBixUtz/7R3n4uN5xpU7TUkW
	 hfXtM+/CZC8foUxXGHETmTEL0wpa9ZnEXp/sKeyYhk9lp7gsXN7kSfoD65xFWHSPLHgYn
	 zuX1cxRjC/ixLvbGQ/lhMqzpAhCZuH6MWC5xovi85WsvqobCmVvyi/TRgHQbTUMbjhRK+
	 vLalscAnKMdFZ60eqkLvOkbst2r+hF1aQM0uUH4QdmGCcnPMV7sfLvmA4d4hzbXOMwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="nr/NuQRh";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B031606A33B
	for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 09:35:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B031606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nr/NuQRh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796981713; x=1828517713;
  h=date:from:to:cc:subject:message-id;
  bh=KGJL4by31qjhtFOXdz+mC7RxkuJGHOgmQu6UEuZVq/M=;
  b=nr/NuQRhLQr1L/7YJi0VVRc0i6vhifDQiXBQ6cd+KFovlzVN00g05d3R
   6S/hizaCef10g/pmaAKXgprjdLWKyiqR7nKa+1x7K0BiDLrJI3Vs4X1bi
   QTzUqZWUHWI9lx+rAi+NO5Knpjf+hPNHb39xR5BOOnjTKJSQbDTw9TDe0
   NbqnXvJ6XLOlJyE0OEX1a12m+3hold42mVGICtPnXAL8rmgCkG4h5C8w8
   zE1de8uGHqmF6d2WeSjF4q1ZWudJUz1I49x2BtKiJrRkMJd61m0hkmzRV
   UYaWUmPcMRM7zG1j4PLcuEwH/RAyJ5cdpYhDy9HG4HbfrTpRVN1t8+EAw
   A==;
X-CSE-ConnectionGUID: JgOtigFPSyW3QfnaS6GV4Q==
X-CSE-MsgGUID: NahN3XWNQ62W9lG7xaC8Sg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6072663"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6072663"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:35:12 -0800
X-CSE-ConnectionGUID: ssmcfzArScKJSbJMjosUNw==
X-CSE-MsgGUID: zVAwzVPaTxGdRyS2sovSYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17524287"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 11 Dec 2026 01:35:11 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbx1x-000000001pn-1iko;
	Fri, 11 Dec 2026 09:35:09 +0000
Date: Fri, 11 Dec 2026 10:34:31 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android18-7.3 37/37]
 drivers/remoteproc/xlnx_r5_remoteproc.c:837:49: sparse: sparse: incorrect
 type in initializer (different address spaces)
Message-ID: <20261211102809.PvNgE1tg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android18-7.3
head:   7a1428528b6a5471780337618673a40750034686
commit: 5ae3dc078874693a0a7fd1cf32660bd473fe544d [37/37] remoteproc: xlnx: Add crash detection mechanism
config: arm64-randconfig-r2306-20261211 (https://download.01.org/0day-ci/archive/20261211/20261211102809.PvNgE1tg-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 46df0d77dc500b16a9688600632595f2523acea4)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211102809.PvNgE1tg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5ae3dc078874 ("remoteproc: xlnx: Add crash detection mechanism")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211102809.PvNgE1tg-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/remoteproc/xlnx_r5_remoteproc.c:571:20: sparse: sparse: cast removes address space '__iomem' of expression
   drivers/remoteproc/xlnx_r5_remoteproc.c:749:17: sparse: sparse: cast removes address space '__iomem' of expression
   drivers/remoteproc/xlnx_r5_remoteproc.c:773:24: sparse: sparse: cast removes address space '__iomem' of expression
   drivers/remoteproc/xlnx_r5_remoteproc.c:797:25: sparse: sparse: cast removes address space '__iomem' of expression
>> drivers/remoteproc/xlnx_r5_remoteproc.c:837:49: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void *rsc_offset @@     got void [noderef] __iomem * @@
   drivers/remoteproc/xlnx_r5_remoteproc.c:837:49: sparse:     expected void *rsc_offset
   drivers/remoteproc/xlnx_r5_remoteproc.c:837:49: sparse:     got void [noderef] __iomem *
   drivers/remoteproc/xlnx_r5_remoteproc.c:1564:9: sparse: sparse: Initializer entry defined twice
   drivers/remoteproc/xlnx_r5_remoteproc.c:1565:9: sparse:   also defined here

vim +837 drivers/remoteproc/xlnx_r5_remoteproc.c

   832	
   833	static int zynqmp_r5_handle_rsc(struct rproc *rproc, u32 rsc_type, void *rsc,
   834					int offset, int avail)
   835	{
   836		struct zynqmp_r5_core *r5_core = rproc->priv;
 > 837		void *rsc_offset = (r5_core->rsc_tbl_va + offset);
   838	
   839		if (rsc_type != XLNX_RPROC_FW_CRASH_REPORT)
   840			return RSC_IGNORED;
   841	
   842		r5_core->crash_report = rsc_offset;
   843		/* reset all values */
   844		r5_core->crash_report->crashed = false;
   845		r5_core->crash_report->crash_reason = 0;
   846		r5_core->crash_report->crash_reason_str[0] = '\0';
   847	
   848		return RSC_HANDLED;
   849	}
   850	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
