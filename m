Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105921;
	b=b/PVyXxTjA2abI3sLyzESac5ydc8aX6R/u6Me2Se426hz7XRDN77zolwUVsF0GcRHcvQ
	 fTETGZFFQcLW5In7Bd5M57Uc8aiXu5pc5iOOadrv+DsJWQJZ9U9sfClFjNBtUwkQoa/od
	 DC58QKxlO6FeA0qat3YJlOiShKucfFmIiG/EnnlepWw4L3+GXx0yU/FTbi5FORm6kNkBD
	 RmoqWn3WlU00eKMdvVW8hbynXCpB5Rav2Ag3CsQTYpMl7otqai61ejplP1Y1XxSlIyGQv
	 8pAY7gto5b0WZTtmqQwd2KoLiSEDwTMVRL0qKifagXXVbqxxEgzLsIAA2yENPMkyr1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105921;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jlbIPtqU1TWR14kpxF2UkmnQkmNzLJ7P6w7ve0nPo7M=;
	b=Esmu8nIeE1ZfbmTgX74Mijz/FQQMqgrks0aw5gy5SiejYGCsx5JTK8wbU6cgdDTIid73
	 BGIywtjqQ0jF5qv8bdjIquQRB70a/b+EGObQ01hEzi1wmFYyhdzRkeVbcEvLaZuaxXn7c
	 faw9kG1p+C8omH19gP/qOV7v9Xwdw8UZbZlDQo32+YBkn55ff2wQETFBiUmgbXd0BhH4f
	 LTnIMt3dcvPU8CyixskxPeD/DGaOL3ViIE3vHaoz+We7mQe3+3f8S5K67wREnYd9wlTBP
	 AWQuENEUi+2udOcD/02odFS+3hEhm9jyqM2TnYye27aTvtWjCY+Dt0/7Qt/0oyL2MSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dwzvk0iL;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5473D606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 09:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5473D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dwzvk0iL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798105920; x=1829641920;
  h=date:from:to:cc:subject:message-id;
  bh=jlbIPtqU1TWR14kpxF2UkmnQkmNzLJ7P6w7ve0nPo7M=;
  b=dwzvk0iLuSkegWcwYCyfJZHK/Mca3bPvSfuR56/a785VEcxVXR+JxRpA
   KDXck/M6QBtW0r1A7kcx033jJ3XDliPUHRCNLe1p5PaeV+Xa3YENJHKPA
   Lv+IFwCUmC9UwehkdSm2Kue8z46Op8E27Dkk15Ht20epfSSKVLOEvgONF
   xSpqNWKGs2zxLxPLlSactsN/Q0P8iUOGaM1kOETRD3S+1bijqjxu8ltZJ
   g34DiKO+NtIKOMiJQejNOjHj8nQLDxOWZa8U6efYtrTDXH/yopbxxLdut
   nWfZTFuB/JNmXJn4qch35ETLxBSHhOWBl0M+3hUbBu/rbAiUuNXzEFOaD
   g==;
X-CSE-ConnectionGUID: tyAHDEA3Qt+02eWI86qROA==
X-CSE-MsgGUID: 0Ai/oXwDS7uXrC8aPDJDIg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7116530"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7116530"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 01:52:00 -0800
X-CSE-ConnectionGUID: qbfK+WZpR/m+tZat++yGLg==
X-CSE-MsgGUID: 7w++XXO5Sv2d3Ph6GXiJ0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="21228548"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 24 Dec 2026 01:51:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgfUK-000000001mh-0vnt;
	Thu, 24 Dec 2026 09:51:56 +0000
Date: Thu, 24 Dec 2026 10:51:19 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12 1/1]
 arch/arm64/boot/dts/qcom/sa8775p-ride.dtb: phy@8901000
 (qcom,sa8775p-dwmac-sgmii-phy): 'vdda-0p9-supply', 'vdda-1p2-supply' do not
 match any of the regexes: '^pinctrl-[0-9]+$'
Message-ID: <20261224104504.yNuIdTX3-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android16-6.12
head:   e7bfa0cef142bfc8d0d7da32134301e3d6f80098
commit: 93e7c5ded760c7b7ce3b111f4568a36f60f52f2e [1/1] arm64: dts: qcom: lemans-ride-common: fix SerDes PHY regulator supplies
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261224/20261224104504.yNuIdTX3-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224104504.yNuIdTX3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224104504.yNuIdTX3-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/sa8775p-ride.dtb: cpu@10000 (qcom,kryo): qcom,freq-domain: b'\x00\x00\x00\x02\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride.dtb: cpu@10100 (qcom,kryo): qcom,freq-domain: b'\x00\x00\x00\x02\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride.dtb: cpu@10200 (qcom,kryo): qcom,freq-domain: b'\x00\x00\x00\x02\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride.dtb: cpu@10300 (qcom,kryo): qcom,freq-domain: b'\x00\x00\x00\x02\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride.dtb: usb@a4f8800 (qcom,sa8775p-dwc3): interrupt-names: ['pwr_event', 'hs_phy_irq', 'dp_hs_phy_irq', 'dm_hs_phy_irq'] is too short
   	from schema $id: http://devicetree.org/schemas/usb/qcom,dwc3.yaml
