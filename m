Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717537;
	b=2+IO4MK0BaQV2gs07yphgsc8N6p3IE32uIUpMWjXC4Tz26tFR3mYC7Lv+Zp+yOJs721q
	 +losQLipzSPExw9a42KCFxHzrmszOuZxyFlnH2JD4Hu0AZCJ4XqqqQtp02r9yf+FRvqin
	 p+/PM/Hp8sdNFkQ75V3uxAplMetf3WibABCdnv1RZ1ROWQh+636bP5ybTFkOVha95DJH+
	 iuzUP1tyehlcEHDGqi9YqYyYjMXDPZHDB2ZFtvGLHkbS9c5r4+pPTfniSFfjNlEY7a7yz
	 PRQo2iPyeUzCCS7svKQR4EeS8+xJfvD4HZneEhwK/l4Wlmn/lL2+gfSIV+O/iXkPpDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Iy9unrYH3/fcQoAhgnzwZ6um9toygxA+XKl5JBHJ9iA=;
	b=30CkGdTG/5grUax2hQ9cdioiUcZ6X8PhQ22kJDo+1NHLIuCaTKXQev3ulcARWqC24YcM
	 /E17oe4cHQJUsYrFs0VSQrc6g1zZ00lY1bM9kDjdgcnrWfKyn/sl/zCQjERpi4tFLp4mn
	 k0B6+rysNigDfAP9337UlndPGFenta706+NOSEWqYStdLRvOmwllbDQoLaPE/13ZCgAhG
	 GWHMowoCvdWluo5mAU83WreqdJNPNNOpWNnUhXCsWbuw6XAVHbqPB1LxdcPxVhM5NHatr
	 07fbm+K8BtU+I2VyURhB9sOaDJIeYJOn9uA0blvPHDixl8nYloAtPPfRvebAT5p0+6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RWJW47pu;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80069606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 08:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80069606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RWJW47pu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796717537; x=1828253537;
  h=date:from:to:cc:subject:message-id;
  bh=Iy9unrYH3/fcQoAhgnzwZ6um9toygxA+XKl5JBHJ9iA=;
  b=RWJW47puKLXuGgGAhkzpAIRQJ9YFQraw4Yqpds2Qa1C2HVR+ptoslvkf
   qe00T8ATZrdWOwEB9WS13ZvBQAHsctYJMYwp5HWwVZRW7d8jUoRssjmNp
   Du/2b7xy/pDL+D89oPtLNllD9bbvf8mnfN6wMycWtvnYf931Zmrg235qI
   MrifCODcOuPnXUy4Xl3hPrebtmIK8Xvp1R9cWpjr/9h1OxGtLTgT705uQ
   LZ/byhKD9DfLAfNc564DaTma2jDY/mk1GdeZwLmaqDDwPg+hxtinp72lP
   R6IyEaYuCJNL/5gzdEGfoswBziQIJAK8bKALdR5ip+boJLDegZyAuyaXh
   Q==;
X-CSE-ConnectionGUID: x83zuOolQC+JBf6kpn97pg==
X-CSE-MsgGUID: f5nUpQBZSKqAgc4kRzeC5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5564007"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5564007"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:12:17 -0800
X-CSE-ConnectionGUID: K3ZLz3L0S2KJ3SSahX3D6g==
X-CSE-MsgGUID: B0fiMeJZTF+Zzy34M8SKsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15213503"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 08 Dec 2026 00:12:15 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaqJ3-000000005os-2JwX;
	Tue, 08 Dec 2026 08:12:13 +0000
Date: Tue, 08 Dec 2026 09:11:48 +0100
From: kernel test robot <lkp@intel.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Gregory CLEMENT <gregory.clement@bootlin.com>
Subject: [linux-next:master 10845/17698]
 arch/arm/boot/dts/marvell/armada-388-helios4.dtb: sdhci@d8000
 (marvell,armada-380-sdhci): Unevaluated properties are not allowed
 ('bus-width', 'cd-gpios', 'disable-wp', 'no-1-8-v', 'vmmc-supply' were
 unexpected)
