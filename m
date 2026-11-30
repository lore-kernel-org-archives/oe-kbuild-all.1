Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009027;
	b=OsRNgWJWuQX284q3pOPR8L8NS7h4XdaK2uWnaVaEAY1qozaixEnBKnpZRrHsCdnBeK/R
	 UcFU97Xdor22rSjyLNS1LXQvT0zRmv2gsntXzFndNwHqwV+Yai5KeFHMUd54nu350zv/P
	 4XX1bCc5ak64Y2mmB1UmLOsEZhGLUg2Mzeg3ZqMybM+L8j4s+WKo0xrYAQi9VRqXa+e9q
	 tmQrSmnn3S8ZuWrjCvzUe9aZ2wOpB07grbJtUtA7QbIJk7iRF7tH385a948L9wo6RSxDV
	 x0u/TG5+wwddSJIP2Y/BK4VV8bDoXaAqaCt0k0CoxGwZHTP5zKIbOXysU1S+FheMGEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009027;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TbqSRj3NZH7zYLaRAaqsTF3J//8jElk2iBv8aPo7368=;
	b=xadco1zGuOJujSNdIPl5VOWAMdHMY2Ro0lRuOVNTuDNiek2jVKd/IwVyu5ngql36eFgD
	 HviYHRotWNL1VNMNod+XOo4bQ2DJECU+uPk245yVOMkgaVHQUvM9148zv5UDF3wIrvyEr
	 UF2LPz2IqrIBW3M37Zjq6hj5MAklFwlmJquQEuUBPINjYRumfhGawJFpUz5scm741XYZ7
	 IWZkGXH0XWsYRhLN/bz/FBhyxajZ3Uj1hMjESWW30vjRtdQh2qJcdHn6GclFiab3s4689
	 0Jsx96amfyeKl4PgVH5dkyk0Or2o8w7Lz6PiMfbyJwJsNQhCtQZ/947QSEcGnPMBu6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JQ1XZDwn;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D1D606A31C
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 03:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D1D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JQ1XZDwn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796009027; x=1827545027;
  h=date:from:to:cc:subject:message-id;
  bh=8C1C1jhGP/LOPJv1/E07xHvpMK5o2W0qOqcEQkiokXM=;
  b=JQ1XZDwnImiCwPW06zrojFzgSpTtgnAvklL8QCOs59H8t9LrGtB6gtA6
   hdNRyTlHdLDSrm+Q1QnmGNLqslODB3VC4PnvkEeftqy8/J32q9ytjoRbZ
   NmJYxUjJ+Ta5HML+tfggUSawkcdqRP4c1MCnDbRgCijqWozt/ts1m7bMs
   /HxFlyt5NpxuSxdNfpdLTnHEDrs/KTz5jTTNXGKg9KqUTizZHToYZHS6T
   EqvRhmPACS4Z3fgDfWfOXtqfT+bm4e1E3yDqHAAg3PTKZeEvn8qGBIn1U
   xqYKIqsij2XwD4gJmdi7MzSYuS4jtGTkyrICGTerR2oeyIKXjWcscPpxU
   w==;
X-CSE-ConnectionGUID: j+6Tm2A8QtebBAFg+owA8g==
X-CSE-MsgGUID: CEbOY2gVRyeW4x1PfC4BuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4718830"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4718830"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 19:23:46 -0800
X-CSE-ConnectionGUID: 8aEg+NpLT82gHXRcS3SGcg==
X-CSE-MsgGUID: 5BMQvHoFSgOwVFRBvwTKmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12729158"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 29 Nov 2026 19:23:44 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXrzR-000000001FC-3fjr;
	Mon, 30 Nov 2026 03:23:41 +0000
Date: Mon, 30 Nov 2026 04:22:46 +0100
From: kernel test robot <lkp@intel.com>
To: Sofus Forstreuter <sofus.c@icloud.com>
Cc: oe-kbuild-all@lists.linux.dev, Janne Grunau <j@jannau.net>
Subject: [asahilinux:bits/240-isp 103/104]
 drivers/media/platform/apple/msr/msr-hw.c:146:21: warning: format specifies
 type 'unsigned long long' but the argument has type 'dma_addr_t' (aka
 'unsigned int')
