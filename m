Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147446;
	b=Vbf3Dw3nk2GWy/78r9jmQWmP4gPcO5KIrp9qwhKtAeuHHkoUk9tWjeaykDoV9zPI7JM5
	 2+4JYSdtDjUkHUZ5a0I0ZXIFlpXtjvFOOOGVc8PTHHTapmCPk8d1Xuw6zK80Ztp0luRxt
	 /i7w6T383DWCDRXEy32X+0ZLGfpJ5Ec/r9e1Qx7PnJ0hEsHhIl8DKBWDwHXd/COGDd8OI
	 yfTM4DHLi4j5ZvcSQJ7k83QnkJDiatjvjf7Oh4gpOCgDlcDsJcBk1y8YLjq143sYwM2Y8
	 qvS9rmVw01qwv2nF4qXMHMI0OtUWZrLm7L9KW8e9j3nSjdsG9eMLsRnyiN3VKtpCjVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147446;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qjXRISWqhO4p/nL9awg44Uhk2dKxMrXWmyB2eUzCLLI=;
	b=eTcqBGaA1MyAfuDWn7jGm8rFJ6APxTVjaxio2Y5K0nyDlcABYYH/HzMc5c8Mg6ZQyRho
	 RU58ROeyMFr1SrmeER2KIxTolVSSzXqt6N1Ah6HH+G2wtXuh7YHN5tGo6i+EskWct+MHQ
	 SMgFLruGs55koTN5X50Ybphw8TfgyyOYaLpqWC8NwTYZ7vnJpKhfDq3ADB8UhRNMmaTp3
	 4ENFiPzn2HJeHNcKEu/IhVIJLKDL6B2PPB7ePBo4e7/h80YaLpFeUHlFBMW66BsDZ4HnJ
	 jYRRWb08u1vVT7v+m9fcq6vLkBq0S0gbQE3iRfzUWbuDQ4E7CSBPuKpF77I8UrAdXHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FpBCodtC;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55C1606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 17:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C55C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FpBCodtC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796147446; x=1827683446;
  h=date:from:to:cc:subject:message-id;
  bh=qjXRISWqhO4p/nL9awg44Uhk2dKxMrXWmyB2eUzCLLI=;
  b=FpBCodtCuW68ren9AsZ+2uyvxGmZZIYMUnNyPYVHAWLAmO3nGTbcj9Xz
   Htc/AAHuvYQ1YqA6UtqRyBoGxPYV6sLcnd7ZlzenXqO+M4ikhC2VwtTki
   VObsp10qjmPty7o3sgKrP+Plg41LhjQDdY8+nfmpJ3Ek7ySr9bnY1t9P+
   lwE5kha6zi/QeZs8CfAlL0VkxEYTWpNeWKpE8FRnVCqrKT0c0zVeLewIO
   7gWjcwsmgN4nOLp/lnw6mGoiXhYCjJXOxQp4GFgDkbW7L1sRg4CsEaJQO
   0JgP+xT3oDwtDEBTx+NAmmI09551TmKASpM5E1cb0WRu6rYKomPV3L8un
   Q==;
X-CSE-ConnectionGUID: Ut3AqJpUQnOi/hcBsgURoA==
X-CSE-MsgGUID: uhJ4tNg2QPi9GVKqhzF0BA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5080193"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5080193"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 09:50:45 -0800
X-CSE-ConnectionGUID: R03i+7h3SceualR+tsPNnA==
X-CSE-MsgGUID: X1P0JRRAR12ddtBNtMxAxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4748649"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 01 Dec 2026 09:50:43 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYS00-000000002Bq-3zvH;
	Tue, 01 Dec 2026 17:50:40 +0000
Date: Tue, 01 Dec 2026 18:50:22 +0100
From: kernel test robot <lkp@intel.com>
To: Georgi Valkov <gvalkov@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Gregory CLEMENT <gregory.clement@bootlin.com>
Subject: [linux-next:master 10971/12997]
 arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000
 (marvell,armada-380-sdhci): Unevaluated properties are not allowed
 ('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v', 'non-removable',
 'wifi@1', 'wp-inverted' were unexpected)
Message-ID: <20261201184346.vLLg2FTv-lkp@intel.com>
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
head:   253f86660c1f882fbf554db5eaa34bc5d66dc7e8
commit: 76546bd86e9500705a0121dc7c38894917af6970 [10971/12997] ARM: dts: armada: WRT3200ACM: add marvell,invalid-reg-hint-in-rom
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261201/20261201184346.vLLg2FTv-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201184346.vLLg2FTv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201184346.vLLg2FTv-lkp@intel.com/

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
