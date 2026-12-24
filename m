Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112644;
	b=dDze43gOGBsRnfZSR8/94u3QjOIjWo3OQaEV9VMFSxj74JV9YbNW4ax8lGB+VcQNMYx4
	 0wYs6oN+n66jqwyeMH0WDly3q5ez7cmmyUIhELLBZDjJPuIijlfL4q6PKW1esFDMk+gEC
	 MvrYFHdBoVErUjbsEOvJ8918Gp93ymgBxxl/eK0twV936vEMwec5OJIyWcDEIaNTbOp9s
	 Gk1Hf7/ySIiMGHesOBVkqGB0jsJhp0xr6pYRKMn2pKZ95M8HAwARnrNUpM8n9PKXCgqMn
	 tOhUyZZPJ4ky04tH9NS7paeI8hed+xqBjsQMLM6ExR7FLj55/FgVLZf7hX8vnV2uB4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112644;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=sz5P8HhJQI/hRZI1a17vJkIxCUMmP0/O2ry2/+GoQEc=;
	b=kEPlKO9GVZIZton+KLc+V+5J6iAAvr5eLN5HxrW3gIVcRAb5D5d5jn95Y1QUU+xrP0kH
	 L6Zz9qYUKpUb5gD3CSet9cIdzpYvDSE8cLF4y4uJV81yG4ON7fT7YLmx+3yq3A9fWvBnt
	 B/u7VEQTrkVWDJK185PmA+Cz5aiZ6R9bScim/eKxwM4CsclslQ4Biyf75YS2tax1Q6vwa
	 zBo4mTZgetSL1xg+dB/lYrXBDLi0WLnhWcFgmoeRm051laE+AKQBr7CSffafZ0QilEq9A
	 f8+Nf9UDfEoX8UQD2mKP65cdkL5/rCtauOIaaLBWuizMq0Pt8fxg3BPbKUyYd/tKjsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cuRqDCLN;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D04606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 11:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cuRqDCLN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798112643; x=1829648643;
  h=date:from:to:cc:subject:message-id;
  bh=sz5P8HhJQI/hRZI1a17vJkIxCUMmP0/O2ry2/+GoQEc=;
  b=cuRqDCLNAVFvtusxcC47JuPhyWFm1D+8aP1HX+rLDTuqte+JOclJkZ1A
   IQEQpCvnJxcp/UO9xPMRTsiKeXWoD3/UHLAWn925Q9E+02YZwkhbVv/Kn
   9L0dsmvqBwVreTG2WN8KqKevW02hhEd+a0TGS4HFJ5zDS4OyS8qy1ueO4
   Og8DXs9ei/9fHDvKEhxhQOcAVu1cvwHcFJ66u4a47/4+86aRYbcR3QYXp
   U4dw0Q/BO+FpA8EgM2Ak/pEIYD/66Q96hJrMWOvAvMQtU1OKnfIMVwg/t
   5WNzXYcuuJUUAvY0m2EebUq+uRtnsf++sqhj/WNCFlL2+tQPt0Gxghk+L
   g==;
X-CSE-ConnectionGUID: nTXqOTQ7RyWCX9QTYJUl/Q==
X-CSE-MsgGUID: FnFw1MfHRE63Ly9cQqZI/g==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7229788"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7229788"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 03:44:02 -0800
X-CSE-ConnectionGUID: l/LwcZ9zSJyzvR7/GJ+Z7Q==
X-CSE-MsgGUID: NLudVPWdTc+6gt2PPd+DTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="20209920"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 24 Dec 2026 03:44:00 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xghEk-000000001ol-1BSv;
	Thu, 24 Dec 2026 11:43:58 +0000
Date: Thu, 24 Dec 2026 12:43:52 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 18/18]
 arch/arm64/boot/dts/qcom/sc8180x-lenovo-flex-5g.dtb: pci@1c08000
 (qcom,pcie-sc8180x): Unevaluated properties are not allowed ('perst-gpio',
 'reset-names', 'wake-gpio' were unexpected)
Message-ID: <20261224123739.pAtqLLjC-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   24ed9ed6cd5a870ca1d9053c5df39830c31aa767
commit: a331e43e9b78f2db1530ef3afe882f3a7f0ca247 [18/18] arm64: dts: qcom: sc8180x: drop duplicated PCI iommus property
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261224/20261224123739.pAtqLLjC-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224123739.pAtqLLjC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224123739.pAtqLLjC-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   	'tbu' was expected
   	'ddrss_sf_tbu' was expected
   	[[44, 54], [44, 50], [44, 52], [44, 53], [44, 55], [44, 56], [44, 233], [44, 0]] is too short
   	from schema $id: http://devicetree.org/schemas/pci/qcom,pcie.yaml
   arch/arm64/boot/dts/qcom/sc8180x-lenovo-flex-5g.dtb: pci@1c08000 (qcom,pcie-sc8180x): 'oneOf' conditional failed, one must be fixed:
   	['pipe', 'aux', 'cfg', 'bus_master', 'bus_slave', 'slave_q2a', 'ref', 'tbu'] is too short
   	'tbu' was expected
   	'ddrss_sf_tbu' was expected
   	[[44, 75], [44, 71], [44, 73], [44, 74], [44, 76], [44, 77], [44, 236], [44, 0]] is too short
   	from schema $id: http://devicetree.org/schemas/pci/qcom,pcie.yaml
