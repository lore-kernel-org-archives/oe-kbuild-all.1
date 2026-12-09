Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844180;
	b=FNBrp/akrY3apwubTr9JwUN1TBcPN3VUko9hEDHasUFv0yuY7pmgdRfymX9gr0MJl3+q
	 nfOVfltGguCz/7PQrdwFu9khPMkNES2cqIYtAdQiXt1kWC5phIJeGo+PxUxYaPxXzqWKk
	 LEchUaT6XkJNVud7QXD6O9CT+TxhAxOe5xWc71slCTsgVd9mg3exlJ4W2X3jEVAPK9VpS
	 NH1UyCJWYu3Vo8X+xZ0hfIGRPZVAald+IxjFPmWx6XWDsLTZd/W6/w8F1co+n1i0/sTaI
	 m7cXPsiykLo06UcjWIuvX9oHg1Ks9WtSnczs2s2oMrl/l5qOGnmWYv4JMAO4h6MVeGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844180;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=mUVg2FpvTxolqvai9/0Kd+1ult7X/4ZOePnRfEGm6/Q=;
	b=fQcu0n9oQi9yF4Yomf9nbOUUkwtkbBSWKce06v0AatV+qmiH8Yn+8xxVTuPuAvWGfFxz
	 fTNv8t7TKDA7iyHp5vhMg/4KqanOCFXYU+xVVRaDePMhVK4r5EYLoGIWcsQ7faR1vbafY
	 dl45u4ebSStyNpNrttiqYRP9dVcyBDdj3O0uzI8+eTCv4RLtpu6ka8b7Yh2ZDtKq5wXK1
	 4JJe0ujvAYqfS+WwJ87CQVcpON/E8PKz/W090o3eo7HqnTy9dcKEA27i/gevq8sWI0omD
	 1B55VRehxCfQLAu5o6/QOHZyz9PdqIkgRkqEslUun/rufyTabdjLhCBwCqQicAiPxQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DzmdsNJs;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFF7606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 19:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CFF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DzmdsNJs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796844180; x=1828380180;
  h=date:from:to:cc:subject:message-id;
  bh=mUVg2FpvTxolqvai9/0Kd+1ult7X/4ZOePnRfEGm6/Q=;
  b=DzmdsNJswvmSGu6ha3Ej9bsC+DVnAQlz3+JWyxzFsypmQ2jwFrANAt6w
   4EsmxmEHBB8pJrYmyMNmuZTwR2nfiNfFvP5Hwzd3SDNSbv2YabsmNzbKd
   W2soW6ybUyT0hTmAOr56Wbh8AXQNSn6HDEjeTDBhgr2YYgwHh62LSvpWM
   qLd3VZ4pTmwNrofzASePK4qluKNm7xfR6MxFzutGmboU44Cuqxh8ErKC6
   fgo/IyJyPxY4HqRDw4KJxC+lbszaFas9jXqIVTduTfxu52gcTZTfem1GT
   Le4FH18/vHOwkzhDY3MwpvLQO7gJCCcfNOXtdr+tB5pb0JWsW0YKIoUuU
   Q==;
X-CSE-ConnectionGUID: IC6etC1wS8Woh+KIWCNK+g==
X-CSE-MsgGUID: nDpdtC0hQRGtxyko5sCJVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5737301"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5737301"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 11:22:59 -0800
X-CSE-ConnectionGUID: kUzWYNbISii2W38ywwreCA==
X-CSE-MsgGUID: 2hgDnj8ASwKAomB3Szt0LA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15392817"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 09 Dec 2026 11:22:57 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbNFe-000000001Jv-3Wyn;
	Wed, 09 Dec 2026 19:22:54 +0000
Date: Wed, 09 Dec 2026 20:22:40 +0100
From: kernel test robot <lkp@intel.com>
To: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, Dmitry Baryshkov <lumag@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Subject: [linux-next:master 15571/19187]
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: display-controller@9801000
 (qcom,kaanapali-dpu): power-domains: [[91, 6]] is too short
Message-ID: <20261209201913.4IkkxSVS-lkp@intel.com>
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
head:   9506959bd8b31926e29de94eb4edadf4ff2b1653
commit: 1c51cd5b7e5e4356575d8a4181e15ade69883fe9 [15571/19187] dt-bindings: display: msm: Add INT2 GDSC to Kaanapali DPU
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261209/20261209201913.4IkkxSVS-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209201913.4IkkxSVS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209201913.4IkkxSVS-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: display-controller@9801000 (qcom,kaanapali-dpu): power-domains: [[91, 6]] is too short
   	from schema $id: http://devicetree.org/schemas/display/msm/qcom,sm8650-dpu.yaml
>> arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: display-controller@9801000 (qcom,kaanapali-dpu): 'power-domain-names' is a required property
   	from schema $id: http://devicetree.org/schemas/display/msm/qcom,sm8650-dpu.yaml
--
   arch/arm64/boot/dts/qcom/kaanapali.dtsi:3463.27-3550.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@9800000/dsi@9ac0000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: display-controller@9801000 (qcom,kaanapali-dpu): power-domains: [[91, 6]] is too short
   	from schema $id: http://devicetree.org/schemas/display/msm/qcom,sm8650-dpu.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
