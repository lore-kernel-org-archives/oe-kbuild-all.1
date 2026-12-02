Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796197983;
	b=ydEmWTbH/qj1z3mUValwCn2TIaLbaaiHtci8Q297KqDapnJovhRDMwtUEx/RjwjxFVMk
	 HZTl41QxsIfbLM47cErWTSLWhPrhf21g2zy23Brr5sWeVrBaY6W3G3VsOvdMpIpQG39Jg
	 tw46p/JovWrEdEHBEpGFsXfZ1jFXr3ywJ6tEh58/A+LfS5fQBJiSVRlvIImv3wtJoM/sa
	 YtU9MMAA493DGiav/ICnPonPye88ZX25csPe6mK2J6uyxqilRSW5qWEqnsKuW7/44i9kU
	 ZcN06Sahd7MSj4Nbq/JN3CRwe1zkQOIx6EX8hZHL/twwo8QjrJsnRj77NuhoOWM8hSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197983;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/I+sfWb8bSvy/ozb8IVi3nV5roahZm3RrDKAZbgDtVA=;
	b=hONO/lGKwvadWwVwCV8V1Wbw3QqgNunf1lBWPEoGv2CnuXINSMIWv3sq6zbdix7+7kKt
	 JmYm5+FB2xT71t2FUZbbXB49VincMKzRYUFfAgayLeVL3SsePaEvFKBlMQkYAgjQPDRjD
	 97MlocyG2aSxdVXZjeYFTsijftIPJe/hbs+DwCHRW1iPZXqOOUR1NVq6+/0k8bGOHJZ/o
	 Xp+1ry22QwG8Ce8wVT4dbkMf2+qyg9sd4MaHl7TiK/jlhsMW5pplyH8V3KIAWDvFYSTsu
	 argXogFwJzIT3Ldtl7EeqFYKSVrPjqwyn7bdhg6aX5iqDhSLP//G0ExUR4h008/I6sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HiSz21Oc;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA2F606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 07:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA2F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HiSz21Oc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796197983; x=1827733983;
  h=date:from:to:cc:subject:message-id;
  bh=/I+sfWb8bSvy/ozb8IVi3nV5roahZm3RrDKAZbgDtVA=;
  b=HiSz21OcZWnt773S+tQk1gCIHkndHQr/eeDd58Un7CZSMZRwNHIXEigo
   J6vGUkaf3ULT48T1tPqD51g1nbokDf+hEgxuh8VGuA130miKQBTyFWE1E
   U6oQmT9u2CxNwdi3RHAwodDMQNdgDhRzQp657WbgSOQpHRsH9WG6CICHF
   F4FC/miYvHtx1p45dr/jIeCSCVU2md8RODXI7FJrJiLHAwhkX6vfz7qAh
   pljzmw6iOHMGCuZ4hS/8O8ByqOfG497oYr7Clou4NU4baByGPa8DKlwT+
   o2NYx/j5YNxY3LcnUyNdw8st0PaBKIhix7+yo5G5uyMJ4fpO7V5t54IwM
   g==;
X-CSE-ConnectionGUID: 6XM9Fm9IQmy4/2N7DxXERg==
X-CSE-MsgGUID: ojz8rAg1Rg2CIon5gcv/0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5021216"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5021216"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 23:53:03 -0800
X-CSE-ConnectionGUID: JV6WGqhvSiCitn1ClHGtiA==
X-CSE-MsgGUID: m0sNmWZBT9etI6Ts/J9zng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13323874"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 01 Dec 2026 23:53:02 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYf99-000000002sU-0ksy;
	Wed, 02 Dec 2026 07:52:59 +0000
Date: Wed, 02 Dec 2026 08:52:05 +0100
From: kernel test robot <lkp@intel.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bcain:hexagon 52/102]
 drivers/clk/clk-qcs6490-cdsp.c:258:5-28: opportunity for
 str_enabled_disabled(mode & PLL_MODE_OUTCTRL)
Message-ID: <20261202084556.mUnEFLrX-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bcain/linux.git hexagon
head:   82b1d711952768ad0734c46b4ade218fa43ad0bd
commit: 3f391a2f2ac2cac1221f15cd857e8a5d123fe91f [52/102] clk: qcs6490-cdsp: export the state of the PLL and the core clock
config: mips-randconfig-r2110-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202084556.mUnEFLrX-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202084556.mUnEFLrX-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/clk/clk-qcs6490-cdsp.c:258:5-28: opportunity for str_enabled_disabled(mode & PLL_MODE_OUTCTRL)

vim +258 drivers/clk/clk-qcs6490-cdsp.c

   249	
   250	static int q6cc_state_show(struct seq_file *m, void *unused)
   251	{
   252		struct q6cc *cc = m->private;
   253		u32 mode = readl(cc->base + PLL_MODE);
   254		u32 cfg = readl(cc->base + CORE_CFG_RCGR);
   255	
   256		seq_printf(m, "xo:            %lu Hz\n", XO_HZ);
   257		seq_printf(m, "pll mode:      %#010x (out %s, reset %s, lock %s)\n", mode,
 > 258			   mode & PLL_MODE_OUTCTRL ? "enabled" : "disabled",
   259			   mode & PLL_MODE_RESET_N ? "released" : "held",
   260			   mode & PLL_MODE_LOCK_DET ? "detected" : "no");
   261		seq_printf(m, "pll opmode:    %#x (%s)\n", readl(cc->base + PLL_OPMODE),
   262			   (readl(cc->base + PLL_OPMODE) & PLL_OPMODE_MASK) ==
   263			   PLL_OPMODE_RUN ? "run" : "standby");
   264		seq_printf(m, "pll L/CAL_L:   %u / %u, alpha %u\n",
   265			   readl(cc->base + PLL_L_VAL), readl(cc->base + PLL_CAL_L_VAL),
   266			   readl(cc->base + PLL_ALPHA_VAL));
   267		seq_printf(m, "pll rate:      %lu Hz\n", q6cc_pll_rate(cc));
   268		seq_printf(m, "core cfg:      %#x (source %s, divider field %lu)\n", cfg,
   269			   q6cc_core_source(cc), FIELD_GET(CFG_SRC_DIV_MASK, cfg));
   270		seq_printf(m, "core update:   %s\n",
   271			   readl(cc->base + CORE_CMD_RCGR) & CMD_UPDATE ? "pending" : "done");
   272		seq_printf(m, "core clock:    %lu Hz\n", q6cc_core_rate(cc));
   273	
   274		return 0;
   275	}
   276	DEFINE_SHOW_ATTRIBUTE(q6cc_state);
   277	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
