Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888632;
	b=hmLz3pLMEAQfJZ0Zvj3mi9uEjlG32LmLC2RMbGCa79UuSfQNfoN3C/kTJIoZpboJDIIp
	 u9F19FdH8+buYOK24iwr48DtqjclLWmrjGTpO11M1nJcaNBhO2nXDj6cy/hO5f1K2RGTB
	 ZDzoVSIA3MIU2BkIi/m9fUBsp9GwIDAMxMvhqQIRsidbLWwudwIDC+B94wyih+P2SyOVz
	 SvqhmpxCAT5JbWvT9fyy9urfXWUApYgE/ojyQvOvoEt9BqlnzdBwZguz1wPll0wKrQJeX
	 5uPuCgNMyWAav3tpMROjJTxZWEEevRrif90L+AwGWzBRXizvFriKNYTGttPgNC3EdjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888632;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UeAvExLr1r76zdJbQ1ggO3V3lxPTvUDW6DzzleqlyxI=;
	b=5QnhCzCTY2xcVskZm3w7/0mvIwV3MZt2pfhi/mfhLc6b6idRAUAqL4bfhW8qDKT+1Hcg
	 PPAa130Q7IB1cMoABdlD4pEepRhLeyrTsb1mQzqu1bsHmTdMwHjoPme5rQsw6CoEvCWxJ
	 dWbUT9MWD1ucfdNZUz0h3EPTDec90rSDxmVq0s3ivvT51x3rYv05CHIpY2wS2LnxKF1dH
	 mE1yvRMY1vwPJVHjIP6+J8Z9eNRCUT5gx9EDYNIyVbIOvJhk47Hhi7PS2ltSnyij/EFLr
	 KCMlVcgIesLrRlxiMx8Gj676L+NG7ax8/9tdDPz6DIqEAm5JLHvIO2PLsDEWwpzkN5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NNJCpERz;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C5A606A683
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 11:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C5A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NNJCpERz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798888632; x=1830424632;
  h=date:from:to:cc:subject:message-id;
  bh=UeAvExLr1r76zdJbQ1ggO3V3lxPTvUDW6DzzleqlyxI=;
  b=NNJCpERzSb/QkW2wuPtiQirlqupVZzX0o+JU8HyLx5SxpX1UnGt7wyc9
   iPD9HZFC0C7/CU73uHGLebmL4rktRXqxDzzZjjGnL4J7dIMbjnO2i0qeq
   WrwrKggGOyhF53YEPmSTkW94cs0xtpvQyERNKpQ11xkbYOOxxAzw52tXG
   WBkme5ZKFzjoPBiQtFMLk5b4kpfuvquT/y7U9Gx7xTFKV/Gnn4jsjxsF6
   hMvDqt6x8Lqzo99kTMaOaR0Bt5uB5sXjSPxHeUlLDfzq9+61bd5+b0d2L
   WPCw5bKHmXrOMWlZxD+lolDsmJUD8a7x8zFp4/+mrT0S/IaMeWW64eBoZ
   g==;
X-CSE-ConnectionGUID: iZ2WCjzNTMan81CpM2fODQ==
X-CSE-MsgGUID: OSd7c/j/QV2NpJInTWndEw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7307009"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7307009"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 03:17:11 -0800
X-CSE-ConnectionGUID: gPZ/fqJeSOOKGzWn2uOCEA==
X-CSE-MsgGUID: 3TTH6KUYReezQtVuK0Gurg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="20950618"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 02 Jan 2027 03:17:10 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjx6g-000000001FT-3nAY;
	Sat, 02 Jan 2027 11:17:06 +0000
Date: Sat, 02 Jan 2027 12:16:52 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-6.1]
 arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: / (xiaomi,sagit):
 compatible: 'oneOf' conditional failed, one must be fixed:
