Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644905;
	b=T2ZwFP10Tp35h/ARXTTiIq1587yHPQd203+RcjTqVx9lMmnWkshQfOCMH/dNJMjMw4E/
	 YXOXDZsu44l7yzewl3f7/WrlykUqOAEEdbrIpn42Hg/lfFyoBMXtHrI8tFzONHgZcQxbE
	 1IJARUXe+UuMzXnY8Cmei1NqG4EEWPDLWHkR/PYd727WHvIID/S2rZUFvDQGQkT1N14zt
	 LDUFcUC6iLyQRLnEy89LpjPQRhkRDD5DeWOMs0yOA9wm13piR9uzsDObeqyJGtOVTTrpL
	 XerucD2Yl9tBloLKQRDOEfWhM6LFU+/d7huwpq7f2HPbcYGs3DS6XlRTiNRQpkU7+Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644905;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3lR1aVpVVxzCCX2+XdbSmYkVZni17BIC1HOj5yIjJBk=;
	b=DwSWCrMO24ZMt2LkSbajyWIXLdSZbuWZHOS70cUKbsI6FLle5iKb8Fdm+I9NZJOGqqFF
	 WxB09a2jiIyUjCr+2uyDJFBQKOIEqBsmFX8D2G0Dmj5fmeQzas0e2v33hH0uQWzWoBSnV
	 g53FsXImlwpLKMxNpDNqZy3ZtRdtF3MkaX+FYN5CTNZoEeqoG02DXWneLVwdlYavyqNzH
	 tmXZrF5skfTzT5Eoai1VRfJ3aE+AEpDJBr52oX+t80Zh4iXR87gfbjVEJz+o9szDsSMag
	 O9FpQV+ITzgsEY6wzYXzLFGOLkN7b23Dk26n35siXv/7DDMCwJj8wVpOdpkeYPf44QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PHdDW2b3;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCF9606A321
	for <oe-kbuild-all@lists.linux.dev>; Mon,  7 Dec 2026 12:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCF9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PHdDW2b3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796644904; x=1828180904;
  h=date:from:to:cc:subject:message-id;
  bh=3lR1aVpVVxzCCX2+XdbSmYkVZni17BIC1HOj5yIjJBk=;
  b=PHdDW2b3knrcVBzaqK1r7VB9/ap0G/Brxzap4pzu0XVXWtynuVkCmbv/
   QBm7omivuf2wzOkF8XwLlj9CoI4GmZzpjRAx1MrnezZ2u8wwn3pPVT9j/
   bek3db4nfRUqihfEAa0g3xxZHijjrG7mZzzZn9R8xfD2EznmE6Lufqlhc
   y3ejvXAn4SztHr1rCcH3X/k4roPAqUfxa6UA0kCwyrmAcSdzKmyEolZxo
   xihKVhHOdm0BRNOta6TRCL2bzL1UPIke+I2wyC03GrCiYxt1BrlBnBr5Y
   AZIG112/D/j+I966/90hPErIChGp5fbUI/jOsvR1GWLD+qjYngi3H/tvv
   A==;
X-CSE-ConnectionGUID: xNIxYndeTzWhGEJXu+tgPw==
X-CSE-MsgGUID: CAIlmkThQwCzUk6Z8DVH7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5464142"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5464142"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:01:43 -0800
X-CSE-ConnectionGUID: qJpLwxu6QGGVv1sSBwKIcg==
X-CSE-MsgGUID: +t3kj7svTPaNM6Oq5jbtNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14800722"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 07 Dec 2026 04:01:42 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaXPY-000000005WK-0RAl;
	Mon, 07 Dec 2026 12:01:40 +0000
Date: Mon, 07 Dec 2026 13:00:43 +0100
From: kernel test robot <lkp@intel.com>
To: Georgi Valkov <gvalkov@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Gregory CLEMENT <gregory.clement@bootlin.com>
Subject: [linux-next:master 11006/16297]
 arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000
 (marvell,armada-380-sdhci): Unevaluated properties are not allowed
 ('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v', 'non-removable',
 'wifi@1', 'wp-inverted' were unexpected)
Message-ID: <20261207125822.9LfRHDSx-lkp@intel.com>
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
head:   29beb21c21ada7207692b2d69fc58dcd15dab6e9
commit: 76546bd86e9500705a0121dc7c38894917af6970 [11006/16297] ARM: dts: armada: WRT3200ACM: add marvell,invalid-reg-hint-in-rom
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207125822.9LfRHDSx-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207125822.9LfRHDSx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207125822.9LfRHDSx-lkp@intel.com/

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
