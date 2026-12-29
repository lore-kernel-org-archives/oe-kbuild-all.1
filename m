Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520331;
	b=3C5QYmRuCOIp6PgR7gqa6dxnxOncI7sPwLkWZTTWDK7SDQ/BPb0fwSX4eMh2WBhP2q0R
	 fQ1jRAaU6KMuTrE2JqVWQZ8zdnQHUVfS7q7vO3RzdjEw9g7xWPKHdJp3BFViiKLQObxDz
	 eOPtgbPEP0PPBYuCesXpSxEQWi4qaLmw9WpeYTVW9r+qglXAzTiCvJaF0rYgErl/S2MEh
	 DhZAX7EE+kBjw4TCn0+uZqgcdz/DQzdZfmav/gsHofMJpazGL9u00PHIguUZaEsU5AK6v
	 2KKeW8TEZi3/DWw/1PRKjNTY8w+DF5Z0Fo1TtSL8k7wXzdQZPDQ9PmTMVrklmFNfiTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520331;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CHE6G4vp5Uf/vG7aDTL7HQPorADHqGJ6ifNRrvgHPMw=;
	b=p0Lu64xBpKBcMRULvbHbi2jUA7I46uP4Cm/s26iWzsAsjSPTOGplEgRZ0pCH8KUEPgTc
	 PEY/E3C0oG3CE4/1YhdX3R7+nTgZ3KklXCyxa6/Gu8MQ8XQikKnTF8yaG9Dtp9uZsVCbL
	 qc90jJ8zMly7A3X9H2Y6hdIBB163HhjGGpbRd+SjkyUtcu2fsCQ7WQqybBYFPM+mk9JS+
	 TyX+okzW0mHVxMnnsdMX5Ay/QA85wLqLevLBDmbq/gYcpibwTNG9WwX/EbmYyPMXcEsY3
	 AlRHdhs08sBTqN0gB/u6PA4uU+GomHgXdM8F/LLd0ifGROv1pfCHZJ8d2ZhPmjWu6Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DmiKqZ+k;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0944606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 04:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0944606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DmiKqZ+k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798520330; x=1830056330;
  h=date:from:to:cc:subject:message-id;
  bh=CHE6G4vp5Uf/vG7aDTL7HQPorADHqGJ6ifNRrvgHPMw=;
  b=DmiKqZ+kzCoLA/UST6UbwCis6eQByrlR6TblM81co9QcZqbAr8rATlh2
   SQmE5KT8XOxHnWRZSIEKZL/PXnhIEZhchTmioAtHR86BZuR7o02zxxiIB
   l0ICpr4hT42akhrBs5yr2vtJqVAPiWRnhjTNWtGN7IWf02WVYP0xXMYuC
   33zdnf9SVYaATnPdH3S4daPfnHO8M/QV8qZt3mSILNDVZL61/RHdod25x
   L6AScN60xiJCP+XE8MG7bJIX1yXMkwl2Gvs3aIQPlbLaY5KpHwC/Junbn
   M6xCkXfd8CHx9GXgZZI2gl7a2MAQ4g0noKPKXJD1AbUTqKXOra5LXc5eA
   A==;
X-CSE-ConnectionGUID: fDn2ijO9SpWLwZQ8TeUtzw==
X-CSE-MsgGUID: dur7R3xeSda72aAaPY/lQw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7338349"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7338349"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 20:58:48 -0800
X-CSE-ConnectionGUID: 0Jtt2rn+SdixYLEzQn5+SQ==
X-CSE-MsgGUID: 5fqIMLTfS8mQ/DxiEwy0dg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20068809"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 28 Dec 2026 20:58:46 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiPIK-00000000447-0r4n;
	Tue, 29 Dec 2026 04:58:44 +0000
