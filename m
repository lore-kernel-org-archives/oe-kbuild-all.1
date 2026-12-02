Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196057;
	b=u6uf1C6Z5DcFK2OKRFSP9zYtJBTM0FbWpZjBbssTkbh/jfWBlr1JL/VbhbCapOlTlUgZ
	 FK+mBCFa4yTgMurBGKhvbgjNM4gtdZpD+dXDA/F50Hf1z+kN7fUNYNK+Y1mH448K3XaP2
	 mNOgeOYxOFcSSRBuUWchsOWRy0VKa4HKpztTFgM0hk0ltGtLOFyqmpz2Hica1ABbRlLwz
	 7RLOOVyGL8C+NYmv9K3dkLnjXXe82zyj9WfpczcpOSPMaGJIHCboUWbCYu7qjLXjyZOLQ
	 Rlcqc6ksdXuJCj7Xg5Nf/BXLLflfveuBT2wF4W/1LNU74aS+RrTq/QoIiFQcz95Prrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196057;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Sk6/a0jdEFVdI+heHH/nwnBktBOoaYNeGTMv36RtYNg=;
	b=290sYDHcSXiWl1By7+5muzJcri97Ca+3PX7hr5+n5qsjsLQPVD3VUOCPpONKu10P0ity
	 SeDed1/U/zrBbY58e6pyZkv4NcAEvn66cuklDfuqSm8qMnGT9Ate5md6TmpHUTmUpyaLG
	 Rn8txLtn52VOAQGfK8jo5fx3XJelfGfbWHvpnciTfVNcGAfKkeuPk3YutFJbmxIM8uw7G
	 hv3u59oNjWXYPx+peY97kax93p1FfdcSMcTjy2cBxdKtk8N1rdejVLc2tROjORzVip77c
	 2QNSUEvfr2bWUQxdJIXPNt4kG2qOPQb5OIcD2yXXsR/omAtrna9YA2+vZQEfW/kdRUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=inDMUTKI;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B91606A323
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 07:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B91606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=inDMUTKI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796196058; x=1827732058;
  h=date:from:to:cc:subject:message-id;
  bh=Sk6/a0jdEFVdI+heHH/nwnBktBOoaYNeGTMv36RtYNg=;
  b=inDMUTKIrFKaQS5okZchcoa7sxE+dPWt6g/lMJMXFYtqeSmlZ5NIQT9A
   xBwG3XEDVX5fsaVC9a9/KivaFTSDnXZi31sxPzFxBm5cgh0+YtYIYR5A+
   X3z/Fmiuv0H3lW/S5jdMCiH/WTAq3ufNXQQ+wQzr/euUcTAr/y+b57b0n
   RT3O66HOTHttjBfeNbn7J9YMzTQTLgKInIuDCMBRplUhbRNZJ77qVPDa3
   CTP6vmXNfFafdQmAd+zOCL8EUISdTcGWn2J0gb33odiDMnpZK6R+IMg+n
   syf0tWxZMV5FTeiABTGlKMNuN9BPFnPDZLB0iBuJvmJA6Ez7Mimfw5i6r
   g==;
X-CSE-ConnectionGUID: +Daepu7KQSGMPTLWzUJlSA==
X-CSE-MsgGUID: FqgOa3prSV2Co5oAoC4mdw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5206300"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5206300"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 23:20:56 -0800
X-CSE-ConnectionGUID: Dj7FZfrZQtSSuB6U9/Jvfw==
X-CSE-MsgGUID: DhnzAw1xQXWrPTBJbXF4qQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13731807"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 01 Dec 2026 23:20:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYee4-000000002rY-1WOx;
	Wed, 02 Dec 2026 07:20:52 +0000
Date: Wed, 02 Dec 2026 08:20:50 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 6/6]
 drivers/dma-buf/dma-heap.c:58: warning: Function parameter or member
 'has_ext_ops' not described in 'dma_heap'
