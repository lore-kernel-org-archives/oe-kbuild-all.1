Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144283;
	b=3f2yQNyBA3QuTYq58QgsbaSiKENca1rZbgfRLF5xY+K0GmaD4sz6lBfVcMN7qCFdvXTm
	 8TlJZfqZmJ4279lLQ7lTbndTF97/dgG3dz6+TM/K/xZWUA84eFp/OBVBZZrmBdUq6Jr/N
	 VSWcHe0Qsio0kj5fxj2AGa9u1rliocfC8lYWVjYHw73BRbq3fUkRme/QEW7t/YPM8vrtf
	 /FpPfSaMf47egoHVeU0exbOXoWMy8GXaNgwvvl+U5cpXGNEg5JJIProjF59TpUwl7gsP0
	 f+nU+2YnXaV60P8qeaIOkY6xseyaDixGq/mzdpp0i4ZnkXR5CyD9rCyFNVqVuSM4Tpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144283;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=1IAVozAL41U90dGq801NAbKBYJtlQger8iIbDmnTKAc=;
	b=YmnGfNlfZaNqOjoh2btBhcHzX/tMcTuAIxIQXO/Xj0m9xP78wfuZJvKDVbMLozPJkoXl
	 3Xo5pfX2/Z4dCuh1dIyCvm0gIxSXnqol9j86Ynv09deSv7bcQL2Ihwmfk9m3oHOD2ANnb
	 vp7LgqroL/IJBuybWpFrAWSpjdxQvHoqAs0dyl2ssL4tWslheL8BzbsFWj1r2zEhRBcQk
	 UdBYB3hlxfLOxVmqxB7/Fc4qMHCbz1Q6fqy0ARp71j6FyiFIqbXrH5AJ1sv8couFMqkJ3
	 MmA4SWRWnLIYFICnNoiOPwvJ3190LDjft93IiL4MZ+LQpQM28iMwtXj+MZ5gJ22v8RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zs7Zad1f;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515D8606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 06:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 515D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zs7Zad1f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797144281; x=1828680281;
  h=date:from:to:cc:subject:message-id;
  bh=1IAVozAL41U90dGq801NAbKBYJtlQger8iIbDmnTKAc=;
  b=Zs7Zad1fx2k/pIpa0WXVy6Im89YvXV1qbLJ9apT6ymJDpPkxmZVuQuj1
   iIuyvK0XH6niUVECHsSuV6JDfrz7edbU0gGucOER6Zrj81AmdV1V72/pB
   MQlafwlAVVr+Nw7ox7fFR5rSsmaRxvc3Y1mTiqpcwSQ/x2HMmwtceiwHP
   8Au6vKeU82YbaMmrP0pl64zErN38Y/6Sln3HPvWW3lhu3Fxo9UZn+PWBF
   cqY8K7jR1njLjUT62R/XODrQWp7kC6s26nNMrfUqb29/ekp1oO5fKhQqx
   2zC3qcGRd/hF51y/i8YtHnPUejTXBnebD0K3W6NA0286iNka+nub3vujr
   g==;
X-CSE-ConnectionGUID: SJFQ7tx8QLyXpYTz30pCaQ==
X-CSE-MsgGUID: O1ZvSQrKRuWM23f/I2B4kg==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6091919"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6091919"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 22:44:41 -0800
X-CSE-ConnectionGUID: KbYoEMDlQTahSI9Dg6KaSg==
X-CSE-MsgGUID: qMPn4dJpQrCQmzKWvA4GEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16327217"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 12 Dec 2026 22:44:39 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcdK0-000000002NZ-2Yvv;
	Sun, 13 Dec 2026 06:44:36 +0000
Date: Sun, 13 Dec 2026 07:43:58 +0100
From: kernel test robot <lkp@intel.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: oe-kbuild-all@lists.linux.dev,
 "Kevin Hilman (TI)" <khilman@baylibre.com>,
 Ettore Chimenti <ettore.chimenti@linaro.org>,
 Andreas Kemnade <andreas@kemnade.info>
Subject: [linux-next:master 12382/20321]
 arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0:
 failed to match any schema with compatible: ['ti,omap4-hsmmc']
Message-ID: <20261213073633.Z9UWPmBc-lkp@intel.com>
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
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261213/20261213073633.Z9UWPmBc-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213073633.Z9UWPmBc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213073633.Z9UWPmBc-lkp@intel.com/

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