>> arch/arm64/boot/dts/qcom/sc8180x-lenovo-flex-5g.dtb: pci@1c08000 (qcom,pcie-sc8180x): Unevaluated properties are not allowed ('perst-gpio', 'reset-names', 'wake-gpio' were unexpected)
   	from schema $id: http://devicetree.org/schemas/pci/qcom,pcie.yaml
   arch/arm64/boot/dts/qcom/sc8180x-lenovo-flex-5g.dtb: pci@1c10000 (qcom,pcie-sc8180x): 'oneOf' conditional failed, one must be fixed:
   	['pipe', 'aux', 'cfg', 'bus_master', 'bus_slave', 'slave_q2a', 'ref', 'tbu'] is too short
   	'tbu' was expected
   	'ddrss_sf_tbu' was expected
   	[[44, 61], [44, 57], [44, 59], [44, 60], [44, 62], [44, 63], [44, 234], [44, 0]] is too short
   	from schema $id: http://devicetree.org/schemas/pci/qcom,pcie.yaml
   arch/arm64/boot/dts/qcom/sc8180x-lenovo-flex-5g.dtb: pci@1c18000 (qcom,pcie-sc8180x): 'oneOf' conditional failed, one must be fixed:
   	['pipe', 'aux', 'cfg', 'bus_master', 'bus_slave', 'slave_q2a', 'ref', 'tbu'] is too short
   	'tbu' was expected
--
   	'tbu' was expected
   	'ddrss_sf_tbu' was expected
   	[[44, 75], [44, 71], [44, 73], [44, 74], [44, 76], [44, 77], [44, 236], [44, 0]] is too short
   	from schema $id: http://devicetree.org/schemas/pci/qcom,pcie.yaml
   arch/arm64/boot/dts/qcom/sc8180x-primus.dtb: pci@1c10000 (qcom,pcie-sc8180x): 'oneOf' conditional failed, one must be fixed:
   	['pipe', 'aux', 'cfg', 'bus_master', 'bus_slave', 'slave_q2a', 'ref', 'tbu'] is too short
   	'tbu' was expected
   	'ddrss_sf_tbu' was expected
   	[[44, 61], [44, 57], [44, 59], [44, 60], [44, 62], [44, 63], [44, 234], [44, 0]] is too short
   	from schema $id: http://devicetree.org/schemas/pci/qcom,pcie.yaml
>> arch/arm64/boot/dts/qcom/sc8180x-primus.dtb: pci@1c10000 (qcom,pcie-sc8180x): Unevaluated properties are not allowed ('perst-gpio', 'reset-names', 'wake-gpio' were unexpected)
   	from schema $id: http://devicetree.org/schemas/pci/qcom,pcie.yaml
   arch/arm64/boot/dts/qcom/sc8180x-primus.dtb: pci@1c18000 (qcom,pcie-sc8180x): 'oneOf' conditional failed, one must be fixed:
   	['pipe', 'aux', 'cfg', 'bus_master', 'bus_slave', 'slave_q2a', 'ref', 'tbu'] is too short
   	'tbu' was expected
   	'ddrss_sf_tbu' was expected
   	[[44, 68], [44, 64], [44, 66], [44, 67], [44, 69], [44, 70], [44, 235], [44, 0]] is too short
   	from schema $id: http://devicetree.org/schemas/pci/qcom,pcie.yaml
   arch/arm64/boot/dts/qcom/sc8180x-primus.dtb: /soc@0/ufshc@1d84000: failed to match any schema with compatible: ['qcom,sc8180x-ufshc', 'qcom,ufshc', 'jedec,ufs-2.0']
   arch/arm64/boot/dts/qcom/sc8180x-primus.dtb: ufshc@1d84000 (qcom,sc8180x-ufshc): compatible:0: 'qcom,sc8180x-ufshc' is not one of ['qcom,msm8994-ufshc', 'qcom,msm8996-ufshc', 'qcom,msm8998-ufshc', 'qcom,sa8775p-ufshc', 'qcom,sc8280xp-ufshc', 'qcom,sdm845-ufshc', 'qcom,sm6115-ufshc', 'qcom,sm6350-ufshc', 'qcom,sm8150-ufshc', 'qcom,sm8250-ufshc', 'qcom,sm8350-ufshc', 'qcom,sm8450-ufshc', 'qcom,sm8550-ufshc']
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