Message-ID: <20261202081358.njRkvDEK-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   ae01bac6d1d443381b039cd00c15a94501dd6c94
commit: ae01bac6d1d443381b039cd00c15a94501dd6c94 [6/6] ANDROID: dma-buf: heaps: preserve KMI for DMA_HEAP_IOCTL_RECYCLE
config: i386-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261202/20261202081358.njRkvDEK-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202081358.njRkvDEK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202081358.njRkvDEK-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/dma-buf/dma-heap.c:58: warning: Function parameter or member 'priv' not described in 'dma_heap'
   drivers/dma-buf/dma-heap.c:58: warning: Function parameter or member 'heap_devt' not described in 'dma_heap'
   drivers/dma-buf/dma-heap.c:58: warning: Function parameter or member 'list' not described in 'dma_heap'
   drivers/dma-buf/dma-heap.c:58: warning: Function parameter or member 'heap_cdev' not described in 'dma_heap'
   drivers/dma-buf/dma-heap.c:58: warning: Function parameter or member 'refcount' not described in 'dma_heap'
>> drivers/dma-buf/dma-heap.c:58: warning: Function parameter or member 'has_ext_ops' not described in 'dma_heap'
   drivers/dma-buf/dma-heap.c:58: warning: Function parameter or member 'heap_dev' not described in 'dma_heap'


vim +58 drivers/dma-buf/dma-heap.c

c02a81fba74fe34 Andrew F. Davis 2019-12-03  34  
c02a81fba74fe34 Andrew F. Davis 2019-12-03  35  /**
c02a81fba74fe34 Andrew F. Davis 2019-12-03  36   * struct dma_heap - represents a dmabuf heap in the system
c02a81fba74fe34 Andrew F. Davis 2019-12-03  37   * @name:		used for debugging/device-node name
c02a81fba74fe34 Andrew F. Davis 2019-12-03  38   * @ops:		ops struct for this heap
c02a81fba74fe34 Andrew F. Davis 2019-12-03  39   * @heap_devt		heap device node
c02a81fba74fe34 Andrew F. Davis 2019-12-03  40   * @list		list head connecting to list of heaps
c02a81fba74fe34 Andrew F. Davis 2019-12-03  41   * @heap_cdev		heap char device
9d47057e55785b2 John Stultz     2020-05-07  42   * @heap_dev		heap device struct
c02a81fba74fe34 Andrew F. Davis 2019-12-03  43   *
c02a81fba74fe34 Andrew F. Davis 2019-12-03  44   * Represents a heap of memory from which buffers can be made.
c02a81fba74fe34 Andrew F. Davis 2019-12-03  45   */
c02a81fba74fe34 Andrew F. Davis 2019-12-03  46  struct dma_heap {
c02a81fba74fe34 Andrew F. Davis 2019-12-03  47  	const char *name;
c02a81fba74fe34 Andrew F. Davis 2019-12-03  48  	const struct dma_heap_ops *ops;
c02a81fba74fe34 Andrew F. Davis 2019-12-03  49  	void *priv;
c02a81fba74fe34 Andrew F. Davis 2019-12-03  50  	dev_t heap_devt;
c02a81fba74fe34 Andrew F. Davis 2019-12-03  51  	struct list_head list;
c02a81fba74fe34 Andrew F. Davis 2019-12-03  52  	struct cdev heap_cdev;
c700bdd2233e000 John Stultz     2020-07-25  53  	struct kref refcount;
ae01bac6d1d4433 T.J. Mercier    2026-11-30  54  #ifndef __GENKSYMS__
ae01bac6d1d4433 T.J. Mercier    2026-11-30  55  	bool has_ext_ops;
ae01bac6d1d4433 T.J. Mercier    2026-11-30  56  #endif
9d47057e55785b2 John Stultz     2020-05-07  57  	struct device *heap_dev;
c02a81fba74fe34 Andrew F. Davis 2019-12-03 @58  };
c02a81fba74fe34 Andrew F. Davis 2019-12-03  59  

:::::: The code at line 58 was first introduced by commit
:::::: c02a81fba74fe3488ad6b08bfb5a1329005418f8 dma-buf: Add dma-buf heaps framework

:::::: TO: Andrew F. Davis <afd@ti.com>
:::::: CC: Sumit Semwal <sumit.semwal@linaro.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
