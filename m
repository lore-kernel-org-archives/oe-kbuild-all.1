Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798379;
	b=VljYay9bMGhDuOd7R6+4GuqfLxgrLm1thKEJidVJC6g00oh4rcXBejIonA9zhRdSc6Cv
	 4TJ3IoDpdYGp4bCyvR3EvUc/5GiLbZslZSQp1MYCFzBMmJo1laV2ZgYDen8K/6IdYfXnM
	 ByL0D1tUyJKVQjD4o29bPvh3ZhdT41syKWCjt8zI5K4yWb+2wm1m9Ds/T3VWEN9BOYTZP
	 IFsc0Frc+5izT6IIAHm80AtFh51QrkRXlXbn98zWsleYpWF4XjzCJ+ykdV4Ji6sHpwEDN
	 w+9VqfaF0ay0a/LbJPnyd5mx5lGlW4fSI/SxbTr79AZLPNRS5Ey/l0KskOPaOKTFBBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798379;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gQenu0rrwgfgBGiX2OfZqNbUemYRhqWti57Cx7vUp4M=;
	b=07hi4kNub9JxCo/vzZy6rkuij1oN9dJaSoNEsFlGeaD0Z5QCnSSyWVQ6GG/CuBQXM2qO
	 bF2l2r2ktcEK4MeoKvlZAAFztN2UQUSIfPPMnTJKvrgUIEtLT3OmhNYwsmxy0Y5d+SJyb
	 UqC9li5QHy9rB+KXtBDRdSSJny83Pyoo5M7i7bZ2uaQhjZvvX37ykKtn0ylhAz9kgIzdJ
	 0bNo/gfvHCwHEfW3R5OyJ9CO/Lwi5xASK3k+8oBuyt/oBwwhrW76g9qtHjhWQ4zYXQpOs
	 HF575jFSRUwDNt7EbxaHnK8kj1QiZoaQ07hzkFVJD8QER0h+7/seq2kTt2IWM6NsXxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jsIiGkCH;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1158606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 06:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1158606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jsIiGkCH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796798380; x=1828334380;
  h=date:from:to:cc:subject:message-id;
  bh=gQenu0rrwgfgBGiX2OfZqNbUemYRhqWti57Cx7vUp4M=;
  b=jsIiGkCHFrN5n2In3UuDDUO7AhArJVErNdr9hRzb9RtKX38VZAEKr700
   9c/IMspcNQJQ7PAYOOfteRl6xl76l2U7KhEYSJzVFYuFeIFsviSxX9aFd
   TAOkYDwUgrWjEQbk0mXqmKZo5lxw8e3wyL5tWqr0pFhX4vvLKF0csIv+N
   wlWcpCY1JkfMiw0ZocVGtJoL9PtRtgbww1U3c6j1d+7WaTFcx2BlpPfko
   MYyey+f4PDp8mSIR4/wF78ByRLWIUxigzzajHHE5HIug3w/hni1+iNYtw
   D+XiWZ4SPmWZ1Ci2pO5WIjZ47b/NQmvmhLsIVDsvcCrk+9HaG4s1oEAlF
   Q==;
X-CSE-ConnectionGUID: vp6+DHZ9Qfe6wuHd0oQf9Q==
X-CSE-MsgGUID: xLf19evFR7eZ+WTrtKcGug==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5660377"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5660377"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:39:39 -0800
X-CSE-ConnectionGUID: sUdI/fowSIyX6lz6pQApBg==
X-CSE-MsgGUID: Rd+9izyiRj2XYVuqVch1Yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17150783"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 08 Dec 2026 22:39:37 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbBKw-000000001Cl-2Z2e;
	Wed, 09 Dec 2026 06:39:34 +0000
Date: Wed, 09 Dec 2026 07:39:21 +0100
From: kernel test robot <lkp@intel.com>
To: Udaya Kiran Challa <challauday369@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Gregory CLEMENT <gregory.clement@bootlin.com>
Subject: [linux-next:master 10734/18515]
 arch/arm/boot/dts/marvell/kirkwood-net5big.dtb: regulators (simple-bus):
 leds: 'ranges' is a required property