Date: Tue, 29 Dec 2026 05:58:14 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-main 87/201]
 arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: pinctrl@1001f000
 (mediatek,mt7988-pinctrl): uart2-3-lite-pins:mux:groups:0: 'uart2_3_lite' is
 not one of ['net_wo0_uart_txd_0', 'net_wo0_uart_txd_1', 'net_wo1_uart_txd_0',
 'net_wo1_uart_txd_1', 'ne...
Message-ID: <20261229054855.lHmPYrhN-lkp@intel.com>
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
head:   0fcd424d4441060c601e6c71208648dc17fe9892
commit: 5b58221ed3365d21f068370241be7b219b4082be [87/201] arm64: dts: r4pro: add serial 1+2
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261229/20261229054855.lHmPYrhN-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229054855.lHmPYrhN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229054855.lHmPYrhN-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: pinctrl@1001f000 (mediatek,mt7988-pinctrl): uart2-3-lite-pins:mux:groups:0: 'uart2_3_lite' is not one of ['net_wo0_uart_txd_0', 'net_wo0_uart_txd_1', 'net_wo1_uart_txd_0', 'net_wo1_uart_txd_1', 'net_wo2_uart_txd_0', 'net_wo2_uart_txd_1', 'tops_uart0_0', 'tops_uart0_1', 'tops_uart0_2', 'tops_uart1_0', 'tops_uart1_1', 'tops_uart1_2', 'uart0', 'uart1_0', 'uart1_1', 'uart1_2', 'uart1_2_lite', 'uart2', 'uart2_0', 'uart2_1', 'uart2_3']
   	from schema $id: http://devicetree.org/schemas/pinctrl/mediatek,mt7988-pinctrl.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: syscon@10060000 (mediatek,mt7988-sgmiisys0): 'resets' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: syscon@10060000 (mediatek,mt7988-sgmiisys0): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): 'resets' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: pcs@10080000 (mediatek,mt7988-usxgmiisys): '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00-' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[46], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x001' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x002' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15014000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region: [[51], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x005' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x006' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x007' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: pinctrl@1001f000 (mediatek,mt7988-pinctrl): uart2-3-lite-pins:mux:groups:0: 'uart2_3_lite' is not one of ['net_wo0_uart_txd_0', 'net_wo0_uart_txd_1', 'net_wo1_uart_txd_0', 'net_wo1_uart_txd_1', 'net_wo2_uart_txd_0', 'net_wo2_uart_txd_1', 'tops_uart0_0', 'tops_uart0_1', 'tops_uart0_2', 'tops_uart1_0', 'tops_uart1_1', 'tops_uart1_2', 'uart0', 'uart1_0', 'uart1_1', 'uart1_2', 'uart1_2_lite', 'uart2', 'uart2_0', 'uart2_1', 'uart2_3']
   	from schema $id: http://devicetree.org/schemas/pinctrl/mediatek,mt7988-pinctrl.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: syscon@10060000 (mediatek,mt7988-sgmiisys0): 'resets' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: syscon@10060000 (mediatek,mt7988-sgmiisys0): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): 'resets' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: pcs@10080000 (mediatek,mt7988-usxgmiisys): '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00-' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[46], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x001' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x002' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15014000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region: [[51], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x005' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x006' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x007' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: pinctrl@1001f000 (mediatek,mt7988-pinctrl): uart2-3-lite-pins:mux:groups:0: 'uart2_3_lite' is not one of ['net_wo0_uart_txd_0', 'net_wo0_uart_txd_1', 'net_wo1_uart_txd_0', 'net_wo1_uart_txd_1', 'net_wo2_uart_txd_0', 'net_wo2_uart_txd_1', 'tops_uart0_0', 'tops_uart0_1', 'tops_uart0_2', 'tops_uart1_0', 'tops_uart1_1', 'tops_uart1_2', 'uart0', 'uart1_0', 'uart1_1', 'uart1_2', 'uart1_2_lite', 'uart2', 'uart2_0', 'uart2_1', 'uart2_3']
   	from schema $id: http://devicetree.org/schemas/pinctrl/mediatek,mt7988-pinctrl.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: syscon@10060000 (mediatek,mt7988-sgmiisys0): 'resets' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: syscon@10060000 (mediatek,mt7988-sgmiisys0): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): 'resets' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: pcs@10080000 (mediatek,mt7988-usxgmiisys): '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00-' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[46], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x001' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x002' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region: [[51], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x005' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x006' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x007' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-emmc.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: pinctrl@1001f000 (mediatek,mt7988-pinctrl): uart2-3-lite-pins:mux:groups:0: 'uart2_3_lite' is not one of ['net_wo0_uart_txd_0', 'net_wo0_uart_txd_1', 'net_wo1_uart_txd_0', 'net_wo1_uart_txd_1', 'net_wo2_uart_txd_0', 'net_wo2_uart_txd_1', 'tops_uart0_0', 'tops_uart0_1', 'tops_uart0_2', 'tops_uart1_0', 'tops_uart1_1', 'tops_uart1_2', 'uart0', 'uart1_0', 'uart1_1', 'uart1_2', 'uart1_2_lite', 'uart2', 'uart2_0', 'uart2_1', 'uart2_3']
   	from schema $id: http://devicetree.org/schemas/pinctrl/mediatek,mt7988-pinctrl.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: syscon@10060000 (mediatek,mt7988-sgmiisys0): 'resets' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: syscon@10060000 (mediatek,mt7988-sgmiisys0): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): 'resets' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: pcs@10080000 (mediatek,mt7988-usxgmiisys): '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00-' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[46], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x001' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x002' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15014000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region: [[51], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x005' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x006' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x007' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-sd.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: pinctrl@1001f000 (mediatek,mt7988-pinctrl): uart2-3-lite-pins:mux:groups:0: 'uart2_3_lite' is not one of ['net_wo0_uart_txd_0', 'net_wo0_uart_txd_1', 'net_wo1_uart_txd_0', 'net_wo1_uart_txd_1', 'net_wo2_uart_txd_0', 'net_wo2_uart_txd_1', 'tops_uart0_0', 'tops_uart0_1', 'tops_uart0_2', 'tops_uart1_0', 'tops_uart1_1', 'tops_uart1_2', 'uart0', 'uart1_0', 'uart1_1', 'uart1_2', 'uart1_2_lite', 'uart2', 'uart2_0', 'uart2_1', 'uart2_3']
   	from schema $id: http://devicetree.org/schemas/pinctrl/mediatek,mt7988-pinctrl.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: syscon@10060000 (mediatek,mt7988-sgmiisys0): 'resets' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: syscon@10060000 (mediatek,mt7988-sgmiisys0): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): 'resets' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: pcs@10080000 (mediatek,mt7988-usxgmiisys): '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00-' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[46], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x001' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x002' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region: [[51], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x005' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x006' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x007' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-emmc.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wo-data@4f700000: shared: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: pinctrl@1001f000 (mediatek,mt7988-pinctrl): uart2-3-lite-pins:mux:groups:0: 'uart2_3_lite' is not one of ['net_wo0_uart_txd_0', 'net_wo0_uart_txd_1', 'net_wo1_uart_txd_0', 'net_wo1_uart_txd_1', 'net_wo2_uart_txd_0', 'net_wo2_uart_txd_1', 'tops_uart0_0', 'tops_uart0_1', 'tops_uart0_2', 'tops_uart1_0', 'tops_uart1_1', 'tops_uart1_2', 'uart0', 'uart1_0', 'uart1_1', 'uart1_2', 'uart1_2_lite', 'uart2', 'uart2_0', 'uart2_1', 'uart2_3']
   	from schema $id: http://devicetree.org/schemas/pinctrl/mediatek,mt7988-pinctrl.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: syscon@10060000 (mediatek,mt7988-sgmiisys0): 'resets' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: syscon@10060000 (mediatek,mt7988-sgmiisys0): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): 'resets' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: syscon@10070000 (mediatek,mt7988-sgmiisys1): pcs: '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/net/pcs/mediatek,sgmiisys.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: pcs@10080000 (mediatek,mt7988-usxgmiisys): '#pcs-cells', 'phys' do not match any of the regexes: '^pinctrl-[0-9]+$'
--
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15010000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x00-' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15012000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region: [[46], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15012000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x000' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x001' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15012000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x002' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15014000 (mediatek,mt7988-wed): 'mediatek,wo-cpuboot', 'mediatek,wo-dlm', 'mediatek,wo-ilm' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region: [[51], [41]] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names:1: 'wo-ilm' was expected
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15014000 (mediatek,mt7988-wed): memory-region-names: ['wo-emi', 'wo-data'] is too short
   	from schema $id: http://devicetree.org/schemas/arm/mediatek/mediatek,mt7622-wed.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-ilm: b'\x00\x00\x005' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-dlm: b'\x00\x00\x006' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: wed@15014000 (mediatek,mt7988-wed): mediatek,wo-cpuboot: b'\x00\x00\x007' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupt-names: ['ring0', 'ring1', 'ring2', 'ring3'] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: crypto@15600000 (inside-secure,safexcel-eip197b): interrupts: [[0, 214, 4], [0, 215, 4], [0, 216, 4], [0, 217, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/crypto/inside-secure,safexcel.yaml
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: /soc/syscon@151e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: /soc/syscon@152e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: /soc/syscon@153e0000: failed to match any schema with compatible: ['mediatek,mt7988-wo-ilm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: /soc/syscon@151e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']
   arch/arm64/boot/dts/mediatek/mt7988a-bananapi-bpi-r4-2g5-sd.dtb: /soc/syscon@152e8000: failed to match any schema with compatible: ['mediatek,mt7988-wo-dlm', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
