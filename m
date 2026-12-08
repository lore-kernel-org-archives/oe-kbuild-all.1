Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705411;
	b=cQnBP/CVFAWx5isDh0BLFg5x0NzkecIZ6ccwPsmA5L3hwCs4Xisd6T9eUiYbNUUZW3xo
	 t3xV3Z7Xvgw1Z7+Ih/ICBFNe91D3DM9rv6USHfliMUP5wv/XPmgFje3GjHCnQulQGA5Oz
	 uIJfLZrqWfyxVRcChDGlx5xId7s2v9au0lvodvFfDLekz7+joQgGyTc0aA/kO+VRh69Vd
	 0R7pbeHxVlM798rxIHr9xWPIa2HghH2QVfXw7n7R93WF76DrSY1uV91NWZ0BZq22nwYLp
	 JARxjZ6AiWxusapRjZz/b8jqGALTUIRpyNCOW6pbYsMD1ULT6ECOIbO1VxLGw7DXgAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705411;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qaAYYK/t93Fi8fCNVl9NKbAgv3y45iJS8LAuvtNjkLY=;
	b=DnmETvCWZd6rrzhvi9UetlU7NKX3rlsf4Q/B702SJGh5PBCJa71XeYy1e70DvlwlzLci
	 oqXe/VVjpYCLpbk7DFCV8L6sVavcKmFGp54e81tFPB5BWGRiN/oDO+gsPWojrTfpo5EbK
	 saj+1uYlOXt4lG+LqzYcRleBBUU7g6R6lFcUqzRTGlgI7ddbkY2R25LLaqocyKazPAbnf
	 niXCaZvEjL2q1+te0lqGdDUF66MZfm3nwdebi+g3sOjY5SMNjI1d4JJad5Xkn/py35FYl
	 yTllRx0TsPL1e12bd7CZtw2DgY+LhPljzFHAvAIjMQBu4qjqduk3bggsujujKDgewAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hp000lTw;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328C0606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 04:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 328C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hp000lTw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796705410; x=1828241410;
  h=date:from:to:cc:subject:message-id;
  bh=qaAYYK/t93Fi8fCNVl9NKbAgv3y45iJS8LAuvtNjkLY=;
  b=hp000lTw2aHgGMHdpC3nqgu0/iCz5mDeLr+2Rw8Pzo0yayzSls+PWR5m
   AdE73k6QCkUJROIzclp9Cm50ERFw4SXd8dUa69cAvVBgc72sR2Gmjh1vH
   hHTPuQIU1ejxYJ05YRmQpXM07sdZMGhWlBPNSiAeV4bSYZH/dREB5diq6
   qBCsTfCMqnwmWJ9yUtoJuEy49XHvD8aYFJGh0Pi8kxAbkbl0zuQnW5eh6
   TMlLP0zzB7Y1W1A4Cd+mG1wzI8tsJlRPhWHikCZe6/YaXYJRqJEtKMw2l
   JKiBKAlYf8KxBiCVnTpWnPQzY9ZhWPjEHbv4JcVgAFE33xbz/NrOV3JQ3
   A==;
X-CSE-ConnectionGUID: D5vTlUcyTpG9zsU//pF3eg==
X-CSE-MsgGUID: Lc80RPiGSgGc2Qyk4yaqhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5711284"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5711284"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 20:50:09 -0800
X-CSE-ConnectionGUID: JCx7EEb9RQaqZrtJSPtsjg==
X-CSE-MsgGUID: k2PVEQorROSRr/bexr8zoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16847956"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 07 Dec 2026 20:50:07 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xan9R-000000005mA-2jA1;
	Tue, 08 Dec 2026 04:50:05 +0000
Date: Tue, 08 Dec 2026 05:49:55 +0100
From: kernel test robot <lkp@intel.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: oe-kbuild-all@lists.linux.dev,
 "Kevin Hilman (TI)" <khilman@baylibre.com>,
 Ettore Chimenti <ettore.chimenti@linaro.org>,
 Andreas Kemnade <andreas@kemnade.info>
Subject: [linux-next:master 13024/17698]
 arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0:
 failed to match any schema with compatible: ['ti,omap4-hsmmc']
Message-ID: <20261208054544.p74UEGvW-lkp@intel.com>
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
commit: d71b088dc1d3d5cff0c80a3f1a6f4b02040f0713 [13024/17698] ARM: dts: omap: dm816x: refactor and align MMC node
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261208/20261208054544.p74UEGvW-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208054544.p74UEGvW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208054544.p74UEGvW-lkp@intel.com/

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
