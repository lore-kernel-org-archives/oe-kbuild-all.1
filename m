Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894815;
	b=lQ4pgNW2HFYlOpm8VIDhj6zcgovwXR5k5YbpIhegfLwWZRHGzHU+a+oR+M6vzKA8qutW
	 +zu7pQMce8oWKYWR4oH/wUnTkC4Kt9KcM7vkqGtLMowK7VFQjj2xU9xfHwsXaI68kyRZW
	 ME+Xhx6d/1T2eFNnfcO4/03O02qCYzCfnivclnUxN1xa7rUIb6YFjWKvnBmzNMYUrYIN0
	 LvL5yECMcbPV2fF1laRN0qSzs6Z0FVI49opBLOCBbdgOodkit1ALAJaKCEYqnm0tK0kys
	 n1kkp1D9v2g1v78mECS/pSXMIWKsSRIMMUJ9Q8ru9F3byO9arRGTs1dXMCIK0jmjlfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894815;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=2K518d+KGku+XdlpdmMkueY2FwwlwuWLgs18ECQiOIw=;
	b=Q0PxJA6uXSyjCNBH5av/dPT2L+xCU2+2eCmM6Yro7/PGE3qEeXNRCT6fu6i5ty6IwAB9
	 1KH441/+IM8oVXpcF6PyvYHa9xt+SuDjMcCg8cKsLohnb8fpkSpjs9OvdhgjuV6zwRjVA
	 uj3EX9TRzlO24muFKCythgD42CMiEI/TXYgxVQvWuHogBtLzm78kC9OtkGLdpvFoaXLCz
	 QIh5nB97OYXT3lLcb62f7RqsubfNkbIvnUz6ic5ufyBXWUkgNjNNsHTmg6q2z54YqW6/Z
	 r7/ep7jXwKlf4sbF3jW+Y8P2YOnl8BPhj5XmBSr98MuFs5y9md7plq08szN+xJ03yBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K6BPbDjf;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC0C606A683
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 13:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC0C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K6BPbDjf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798894814; x=1830430814;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=2K518d+KGku+XdlpdmMkueY2FwwlwuWLgs18ECQiOIw=;
  b=K6BPbDjfXu7BEIUOAZwewB1EMjAUF9/EBgJqvzlryB6O/smVjJWM1HPG
   nd/0O5I6GxE4mdiBijt6bRyf3wQbkfSRZZ0t+ST66ThyozSfrke0GluSm
   n9IoxOT490jT0Z48ieRRpd6sLcygy77XxfTJvdly93AL4UVhdQ8LdgGzL
   pPfDp0rXCGZganmq8Rj4fAYtujXTuaEsLeIcmyGp1QfQYkK20fmrzkuJ9
   sEUxVKvx/9YHuJy/gtcTUmPm0pxJS/vieI1AB6QugmHGBqoMJMTWArsOv
   AQ2I/TLFTU+xmJp7Ry1kZTIJVl/Ld7WKWduDb4RbMFstUPBfNWBRIZwj9
   A==;
X-CSE-ConnectionGUID: CFRicskxR1q7aQQWFNsSBw==
X-CSE-MsgGUID: 7zBVS8/HSxStPh0FiqybTA==
X-IronPort-AV: E=McAfee;i="6800,10657,12013"; a="7309843"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7309843"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 05:00:13 -0800
X-CSE-ConnectionGUID: pSOwnwytRkWue18LDh6tFA==
X-CSE-MsgGUID: bOL9hu55SVuvpMpYr0KwqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="17997515"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 02 Jan 2027 05:00:12 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjyiQ-000000001Hb-0dGn;
	Sat, 02 Jan 2027 13:00:10 +0000
Date: Sat, 02 Jan 2027 13:59:22 +0100
From: kernel test robot <lkp@intel.com>
To: "Stefan =?utf-8?Q?D=C3=B6singer"?= <stefandoesinger@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [stefandoesinger-zx297520:dlink 48/154]
 drivers/watchdog/zx29_wdt.c:203:16: sparse: sparse: incorrect type in
 assignment (different address spaces)
Message-ID: <20270102134946.NObw29Pq-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://gitlab.com/stefandoesinger/zx297520-kernel dlink
head:   e670c28bf33fb8a93621dd2537cffbcac687087d
commit: f8a0e6e9c5726ccf9b9b8286a221c72ae46e6b14 [48/154] ARM: zte: Add a driver for zx29 watchdog timers.
config: loongarch-randconfig-r2300-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102134946.NObw29Pq-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 485b3a68b5d0ba37f4ac754eb6e55f1223025ddb)
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102134946.NObw29Pq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102134946.NObw29Pq-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/watchdog/zx29_wdt.c:203:16: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void [noderef] __iomem *regmap @@     got struct regmap * @@
   drivers/watchdog/zx29_wdt.c:203:16: sparse:     expected void [noderef] __iomem *regmap
   drivers/watchdog/zx29_wdt.c:203:16: sparse:     got struct regmap *
>> drivers/watchdog/zx29_wdt.c:209:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct regmap *map @@     got void [noderef] __iomem *regmap @@
   drivers/watchdog/zx29_wdt.c:209:28: sparse:     expected struct regmap *map
   drivers/watchdog/zx29_wdt.c:209:28: sparse:     got void [noderef] __iomem *regmap

vim +203 drivers/watchdog/zx29_wdt.c

   186	
   187	static void zx29_wdt_reset_sysctrl(struct device *dev)
   188	{
   189		int ret;
   190		void __iomem *regmap;
   191		unsigned int offset, mask, config;
   192		struct of_phandle_args out_args;
   193	
   194		ret = of_parse_phandle_with_fixed_args(dev->of_node,
   195				"zte,wdt-reset-sysctrl", 3, 0, &out_args);
   196		if (ret)
   197			return;
   198	
   199		offset = out_args.args[0];
   200		config = out_args.args[1];
   201		mask = out_args.args[2];
   202	
 > 203		regmap = syscon_node_to_regmap(out_args.np);
   204		if (IS_ERR(regmap)) {
   205			of_node_put(out_args.np);
   206			return;
   207		}
   208	
 > 209		regmap_update_bits(regmap, offset, mask, config);
   210		of_node_put(out_args.np);
   211	}
   212	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
