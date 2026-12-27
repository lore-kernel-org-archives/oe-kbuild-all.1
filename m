Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798345486;
	b=xdemHL+ofAOAiI47hY+DS8BvCEBY9Q5ul5vHubpDzXI0tgMCLyB3G1QHdz96SQxxMiOb
	 GHsddw93plzHXX7vnK+9PBI9XSRQggN6BQgwEw2UMZRDIbfuuxV159Q9VuGuJoEPFGh+1
	 wHJnCP7nSguYXsWAjHzA9Pf4egvPNsOYxh3ZYGffT8WpHfcvFQjA2davox05P2c5mOz4E
	 z1GNuHnBSQnoC9AEPA7KncbK35tkmEBaBK47WANaWREKVkJNJQbsbA7IiKEajh1o/13pu
	 d2AxM9DeBN7JuYb1RIHjkUdvbbhhfBviCzyFpyh4UXdgqXMclO+yKq4WZ2VjetCSiBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798345486;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NML0Zi5vM1GunkpFaqOe5/tdT6tuaw9sRNqFfS2mp1A=;
	b=Bn6nGqTjHGI4o1EJHG2FZGmmjYX6Z4mVHnwBQmI8rl4GasTV0uyeKrihoaTH5hNiA61V
	 /PjwOrnJgstlvYcTouHs5o3UzQ8JwA4WZ3XDwGCV9p1ihNF/6MB/7EyqeSa+240PcIFOo
	 TwsdJV4nRcW14m4wPduotEoEftrNOFgY1v8iS33+zOi/K6D3t20jxV+UrkPP/WTNWNNnF
	 IuUi42nTvqOHhIyd+cyd0zM1UPeALJbVIoLluF3swjQHy02MMmmC6APy5ga+Rp7jQ3lAh
	 1tg+SwTdvVM1wY5wZSEh1ocQigfrkC2KA5RVE89XWF7bztzUltmGkLPYGnTiqyhZXww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dd4ok5fM;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37EE2606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sun, 27 Dec 2026 04:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37EE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dd4ok5fM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798345486; x=1829881486;
  h=date:from:to:cc:subject:message-id;
  bh=NML0Zi5vM1GunkpFaqOe5/tdT6tuaw9sRNqFfS2mp1A=;
  b=dd4ok5fMtNCHaJa4fHseWU8SOHah1gYMMP9wiEJnLo9kCl41d/HGDT2Y
   2LZxi6nPULDPrsQxnmhU8jwSvTCq2h/yJPrhPVJX0v2fo2HEaI5e1Hp9N
   oK09uPFqBWCrpUmeLx9eJqyssIUCC7mELW1fidncIbhQIDAYBZmeaH3Hi
   OTxLYYJAHnuOb8nlOS6dRV4tklmSKPUK2RoQXahK0KHH+rD4NuCsLtpGT
   5M1hPRrk9pivZvOHCDEmYxyyEtwQCQ3knjVctQ+MTTWTO+PH5+/ivEqVK
   qiHsccURMvSWg0gHucPKWx+IFLTlKNRbQVwVUpAbegWmhCkHE5eXLaEl+
   Q==;
X-CSE-ConnectionGUID: xxl1n+iLTJ6Zuryp5BzGGw==
X-CSE-MsgGUID: qr56q7hOT+KEMwjpukMkBA==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="6933367"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="6933367"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 20:24:45 -0800
X-CSE-ConnectionGUID: QLDYy9UXT+y7zcPFMwAHlg==
X-CSE-MsgGUID: OapVFHlmTDeGRDlCy8fIiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="20135918"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 26 Dec 2026 20:24:43 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhfoG-000000003FH-1TEQ;
	Sun, 27 Dec 2026 04:24:40 +0000
Date: Sun, 27 Dec 2026 05:24:05 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-main 71/200]
 arch/arm64/boot/dts/mediatek/mt7986a-acelink-ew-7886cax.dtb:
 ethernet@15100000 (mediatek,mt7986-eth): mediatek,wed: [[29], [30]] is too
 short
