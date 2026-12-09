Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860688;
	b=hTL/EsL9eTGgOseN5sL6rxyaEePmWKM5ZJpGnhKR3i3biZ+b7X06qMF3tok9gd/MZK7B
	 1fE9EyKTzu1t16mYKgis0/hP7D5h6hTEettRu2nKwqBMqUF13bdKaiFLcW0f5Ri2KgV8y
	 eA3PlxDqbma6uiDSv/IsUUKclNuyRGfRHfEr8BZLlrEuHEMxnOI+ntV9eDxhq7H7FRD8p
	 5AI1o1TJT3ucFc/KOIqVyxPPOtLPYRQ8qmzunRh5eM2FtRcVPE3kqvSWElaJOd74H7Yz+
	 /A7HelZugvUEGi4pfnsDNo7uVrOkDkv7s3P8wZhLt2tVA+r4E5nkYP0dgFYtmteVNSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860688;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=SXl1ipgWAqFhyX/p3uQkltQQhVG4YYbtbwE0x5pM6rA=;
	b=j4JW86VOCjrr1VdIZcYsoXMd++OoD43tNUKq2VoShUArxSmIapqKCllgUT3Sqi/D1dAX
	 tAwAcXh0v/SSP0jh5+mqs0FIFfMPh99PBqh82lntspY6D8RWe5z8OiweR3U2tliy91sug
	 5o7xd9W6AyHWI+jgxFm8qP2yCStzwPExU5TaUH/1Y94FoHzOtkVO7Ahq68ApZnIB61TdH
	 CInLktCRkE8VL0P6EeJOa9/tU9wXlnPyfgc84h47beKmgXLj619qLeHo0y1ei2vvh9SKw
	 h4epWlPXu0gpJQ0XOkI//VsYF1V+S6dK9zj/rwqtdqGGVX/00YzCzSRJ2mgZu55TLiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cn7fFiMu;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8484F606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 23:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8484F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cn7fFiMu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796860688; x=1828396688;
  h=date:from:to:cc:subject:message-id;
  bh=D7yXDplztl/UFn0uNAxPug/tl0hQX4pCeM7nmfW8laE=;
  b=Cn7fFiMuMc9lUvFZ9XkzEIRDzlU+hcRhHwrDsewzjict4qgP0tLk4O/m
   LnbPTfYQzcWKHIPFUUSKTDWeHCZfawcYiMWez9r08KxVqWtq65pVoC3kQ
   MS9BvnwkazwhvMINBD7KR/KO9XPlLFZT2W5fK6fzROKtrfGzMxpWguGst
   1w4vBsg0AWxlT0Res5QKKAOlMURp9Ch/WGQO5mgoJeZ8yM1Yro/yoV6kM
   1J7kRh+WEXNU+gW8D/Zm1o9JEe2vb+o+BBqsicy+47sEwQPrQXEeLHE1J
   S8ak7wl4RdnXjtUUAvlfoxI+k07l/nUBNlTdOC+TNNAnWZx/iiazpZphH
   g==;
X-CSE-ConnectionGUID: JoxsHN/+QF2DeJEeLPcUDw==
X-CSE-MsgGUID: v0Rqupb7RZeshbmt3yU8Dw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="89429"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="89429"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 15:58:07 -0800
X-CSE-ConnectionGUID: Bg+1oEzJSw+W1lqolN/jOQ==
X-CSE-MsgGUID: 56RcFsduQZWXiGTkHu1gHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15242094"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 09 Dec 2026 15:58:05 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbRXu-000000001O3-3Fv3;
	Wed, 09 Dec 2026 23:58:02 +0000
Date: Thu, 10 Dec 2026 00:57:39 +0100
From: kernel test robot <lkp@intel.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: oe-kbuild-all@lists.linux.dev,
 "Kevin Hilman (TI)" <khilman@baylibre.com>,
 Ettore Chimenti <ettore.chimenti@linaro.org>,
 Andreas Kemnade <andreas@kemnade.info>
Subject: [linux-next:master 12632/19187]
 arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0:
 failed to match any schema with compatible: ['ti,omap4-hsmmc']
Message-ID: <20261210005407.eYs2NCZJ-lkp@intel.com>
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
head:   15908e5a31434d8e401f705a065ad534c8a6b22a
commit: d71b088dc1d3d5cff0c80a3f1a6f4b02040f0713 [12632/19187] ARM: dts: omap: dm816x: refactor and align MMC node
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210005407.eYs2NCZJ-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210005407.eYs2NCZJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210005407.eYs2NCZJ-lkp@intel.com/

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
