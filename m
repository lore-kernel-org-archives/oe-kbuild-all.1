Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556475;
	b=FotqZu+rWTYu1EP6MRi7I0vo1C+LI+4VXGclSHF2zILHF6ydXL7tO9OrothsnIBOXCvy
	 0Sv1yNvZNkksg0AqaZ0ncaJl72bQs2PFjO9dZiogpbAUqAWz97bELYjQLhNmrrdn2hnR5
	 n7lJbSNWl8qXx/8UotjxZMJ1cS/TBIsJ5iYwcuuqY4miIFUvVnE1QJ0wPyQNP2I40PL8u
	 thGFpLzg9eck+fyuXClvx71hqMBj5Gdldl043rWwK1GCG08qi3nRFzjOvC6kNcfSC1Z5R
	 HUjUxG2qDDM4rJ05eYqpINsACfSf0raZGeFX7pedrZ1HOpY9T/myjjU/uFOx5htrzuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556475;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=GEmKVnmdgdqDHqtq9n90cDe7r/yZPHVAjW4QUn3ilfA=;
	b=EYjgmPJvDpNa9/kasGiwtEL7fcA/R3bL2SmEVI7dLhtmw9bzW0oMJVEUPsGJlz0UE0N6
	 7Ll8TsiCpd6TUZWWg1kRAtd1WnDcq8ijmdvYkjsDYcXoVPCsDbkM/56V6L9Vq7tT4HxvT
	 2+j6aULwpd5M6ffNR8rVHw40hCOm7RMltikcJGlkqcnho98oC+V1H6WsH+jf9wDvPrisu
	 Z5NY69Mapx4ZbtkBKcHZLp16ffz0eryR5zKl9l9reqEIL9T3Eza3y3nGeIvDP8/PaM5s6
	 F/SnFDAryQ/uDBLpYcR8Ci/CuLjbPjempq2dmUueqfpQaxqo0uyBIGvme+8p9jvG1Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JA0fdLht;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E12606A334
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69E12606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JA0fdLht
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556475; x=1828092475;
  h=date:from:to:cc:subject:message-id;
  bh=GEmKVnmdgdqDHqtq9n90cDe7r/yZPHVAjW4QUn3ilfA=;
  b=JA0fdLhtpxywg6tDGp+98Ues9z3X7AWhIIjpBFHMHP3rZef9kukg408k
   PIOs+Jwj615S6idlc5yvRquG5ypRGN00abnxxannvJk+CXiGFTsDRwN9V
   01wbJOdGs3NK83YBCECo9+LoXgGuPv30IO614vpxg2w6Vi/rDC7ofVxNc
   8d8s2HFbXlHjrRY72hsd1EDhj/FJTML8eOP97+XANrYQVs2OWSse1Y3vr
   ZuatGMiDdUqJxKanQCNHYfodpIuxAAtOp8B/LSShKn7QftA+Lo2AlC51J
   6PCt6buCzLrt+YkYH7DUbITmd1lsaHVmyweI9v7IZTVQGOoG4EyN8H7i2
   Q==;
X-CSE-ConnectionGUID: GNJM5hy1RLiRw2lfOg0mVw==
X-CSE-MsgGUID: GA+Oan2FQEmpsRDxKiR2MQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384234"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384234"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:53 -0800
X-CSE-ConnectionGUID: YKMMiQ3fTOel5k2FZoFJ5Q==
X-CSE-MsgGUID: ZSzhxwffS921WSfpazG3kg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498737"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004st-1OuK;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:11 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 1/1]
 drivers/irqchip/irq-aspeed-scu-ic.c:107:20: warning: variable 'mask' set but
 not used
Message-ID: <20261204080549.aI2WKfWX-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Ryan,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   5956063c81a5fd8b28763ca89787c549cfb05db3
commit: b2a0c13f8b4fc3f6c8b279fdc4395a5fa57dda5d [1/1] irqchip/aspeed-scu-ic: Add support for AST2700 SCU interrupt controllers
config: arm-randconfig-2000-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204080549.aI2WKfWX-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204080549.aI2WKfWX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b2a0c13f8b4f ("irqchip/aspeed-scu-ic: Add support for AST2700 SCU interrupt controllers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204080549.aI2WKfWX-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/irqchip/irq-aspeed-scu-ic.c: In function 'aspeed_scu_ic_irq_handler_split':
>> drivers/irqchip/irq-aspeed-scu-ic.c:107:20: warning: variable 'mask' set but not used [-Wunused-but-set-variable]
     107 |  unsigned int sts, mask;
         |                    ^~~~


vim +/mask +107 drivers/irqchip/irq-aspeed-scu-ic.c

   101	
   102	static void aspeed_scu_ic_irq_handler_split(struct irq_desc *desc)
   103	{
   104		struct aspeed_scu_ic *scu_ic = irq_desc_get_handler_data(desc);
   105		struct irq_chip *chip = irq_desc_get_chip(desc);
   106		unsigned long bit, enabled, max, status;
 > 107		unsigned int sts, mask;
   108	
   109		chained_irq_enter(chip, desc);
   110	
   111		mask = scu_ic->irq_enable;
   112		sts = readl(scu_ic->base + scu_ic->isr);
   113		enabled = sts & scu_ic->irq_enable;
   114		sts = readl(scu_ic->base + scu_ic->isr);
   115		status = sts & enabled;
   116	
   117		bit = scu_ic->irq_shift;
   118		max = scu_ic->num_irqs + bit;
   119	
   120		for_each_set_bit_from(bit, &status, max) {
   121			generic_handle_domain_irq(scu_ic->irq_domain, bit - scu_ic->irq_shift);
   122			/* Clear interrupt */
   123			writel(BIT(bit), scu_ic->base + scu_ic->isr);
   124		}
   125	
   126		chained_irq_exit(chip, desc);
   127	}
   128	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