Message-ID: <20261209073750.NOyB33XQ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Udaya,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   9506959bd8b31926e29de94eb4edadf4ff2b1653
commit: 276cef61eb25ac1a141a751b915049c784ab9764 [10734/18515] ARM: dts: kirkwood: Rename netxbig LED child nodes to led-*
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261209/20261209073750.NOyB33XQ-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209073750.NOyB33XQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209073750.NOyB33XQ-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/marvell/kirkwood-net5big.dtb: /ocp@f1000000/audio-controller@a0000: failed to match any schema with compatible: ['marvell,kirkwood-audio']
   arch/arm/boot/dts/marvell/kirkwood-net5big.dtb: rtc@10300 (marvell,kirkwood-rtc): 'clocks' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/rtc/trivial-rtc.yaml
   arch/arm/boot/dts/marvell/kirkwood-net5big.dtb: rtc@10300 (marvell,kirkwood-rtc): compatible:0: 'marvell,kirkwood-rtc' is not one of ['abracon,abb5zes3', 'abracon,abeoz9', 'aspeed,ast2400-rtc', 'aspeed,ast2500-rtc', 'aspeed,ast2600-rtc', 'aspeed,ast2700-rtc', 'cnxt,cx92755-rtc', 'dallas,ds1374', 'dallas,ds1672', 'dallas,ds3232', 'dallas,m41t00', 'dfrobot,sd2405al', 'emmicro,em3027', 'epson,rx8010', 'epson,rx8035', 'epson,rx8111', 'epson,rx8571', 'epson,rx8581', 'google,goldfish-rtc', 'marvell,orion-rtc', 'maxim,ds1742', 'maxim,mcp795', 'microcrystal,rv3029', 'microcrystal,rv8523', 'olpc,xo1-rtc', 'ricoh,r2025sd', 'ricoh,r2221tl', 'ricoh,rs5c372a', 'ricoh,rs5c372b', 'ricoh,rv5c386', 'ricoh,rv5c387a', 'st,spear600-rtc', 'via,vt8500-rtc', 'whwave,sd3078', 'xicor,x1205']
   	from schema $id: http://devicetree.org/schemas/rtc/trivial-rtc.yaml
   arch/arm/boot/dts/marvell/kirkwood-net5big.dtb: rtc@10300 (marvell,kirkwood-rtc): compatible: ['marvell,kirkwood-rtc', 'marvell,orion-rtc'] is too long
   	from schema $id: http://devicetree.org/schemas/rtc/trivial-rtc.yaml
   arch/arm/boot/dts/marvell/kirkwood-net5big.dtb: /ocp@f1000000/rtc@10300: failed to match any schema with compatible: ['marvell,kirkwood-rtc', 'marvell,orion-rtc']
   arch/arm/boot/dts/marvell/kirkwood-net5big.dtb: mvsdio@90000 (marvell,orion-sdio): $nodename:0: 'mvsdio@90000' does not match '^mmc(@.*)?$'
   	from schema $id: http://devicetree.org/schemas/mmc/marvell,orion-sdio.yaml
>> arch/arm/boot/dts/marvell/kirkwood-net5big.dtb: regulators (simple-bus): leds: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/marvell/kirkwood-net5big.dtb: regulators (simple-bus): clocks: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/marvell/kirkwood-net5big.dtb: regulators (simple-bus): regulator@1:reg:0: [1] is too short
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/marvell/kirkwood-net5big.dtb: regulators (simple-bus): regulator@2:reg:0: [2] is too short
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/marvell/kirkwood-net5big.dtb: regulators (simple-bus): regulator@3:reg:0: [3] is too short
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/marvell/kirkwood-net5big.dtb: regulators (simple-bus): regulator@4:reg:0: [4] is too short

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
