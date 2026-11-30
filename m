Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005243;
	b=dI7sZds7cDzDYzrh37zUHhNX8LfDrDTQvUNDdT5U3eMiDMkroz0hTH8P9hxu24lmSG7J
	 699F3k9Ib0eEv79MjOMkA00RsKcZ4IcbC125zZGrho6I/cfCMWpPq/jEIpjISZ+jNven0
	 LV3vqIfM69CqhjbynlwukgqcY5vvzRqQHWuYFmXSfUhi/wQfEHKTitdEiMAzQCrgmQ75W
	 gCI80chn3AAOcFc+4chFX7Ii5EbCczYefeAERC+Qq72b5v8dmo+SnTTYFOxOCi5lQwB0l
	 MlAzDRsAyz40Y920s+Jire4btyLXnJW2SG3IM8PRd/6OynMhrLEdBup8iKi35XJHzlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005243;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9MnY/hBxsT8p1xeX4lTFQrHwE4jg9/xURi2VSuGkpw4=;
	b=MEM+H6PIlbCrQyjXnNdAb+rwY4HZkNmhhTDahl131KFw4WvsI2YU7+VEwVqUMhvMKOC7
	 oPlchdiu2oSHH1boQssNQwYQ6ezh8ZC103ISdkPbfMctO9faDy8bDO0nDn/jAgrHz/ljO
	 MZgxzLlCl40SlZooYaVipEU2qrUVjUgdtVGtbJdW14OHusJl1Nto1dC6mK/pzl40ElqN8
	 eYi1XeIbS5AlAC2IA/cPFPgO3i5S6WbCeZKrQ/cs8WqESVArzQ6OF1JjIhLh7v6+6MlcM
	 DVkVrbVsxWell2zXweIp9imxehRWKWSZw6whE3CO/4526wpybLi1z4HFisjn6PE+2qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G7jNZ7fM;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1945606A31C
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 02:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1945606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G7jNZ7fM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796005243; x=1827541243;
  h=date:from:to:cc:subject:message-id;
  bh=svJl/QaW6JvjUS2qTBUgKDR8EZNLnY0YXiWvQ3rShOM=;
  b=G7jNZ7fMc6CVFEHa0QI72tHNBN7EOWmMU2o/GkbFr6y2ujpTOQw4bim6
   VLz1mJekYSvfZsLSgowV+WndkCP/oEEtmvUmJsR80fYi19gDvrgnM/m35
   /l/235mmsiOOmRtL3A/5m/dTY3YHpUWxyC4e3Mj8hbaJukwxCotiu5w/a
   KrdRAm7HBxmKmKbohkyZeGcpw/q6Tdcd1FaZ3feWNvRsRXewazH3+Isld
   +6uITXQuE8n4z5TmEQpy3a+T100S93XMzufJyLwN5SgzYR8gJqwUQNiOp
   TPSL9gy8CFKFOb8HofqcsQqyLzVrfA7mhRdCInTUHgKfo28qsVPG1ZTfC
   A==;
X-CSE-ConnectionGUID: db2tZqVZQfqjoS+TGLqwxw==
X-CSE-MsgGUID: EyoG1kOsTe277QpUA2eHZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4675540"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4675540"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:20:42 -0800
X-CSE-ConnectionGUID: ldQPHqakStCZLiVL7DkLdQ==
X-CSE-MsgGUID: gAaGZ4mLT52NjLaaKoimsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="13064558"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 29 Nov 2026 18:20:40 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXr0Q-000000001EM-1v1M;
	Mon, 30 Nov 2026 02:20:38 +0000
Date: Mon, 30 Nov 2026 03:20:27 +0100
From: kernel test robot <lkp@intel.com>
To: Sofus Forstreuter <sofus.c@icloud.com>
Cc: oe-kbuild-all@lists.linux.dev, Janne Grunau <j@jannau.net>
Subject: [asahilinux:bits/240-isp 104/104]
 drivers/media/platform/apple/msr/piodma.c:85:5: sparse: sparse: symbol
 'piodebug' was not declared. Should it be static?
