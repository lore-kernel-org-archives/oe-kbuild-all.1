Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738895;
	b=I4v/cfFh/VwpvgOwk6PWTdeiZZBqop/qIJJIh4CyF5/AfglDKg7pJyr3nZ3vFEpkEIhb
	 b4SH24lAmGoIeBSXFjWetxWsEoBAIC5LzglQJpqN9N2+J656N1008jx6EVBzEpDAII8vb
	 xPDqPc9xTPtkvdwVSTQn2ApB+8U016xlJiilKBlq9TRl75Cc7aGnT37tFpyZFYZ8CAjmV
	 rXqRwgRvbP76xEBORf6EGBpwxxtLxLLH18ng7d65ThFL6SXzP5/JquSzCe3LojnPkutIG
	 EaGw9GWEAfupjzpdl3I8bdxa2IlbPOiw/FFMAJCRDWOmq0+Y7qDzDGGofSMdRON9ahA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738895;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DCYNlLxqahYpZ+KABi+o10l2xXUfuF/eQJgozbQUNhI=;
	b=O/nXsKhHXParsd/NjCVAcWsmvyyp0f8f1vM7bRiKbVAuHq68uBV3YcKAWY/ilgdlgzFu
	 nj9AOjlt0tZ35P+r3BXvfwFclMuOAXL0bKwsR2Lzo2sUusmzzxnlhCazw6V1RJQo8EtaD
	 CEXeVrEYUllaXHkGyomjdHiPxOX2TgLkCEimIAK1Vy8uY2G0DQPUu5XkIOGwI/cwFwL8g
	 ptY8nsw3id01NXBKub9XFh+dkht5Q1vZhbP+YwLrbVbNsuWerxAPdKFR2hfmNb55nxq4X
	 AEPYkRhXxTw8spfwxgNOHT28RAXXY15UZocFLGN46drSf3UI3m8QXZboYJwGptQuWZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n26oCRxg;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C9B606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sun, 20 Dec 2026 03:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n26oCRxg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797738894; x=1829274894;
  h=date:from:to:cc:subject:message-id;
  bh=DCYNlLxqahYpZ+KABi+o10l2xXUfuF/eQJgozbQUNhI=;
  b=n26oCRxgUuYrtewNTM85cCo688o+ugcn6ZIXs8qxu88BY1yqwyXiBlTF
   SELUlKJXOPI1UldiQ6xwpdJyQ8bT3pdQUIW60tAKbdYAZSSryGN2O9FxA
   r/ADHZrfVesfqgUaxfJNk8MaHmNyMGdB+2DN46V7nGIfqp74kaeaJ2ouZ
   tP4sU3zdG8Rdc04o1piVB2GpWqM1cfcqMgeUruKaOBqv8ZHqGRsu/2xE2
   UMXLvTl6QC8fJnhKhX9srtZDivW1zR8FVbA4Sshtv5F3I2Yj0Slnp38l1
   Pw6BGDSBRc6YMxj3+CXJTmjd2THW45w1SoqvpTnZKD3aPR5kcSc4N820e
   w==;
X-CSE-ConnectionGUID: 9Wy3l+qCS0q0Dvk9rVXvVw==
X-CSE-MsgGUID: //59/ycLTh+YNEXTgaqJoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6746195"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6746195"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 19:54:54 -0800
X-CSE-ConnectionGUID: yDpTZq0kTF+mUH1tlHWjGg==
X-CSE-MsgGUID: 0r11cGK3QIS82cEiBfxKcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18285469"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 19 Dec 2026 19:54:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf80X-000000005Cb-3gCM;
	Sun, 20 Dec 2026 03:54:49 +0000
Date: Sun, 20 Dec 2026 04:53:57 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-18 155/288]
 sound/soc/fsl/fsl_dma.c:880:9: error: implicit declaration of function
 'devm_snd_soc_component_register'; did you mean 'snd_soc_component_register'?
Message-ID: <20261220044800.jP5fy5on-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/morimoto/linux sound-cleanup-2026-12-18
head:   c265ebd1fe0b72585db9f98d15d8f053a1c2f2a1
commit: ed583782103f1bb637917f4a5b030568060fc80d [155/288] dai
config: powerpc-randconfig-r2310-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220044800.jP5fy5on-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220044800.jP5fy5on-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261220044800.jP5fy5on-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/soc/fsl/fsl_dma.c: In function 'fsl_soc_dma_probe':
>> sound/soc/fsl/fsl_dma.c:880:9: error: implicit declaration of function 'devm_snd_soc_component_register'; did you mean 'snd_soc_component_register'? [-Werror=implicit-function-declaration]
     880 |  return devm_snd_soc_component_register(&pdev->dev, &dma->dai, NULL, 0);
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |         snd_soc_component_register
   cc1: some warnings being treated as errors


vim +880 sound/soc/fsl/fsl_dma.c

   818	
   819	static int fsl_soc_dma_probe(struct platform_device *pdev)
   820	{
   821		struct dma_object *dma;
   822		struct device_node *np = pdev->dev.of_node;
   823		struct device_node *ssi_np;
   824		struct resource res;
   825		void __iomem *channel;
   826		const uint32_t *iprop;
   827		int irq;
   828		int ret;
   829	
   830		channel = devm_platform_ioremap_resource(pdev, 0);
   831		if (IS_ERR(channel))
   832			return PTR_ERR(channel);
   833	
   834		irq = platform_get_irq(pdev, 0);
   835		if (irq < 0)
   836			return irq;
   837	
   838		dma = devm_kzalloc_obj(&pdev->dev, *dma);
   839		if (!dma)
   840			return -ENOMEM;
   841	
   842		dma->dai.name = DRV_NAME;
   843		dma->dai.open = fsl_dma_open;
   844		dma->dai.close = fsl_dma_close;
   845		dma->dai.hw_params = fsl_dma_hw_params;
   846		dma->dai.hw_free = fsl_dma_hw_free;
   847		dma->dai.pointer = fsl_dma_pointer;
   848		dma->dai.pcm_new = fsl_dma_new;
   849	
   850		dma->channel = channel;
   851		dma->irq = irq;
   852	
   853		/* Find the SSI node that points to us. */
   854		ssi_np = find_ssi_node(np);
   855		if (!ssi_np) {
   856			dev_err(&pdev->dev, "cannot find parent SSI node\n");
   857			return -ENODEV;
   858		}
   859	
   860		ret = of_address_to_resource(ssi_np, 0, &res);
   861		if (ret) {
   862			dev_err(&pdev->dev, "could not determine resources for %pOF\n",
   863				ssi_np);
   864			of_node_put(ssi_np);
   865			return ret;
   866		}
   867	
   868		/* Store the SSI-specific information that we need */
   869		dma->ssi_stx_phys = res.start + REG_SSI_STX0;
   870		dma->ssi_srx_phys = res.start + REG_SSI_SRX0;
   871	
   872		iprop = of_get_property(ssi_np, "fsl,fifo-depth", NULL);
   873		of_node_put(ssi_np);
   874		if (iprop)
   875			dma->ssi_fifo_depth = be32_to_cpup(iprop);
   876		else
   877	                /* Older 8610 DTs didn't have the fifo-depth property */
   878			dma->ssi_fifo_depth = 8;
   879	
 > 880		return devm_snd_soc_component_register(&pdev->dev, &dma->dai, NULL, 0);
   881	}
   882	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
