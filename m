Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556601;
	b=42W7lArhZODtXjjYY7aSi82AN4nhaMFdQCIeRCZfT3t7UfPEY3lLQnz4/uiHRY+aDviO
	 hixW7MCQejczNNLt3FIejoHjc7/8IhiOLBuO6YnmcTI4JtBpUFyHUn16Vt9sCpJH2hTci
	 3QhTgdyYeNYYqX1yFotfS2Mmubl6bpJ+Eib6ia/3Zw16KG9are6Cp/AcKoKoNBi1JfeCS
	 dtAmSBp1Q4IO42heO8Pxk14e2aP9MpRRz7CjbDF4r+R2cSYw5p8O+yHGZleWa+hIGqbkE
	 /AZKl3WKPva4Ut5KkLUak95pyDV4mLlOpfmKBQdimj+hfy5FtVvLBeMKecPfTOGE/yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556601;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZIUrB7ziRki+ObJe4XGLxCISV0ZbOIfB1TpKrn4YAes=;
	b=z9mf73QoJjPBmgTAEi3AZa7HYtO7wEPEeVAWyslrBk5lRya45UjvSUojIlvzA6ZI82zD
	 EBhdmKFwx2PKmJRTwXAJA5suX8MS+Y1zubBvENK92W4LzxgrmsIgSWibtalByfEhRi1Dj
	 u5asqaZ0o1GBzue4S6iKCPtuy/sD76PxHMtet4CbcE1KTZBsSj7/kPgeWvMzbNcq0iGGF
	 +k2KqlBklfQBDK/YNWmj4nN3HVkBUdCH0jSfpZpxCq1MRnnwrtmN9KqM5/oPAp5brC1Er
	 2SDCoLvMlhpjid9rGH5tofWJipTRJXD0VYuwALekakaAW6ID2nDkNSwgK6YfLaEl9cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bExEhNE4;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE52606A339
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE52606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bExEhNE4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556599; x=1828092599;
  h=date:from:to:cc:subject:message-id;
  bh=ZIUrB7ziRki+ObJe4XGLxCISV0ZbOIfB1TpKrn4YAes=;
  b=bExEhNE4dCPFwBzhqEu4YY/3p0Co2WPWzI/twJWNR3+ESDCiIku1ddvT
   k2KqWoavv3JC3z1CzrWU4R133sT7O24gihCNBte6XDtQx82c8x7VufoWl
   bdUUQwbDYzko8+JaqXvhsYXXEuEf1oRwA+UA0u5bUsFrkRFExWtNJGptq
   upbVj50mB9dR0JE6Fre1rB2wVJw11ME8ST4Qm1y6UEx+fGpGiWVctb68D
   jGs9KqFNb3Awvt1vjKRQIG8Yp8Y0Ik+tLHBKV6dgU+MWzckYxSnf9e0kY
   xSBZWP5BJCsExqovWAbarv+NIZsrs+14GDridt2a7DG5dNRqkJ2IBQg/C
   Q==;
X-CSE-ConnectionGUID: /TmmZO5qTR6TZBkfAKWJhQ==
X-CSE-MsgGUID: V04MMbWSTIGeJCLA7leJ4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498759"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498759"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: 2PGj/YkDSrqnH9hNAw5lbg==
X-CSE-MsgGUID: siH1nQAkQxmf/rHBDk9+3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14968469"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004z0-2Dap;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:52 +0100
From: kernel test robot <lkp@intel.com>
To: Georgi Valkov <gvalkov@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Gregory CLEMENT <gregory.clement@bootlin.com>
Subject: [linux-next:master 11006/16297]
 arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000
 (marvell,armada-380-sdhci): Unevaluated properties are not allowed
 ('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v', 'non-removable',
 'wifi@1', 'wp-inverted' were unexpected)
Message-ID: <20261206093939.bjMLTGZH-lkp@intel.com>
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
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261206/20261206093939.bjMLTGZH-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206093939.bjMLTGZH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206093939.bjMLTGZH-lkp@intel.com/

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