Message-ID: <20261130031313.aq8agouj-lkp@intel.com>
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
commit: a8d695c590dce32e51a585ee96711819849e01be [104/104] media: apple: msr: add piodma
config: arm64-randconfig-r2309-20261129 (https://download.01.org/0day-ci/archive/20261130/20261130031313.aq8agouj-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 765cd7a687f1325e8f7c2b1dc46de9c1facf578e)
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130031313.aq8agouj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130031313.aq8agouj-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/platform/apple/msr/piodma.c:85:5: sparse: sparse: symbol 'piodebug' was not declared. Should it be static?
>> drivers/media/platform/apple/msr/piodma.c:219:27: sparse: sparse: incorrect type in return expression (different address spaces) @@     expected struct piodma_ctx * @@     got void [noderef] __iomem *reg @@
   drivers/media/platform/apple/msr/piodma.c:219:27: sparse:     expected struct piodma_ctx *
   drivers/media/platform/apple/msr/piodma.c:219:27: sparse:     got void [noderef] __iomem *reg
--
>> drivers/media/platform/apple/msr/msr.c:39:6: sparse: sparse: symbol 'nopiodma' was not declared. Should it be static?

vim +/piodebug +85 drivers/media/platform/apple/msr/piodma.c

    84	
  > 85	int piodebug;
    86	module_param(piodebug, int, 0644);
    87	
    88	#define pio_dbg(level, fmt, args...) do { \
    89		if (piodebug >= (level)) \
    90			pr_info("piodma: " fmt, ##args); \
    91	} while (false)
    92	
    93	#define pio_err(fmt, args...) \
    94		pr_err("piodma %s: " fmt, __func__, ##args)
    95	
    96	struct piodma_ctx {
    97		void __iomem *reg;
    98		const struct resource *res;
    99		struct {
   100			u32 *cpu;
   101			dma_addr_t addr;
   102			size_t size;
   103		} buf;
   104		struct device *dev;
   105		size_t cnt;
   106		size_t cmd_cnt;
   107		size_t base[DMA_CFG_PIO_BASE_CNT];
   108		struct delayed_work err_work;
   109		void *cb_prv;
   110		void (*cb)(void *prv, enum piodma_completion_status status);
   111	};
   112	
   113	static void dbg_registers(struct piodma_ctx *ctx)
   114	{
   115		int status = readl_relaxed(ctx->reg + STATUS);
   116		int irqstatus = readl_relaxed(ctx->reg + IRQ_STS);
   117		int err = readl_relaxed(ctx->reg + ERR);
   118	
   119		pio_dbg(1, "irq: %#x %s%s%s%s%s", irqstatus,
   120			irqstatus & IRQ_DONE ? "OK " : "",
   121			irqstatus & IRQ_CMD_PARSE_ERR ? "CMD_PARSE_ERR " : "",
   122			irqstatus & IRQ_SEQ_FIFO_OVERFLOW ? "FIFO_OVERFLOW " : "",
   123			irqstatus & IRQ_AXI_BUS_ERR ? "AXI_BUS_ERR " : "",
   124			irqstatus & IRQ_BOUNDS_ERR ? "BOUNDS_ERR " : "");
   125	
   126		if (err)
   127			pio_err("err %#x parse cnt %ld\n",
   128			       err, FIELD_GET(ERR_PARSE_CNT, err));
   129	
   130		pio_dbg(2, "status: %#x free %ld completed %ld busy %s\n",
   131			status,
   132			FIELD_GET(STATUS_CMD_FREE, status),
   133			FIELD_GET(STATUS_CMD_COMPLETED, status),
   134			FIELD_GET(STATUS_BUSY, status) ? "YES" : "NO");
   135	
   136		pio_dbg(2, "cfg %#x ctx %#x tag %#x",
   137			readl_relaxed(ctx->reg + CFG),
   138			readl_relaxed(ctx->reg + CMD_CTX),
   139			readl_relaxed(ctx->reg + DONE_CMD_TAG));
   140	
   141		pio_dbg(2, "MEM_RD_ADDR: %#llx\n",
   142			readq_relaxed(ctx->reg + MEM_RD_ADDR));
   143		pio_dbg(2, "MEM_WR_ADDR: %#llx\n",
   144			readq_relaxed(ctx->reg + MEM_WR_ADDR));
   145	
   146		pio_dbg(2, "PIO_RD_ADDR: %#llx\n",
   147			readq_relaxed(ctx->reg + PIO_RD_ADDR));
   148		pio_dbg(2, "PIO_WR_ADDR: %#llx\n",
   149			readq_relaxed(ctx->reg + PIO_WR_ADDR));
   150	}
   151	
   152	static irqreturn_t piodma_irq_handler(int irq, void *prv)
   153	{
   154		struct piodma_ctx *ctx = prv;
   155		int status = readl_relaxed(ctx->reg + IRQ_STS);
   156	
   157		writel(0, ctx->reg + IRQ_EN);
   158	
   159		if (piodebug)
   160			dbg_registers(ctx);
   161	
   162		WARN_ON_ONCE(!ctx->cb);
   163		if (cancel_delayed_work(&ctx->err_work) && ctx->cb)
   164			ctx->cb(ctx->cb_prv,
   165				FIELD_GET(IRQ_DONE, status) ? PIODMA_OK : PIODMA_ERR);
   166	
   167		return IRQ_HANDLED;
   168	}
   169	
   170	static void watchdog_func(struct work_struct *work)
   171	{
   172		struct piodma_ctx *ctx;
   173	
   174		ctx = container_of(to_delayed_work(work), struct piodma_ctx,
   175				   err_work);
   176		if (!ctx)
   177			return;
   178	
   179		writel(0, ctx->reg + IRQ_EN);
   180	
   181		pio_err("timed out\n");
   182		dbg_registers(ctx);
   183	
   184		WARN_ON_ONCE(!ctx->cb);
   185		if (ctx->cb)
   186			ctx->cb(ctx->cb_prv, PIODMA_ERR);
   187	}
   188	
   189	static void configure_bases(struct piodma_ctx *ctx)
   190	{
   191		for (int i = 0; i < DMA_CFG_PIO_BASE_CNT; i++) {
   192			writel_relaxed((ctx->res->start + ctx->base[i]) >> 4,
   193				       ctx->reg + DMA_CFG_PIO_BASE_ADDR_LO(i));
   194			writel_relaxed((u64)(ctx->res->start + ctx->base[i]) >> 36,
   195				       ctx->reg + DMA_CFG_PIO_BASE_ADDR_HI(i));
   196		}
   197	}
   198	
   199	struct piodma_ctx *piodma_init(struct platform_device * pdev,
   200				       const struct resource *res,
   201				       void (*cb)(void *prv,
   202						  enum piodma_completion_status status),
   203				       void *prv)
   204	{
   205		int irq, ret, i;
   206		struct piodma_ctx *ctx = devm_kzalloc(&pdev->dev,
   207						      sizeof(struct piodma_ctx),
   208						      GFP_KERNEL);
   209		if (!ctx)
   210			return ERR_PTR(-EINVAL);
   211	
   212		ctx->dev = &pdev->dev;
   213		ctx->cb_prv = prv;
   214		ctx->cb = cb;
   215		ctx->res = res;
   216	
   217		ctx->reg = devm_platform_ioremap_resource_byname(pdev, "piodma");
   218		if (IS_ERR(ctx->reg))
 > 219			return ctx->reg;
   220	
   221		irq = platform_get_irq_byname(pdev, "piodma");
   222		if (irq < 0)
   223			return ERR_PTR(irq);
   224	
   225		ret = devm_request_irq(ctx->dev, irq, piodma_irq_handler, IRQF_SHARED,
   226				       "piodma-irq", ctx);
   227		if (ret < 0) {
   228			dev_err(ctx->dev, "failed to request piodma irq\n");
   229			return ERR_PTR(ret);
   230		}
   231	
   232		INIT_DELAYED_WORK(&ctx->err_work, watchdog_func);
   233	
   234		ctx->buf.size = res->end - res->start;
   235		ctx->buf.cpu =
   236			dma_alloc_coherent(ctx->dev, ctx->buf.size, &ctx->buf.addr,
   237					   GFP_KERNEL);
   238		if (!ctx->buf.cpu)
   239			return ERR_PTR(-ENOMEM);
   240	
   241		for (i = 0; i < DMA_CFG_PIO_BASE_CNT; i++) {
   242			if (i * PK_MAX_OFF >= ctx->buf.size)
   243				break;
   244			ctx->base[i] = i * PK_MAX_OFF;
   245		}
   246	
   247		pio_dbg(1, "iova %#12llx size %#6lx", ctx->buf.addr, ctx->buf.size);
   248		pio_dbg(0, "HW Version %#x", readl(ctx->reg + HW_VERSION));
   249	
   250		return ctx;
   251	}
   252	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
