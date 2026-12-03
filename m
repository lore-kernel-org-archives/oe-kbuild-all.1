Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337034;
	b=pEFtuG1wFmQ9lXwckcbkZqwetk0D3rE9GjUGohM5EPN6QJ/QmPDBll0LX/kGcwP98PGv
	 lSv2HtuprKLhisy6l6UDYBgquAMrMvWHVBLEYslJnn/C585TCWc73q/9bS3nFyrlGEpI/
	 /+rX19ODDoFM36AKa1Bx61sLiX8Oj48Sq9fq5UF/Dpe3X00U+xvge0HceUIsgGMn0k6Zh
	 0xrYDta4HPiWhKV+h0Wo4I1UfOFyykCcaLix9yTet4Qf5yctEk/wdoUxK6Cy8aiLFosbS
	 Z/839QXcP5ymyLi/9Ue1JWsw1AKLDGGMQvNQWNeeuB1AAP6svzcZTyJ1tDYKk1l1okA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337034;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+nGAT7iDLDXLwhoELlfFG5ytx3Ds0/p1QuUfG0uKfTs=;
	b=v1h3WFkQYDG2iIGMfkdhN+yq4ot4NB7cbvtFkPGxStZK2VDUyX2T/f7Rr4Ob3oTBhqfK
	 Qt4T6QkDO7pbMwbZVaK8ucbPPu06mrQnIj5KZD5VAyKau17G9HzLXt0j+BgthsiG0oHfS
	 eqGF2PJEhdJwJUFdznFb4udEFmAW3lE+e4gJ57acXefTNk9QQAGXP87ksBeESVC0g6kEw
	 fAHAdHMe4rph7Ath7rOxc+lxiosmwijWDciJOg/EdXVFPZ0S9mZSlnAQm3wZHA9NgJIHU
	 0xi32uOdzlzwnAwRbUoH+aSfbKM81yfIuucvb196FdqHfpsT66Y9XtE1iXUjMtvNWGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vegfz7FH;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A40606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 22:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A40606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vegfz7FH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796337034; x=1827873034;
  h=date:from:to:cc:subject:message-id;
  bh=+nGAT7iDLDXLwhoELlfFG5ytx3Ds0/p1QuUfG0uKfTs=;
  b=Vegfz7FHBNKQwUnZxIrR01tj9EueSf7ejlL9ejQ/ogbmKazDE07ud2l+
   WoYbRZRBu+r1nm+qDygxbtg/3Yj6vHYor5y1rwBDrjaPBOOiJTz4bzg5i
   Fzx4M0rkr/jgCg16PyczZoeTh11QTva7ZTshn1f0msK3bqdROBPxr0Ikh
   y/K7GL6DfyV7fN6wxttmFKNBxGG3LcyZH3Sbx6pFc1vTjeDYBIcWTmv6N
   Lz/onoaFQCJ1QAV+fthFFalV5Hj6HngGHRM0J29wtKe/O/G0vYhDccPhu
   VjXtaEPz/YP7ry9UgRzfOGj37CSO+Fk08Ck48xigpIQb3C8VzUUTI6zVc
   A==;
X-CSE-ConnectionGUID: 6csEMydFTVGkMLIjUsYhJg==
X-CSE-MsgGUID: 2MevPxU3TwuzTDumGhMu6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5329799"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5329799"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 14:30:28 -0800
X-CSE-ConnectionGUID: x2iSRaP5TF6eJ1Pl6dR2Lg==
X-CSE-MsgGUID: XxfKwV3IQWa6gNsa96kgqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14208821"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 03 Dec 2026 14:30:28 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFJp-000000003zc-0Xio;
	Thu, 03 Dec 2026 22:30:25 +0000
Date: Thu, 03 Dec 2026 23:30:04 +0100
From: kernel test robot <lkp@intel.com>
To: Georgi Valkov <gvalkov@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Gregory CLEMENT <gregory.clement@bootlin.com>
Subject: [linux-next:master 10775/14229]
 arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000
 (marvell,armada-380-sdhci): Unevaluated properties are not allowed
 ('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v', 'non-removable',
 'wifi@1', 'wp-inverted' were unexpected)
Message-ID: <20261203232919.g1yXOQod-lkp@intel.com>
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
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: 76546bd86e9500705a0121dc7c38894917af6970 [10775/14229] ARM: dts: armada: WRT3200ACM: add marvell,invalid-reg-hint-in-rom
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261203/20261203232919.g1yXOQod-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203232919.g1yXOQod-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203232919.g1yXOQod-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   	from schema $id: http://devicetree.org/schemas/phy/marvell,armada-380-comphy.yaml
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/mbus-controller@20000: failed to match any schema with compatible: ['marvell,mbus-controller']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/cpurst@20800: failed to match any schema with compatible: ['marvell,armada-370-cpu-reset']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/mpcore-soc-ctrl@20d20: failed to match any schema with compatible: ['marvell,armada-380-mpcore-soc-ctrl']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/coherency-fabric@21010: failed to match any schema with compatible: ['marvell,armada-380-coherency-fabric']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/pmsu@22000: failed to match any schema with compatible: ['marvell,armada-380-pmsu']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/sata@a8000: failed to match any schema with compatible: ['marvell,armada-380-ahci']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/sata@e0000: failed to match any schema with compatible: ['marvell,armada-380-ahci']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000 (marvell,armada-380-sdhci): $nodename:0: 'sdhci@d8000' does not match '^mmc(@.*)?$'
   	from schema $id: http://devicetree.org/schemas/mmc/sdhci-pxa.yaml
>> arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000 (marvell,armada-380-sdhci): Unevaluated properties are not allowed ('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v', 'non-removable', 'wifi@1', 'wp-inverted' were unexpected)
   	from schema $id: http://devicetree.org/schemas/mmc/sdhci-pxa.yaml
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/audio-controller@e8000: failed to match any schema with compatible: ['marvell,armada-380-audio']
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: usb3@f0000 (marvell,armada-380-xhci): reg: [[983040, 16384], [999424, 16384]] is too long
   	from schema $id: http://devicetree.org/schemas/usb/generic-xhci.yaml
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: usb3@f8000 (marvell,armada-380-xhci): reg: [[1015808, 16384], [1032192, 16384]] is too long
   	from schema $id: http://devicetree.org/schemas/usb/generic-xhci.yaml
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sa-sram0 (mmio-sram): $nodename:0: 'sa-sram0' does not match '^sram(@.*)?'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sa-sram1 (mmio-sram): $nodename:0: 'sa-sram1' does not match '^sram(@.*)?'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
