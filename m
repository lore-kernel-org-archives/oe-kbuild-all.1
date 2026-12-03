Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256217;
	b=lstd3Xk5eTmTQYif5HrvCkTNMiPJuhVMbykEv+Y3773rGJyCqbW+4I24AD1S/n2HR9Uw
	 EkvYgQlMsiJJZT2bojMWpInvLepowUIgYZgGHjHc6sh0+d4PyhZHjG+K716p/0U3b+vSR
	 ZhuITNyQaKf5L+Jzupyj6Bt1SWhHDZpVOHcP2sN+GDuuK0byzbiDD3DdAG98kTTZTioxK
	 pEItsn2J0SFPvw69aVo6/XItsECJtBYUp+oJVFfGfgpFe9v87uwdP6c/dCKjAzbgGlUTg
	 u7R6W+xBu6n20Cul+F81lPXI3P6ZOcjDYtcuPcPgVayE+VqOkxsS/Zm2tdmMvq3CBfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256217;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=orSn+cVZ5szCp2AbhIMdAr8jEqgKSE+qE3eoJo6dkJs=;
	b=DUk9EfSo4nCHpYpTgzTk2Os7xf+6XN6izwOAofsp3/YS8thoxJwVy3CELolLkPH3EuWu
	 93bGdGH4XtiIw6lEMlPQjPQFwEFRJS9Y/rsRXK99UOTPah45sVcNgm4xHiElO3Sfseqrj
	 MiiV3Yzn7/LrXrA51+RdwARwo22DYYzcgcO6mGKEbx9bqMb2mH4O+2y4rH+a2i9dNrj4X
	 c8iGtxvHMXkehUoDPcAiJ3ActyAhIBRq+d7WAKUStUpzj+iaL2sZ3jwibLlifc8x/cJrh
	 vcn8H2OkmBLwVoIEfRzGBJ1AMA1V8sKdaXM6DaF2M7/b7AVwsuE/1Gx9YfiZ7U6Qmpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=faoT4Ypc;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5CD606A33D
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 00:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B5CD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=faoT4Ypc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796256217; x=1827792217;
  h=date:from:to:cc:subject:message-id;
  bh=orSn+cVZ5szCp2AbhIMdAr8jEqgKSE+qE3eoJo6dkJs=;
  b=faoT4YpcnZFDXDFdKL/ctq/WuVOi2HwPcIhwJabh8By9dRohG5IOKn7S
   3HU5z1H9hqTZPSK7fswlgKgS/cH+J/hjuz2vwL3pqqMYWFTnV0MMwYwXm
   kWSiKIoW9ELBONmP3v8QjvB9umkSN+WRV7GNgADGvVhwtbu/HO7vkNSo+
   LPqyOEUt68TBlXdBi4V5dWphkiuxoqqViT7ETfm8saPmDVuCXop7WQHVQ
   HTEC+Ea32c68kD0rIQnXeeKsKvd3SJYoqCVqjqQa9rSzjMVM5ndJjITgb
   6TNa0dvsEoLp7D9AgD0VFt670S3Tu00dmdiwrLeu6T6WrrM8zDrITKqAH
   w==;
X-CSE-ConnectionGUID: kIO1uVYETz6U3YUIbgF4+Q==
X-CSE-MsgGUID: Dsq8XPMsRv2dX25XdrLaMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5116020"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5116020"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:03:36 -0800
X-CSE-ConnectionGUID: zfksSUhzShy2EjiQ77i4aw==
X-CSE-MsgGUID: NhbK3xs9TBqdziXKkjde4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13594890"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 02 Dec 2026 16:03:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYuIO-000000003KE-0gUa;
	Thu, 03 Dec 2026 00:03:32 +0000
Date: Thu, 03 Dec 2026 01:02:36 +0100
From: kernel test robot <lkp@intel.com>
To: Georgi Valkov <gvalkov@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Gregory CLEMENT <gregory.clement@bootlin.com>
Subject: [linux-next:master 10775/14229]
 arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000
 (marvell,armada-380-sdhci): Unevaluated properties are not allowed
 ('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v', 'non-removable',
 'wifi@1', 'wp-inverted' were unexpected)
Message-ID: <20261203005938.R7vmJAeu-lkp@intel.com>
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
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261203/20261203005938.R7vmJAeu-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203005938.R7vmJAeu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203005938.R7vmJAeu-lkp@intel.com/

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
