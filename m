Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567387;
	b=aFjTBrLa5KbG3zS9z7vizRI36rZ73PhqLa7GDF+vfO9OZX+jHRMQaCiD+0F+HlqeRbeZ
	 6ge/NLvtRkCaMckl5qO4xlnPV1MtX5mb/5qVBiQLg/eK0JN6TSCFz+zWaVaYFdbPTQ1mN
	 +vQ2q8R0yQsZ/dYi3OLOBNovH4xFHBQgf3EQOZScBddgCOiylm+4T+6UznfXzSkrLFjcW
	 56Q2LSHLfPGUtymY8jwxuuyvjotijXUpquvMF8oAa02t16gcdNcRCMrzOW/xdPvKgy1RJ
	 4nPePqrcNw7qoWhD2R+s0HtF8UapkKNuZO0nv/YqXqMHVPCsZc1pn7YsyOZ14orI0CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567387;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=MTY8cA/p6fHub444AeCKG9fvK/EdDbfleFAUIGkpwAc=;
	b=I5GEgHDaf2muRm268dnW1d3IVcrBpuQV8MLWf/2oG2EGgp9gbpOJSsrhWiolHcn2j2Op
	 U8Tr1Mem6dg010e6QNH5lbW0CsDyKJjwf0lPS095pHygsDfON+ZAVuhfD0lRnwp2uVuQt
	 kB/1F0Mh8SnKXwXlCJtXi68tPbLS6I3uh/d23o0tVjTuUIHQb19Pw3JYm2CPDAhCsjqe6
	 UroljENohJ8dnBx4/2OHBY36JsN2NQjLnhZfz7kin5icsB9GXUzxZZ2EMNahYONEYYqRc
	 lVAzeRYwEB0gFSFidJKJPUvIsJjZW2JDtSnseQpfSJqhwXWJGRFr4HgpWdLzYQJVAcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="TdsN/Y8D";
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93AF606A335
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 18:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A93AF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TdsN/Y8D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798567387; x=1830103387;
  h=date:from:to:cc:subject:message-id;
  bh=MTY8cA/p6fHub444AeCKG9fvK/EdDbfleFAUIGkpwAc=;
  b=TdsN/Y8DIi753mbmMER4l5yi6wWJ+opFkZLA2ODSUzL9/fUMEtZ3Zu77
   5pn2ce9nuQzAi5HmWJrHZNRqpiqEODiU59gvWrOoWFIGTBnuRqqWGd53f
   AuKIN6XldATCQHr7MVeutqCJjKA2Bqawkty2kZb0jKWjVaQ6e5fiL3xal
   lpneRM0EAMWswm554r5zdeGwGr4kycyKcPxv4J7rqBXoDL00BIbAeORJc
   PwGcobanB0tZoUjf25LTHq6pZA1aP0fsPB52GBjyI8EeAytGBx3wpDK1n
   5H3G/T/nVtMVNjCwui4/s0MCeG7IZ0c8zMQS/UZWUO2gDERzPVjF3GhjQ
   A==;
X-CSE-ConnectionGUID: H5adwhCnTJKRHq1rZ55Qfw==
X-CSE-MsgGUID: 845dTj0JQbWjOB5JZyeaJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7355430"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7355430"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 10:03:06 -0800
X-CSE-ConnectionGUID: gKMUmB7tR1q+V1tAtC1abA==
X-CSE-MsgGUID: 4fe5VgcrRWCG4N315U8OLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20389097"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 29 Dec 2026 10:03:05 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xibXK-000000004IN-0ubl;
	Tue, 29 Dec 2026 18:03:02 +0000
Date: Tue, 29 Dec 2026 19:02:34 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-main 172/204]
 drivers/net/ethernet/mediatek/mtk_eth_dbg.c:435:31: sparse: sparse: Using
 plain integer as NULL pointer
Message-ID: <20261229185640.5scziZfL-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-main
head:   cf4fe46caf95da51aeb8c665d9a845450e0e457c
commit: 0a7c7b36cd3ee387650ddb7490cf4d178cfd96fa [172/204] net: mediatek: add proprietary debugfs
config: arm-randconfig-r2310-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229185640.5scziZfL-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229185640.5scziZfL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229185640.5scziZfL-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:33:5: sparse: sparse: symbol 'hw_lro_agg_num_cnt' was not declared. Should it be static?
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:34:5: sparse: sparse: symbol 'hw_lro_agg_size_cnt' was not declared. Should it be static?
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:35:5: sparse: sparse: symbol 'hw_lro_tot_agg_cnt' was not declared. Should it be static?
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:36:5: sparse: sparse: symbol 'hw_lro_tot_flush_cnt' was not declared. Should it be static?
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:37:5: sparse: sparse: symbol 'hw_lro_agg_flush_cnt' was not declared. Should it be static?
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:38:5: sparse: sparse: symbol 'hw_lro_age_flush_cnt' was not declared. Should it be static?
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:39:5: sparse: sparse: symbol 'hw_lro_seq_flush_cnt' was not declared. Should it be static?
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:40:5: sparse: sparse: symbol 'hw_lro_timestamp_flush_cnt' was not declared. Should it be static?
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:41:5: sparse: sparse: symbol 'hw_lro_norule_flush_cnt' was not declared. Should it be static?
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:42:5: sparse: sparse: symbol 'mtk_hwlro_stats_ebl' was not declared. Should it be static?
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:43:5: sparse: sparse: symbol 'dbg_show_level' was not declared. Should it be static?
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:54:16: sparse: sparse: symbol 'g_eth' was not declared. Should it be static?
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:56:22: sparse: sparse: symbol 'eth_debug' was not declared. Should it be static?
>> drivers/net/ethernet/mediatek/mtk_eth_dbg.c:435:31: sparse: sparse: Using plain integer as NULL pointer
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:1075:48: sparse: sparse: Using plain integer as NULL pointer
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:1132:48: sparse: sparse: Using plain integer as NULL pointer
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:1420:49: sparse: sparse: Using plain integer as NULL pointer
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:2047:23: sparse: sparse: symbol 'proc_reg_dir' was not declared. Should it be static?

vim +435 drivers/net/ethernet/mediatek/mtk_eth_dbg.c

   431	
   432	static int mtketh_debug_show(struct seq_file *m, void *private)
   433	{
   434		struct mtk_eth *eth = m->private;
 > 435		struct mtk_mac *mac = 0;
   436		int  i = 0;
   437	
   438		for (i = 0 ; i < MTK_MAX_DEVS ; i++) {
   439			if (!eth->mac[i] ||
   440			    of_phy_is_fixed_link(eth->mac[i]->of_node))
   441				continue;
   442			mac = eth->mac[i];
   443	/* FIXME */
   444	/*
   445			while (j < 30) {
   446				d =  _mtk_mdio_read_c22(eth, mac->phy_dev->addr, j);
   447	
   448				seq_printf(m, "phy=%d, reg=0x%08x, data=0x%08x\n",
   449					   mac->phy_dev->addr, j, d);
   450				j++;
   451			}
   452	*/
   453		}
   454		return 0;
   455	}
   456	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