Message-ID: <20261227051638.MFxC2Gfh-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-main
head:   8957fcb91df8ea0383e0876a0f450552fea3c0e0
commit: c81aabba0f1ab6d5a0fdcd6268f9ab14afad729c [71/200] arm64: dts: mediatek: mt7988a: port WED, crypto and rng nodes from 7.3-main
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261227/20261227051638.MFxC2Gfh-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261227/20261227051638.MFxC2Gfh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261227051638.MFxC2Gfh-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/mediatek/mt7986a-acelink-ew-7886cax.dtb: ethernet@15100000 (mediatek,mt7986-eth): mediatek,wed: [[29], [30]] is too short
   	from schema $id: http://devicetree.org/schemas/net/mediatek,net.yaml
--
>> arch/arm64/boot/dts/mediatek/mt7986a-bananapi-bpi-r3.dtb: ethernet@15100000 (mediatek,mt7986-eth): mediatek,wed: [[40], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/net/mediatek,net.yaml
--
>> arch/arm64/boot/dts/mediatek/mt7986a-bananapi-bpi-r3-mini.dtb: ethernet@15100000 (mediatek,mt7986-eth): mediatek,wed: [[39], [40]] is too short
   	from schema $id: http://devicetree.org/schemas/net/mediatek,net.yaml
--
   arch/arm64/boot/dts/mediatek/mt7986a-bananapi-bpi-r3-emmc-nand.dtb: flash@0 (spi-nand): Unevaluated properties are not allowed ('spi-rx-buswidth', 'spi-tx-buswidth' were unexpected)
   	from schema $id: http://devicetree.org/schemas/mtd/spi-nand.yaml
   arch/arm64/boot/dts/mediatek/mt7986a-bananapi-bpi-r3-emmc-nand.dtb: flash@0 (spi-nand): spi-rx-buswidth: b'\x00\x00\x00\x04' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7986a-bananapi-bpi-r3-emmc-nand.dtb: flash@0 (spi-nand): spi-tx-buswidth: b'\x00\x00\x00\x04' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7986a-bananapi-bpi-r3-emmc-nand.dtb: ethernet@15100000 (mediatek,mt7986-eth): mediatek,wed: [[40], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/net/mediatek,net.yaml
--
>> arch/arm64/boot/dts/mediatek/mt7986a-bananapi-bpi-r3-emmc-nor.dtb: ethernet@15100000 (mediatek,mt7986-eth): mediatek,wed: [[40], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/net/mediatek,net.yaml
--
   arch/arm64/boot/dts/mediatek/mt7986a-bananapi-bpi-r3-sd-nand.dtb: flash@0 (spi-nand): Unevaluated properties are not allowed ('spi-rx-buswidth', 'spi-tx-buswidth' were unexpected)
   	from schema $id: http://devicetree.org/schemas/mtd/spi-nand.yaml
   arch/arm64/boot/dts/mediatek/mt7986a-bananapi-bpi-r3-sd-nand.dtb: flash@0 (spi-nand): spi-rx-buswidth: b'\x00\x00\x00\x04' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7986a-bananapi-bpi-r3-sd-nand.dtb: flash@0 (spi-nand): spi-tx-buswidth: b'\x00\x00\x00\x04' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7986a-bananapi-bpi-r3-sd-nand.dtb: ethernet@15100000 (mediatek,mt7986-eth): mediatek,wed: [[40], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/net/mediatek,net.yaml
--
>> arch/arm64/boot/dts/mediatek/mt7986a-bananapi-bpi-r3-sd-nor.dtb: ethernet@15100000 (mediatek,mt7986-eth): mediatek,wed: [[40], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/net/mediatek,net.yaml
--
>> arch/arm64/boot/dts/mediatek/mt7986a-rfb.dtb: ethernet@15100000 (mediatek,mt7986-eth): mediatek,wed: [[38], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/net/mediatek,net.yaml
--
>> arch/arm64/boot/dts/mediatek/mt7986b-rfb.dtb: ethernet@15100000 (mediatek,mt7986-eth): mediatek,wed: [[31], [32]] is too short
   	from schema $id: http://devicetree.org/schemas/net/mediatek,net.yaml
--
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[33], [34]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00$' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00%' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00&' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[39], [34]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00)' is not of type 'object', 'integer', 'array', 'boolean', 'null'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00.' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: /soc/syscon@153e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: /soc/syscon@15194000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: /soc/syscon@15294000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: /soc/syscon@15394000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
--
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[33], [34]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00$' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00%' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00&' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[39], [34]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00)' is not of type 'object', 'integer', 'array', 'boolean', 'null'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00.' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: /soc/syscon@153e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: /soc/syscon@15194000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: /soc/syscon@15294000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: /soc/syscon@15394000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
--
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: pcie-2-hog: 'oneOf' conditional failed, one must be fixed:
   	'input' is a required property
   	'output-high' is a required property
   	'output-low' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-hog.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: pcie-3-hog: 'oneOf' conditional failed, one must be fixed:
   	'input' is a required property
   	'output-high' is a required property
   	'output-low' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-hog.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[34], [35]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00%' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00&' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b"\x00\x00\x00'" is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[40], [35]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00*' is not of type 'object', 'integer', 'array', 'boolean', 'null'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x001' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): 'clock-names' is a required property
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: /soc/syscon@153e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: /soc/syscon@15194000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: /soc/syscon@15294000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: /soc/syscon@15394000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
--
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: pcie-2-hog: 'oneOf' conditional failed, one must be fixed:
   	'input' is a required property
   	'output-high' is a required property
   	'output-low' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-hog.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: pcie-3-hog: 'oneOf' conditional failed, one must be fixed:
   	'input' is a required property
   	'output-high' is a required property
   	'output-low' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-hog.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[34], [35]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00%' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00&' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b"\x00\x00\x00'" is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[40], [35]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00*' is not of type 'object', 'integer', 'array', 'boolean', 'null'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x001' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): 'clock-names' is a required property
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: /soc/syscon@153e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: /soc/syscon@15194000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: /soc/syscon@15294000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: /soc/syscon@15394000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
--
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[33], [34]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00$' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00%' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00&' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[39], [34]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00)' is not of type 'object', 'integer', 'array', 'boolean', 'null'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00.' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: /soc/syscon@153e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: /soc/syscon@15194000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: /soc/syscon@15294000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: /soc/syscon@15394000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
--
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[33], [34]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00$' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00%' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00&' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[39], [34]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00)' is not of type 'object', 'integer', 'array', 'boolean', 'null'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00.' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: /soc/syscon@153e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: /soc/syscon@15194000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: /soc/syscon@15294000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: /soc/syscon@15394000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
--
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[33], [34]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00$' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00%' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00&' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[39], [34]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00)' is not of type 'object', 'integer', 'array', 'boolean', 'null'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00.' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: /soc/syscon@153e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: /soc/syscon@15194000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: /soc/syscon@15294000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: /soc/syscon@15394000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
--
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[33], [34]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00$' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00%' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00&' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[39], [34]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00)' is not of type 'object', 'integer', 'array', 'boolean', 'null'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00.' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: /soc/syscon@153e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: /soc/syscon@15194000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: /soc/syscon@15294000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: /soc/syscon@15394000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
--
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[34], [35]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00%' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00&' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b"\x00\x00\x00'" is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[40], [35]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00*' is not of type 'object', 'integer', 'array', 'boolean', 'null'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x001' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): 'clock-names' is a required property
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: /soc/syscon@153e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: /soc/syscon@15194000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: /soc/syscon@15294000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: /soc/syscon@15394000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
--
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[34], [35]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00%' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00&' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b"\x00\x00\x00'" is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[40], [35]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00*' is not of type 'object', 'integer', 'array', 'boolean', 'null'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x001' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): 'clock-names' is a required property
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: /soc/syscon@153e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: /soc/syscon@15194000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: /soc/syscon@15294000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: /soc/syscon@15394000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
--
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-hog.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[34], [35]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00%' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00&' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b"\x00\x00\x00'" is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[40], [35]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00*' is not of type 'object', 'integer', 'array', 'boolean', 'null'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x001' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): 'clock-names' is a required property
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: /soc/syscon@153e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: /soc/syscon@15194000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: /soc/syscon@15294000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: /soc/syscon@15394000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
--
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-hog.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[34], [35]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00%' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00&' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b"\x00\x00\x00'" is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[40], [35]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00*' is not of type 'object', 'integer', 'array', 'boolean', 'null'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x001' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): 'clock-names' is a required property
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: /soc/syscon@153e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: /soc/syscon@15194000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: /soc/syscon@15294000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: /soc/syscon@15394000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
