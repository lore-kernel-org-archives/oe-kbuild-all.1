Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465408;
	b=d6PRHtvos821odPQAWWVqUxGGeN68UxyNQLUaQGl/MReYd6W2W/3PzHIvPO6euEsixxl
	 SL03ZBT0XMnz649atbaLdLRuev0BGawAQFyxQsPic3D8DjEjU3zqD75B7+8KZKv2vwGC3
	 /x9dKqhQZIQ3S2bFMdZs6IQm7YHjhMjcDqGFok0yG8BPTx+NYbZW+EmzI2Zac1kqcEh/l
	 VoT4mcsV/LxrUwdFgk0qscLSbGkrdPQNkauRhkSK1zG71HpJkZyGrgFXI+OKroN4pXu9W
	 H5lILNox0MaeBVG/UhBZNXRGgv6LjaPLTZIrZhwmGx8SWu7MWbsIb5WTsAQrvHj2ajQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465408;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HkFSBGF+MOQhAxs5oglP1hIl42Jt7aXu3GWGQ5V3ryw=;
	b=4092gU1/7yXDhDMDHUZBcLPy6ElJAC248+PEaAE8S91b6JHyI4p5AoYvJ8Wz+FPJsGTL
	 YuXR5FduT7/upw6TpcKf+GXnGRRgKjEkWx2L6hBGrcJB0CQyDqvar+QQpLmDb0mPWjYdx
	 BXe1tbJNFcJ+8+S6+UkPg5jtoDGIQ2uKvWRVs8fb/QRaV39JUhoRqJY8LBXq9HW2ytIs4
	 iIOeY3imLtOuWbUh976fQ8UtbT3yml18RRJIPu9C+IrRAVtlM4td7UIn5hldtH1RFEJ3C
	 vt7W+RzCcoYR4lfand5xpDDJnSLy15jY4TkXV+pbUkAzYUrxJFDa3hXqInJW/+7z7EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hDIKonFT;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99218606A31F
	for <oe-kbuild-all@lists.linux.dev>; Mon, 28 Dec 2026 13:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99218606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hDIKonFT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798465408; x=1830001408;
  h=date:from:to:cc:subject:message-id;
  bh=pPjreKMtRlUUGK/+Wgc65yEPah2P2tn90xjtJleKhps=;
  b=hDIKonFTuSBL2aAPSGBPK6fE1AEH9U6sGzHlVvGK45OYTFM9cWbBkJ7B
   bICbvTN2Kp7FUQJX4vyG7r7amG0FQ/DfDvVpd1PfHRx8H6gZePxpxo4mr
   wxK5sf5JKAf9+qAHXE9qowcNfXLGvaI8iw+lEGVXaAYgXbl5sfCqBnSTJ
   kvEH9NtaoT2C9UdhP9BJvQNUIpEC9wGxwV+y/G5lGV6mnd+B5WH0Dvcah
   7LKgAgGcqji4UnQFp3lkiOkSOEgDhc70nApl5y9+pa2C0EoNgDIk0fcKy
   gJoQ/UFgpLhzX2d2jGyFbEo92od/EyCD3g1bBWJPPiQIcPGIJmO3uqelf
   A==;
X-CSE-ConnectionGUID: S9UakHMwS9GNENrfX92eNg==
X-CSE-MsgGUID: d56EyhSkR6+fRC17vYH/Wg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="340478"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="340478"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 05:43:27 -0800
X-CSE-ConnectionGUID: OQ7ezyl+RGmACrQtx+Qwpg==
X-CSE-MsgGUID: EndI90IWSWuJg2JIx1ap9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="21883331"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 28 Dec 2026 05:43:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiB0T-000000003k3-37nr;
	Mon, 28 Dec 2026 13:43:21 +0000
Date: Mon, 28 Dec 2026 14:43:16 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-main 78/200]
 arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb:
 wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object',
 'integer', 'array', 'boolean', 'null'
Message-ID: <20261228144231.wBAGNXZl-lkp@intel.com>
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
commit: 8dff6a4a737d48a33e3f2d89520ac9a04d324582 [78/200] arm64: dts: mediatek: apply bpi-r4 nopcie2 overlay
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261228/20261228144231.wBAGNXZl-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228144231.wBAGNXZl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261228144231.wBAGNXZl-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: syscon@10060000 (mediatek,mt7988-sgmiisys0): 'resets' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: syscon@10060000 (mediatek,mt7988-sgmiisys0): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): 'resets' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: pcs@10080000 (mediatek,mt7988-usxgmiisys): '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,usxgmii.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: pcs@10081000 (mediatek,mt7988-usxgmiisys): '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,usxgmii.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[38], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00)' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00*' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00+' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[44], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00.' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15014000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region: [[49], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x003' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x004' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x005' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): 'clock-names' is a required property
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: /soc/syscon@153e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: /soc/syscon@15194000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: /soc/syscon@15294000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-nopcie2.dtb: /soc/syscon@15394000: failed to match any schema with compatible: ['mediatek,mt7988-wo-cpuboot', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
