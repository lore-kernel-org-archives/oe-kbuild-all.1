Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607506;
	b=YBkqZuTTBCIRX8h5u/NCootfh5fAx5xglA7O9Lp+Xm658oTcYn1KgdjyDqjUz7aMbPcd
	 6Z0qh2V4xZi5L7XU22+Pg0lH6yTxersXNQ/BlJngJh3vrKjK42JDKeBdwb26aqK2eGVyG
	 otJ/+TLGobVvWLdIE4w8txZNVHsw3tBXQGQK90pM853NRCMAnRGhbp9sECE4XtlRV0+pT
	 uwdKanJVpNbAWciED1G4anmeKH6FFM9FZxHZGNaO4fPZlHOUkAqyQ6jnmaXHDosduu+2R
	 ITOAx66HR5Zu4aJI9OOlI5KCdYQID1CleOzD78QTpTHWt3oCihFLtIgHcPHFwB/INdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607506;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jV665FTFOwS3b5GIL8NSh0Qui3I+PQLBq09mtvsm+m4=;
	b=nIvOrYLlWL+P9faPD0d107NDlG7phuokUQJerwrE0m+ogo6Rhm+Z0blp16Zl9BvClDJQ
	 DPZD+zUGXSYoGe4wVtVL4t00KOA50XMIil0/5y4TW6Y4jtQLGABErNyzI6++GiStQgtU+
	 DIX+OIpCi3yLnzmJZuuatYTcYc/IDALoB56QUi0nmMnkZd48tubYM48PhIrNJ5ep2mR9z
	 T2ivnjDgxBoOtXM6CSyBj/5AaILmZcag5dvKBd7yf/DMf/FjFBTNYYetMphwFrQ7X0qKn
	 GHcfX6lMvEubv8frbIS5URNDKz9i21iKP+e4YQCEPkM6Jr0VTkVr8nsbqKpgy4e/mlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IL4nqaSO;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434CC606A698
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 15:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 434CC606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IL4nqaSO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797607504; x=1829143504;
  h=date:from:to:cc:subject:message-id;
  bh=FZusdeA3CobetLt4+Js4yqlhdmuPSZ6gkHPjEU3ZUgE=;
  b=IL4nqaSOoKD/IQX81erok+Wlgk3W2iUrFIjN+UcKs9IjNP5/OXOYm3dD
   euavHPDvVfzIPd/A6EJjkUlcvdIQx+olQlUolV+VZpRjShWgGYq5L9edE
   S3C2a00BFT6V5++NpzGrlq9/fvBIepk7p+NhpjzaBtWdpUvwNNqkOHCaT
   dk8K4sIl3p0UMMRmDR2vgPHJ5m/tkfwGGDKsNd5XoncesZMwcmY+ayp4p
   nlniVcpefQ2rrxBdZ7NrBfDdFKSlxqjE2qLtS+5WCK3EmyqkvwpQgznPN
   Jij/h2dIegyWt7MYfIYcd+J4nMQsLkvL3pDLTQqMZvaQcmswUILOMteN+
   A==;
X-CSE-ConnectionGUID: bYEMzaFvSfywflHVIvWNvA==
X-CSE-MsgGUID: Dh74+frbSA6p8QDdvDXpsA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="186455"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="186455"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 07:25:03 -0800
X-CSE-ConnectionGUID: TeCzKSOgRLuXPA0FBLpB7Q==
X-CSE-MsgGUID: qrBORflrTO21MTGmlMwBRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17792087"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 18 Dec 2026 07:25:02 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeZpM-000000004dh-0W5R;
	Fri, 18 Dec 2026 15:25:00 +0000
Date: Fri, 18 Dec 2026 16:24:54 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6-2026-07 2/2]
 arch/arm64/boot/dts/freescale/imx8mp-verdin-wifi-yavia.dtb: ethernet@30bf0000
 (nxp,imx8mp-dwmac-eqos): Unevaluated properties are not allowed ('phy-supply'
 was unexpected)
Message-ID: <20261218161609.T9PzpxlT-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6-2026-07
head:   ad0dff52fc80b75d3dcb7733e4bae25d16eae256
commit: ad0dff52fc80b75d3dcb7733e4bae25d16eae256 [2/2] ANDROID: GKI: Update vivo symbol list
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261218/20261218161609.T9PzpxlT-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218161609.T9PzpxlT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218161609.T9PzpxlT-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/freescale/imx8mp-verdin-wifi-yavia.dtb: cpu@1 (arm,cortex-a53): clock-latency: b'\x00\x00\xeel' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/freescale/imx8mp-verdin-wifi-yavia.dtb: cpu@2 (arm,cortex-a53): clock-latency: b'\x00\x00\xeel' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/freescale/imx8mp-verdin-wifi-yavia.dtb: cpu@3 (arm,cortex-a53): clock-latency: b'\x00\x00\xeel' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/freescale/imx8mp-verdin-wifi-yavia.dtb: soc@0 (fsl,imx8mp-soc): funnel: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm64/boot/dts/freescale/imx8mp-verdin-wifi-yavia.dtb: ethernet-phy@7 (ethernet-phy-ieee802.3-c22): micrel,led-mode: b'\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/freescale/imx8mp-verdin-wifi-yavia.dtb: ethernet@30bf0000 (nxp,imx8mp-dwmac-eqos): Unevaluated properties are not allowed ('phy-supply' was unexpected)
   	from schema $id: http://devicetree.org/schemas/net/nxp,dwmac-imx.yaml
   arch/arm64/boot/dts/freescale/imx8mp-verdin-wifi-yavia.dtb: ethernet-phy@7 (ethernet-phy-ieee802.3-c22): micrel,led-mode: b'\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/freescale/imx8mp-verdin-wifi-yavia.dtb: blk-ctrl@32fc0000 (fsl,imx8mp-hdmi-blk-ctrl): clock-names: ['apb', 'axi', 'ref_266m', 'ref_24m', 'fdcc'] is too long
   	from schema $id: http://devicetree.org/schemas/soc/imx/fsl,imx8mp-hdmi-blk-ctrl.yaml
   arch/arm64/boot/dts/freescale/imx8mp-verdin-wifi-yavia.dtb: blk-ctrl@32fc0000 (fsl,imx8mp-hdmi-blk-ctrl): clocks: [[2, 99], [2, 278], [2, 168], [2, 167], [2, 166]] is too long
   	from schema $id: http://devicetree.org/schemas/soc/imx/fsl,imx8mp-hdmi-blk-ctrl.yaml
   arch/arm64/boot/dts/freescale/imx8mp-verdin-wifi-yavia.dtb: blk-ctrl@32fc0000 (fsl,imx8mp-hdmi-blk-ctrl): power-domain-names: ['bus', 'irqsteer', 'lcdif', 'pai', 'pvi', 'trng', 'hdmi-tx', 'hdmi-tx-phy', 'hdcp', 'hrv'] is too long
   	from schema $id: http://devicetree.org/schemas/soc/imx/fsl,imx8mp-hdmi-blk-ctrl.yaml
   arch/arm64/boot/dts/freescale/imx8mp-verdin-wifi-yavia.dtb: blk-ctrl@32fc0000 (fsl,imx8mp-hdmi-blk-ctrl): power-domains: [[133], [133], [133], [133], [133], [133], [133], [134], [133], [133]] is too long

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