Message-ID: <20261130041702.mmsaZmRi-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/AsahiLinux/linux bits/240-isp
head:   a8d695c590dce32e51a585ee96711819849e01be
commit: b54dfc3afc672adcc4c3b6a17e3641a1ca8e931c [103/104] media: apple: msr: drop logging registers
config: loongarch-randconfig-r2300-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130041702.mmsaZmRi-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 765cd7a687f1325e8f7c2b1dc46de9c1facf578e)
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130041702.mmsaZmRi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130041702.mmsaZmRi-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/media/platform/apple/msr/msr-hw.c:146:21: warning: format specifies type 'unsigned long long' but the argument has type 'dma_addr_t' (aka 'unsigned int') [-Wformat]
     145 |                 msr_dbg(2, ctx->msr, "%s[%d] dma:  %12llx\n",
         |                                                    ~~~~~~
         |                                                    %12x
     146 |                         FRM_STR(frm), i, vb->dma_addrs[i]);
         |                                          ^~~~~~~~~~~~~~~~
   drivers/media/platform/apple/msr/msr.h:120:50: note: expanded from macro 'msr_dbg'
     120 |         v4l2_dbg(level, debug, &(msr)->v4l2_dev, fmt, ##args)
         |                                                  ~~~    ^~~~
   include/media/v4l2-common.h:74:42: note: expanded from macro 'v4l2_dbg'
      74 |                         v4l2_printk(KERN_DEBUG, dev, fmt , ## arg);     \
         |                                                      ~~~      ^~~
   include/media/v4l2-common.h:58:44: note: expanded from macro 'v4l2_printk'
      58 |         printk(level "%s: " fmt, (dev)->name , ## arg)
         |                             ~~~                   ^~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'
     511 | #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
         |                                                     ~~~    ^~~~~~~~~~~
   include/linux/printk.h:483:19: note: expanded from macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ~~~~    ^~~~~~~~~~~
   drivers/media/platform/apple/msr/msr-hw.c:153:21: warning: format specifies type 'unsigned long long' but the argument has type 'dma_addr_t' (aka 'unsigned int') [-Wformat]
     152 |                 msr_dbg(2, ctx->msr, "%s[%d] meta: %12llx\n",
         |                                                    ~~~~~~
         |                                                    %12x
     153 |                         FRM_STR(frm), i, vb->dma_meta_addrs[i]);
         |                                          ^~~~~~~~~~~~~~~~~~~~~
   drivers/media/platform/apple/msr/msr.h:120:50: note: expanded from macro 'msr_dbg'
     120 |         v4l2_dbg(level, debug, &(msr)->v4l2_dev, fmt, ##args)
         |                                                  ~~~    ^~~~
   include/media/v4l2-common.h:74:42: note: expanded from macro 'v4l2_dbg'
      74 |                         v4l2_printk(KERN_DEBUG, dev, fmt , ## arg);     \
         |                                                      ~~~      ^~~
   include/media/v4l2-common.h:58:44: note: expanded from macro 'v4l2_printk'
      58 |         printk(level "%s: " fmt, (dev)->name , ## arg)
         |                             ~~~                   ^~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'
     511 | #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
         |                                                     ~~~    ^~~~~~~~~~~
   include/linux/printk.h:483:19: note: expanded from macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ~~~~    ^~~~~~~~~~~
   2 warnings generated.


vim +146 drivers/media/platform/apple/msr/msr-hw.c

   123	
   124	static void configure_fmt(struct msr_ctx *ctx, struct msr_vb_buffer *vb,
   125				  struct msr_frame *frm)
   126	{
   127		const struct msr_fmt *fmt = frm->fmt;
   128		size_t reg = 0;
   129		int i;
   130	
   131		reg = IS_SRC(frm) ? 0x180 : 0x280;
   132		msr_writel(ctx, MSR_DMA_ALPHA(fmt->alpha) |
   133			   MSR_DMA_SUBSAMPLING(fmt->subsampling), reg);
   134	
   135		for (i = 0; i < MSR_MAX_PLANES; i++) {
   136			msr_writel(ctx, MSR_DMA_STORAGE(fmt->storage[i]) |
   137					MSR_DMA_MOD(fmt->mod[i]),
   138				   reg + 4 + (i * 4));
   139		}
   140	
   141		/* XXX: can src have 4 planes? */
   142		reg = IS_SRC(frm) ? 0x198 : 0x290;
   143		for (i = 0; i < MSR_MAX_PLANES; i++) {
   144			msr_writeq(ctx, vb->dma_addrs[i], reg + i * 8);
   145			msr_dbg(2, ctx->msr, "%s[%d] dma:  %12llx\n",
 > 146				FRM_STR(frm), i, vb->dma_addrs[i]);
   147		}
   148	
   149		reg = IS_SRC(frm) ? 0x1b8 : 0x2a8;
   150		for (i = 0; i < MSR_MAX_PLANES; i++) {
   151			msr_writeq(ctx, vb->dma_meta_addrs[i], reg + i * 8);
   152			msr_dbg(2, ctx->msr, "%s[%d] meta: %12llx\n",
   153				FRM_STR(frm), i, vb->dma_meta_addrs[i]);
   154		}
   155	
   156		reg = IS_SRC(frm) ? 0x1d8 : 0x2c0;
   157		for (i = 0; i < MSR_MAX_PLANES; i++)
   158			msr_writel(ctx, vb->stride[i], reg + i * 4);
   159	
   160		/* per plane offsets */
   161		reg = IS_SRC(frm) ? 0x1e8 : 0x2cc;
   162		msr_writel(ctx, frm->crop.top << 16 | frm->crop.left, reg);
   163		msr_writel(ctx, frm->crop.top / frm->info->vdiv << 16 |
   164				frm->crop.left / frm->info->hdiv, reg + 4);
   165		msr_writel(ctx, frm->crop.top << 16 | frm->crop.left, reg + 8);
   166	
   167		/* component order, so hw can normalize */
   168		reg = IS_SRC(frm) ? 0x1f8 : 0x2d8;
   169		msr_writel(ctx, MSR_FMT_COMP0(fmt->comp_order[0]) |
   170				MSR_FMT_COMP1(fmt->comp_order[1]) |
   171				MSR_FMT_COMP2(fmt->comp_order[2]) |
   172				MSR_FMT_COMP3(fmt->comp_order[3]), reg);
   173	
   174		msr_writel(ctx, frm->run.w, reg + 4);
   175		msr_writel(ctx, frm->run.h, reg + 8);
   176	
   177		/* plane sizes */
   178		reg = IS_SRC(frm) ? 0x234 : 0x308;
   179		msr_writel(ctx, frm->pix.width, reg);
   180		msr_writel(ctx, frm->pix.width / frm->info->hdiv, reg + 4);
   181		msr_writel(ctx, frm->pix.width, reg + 8);
   182	
   183		reg = IS_SRC(frm) ? 0x244 : 0x314;
   184		msr_writel(ctx, frm->pix.height, reg);
   185		msr_writel(ctx, frm->pix.height / frm->info->vdiv, reg + 4);
   186		msr_writel(ctx, frm->pix.height, reg + 8);
   187	}
   188	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
