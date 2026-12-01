Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134451;
	b=OeAAiDZVYkqRmi5/H37KY3u9y1yXewG+EQG1CyeioJ34/iAPOswED8017NJOQ+8l9qk3
	 WIzukADZZVZlhNqcEzU84oAexiya0YHDRPD/STY0YTuitNERBsDSwXIbXqklqK4Wak7SV
	 zBRj15bIwE3JhKyHXjEQsBCqiz9HJOjQGv3+j0EphQ7qwET5EtdVjGjURlq4nenG8rN4f
	 o5IefaoFG+J5ib9xRTiY0VuturN6EDY0VjT8+BTcCjq6mO1QHAjMot3jollRxP3gTy21W
	 ArpwZN7SGBzy4Tap2lmlMvsfTxe8mAMHGGuEk85hBUUk5BB/R5jfnGpjOfz5meDEj1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134451;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Y4jUMZ4W49t03QGxz6Q86aWR0BtWU5GxnF+4uGCPe3o=;
	b=LClOPMeuL3y6dpLKPW183+zFZVJmka5HzHnWuoCDoUFHe0ZRJpAFnOmucd61uDyH2iqb
	 QTY7SRqLo+hR/dlg6w6tE4ukTj2YLekECxRmm8xlN1/pPHR6wNJ8ras9u+8iJc7XQ/90b
	 8fYplcpnJ7DBLQipME9rtogFS2MLOG5lgU3J1jmm4c4k3jNcUGP9yvzhFf38DrWl5BEst
	 OND5NZZ934UHVJrtdZqsMuaKIjpIn1bH8dmCdHuuQpApwpQuNZSv5CNw6Ud0dCfFxYJKq
	 PrNqUDLrvyjb/hSX7SkcLf/l2Gf4slhIoVxkshyINIi0dpBRY2Xgm9xFxgQXyhpC5mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oFynlnNX;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E68606A322
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 14:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E68606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oFynlnNX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796134451; x=1827670451;
  h=date:from:to:cc:subject:message-id;
  bh=Y4jUMZ4W49t03QGxz6Q86aWR0BtWU5GxnF+4uGCPe3o=;
  b=oFynlnNXf21yCLlhHJWct7K2YNyli3xX/0qYl08VPRmEJrd4Ic8G2DeU
   e5PPJZreC0IhA1+19FI8w+IAr1iI2ySz4L/dW53K+S537EDXH1jNzWa0g
   MBf4Kto6pqjeswUfi6fKT4NecitnH8n1xAzp8LhUpK0YIHDH6JfYG7OVc
   BsWjRyNkvqM0nbqO+Aji9gPUrd+7YNNLSX/AFJyMlIm8Yo4pRWWamjwga
   /i34Ey2VTfbttWyS1AjBzMTB3hDC77scgq+6aZlniYqxwhwPa9qKWLpUX
   zPkY5lFlaN9uoeY2NjJ4Mm9QZZxXsfSI/5bnd9bwRRo/TQggoA+L2FHIQ
   A==;
X-CSE-ConnectionGUID: 4tUVIl+/SuGsrOo0xhMCEg==
X-CSE-MsgGUID: 1LqUGWnIRv2tTYgKk6vl0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4905595"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4905595"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:14:10 -0800
X-CSE-ConnectionGUID: W1TQ45vEQG+D0yfYWtL8sA==
X-CSE-MsgGUID: 5TOV6hBbTRGuc9XEMdK08A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13609295"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 01 Dec 2026 06:14:10 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYOcR-000000001oa-1iPh;
	Tue, 01 Dec 2026 14:14:07 +0000
Date: Tue, 01 Dec 2026 15:13:54 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12 2/2]
 drivers/dma-buf/dma-heap.c:59: warning: Function parameter or struct member
 'has_ext_ops' not described in 'dma_heap'
