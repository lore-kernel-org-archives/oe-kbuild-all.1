Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410183;
	b=KvDn4F6MVIJJ7Kkf1j5Vo/szuHDgIFkO+t/55EkAHY/bvo5us/db6dFZjyobIKxJK8kj
	 Su9aFX5k5fRMOcm6YrSN6YWjFCU1sKBvaiGdf7fmxU4nUkwOmqDK6aM6MhWm6i0HK2CjP
	 EolrOdRv+niQ/jHZPIsdnjTmg7tLj7N0YvW3RmMrYdDx26AKKcWdAYFLdTm/cs9g7w3K8
	 zXMzrmiW4zs8ksTdDmdNdZgAPc+pd6FNNPTBy6reTlOZOHP5nBq2HVMFqgDrRGpmSG7p6
	 IAUgSGIVIHjqKfXn5vdGlJNzVw0jiSbQpC7he2tWpxFJ/O1SW43BD5i8hFyC/ZqRb8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410183;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jobjAMK2jsBKmCYFvc7Spl8vqTtcd0DEVGDF3BzVwXc=;
	b=GqANPXvrzt2iJoYKnj+Ha+9wQciNb0SU3pJbpPRf4nLZTtSScO4cNmzYdy8oqBv/HRW1
	 Wli/HIwPB+/x1azY4kSnE2e7OX4C5tUqB81yXqJmDS3V4LSaHo7l3vNrQMsi4AOCUBQ4A
	 qF3w0P6Ktb65uF59l9yn6pJxoqhipFcMX087BuoVJ5seK4ioeylixY6auU20OyLXlk7XS
	 Peb+8mnSqWblYsgygHHttB4Wc9mYBoMNhuhq9MPkGFYDSgxbHNXgQ2l+OlrKToIwgVP94
	 SJH6U6YMazkiCadwFeyXDGb4+9r8LgrR5M2iCZcCwcmPt3W6Lckvkdc1xhlHyyr6yUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Is/AcAiZ";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1111606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sun, 27 Dec 2026 22:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1111606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Is/AcAiZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798410182; x=1829946182;
  h=date:from:to:cc:subject:message-id;
  bh=jobjAMK2jsBKmCYFvc7Spl8vqTtcd0DEVGDF3BzVwXc=;
  b=Is/AcAiZQgG5Jl2JpvwfafIMqnw2/FaiAPuGly4mMfp23d7ZGnZqVe0S
   iCV70uSsYRNGsxgdK8xxK8pXnj/uY47HQpHT9/tIhyp74y5zuYyb0kGeQ
   6bdjk5vyHpJlNKIVdLJNte41OESvARPitImH9FUrN0x4cZC/CvoS/ULVa
   jddQ1bZxZ2q5DT96pw9dKhFvfFBccm+ep2LHpOjnD5h+giy/j5iymeFU7
   JesOwdQsS/7MH46H416FFXjuhQnulLzpNXGrGA6aq51WV7OtaAGSADm6J
   Zyh6iJMK7CKGZVfVNT1jUY8owY9Uvc3BhgqXhelJeRg17C7kEMjJc9dE0
   w==;
X-CSE-ConnectionGUID: LNPMlE8WTgiwxXG+/sL/mQ==
X-CSE-MsgGUID: ZpF4u/u0QL6R/kItlCXqLw==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7317546"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7317546"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 14:23:02 -0800
X-CSE-ConnectionGUID: TaAD47DiTvSp7FbTLVsMVQ==
X-CSE-MsgGUID: n5bvlIdsRlGw2p9jJ4/6EQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="19817135"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 27 Dec 2026 14:22:59 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhwdl-000000003Up-1ZE3;
	Sun, 27 Dec 2026 22:22:57 +0000
Date: Sun, 27 Dec 2026 23:22:42 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-main 72/200]
 arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000
 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00)' is not of type
 'object', 'integer', 'array', 'boolean', 'null'
Message-ID: <20261227231406.75LXk13b-lkp@intel.com>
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
commit: a9b12714c1779ce319b669c5f523068a75bf5bcc [72/200] arm64: dts: mt7988: re-add sgmiisys
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261227/20261227231406.75LXk13b-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261227/20261227231406.75LXk13b-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261227231406.75LXk13b-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[38], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00)' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00*' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00+' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[44], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00.' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15014000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region: [[49], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x003' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x004' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x005' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): 'clock-names' is a required property
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-4e.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[38], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00)' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00*' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00+' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[44], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00.' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15014000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region: [[49], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x003' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x004' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x005' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): 'clock-names' is a required property
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[38], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00)' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00*' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00+' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[44], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00.' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region: [[49], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x003' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x004' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x005' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): 'clock-names' is a required property
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[38], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00)' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00*' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00+' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[44], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00.' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15014000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region: [[49], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x003' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x004' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x005' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): 'clock-names' is a required property
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[38], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00)' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00*' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00+' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[44], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00.' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15014000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region: [[49], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x003' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x004' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x005' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): 'clock-names' is a required property
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15010000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region: [[38], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15010000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00)' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00*' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00+' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[44], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x00.' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x00/' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15014000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region: [[49], [39]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x003' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x004' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x005' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): 'clock-names' is a required property
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