Message-ID: <20270102121044.myxO7MDj-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android14-6.1
head:   55c4cdd7af47e3f623de3de344a4600651348277
commit: 251fa5aa0cd5059e7383b6d2b495471dde636010 arm64: dts: qcom: sagit: add initial device tree for sagit
date:   4 months ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20270102/20270102121044.myxO7MDj-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102121044.myxO7MDj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102121044.myxO7MDj-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/msm8998.dtsi:797.11-2590.4: Warning (unit_address_vs_reg): /soc: node has a reg or ranges property, but no unit name
   arch/arm64/boot/dts/qcom/pm8005.dtsi:26.23-35.4: Warning (avoid_unnecessary_addr_size): /soc/spmi@800f000/pmic@5: unnecessary #address-cells/#size-cells without "ranges" or child "reg" property
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: / (xiaomi,sagit): compatible: 'oneOf' conditional failed, one must be fixed:
   	['xiaomi,sagit', 'qcom,msm8998'] is too short
   	'xiaomi,sagit' is not one of ['qcom,apq8016-sbc']
   	'xiaomi,sagit' is not one of ['asus,sparrow', 'lg,lenok']
   	'xiaomi,sagit' is not one of ['asus,nexus7-flo', 'lg,nexus4-mako', 'sony,xperia-yuga', 'qcom,apq8064-cm-qs600', 'qcom,apq8064-ifc6410']
   	'xiaomi,sagit' is not one of ['qcom,apq8074-dragonboard']
   	'xiaomi,sagit' is not one of ['qcom,apq8060-dragonboard', 'qcom,msm8660-surf']
   	'xiaomi,sagit' is not one of ['qcom,apq8084-mtp', 'qcom,apq8084-sbc']
   	'xiaomi,sagit' is not one of ['samsung,s3ve3g']
   	'xiaomi,sagit' is not one of ['qcom,msm8960-cdp']
   	'xiaomi,sagit' is not one of ['fairphone,fp2', 'lge,hammerhead', 'samsung,klte', 'sony,xperia-amami', 'sony,xperia-castor', 'sony,xperia-honami']
