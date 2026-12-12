Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058965;
	b=vNmFUvAEUPln+16KoKLRedhmV3Eux8pSY9cDOa9ElGPMZp2cIu9Lu4oG6ltsQFMOdRY9
	 nbItRiXlGaZXz86SDAy/29ZWbXSkOnXppAB37GK77F9b46uH+2PRIfZEPAGV62cHjfVc1
	 /a0EuvFwulbRMwFMNl+s8S/ZMRvOxNtLQo70GUsePtzX6xDVFcvxtgexm+cOjVlU0YRJP
	 e7ogqcx4aHagWPeBcl5uQlbi9bwGfLagWJ2aYSz2A4pcCyxpz/2GX1m/aYpYltKpzRoBK
	 P3tOxkVohMw1t1E1gRRDsk2LZdLe1GGaQEHupwVXaJuoRdM5nDJCqJudpPUEU4NLwdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058965;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=c4QTZzcEKDza3t8doUba20eghJ0MmhTEcrNQOxKSPRc=;
	b=Su8aheSiIC9IHavW6wF2bir9vYcbkq2BF+azUZ4zsbwjFealrRBZpKDBb0pGO4Pv/RmW
	 ZBbvWb0UNsNLII9Tw9BhqSjZY9rR39niAJtd1VQJScGUddAPurPpkEPYB/CuE/HjwPu+f
	 vRyVe4VUzCoom5z5Lpc2rxLOxRO50v/gmuEED3CFVE1g5Cw2AXoOD29jL4sxki4GwsQGG
	 I1xcFCbh6NFfxCGiowEMljheFd+fW4Nf7IE2snjmCCvDua+pHtsY/SdI8o03Nf8n9fyn6
	 5dHqBMZbqrS5tx72Mqj4Eho42jp+4CYnIeO0oSfxLb9ewhwFgyr6iqBKlBlybFwRu9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F1QZqv9e;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B85606A32E
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 07:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B85606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F1QZqv9e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797058966; x=1828594966;
  h=date:from:to:cc:subject:message-id;
  bh=c4QTZzcEKDza3t8doUba20eghJ0MmhTEcrNQOxKSPRc=;
  b=F1QZqv9eTpzuG5RDDTqtIEYG3a9jRZeSGE+W8ZUZyvIyC3YTnV1fGyRC
   1uvCbTdKFSrjAy1LaN7IaBl53ZYQkNFrh2vPMB9ZdfrVgLoh8dHCaTqN2
   jlo7TxLNfAzNtvHvrPM7ATEuvr/2esZIAsOHWieNDBvwxKE/mh8scljEr
   D+WSPgadrmbjFi0MDbWcU1Ei4lfkgjn1z2z2SVQz906fFzTyo/YcPJR28
   G1+0H/Lga5WBOjBqdVe8+JQWhZYdUuXEKCojZRFws5jAiBlBCCsx1a8uu
   U+nvBI+l0fuxJ1/FiuW66pg7ufQQ78Go+5evfFF2JQmJE5LSA8gqivwZ2
   w==;
X-CSE-ConnectionGUID: 6skJGXrlSaqeI1o1/kMA4w==
X-CSE-MsgGUID: WPUMj44SSw6sJ0qMsu/GFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5980157"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="5980157"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 23:02:44 -0800
X-CSE-ConnectionGUID: zOQUCq0oQherqq9JdaaRcA==
X-CSE-MsgGUID: O44uNFApTxGHsY0q326umA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="15856006"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 11 Dec 2026 23:02:43 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcH7v-0000000027R-3MDS;
	Sat, 12 Dec 2026 07:02:39 +0000
Date: Sat, 12 Dec 2026 08:02:12 +0100
From: kernel test robot <lkp@intel.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: oe-kbuild-all@lists.linux.dev,
 "Kevin Hilman (TI)" <khilman@baylibre.com>,
 Ettore Chimenti <ettore.chimenti@linaro.org>,
 Andreas Kemnade <andreas@kemnade.info>
Subject: [linux-next:master 12382/20321]
 arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0:
 failed to match any schema with compatible: ['ti,omap4-hsmmc']
Message-ID: <20261212075826.tIV0x6Gk-lkp@intel.com>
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
head:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
commit: d71b088dc1d3d5cff0c80a3f1a6f4b02040f0713 [12382/20321] ARM: dts: omap: dm816x: refactor and align MMC node
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261212/20261212075826.tIV0x6Gk-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212075826.tIV0x6Gk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212075826.tIV0x6Gk-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/ethernet@4a120000: failed to match any schema with compatible: ['ti,dm816-emac']
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-reg-offset: b'\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-mod-reg-offset: b'\x00\x00\t\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-ram-offset: b'\x00\x00 \x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-ram-size: b'\x00\x00 \x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/spi@48030000/flash@0: failed to match any schema with compatible: ['w25x32']
>> arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0: failed to match any schema with compatible: ['ti,omap4-hsmmc']
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: serial@48020000 (ti,am3352-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['ti,am3352-uart', 'ti,omap3-uart'] is too long
   	'ti,am3352-uart' is not one of ['ti,am64-uart', 'ti,j721e-uart']
   	'ti,am654-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/8250_omap.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: serial@48022000 (ti,am3352-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['ti,am3352-uart', 'ti,omap3-uart'] is too long
   	'ti,am3352-uart' is not one of ['ti,am64-uart', 'ti,j721e-uart']
   	'ti,am654-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/8250_omap.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
