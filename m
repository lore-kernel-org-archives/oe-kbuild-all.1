Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101170;
	b=JbGEvG6kAnhloq7gAIekx9MpNyl7VZRMkp/bLqNc9Kyf8Hu6/UJEVZ94stu4OEvS1ohd
	 nZjxB0hYpURIkM4fyxJYSLNqJe5YyMTJBzzZp9qRONuV2s/h+/sbP1cQ9Ka7eLyc6pR9k
	 Mq0dD9l4DPYgm00avGSx4eOYY5+L95lusP1IpasHi5kzFgB06sYASCuWQh+0xeSwRMUlF
	 7ObKdnJNTepyaUiKpdrHZ2FGKsvHnMBbSNW0IIgIpqXG70+m6SKti9b/U+J6stlEdPRQR
	 LUFZdG9AsEZsOQYaMaJqYGOJLVde2caA43E01s6Ryjl2j0rRe4lJTHzBlxAAVyKnrEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101170;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=KLcJBTK7gkgQuI5d+CJjl3FHliqMsh1QmVayUwOg9Js=;
	b=BNgfr2NZcgdo6MCjDeNORZ5Pem8xxTAGSz0qSrc7zh+G4esiU5ef9tYm/5fFbVWLo9Dv
	 lpJ8sn5kp1nNLnmwuVIwelsDF4XicwZuRMVf06ygaHDj+bQ0h8HaWQyDc0hyxUySEGmSI
	 AH0HW5+ouQJPhNsPzvkK7HFovlyo/xdj4jfQmHsgZwvewX57HHF9UT2w3XqUxJCVtHDSL
	 iahwQQHGE+1fQWflO6ltPKjctchoiTr/eebE5Ii9WzkCVMOr54miKxlTSdw6FILi6Vfw/
	 khkskRa61jyfpXxLuzyJpk9iVOnZhPOyae6rWQrnSq3UjZUg5JkcY3dve9RWjkDA57w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MtyR0Llo;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763F5606A32C
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 18:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 763F5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MtyR0Llo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797101169; x=1828637169;
  h=date:from:to:cc:subject:message-id;
  bh=KLcJBTK7gkgQuI5d+CJjl3FHliqMsh1QmVayUwOg9Js=;
  b=MtyR0LloQsh3tlscRe5efsH8U+vHk1kLGoZ/DydXxUOXo5Xun7qHL+Lx
   T1PjsBEJlFb0jQv9Ek+jlPozRHuWOhtPFRDlG/etdU91P22rvvWtPlX1k
   uFgnnsX3pYi/8ma0UxKCtnqpt4Essb2kTE9sxjQ/5HxReXaiOOFES/qkb
   8Sdw2KXZXJpcJblXHQyOl8jzmnyy9oGTfEADAcqIsWMSLzqiQIIbm5Mvw
   dIliaD7AB2XPhvNxXy6o8oXyeLyLYI794P4+P5KPFa6zXh33coDEwdgwN
   2z15qHUicAsKgF5yhQgn01VpVKYKQ1m8zLh7HpJEK3YD5ZfODVmUVQeOJ
   Q==;
X-CSE-ConnectionGUID: ydeLOBpvTVWu7KpD7DPBmA==
X-CSE-MsgGUID: ib25nFoAS9OTiBpcVnQnPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="5985637"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="5985637"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:46:08 -0800
X-CSE-ConnectionGUID: LrGm37fvRhWpSWdq9gMAug==
X-CSE-MsgGUID: AwhgvFNKQ5WR2kXFqWQ6Aw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="15967201"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 12 Dec 2026 10:45:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcS6R-000000002DL-37UX;
	Sat, 12 Dec 2026 18:45:51 +0000
Date: Sat, 12 Dec 2026 19:45:06 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-rc 184/184]
 drivers/net/ethernet/mediatek/mtk_eth_dbg.c:435:18: warning: variable 'mac'
 set but not used
Message-ID: <20261212194408.lhXbwU4K-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-rc
head:   d1d831fda4234a5b69e0dddb7d91bf5371c5ee8b
commit: 4f80ac10b73d0130ef7f48f66ceadd8d7bcd6924 [184/184] net: mediatek: add proprietary debugfs
config: nios2-randconfig-2200-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212194408.lhXbwU4K-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212194408.lhXbwU4K-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212194408.lhXbwU4K-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/ethernet/mediatek/mtk_eth_dbg.c: In function 'mtketh_debug_show':
>> drivers/net/ethernet/mediatek/mtk_eth_dbg.c:435:18: warning: variable 'mac' set but not used [-Wunused-but-set-variable]
     435 |  struct mtk_mac *mac = 0;
         |                  ^~~
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c: In function 'hw_lro_auto_tlb_write':
>> drivers/net/ethernet/mediatek/mtk_eth_dbg.c:1810:6: warning: variable 'ret' set but not used [-Wunused-but-set-variable]
    1810 |  int ret;
         |      ^~~
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c: In function 'hw_lro_auto_tlb_dump_v2':
>> drivers/net/ethernet/mediatek/mtk_eth_dbg.c:1903:6: warning: variable 'score' set but not used [-Wunused-but-set-variable]
    1903 |  u32 score = 0, ipv4 = 0;
         |      ^~~~~


vim +/mac +435 drivers/net/ethernet/mediatek/mtk_eth_dbg.c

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