>> arch/arm64/boot/dts/qcom/sa8775p-ride.dtb: phy@8901000 (qcom,sa8775p-dwmac-sgmii-phy): 'vdda-0p9-supply', 'vdda-1p2-supply' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride.dtb: phy@8902000 (qcom,sa8775p-dwmac-sgmii-phy): 'vdda-0p9-supply', 'vdda-1p2-supply' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride.dtb: rsc@18200000 (qcom,rpmh-rsc): 'power-domains' is a required property
   	from schema $id: http://devicetree.org/schemas/soc/qcom/qcom,rpmh-rsc.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride.dtb: ethernet@23000000 (qcom,sa8775p-ethqos): tx-queues-config: 'snps,tx-sched-sp' does not match any of the regexes: '^pinctrl-[0-9]+$', '^queue[0-9]$'
   	from schema $id: http://devicetree.org/schemas/net/qcom,ethqos.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride.dtb: ethernet@23000000 (qcom,sa8775p-ethqos): Unevaluated properties are not allowed ('interconnect-names', 'interconnects', 'phy-handle', 'phy-mode', 'power-domains', 'rx-fifo-depth', 'rx-queues-config', 'snps,mtl-rx-config', 'snps,mtl-tx-config', 'snps,pbl', 'snps,ps-speed', 'snps,tso', 'tx-fifo-depth', 'tx-queues-config' were unexpected)
   	from schema $id: http://devicetree.org/schemas/net/qcom,ethqos.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride.dtb: ethernet@23040000 (qcom,sa8775p-ethqos): tx-queues-config: 'snps,tx-sched-sp' does not match any of the regexes: '^pinctrl-[0-9]+$', '^queue[0-9]$'
--
   arch/arm64/boot/dts/qcom/sa8775p-ride-r3.dtb: cpu@10000 (qcom,kryo): qcom,freq-domain: b'\x00\x00\x00\x02\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride-r3.dtb: cpu@10100 (qcom,kryo): qcom,freq-domain: b'\x00\x00\x00\x02\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride-r3.dtb: cpu@10200 (qcom,kryo): qcom,freq-domain: b'\x00\x00\x00\x02\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride-r3.dtb: cpu@10300 (qcom,kryo): qcom,freq-domain: b'\x00\x00\x00\x02\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride-r3.dtb: usb@a4f8800 (qcom,sa8775p-dwc3): interrupt-names: ['pwr_event', 'hs_phy_irq', 'dp_hs_phy_irq', 'dm_hs_phy_irq'] is too short
   	from schema $id: http://devicetree.org/schemas/usb/qcom,dwc3.yaml
>> arch/arm64/boot/dts/qcom/sa8775p-ride-r3.dtb: phy@8901000 (qcom,sa8775p-dwmac-sgmii-phy): 'vdda-0p9-supply', 'vdda-1p2-supply' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride-r3.dtb: phy@8902000 (qcom,sa8775p-dwmac-sgmii-phy): 'vdda-0p9-supply', 'vdda-1p2-supply' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride-r3.dtb: rsc@18200000 (qcom,rpmh-rsc): 'power-domains' is a required property
   	from schema $id: http://devicetree.org/schemas/soc/qcom/qcom,rpmh-rsc.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride-r3.dtb: ethernet@23000000 (qcom,sa8775p-ethqos): tx-queues-config: 'snps,tx-sched-sp' does not match any of the regexes: '^pinctrl-[0-9]+$', '^queue[0-9]$'
   	from schema $id: http://devicetree.org/schemas/net/qcom,ethqos.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride-r3.dtb: ethernet@23000000 (qcom,sa8775p-ethqos): Unevaluated properties are not allowed ('interconnect-names', 'interconnects', 'phy-handle', 'phy-mode', 'power-domains', 'rx-fifo-depth', 'rx-queues-config', 'snps,mtl-rx-config', 'snps,mtl-tx-config', 'snps,pbl', 'snps,ps-speed', 'snps,tso', 'tx-fifo-depth', 'tx-queues-config' were unexpected)
   	from schema $id: http://devicetree.org/schemas/net/qcom,ethqos.yaml
   arch/arm64/boot/dts/qcom/sa8775p-ride-r3.dtb: ethernet@23040000 (qcom,sa8775p-ethqos): tx-queues-config: 'snps,tx-sched-sp' does not match any of the regexes: '^pinctrl-[0-9]+$', '^queue[0-9]$'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
