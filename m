Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051958;
	b=ji5nZXqSXBR8Mbs9A3etdFnPmHHzS0qKUZIoOrPB9syEF/nsNG5fp6xzMQdOhV6+N33M
	 SYd88yuJyKQdaQRvL8/C0w4B8+aUBRDfv2R9EhdoSjsuGcgjnppELY+DyEmJXBD1qbMiL
	 aCVrJNibPc4BKKkr0ChiPNbEADH3V7tiN57cF7buaKXFI/6rg2dGkQmdhVIPdGE+uvKcu
	 NxpW0WcE3FrLxLCdkr8ojtWISimhPiq5ZvxKgDGvmpWKDf0yXz6pT2kmzVHUemRlDT2gx
	 SXl90OJ9LrEVXCA++17qYccu9g5xq60D5wFxpMYPEhQBa/hyki/c+Lv0FTzfUz8E2MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051958;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=aj62g+55b34jP3azjEa2IgYUuacnIz9rMvyX5Tg1fls=;
	b=ynbJCXLhyJyiK74MIsUC1YmgPhm9YgFEfvc2aRDSzON2bYzc3SwONoN2bADmem2JXQdW
	 3+1N2A9MNP2QYN7qZyZduRikFKmUNoR/54h2f4YjL/drrKGtF48ueeKwafFwoCYz9ukle
	 OFJ87U8zj+K5bkzDBOtCdF+ejPM+xY12juiQpeYwCIYf9EOxSQCR++i4BlneU+f7uQ9AD
	 FzMPxI7HX1bB0O/wjYOoBml+d7aVng6RdoI47YPhEwi45nwKcD20EYnWygjUsBUo/WBC8
	 YtcUXqZonXzKKsPSe3amQvU0Z+yosh+HeMZcYmCQ8Knnkau+sZcT+aF/BS0Sme7A/gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WDYP40OB;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BFA606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 18:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WDYP40OB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798051958; x=1829587958;
  h=date:from:to:cc:subject:message-id;
  bh=aj62g+55b34jP3azjEa2IgYUuacnIz9rMvyX5Tg1fls=;
  b=WDYP40OBsFCGUyFSBYIRtNvt8rVEWTgYg+V33mgPTyThjtV+TMFsftNW
   LxEdoHBKEA2b7vZXZkoDoyxI7msyv9o02UP1hsLtdDb0NkGS7J1eDIgRL
   4y/sm53O0DZCVUCLOQj87X2vGHUixvc8FYzmzPqsMA6AU7V7pkqHN55Vx
   qLgO47rxgO7BYmXyRTdTlHxhWVOHXVHANRpRp5oXfZi5wtTdK61eUF0hG
   iP6gkc36kXgMQ5e/3eUGhaWFPr4CexaeuASaL9H5Mwjhob7cWKYW8TCq9
   DE9KuWRMj3VoUPapJTvs5iu44B4vIyAxojeu/TKjLs03kjejQ/BeoiiKv
   g==;
X-CSE-ConnectionGUID: tAe5GcqOQA2KT3UNOoBZAQ==
X-CSE-MsgGUID: O1ba7FHwS9m14gnZZ45cNg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7056770"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7056770"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 10:52:38 -0800
X-CSE-ConnectionGUID: yknnqbyRRK+CuwYxWuqqgQ==
X-CSE-MsgGUID: xd1KD7CMTC6Iz6YwwgBL6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="17138817"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 23 Dec 2026 10:52:35 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgRRx-000000001Qp-2dHH;
	Wed, 23 Dec 2026 18:52:33 +0000