--
   	'qcom,sa8540p' was expected
   	'qcom,sdm845' was expected
   	'qcom,sm6125' was expected
   	'qcom,sm6350' was expected
   	'qcom,sm7225' was expected
   	'qcom,sm8150' was expected
   	'qcom,sm8250' was expected
   	'qcom,sm8350' was expected
   	'qcom,sm8450' was expected
   	from schema $id: http://devicetree.org/schemas/arm/qcom.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: /: failed to match any schema with compatible: ['xiaomi,sagit', 'qcom,msm8998']
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: / (xiaomi,sagit): qcom,msm-id: b'\x00\x00\x01$\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: / (xiaomi,sagit): qcom,board-id: b'\x00\x00\x00\x1e\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: l2-cache (cache): 'cache-unified' is a required property
   	from schema $id: http://devicetree.org/schemas/cache.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: l2-cache (cache): 'cache-unified' is a required property
   	from schema $id: http://devicetree.org/schemas/cache.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: /rpm-glink: failed to match any schema with compatible: ['qcom,glink-rpm']
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: rpm-requests (qcom,rpm-msm8998): 'qcom,glink-channels', 'regulators-0', 'regulators-1' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/qcom/qcom,smd-rpm.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: /soc/pinctrl@3400000: failed to match any schema with compatible: ['qcom,msm8998-pinctrl']
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: /soc/remoteproc@4080000: failed to match any schema with compatible: ['qcom,msm8998-mss-pil']
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: gpu@5000000 (qcom,adreno-540.1): clock-names:4: 'rbcpr' is not one of ['core', 'iface', 'mem', 'mem_iface', 'alt_mem_iface', 'gfx3d', 'rbbmtimer']
   	from schema $id: http://devicetree.org/schemas/display/msm/gpu.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: iommu@5040000 (qcom,msm8998-smmu-v2): clock-names:0: 'bus' was expected
   	from schema $id: http://devicetree.org/schemas/iommu/arm,smmu.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: iommu@5040000 (qcom,msm8998-smmu-v2): clock-names:1: 'iface' was expected
   	from schema $id: http://devicetree.org/schemas/iommu/arm,smmu.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: iommu@5040000 (qcom,msm8998-smmu-v2): clock-names: ['iface', 'mem', 'mem_iface'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/arm,smmu.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: iommu@5040000 (qcom,msm8998-smmu-v2): clocks: [[33, 77], [33, 176], [33, 75]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/arm,smmu.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: spmi@800f000 (qcom,spmi-pmic-arb): Unevaluated properties are not allowed ('cell-index' was unexpected)
   	from schema $id: http://devicetree.org/schemas/spmi/qcom,spmi-pmic-arb.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: pmic@0 (qcom,pm8998): 'coincell@2800' does not match any of the regexes: '(.*)?(wled|leds)@[0-9a-f]+$', '^adc-tm@[0-9a-f]+$', '^adc@[0-9a-f]+$', '^audio-codec@[0-9a-f]+$', '^mpps@[0-9a-f]+$', '^pinctrl-[0-9]+$', '^rtc@[0-9a-f]+$', '^temp-alarm@[0-9a-f]+$', '^vibrator@[0-9a-f]+$', 'extcon@[0-9a-f]+$', 'gpio(s)?@[0-9a-f]+$', 'pon@[0-9a-f]+$'
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
   arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: phy@c010000 (qcom,msm8998-qmp-usb3-phy): '#clock-cells', '#phy-cells', 'clock-output-names' do not match any of the regexes: '^phy@[0-9a-f]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qmp-usb-phy.yaml
   arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: phy@c010000 (qcom,msm8998-qmp-usb3-phy): clock-names:1: 'cfg_ahb' was expected
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qmp-usb-phy.yaml
   arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: phy@c010000 (qcom,msm8998-qmp-usb3-phy): clock-names:2: 'ref' was expected
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qmp-usb-phy.yaml
   arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: phy@c010000 (qcom,msm8998-qmp-usb3-phy): clock-names: ['aux', 'ref', 'cfg_ahb', 'pipe'] is too long
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qmp-usb-phy.yaml
   arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: phy@c010000 (qcom,msm8998-qmp-usb3-phy): clocks: [[33, 119], [33, 166], [33, 121], [33, 120]] is too long
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qmp-usb-phy.yaml
   arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: phy@c010000 (qcom,msm8998-qmp-usb3-phy): reset-names:1: 'common' was expected
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qmp-usb-phy.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: /soc/i2c@c179000/touchscreen@20: failed to match any schema with compatible: ['syna,rmi4-i2c']
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: rmi4-f01@1: syna,nosleep-mode: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: rmi4-f12@12: syna,sensor-type: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: rmi4-f1a@1a: syna,codes: b'\x00\x00\x00\x9e\x00\x00\x02D' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: iommu@cd00000 (qcom,msm8998-smmu-v2): clock-names:0: 'bus' was expected
   	from schema $id: http://devicetree.org/schemas/iommu/arm,smmu.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: iommu@cd00000 (qcom,msm8998-smmu-v2): clock-names:1: 'iface' was expected
   	from schema $id: http://devicetree.org/schemas/iommu/arm,smmu.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: iommu@cd00000 (qcom,msm8998-smmu-v2): clock-names: ['iface-mm', 'iface-smmu', 'bus-smmu'] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/arm,smmu.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: iommu@cd00000 (qcom,msm8998-smmu-v2): clocks: [[131, 140], [131, 141], [131, 142]] is too long
   	from schema $id: http://devicetree.org/schemas/iommu/arm,smmu.yaml
>> arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dtb: /soc/wifi@18800000: failed to match any schema with compatible: ['qcom,wcn3990-wifi']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
