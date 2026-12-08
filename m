Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767149;
	b=sgWwLi0+S+4i/iBMvyDfQwsylCXL9T2fXd9XSJqF3CM0mDp7aDl6XOydy66TvIpoZy5P
	 PgUCyz6uztWtzVSQ+R/xqgF5aItOd8wGLxwJkusED+EezifKLO8GeAe7LlNmoG9JM1txa
	 0zdjVkdHoMT3OCu/+rrk3hvmy5YMLaxyIPAN9plCPraQ+mz+C1PItnVZVe2zu+bQbRqdK
	 z7V+0ejuAXvbrJ0drjK/l+cyyNzNITWQ10ZVFIbkAjPl8EQhEonzWYWW14EuJo4G/uYGv
	 N5qKjYfh/GyIKCzV4IX4InptU6ilB6w7wdGODkULQlRtQUFTeZJv52ujbBaDebJkP7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767149;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Dxd/tFPH3NDeQzYKhZXA5YDDmpBWS0q6hhkdLNpZVws=;
	b=ab/GnsqzfebM9rhgzIL9zTNyt0WjGmN9MwfzIpJ93YTpwTibljV1Pn5feBgqDin99jPx
	 K4leYDaO2fbkw+lisZEzrmXmULiYRuDA5SUBmckHgnQ1u5GqbRlHifbOaPYKyFGW7Xn4p
	 0uI/BsFcVX4BtIX4ln/vKQm5fFrJyIKWp2BbnPMDv6qaLRzz3uNCW0dCOzZln1xpZksPp
	 OrraQQtMWz3UAQxmCo0M20GkDBoO5LmFc8zdmvl6//H5lnfijIpzr1wxI1QZnD2uzvZ2W
	 oa5bfNs7d4ucT+hBhzJ3+lM8uuggpGDxSxIAuTVZLFjKoIdX+bYF7qFPCEANxWFOesw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZvOVsfAk;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06125606A32F
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 21:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06125606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZvOVsfAk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796767149; x=1828303149;
  h=date:from:to:cc:subject:message-id;
  bh=Dxd/tFPH3NDeQzYKhZXA5YDDmpBWS0q6hhkdLNpZVws=;
  b=ZvOVsfAkRntXB3Ed/HvHP2B93O9vsSPbO8lrxsRQAlo1r0h2T9E9pLem
   8IYkfhfmdwIkFig4ZLS+8l7eNSkwKdfiKAig77ukd8F1QkDOc0HM2/uD0
   VSUNGmzexXuivVKROJA94n7anHAj1bfxUvi8trtdF1mfKmXAbFC4JWdUE
   dXCk/zKukKHwMviu0lohMsobB1QkKVCOHdkJPjk3O7xVFHiPRTGhj0vqS
   tQ4kXt89gVS+MBH8nG0U2mE3kp7Onz8MhB+Ek7HDrjwKr0LQridwsLZfT
   qDJ/xqURwXXf7w3MEX/P4vn+oZQSHCBUBmxwYur0Zm2THZkFiDqEissbN
   g==;
X-CSE-ConnectionGUID: UXI6rhSgSPq5xP/7+wJYYg==
X-CSE-MsgGUID: 3ypggCWWQ9+FfYPbV1HePA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5744940"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5744940"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:59:08 -0800
X-CSE-ConnectionGUID: PGBk8qN6QKK0VC74EDScLw==
X-CSE-MsgGUID: PYvOVedVS4ewVvea8Qy60w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14901605"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 08 Dec 2026 13:59:06 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb3DD-000000000mV-2p9n;
	Tue, 08 Dec 2026 21:59:03 +0000
Date: Tue, 08 Dec 2026 22:58:27 +0100
From: kernel test robot <lkp@intel.com>
To: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, Dmitry Baryshkov <lumag@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Subject: [linux-next:master 15931/18515]
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: display-controller@9801000
 (qcom,kaanapali-dpu): power-domains: [[91, 6]] is too short
Message-ID: <20261208225257.PnkWB16I-lkp@intel.com>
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
commit: 1c51cd5b7e5e4356575d8a4181e15ade69883fe9 [15931/18515] dt-bindings: display: msm: Add INT2 GDSC to Kaanapali DPU
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261208/20261208225257.PnkWB16I-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208225257.PnkWB16I-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208225257.PnkWB16I-lkp@intel.com/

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