Message-ID: <20261208090912.6Oy4CxzV-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   065bc586f60ad077f3887e9d1ebf3b8b9600aecf
commit: 1b31b094563ad42b66e427af9edd3c07139ae9eb [10845/17698] ARM: dts: helios4: use disable-wp for the microSD slot
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261208/20261208090912.6Oy4CxzV-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208090912.6Oy4CxzV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208090912.6Oy4CxzV-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   	from schema $id: http://devicetree.org/schemas/phy/marvell,armada-380-comphy.yaml
   arch/arm/boot/dts/marvell/armada-388-helios4.dtb: /soc/internal-regs/mbus-controller@20000: failed to match any schema with compatible: ['marvell,mbus-controller']
   arch/arm/boot/dts/marvell/armada-388-helios4.dtb: /soc/internal-regs/cpurst@20800: failed to match any schema with compatible: ['marvell,armada-370-cpu-reset']
   arch/arm/boot/dts/marvell/armada-388-helios4.dtb: /soc/internal-regs/mpcore-soc-ctrl@20d20: failed to match any schema with compatible: ['marvell,armada-380-mpcore-soc-ctrl']
   arch/arm/boot/dts/marvell/armada-388-helios4.dtb: /soc/internal-regs/coherency-fabric@21010: failed to match any schema with compatible: ['marvell,armada-380-coherency-fabric']
   arch/arm/boot/dts/marvell/armada-388-helios4.dtb: /soc/internal-regs/pmsu@22000: failed to match any schema with compatible: ['marvell,armada-380-pmsu']
   arch/arm/boot/dts/marvell/armada-388-helios4.dtb: /soc/internal-regs/sata@a8000: failed to match any schema with compatible: ['marvell,armada-380-ahci']
   arch/arm/boot/dts/marvell/armada-388-helios4.dtb: /soc/internal-regs/sata@e0000: failed to match any schema with compatible: ['marvell,armada-380-ahci']
   arch/arm/boot/dts/marvell/armada-388-helios4.dtb: sdhci@d8000 (marvell,armada-380-sdhci): $nodename:0: 'sdhci@d8000' does not match '^mmc(@.*)?$'
   	from schema $id: http://devicetree.org/schemas/mmc/sdhci-pxa.yaml
>> arch/arm/boot/dts/marvell/armada-388-helios4.dtb: sdhci@d8000 (marvell,armada-380-sdhci): Unevaluated properties are not allowed ('bus-width', 'cd-gpios', 'disable-wp', 'no-1-8-v', 'vmmc-supply' were unexpected)
   	from schema $id: http://devicetree.org/schemas/mmc/sdhci-pxa.yaml
   arch/arm/boot/dts/marvell/armada-388-helios4.dtb: /soc/internal-regs/audio-controller@e8000: failed to match any schema with compatible: ['marvell,armada-380-audio']
   arch/arm/boot/dts/marvell/armada-388-helios4.dtb: usb3@f0000 (marvell,armada-380-xhci): reg: [[983040, 16384], [999424, 16384]] is too long
   	from schema $id: http://devicetree.org/schemas/usb/generic-xhci.yaml
   arch/arm/boot/dts/marvell/armada-388-helios4.dtb: usb3@f8000 (marvell,armada-380-xhci): reg: [[1015808, 16384], [1032192, 16384]] is too long
   	from schema $id: http://devicetree.org/schemas/usb/generic-xhci.yaml
   arch/arm/boot/dts/marvell/armada-388-helios4.dtb: sa-sram0 (mmio-sram): $nodename:0: 'sa-sram0' does not match '^sram(@.*)?'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/marvell/armada-388-helios4.dtb: sa-sram1 (mmio-sram): $nodename:0: 'sa-sram1' does not match '^sram(@.*)?'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