Message-ID: <20261201150640.4tV47AAu-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android16-6.12
head:   9bdfe3a54b64e7ebdab21a7f0ee4dc56cd9de0e1
commit: 4342cceb778dab76f904643e2d016c02679b578a [2/2] ANDROID: dma-buf: heaps: preserve KMI for DMA_HEAP_IOCTL_RECYCLE
config: arm-randconfig-r2100-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201150640.4tV47AAu-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201150640.4tV47AAu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201150640.4tV47AAu-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/dma-buf/dma-heap.c:59: warning: Function parameter or struct member 'heap_devt' not described in 'dma_heap'
   drivers/dma-buf/dma-heap.c:59: warning: Function parameter or struct member 'list' not described in 'dma_heap'
   drivers/dma-buf/dma-heap.c:59: warning: Function parameter or struct member 'heap_cdev' not described in 'dma_heap'
   drivers/dma-buf/dma-heap.c:59: warning: Function parameter or struct member 'refcount' not described in 'dma_heap'
>> drivers/dma-buf/dma-heap.c:59: warning: Function parameter or struct member 'has_ext_ops' not described in 'dma_heap'
   drivers/dma-buf/dma-heap.c:59: warning: Function parameter or struct member 'heap_dev' not described in 'dma_heap'

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for BALLOON_COMPACTION
   Depends on [n]: COMPACTION [=n] && MEMORY_BALLOON [=y]
   Selected by [y]:
   - GKI_HIDDEN_MM_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_IEC958
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_SOC_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_HDA_ALIGNED_MMIO
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_COMPRESS_ACCEL
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_JACK
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_VMASTER
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_JACK_INPUT_DEV
   Depends on [n]: SOUND [=n] && SND [=n] && SND_JACK [=y]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_ELD
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]


vim +59 drivers/dma-buf/dma-heap.c

c02a81fba74fe34 Andrew F. Davis 2019-12-03  36  
c02a81fba74fe34 Andrew F. Davis 2019-12-03  37  /**
c02a81fba74fe34 Andrew F. Davis 2019-12-03  38   * struct dma_heap - represents a dmabuf heap in the system
c02a81fba74fe34 Andrew F. Davis 2019-12-03  39   * @name:		used for debugging/device-node name
c02a81fba74fe34 Andrew F. Davis 2019-12-03  40   * @ops:		ops struct for this heap
d5e79eeba3086a5 T.J. Mercier    2024-07-20  41   * @priv:		private data for this heap
c02a81fba74fe34 Andrew F. Davis 2019-12-03  42   * @heap_devt		heap device node
c02a81fba74fe34 Andrew F. Davis 2019-12-03  43   * @list		list head connecting to list of heaps
c02a81fba74fe34 Andrew F. Davis 2019-12-03  44   * @heap_cdev		heap char device
9d47057e55785b2 John Stultz     2020-05-07  45   * @heap_dev		heap device struct
c02a81fba74fe34 Andrew F. Davis 2019-12-03  46   *
c02a81fba74fe34 Andrew F. Davis 2019-12-03  47   * Represents a heap of memory from which buffers can be made.
c02a81fba74fe34 Andrew F. Davis 2019-12-03  48   */
c02a81fba74fe34 Andrew F. Davis 2019-12-03  49  struct dma_heap {
c02a81fba74fe34 Andrew F. Davis 2019-12-03  50  	const char *name;
c02a81fba74fe34 Andrew F. Davis 2019-12-03  51  	const struct dma_heap_ops *ops;
c02a81fba74fe34 Andrew F. Davis 2019-12-03  52  	void *priv;
c02a81fba74fe34 Andrew F. Davis 2019-12-03  53  	dev_t heap_devt;
c02a81fba74fe34 Andrew F. Davis 2019-12-03  54  	struct list_head list;
c02a81fba74fe34 Andrew F. Davis 2019-12-03  55  	struct cdev heap_cdev;
c700bdd2233e000 John Stultz     2020-07-25  56  	struct kref refcount;
4342cceb778dab7 T.J. Mercier    2026-11-04  57  	ANDROID_KABI_IGNORE(1, bool has_ext_ops);
9d47057e55785b2 John Stultz     2020-05-07  58  	struct device *heap_dev;
c02a81fba74fe34 Andrew F. Davis 2019-12-03 @59  };
c02a81fba74fe34 Andrew F. Davis 2019-12-03  60  

:::::: The code at line 59 was first introduced by commit
:::::: c02a81fba74fe3488ad6b08bfb5a1329005418f8 dma-buf: Add dma-buf heaps framework

:::::: TO: Andrew F. Davis <afd@ti.com>
:::::: CC: Sumit Semwal <sumit.semwal@linaro.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