Date: Wed, 23 Dec 2026 19:51:53 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 1/1]
 arch/arm64/boot/dts/renesas/r8a774b1-beacon-rzg2n-kit.dtb: lvds (panel-lvds):
 compatible:0: 'panel-lvds' is not one of ['admatec,9904379',
 'ampire,amp19201200b5tzqw-t03', 'auo,b101ew05', 'auo,g084sn05',
 'chunghwa,claa070wp03xg', 'edt,etml0700z9ndha', 'han...
Message-ID: <20261223194521.o62tYkkH-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   ed4eb7cd878201429937953707f7c1aa637a8fbc
commit: f315e030a202012a551eb648fa10cd90bd925b20 [1/1] dt-bindings: panel: lvds: Append ampire,amp19201200b5tzqw-t03 in panel-lvds
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261223/20261223194521.o62tYkkH-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223194521.o62tYkkH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: f315e030a202 ("dt-bindings: panel: lvds: Append ampire,amp19201200b5tzqw-t03 in panel-lvds")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223194521.o62tYkkH-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/renesas/r8a774b1-beacon-rzg2n-kit.dtb: lvds (panel-lvds): panel-timing:vsync-active: 3 is not one of [0, 1]
   	from schema $id: http://devicetree.org/schemas/display/panel/panel-lvds.yaml
>> arch/arm64/boot/dts/renesas/r8a774b1-beacon-rzg2n-kit.dtb: lvds (panel-lvds): compatible:0: 'panel-lvds' is not one of ['admatec,9904379', 'ampire,amp19201200b5tzqw-t03', 'auo,b101ew05', 'auo,g084sn05', 'chunghwa,claa070wp03xg', 'edt,etml0700z9ndha', 'hannstar,hsd101pww2', 'hydis,hv070wx2-1e0', 'jenson,bl-jt60050-01a', 'tbs,a711-panel']
   	from schema $id: http://devicetree.org/schemas/display/panel/panel-lvds.yaml
   arch/arm64/boot/dts/renesas/r8a774b1-beacon-rzg2n-kit.dtb: lvds (panel-lvds): compatible: ['panel-lvds'] is too short
   	from schema $id: http://devicetree.org/schemas/display/panel/panel-lvds.yaml
   arch/arm64/boot/dts/renesas/r8a774b1-beacon-rzg2n-kit.dtb: lvds (panel-lvds): Unevaluated properties are not allowed ('backlight', 'height-mm', 'panel-timing', 'port', 'power-supply', 'width-mm' were unexpected)
   	from schema $id: http://devicetree.org/schemas/display/panel/panel-lvds.yaml
--
   arch/arm64/boot/dts/renesas/r8a774e1.dtsi:1689.12-1699.7: Warning (graph_child_address): /soc/video@e6ef4000/ports/port@1: graph node has single child node 'endpoint@0', #address-cells/#size-cells are not necessary
   arch/arm64/boot/dts/renesas/r8a774e1.dtsi:1717.12-1727.7: Warning (graph_child_address): /soc/video@e6ef5000/ports/port@1: graph node has single child node 'endpoint@0', #address-cells/#size-cells are not necessary
   arch/arm64/boot/dts/renesas/r8a774e1.dtsi:1745.12-1755.7: Warning (graph_child_address): /soc/video@e6ef6000/ports/port@1: graph node has single child node 'endpoint@0', #address-cells/#size-cells are not necessary
   arch/arm64/boot/dts/renesas/r8a774e1.dtsi:1773.12-1783.7: Warning (graph_child_address): /soc/video@e6ef7000/ports/port@1: graph node has single child node 'endpoint@0', #address-cells/#size-cells are not necessary
   arch/arm64/boot/dts/renesas/r8a774e1-beacon-rzg2h-kit.dtb: lvds (panel-lvds): panel-timing:vsync-active: 3 is not one of [0, 1]
   	from schema $id: http://devicetree.org/schemas/display/panel/panel-lvds.yaml
>> arch/arm64/boot/dts/renesas/r8a774e1-beacon-rzg2h-kit.dtb: lvds (panel-lvds): compatible:0: 'panel-lvds' is not one of ['admatec,9904379', 'ampire,amp19201200b5tzqw-t03', 'auo,b101ew05', 'auo,g084sn05', 'chunghwa,claa070wp03xg', 'edt,etml0700z9ndha', 'hannstar,hsd101pww2', 'hydis,hv070wx2-1e0', 'jenson,bl-jt60050-01a', 'tbs,a711-panel']
   	from schema $id: http://devicetree.org/schemas/display/panel/panel-lvds.yaml
   arch/arm64/boot/dts/renesas/r8a774e1-beacon-rzg2h-kit.dtb: lvds (panel-lvds): compatible: ['panel-lvds'] is too short
   	from schema $id: http://devicetree.org/schemas/display/panel/panel-lvds.yaml
   arch/arm64/boot/dts/renesas/r8a774e1-beacon-rzg2h-kit.dtb: lvds (panel-lvds): Unevaluated properties are not allowed ('backlight', 'height-mm', 'panel-timing', 'port', 'power-supply', 'width-mm' were unexpected)
   	from schema $id: http://devicetree.org/schemas/display/panel/panel-lvds.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
