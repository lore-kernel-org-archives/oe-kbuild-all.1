Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556603;
	b=V4nIqMdXRgRAAK+oUjtJSFj6SWNI71A+BICwb54N6bCWjpswU4vgsdDK5GzUBF7yZbp/
	 Rmv5QNx7eCtZeJ5JQK5TfyNZRUSIq4S2IPEcVuXimJIpC9q+lg7VsTvbZdrxb/CtrnsL1
	 CrIm/M3ZXIbpWATIfR0ir/0p3/9EaPgXZ1gz3x0y4wsoJadfVfq/gD8yzgBjI6039XlOi
	 K7Ms7HD1prZSYQ9+aNDoh4uHjHnmymuWYXeOQP9LN3dXS5JV26lijzWLCI3IplUZ6smSm
	 47l9S0dSpwZYm6DVhuEYC3oWOodznD3hzAsogmuxOAXrUu2qKNujzpqychfhjwfsM5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556603;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=868dx3sqp3/taKd8pKK5rdHj+4rrm235O04kBJBuIl8=;
	b=szt4sLVT9OKznOyu0FGEW8Yo2CmDy24FwW58vE4iQ/BRzYt/HQrcNPYrwUjbALtGUKoO
	 uq4qJSZUeIJIM671Z8AUyDgMg9WMlkBC4Uno+/DsWBvJwVvt0494DGOT5WLny76k3AmaE
	 TFsyYtRg6+ItwT3bxrMgdgtRFNWbu7xCzm5uOYCyi7c7ERtHO5UfAZCwkCa4bbPjfbmHB
	 0CRVQxu5t9HduduTh3GD4U2NGqIujqXn3Akh9V8HDrez7yL47BAsHbC0ZTDQ1u+z5QCeo
	 Z1MqcVO4rZcP2CSXccQiimb65Xnn5zwQct4D+Yf+E5JjAp3JG1bbgS2XCKAP9u8RPRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Xscx//hk";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63ECD606A33E
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63ECD606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xscx//hk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556602; x=1828092602;
  h=date:from:to:cc:subject:message-id;
  bh=868dx3sqp3/taKd8pKK5rdHj+4rrm235O04kBJBuIl8=;
  b=Xscx//hkdoniAhPfVTDxGlwK1aafhfyt8o7PPM42jQ1kOsRWt8/12+GV
   v01WbKNxiUNTPzEBNiucrHjS6nhw3PUaS2Ck+iSZF+ROwZ6qtAemIkkTq
   xYeZjjxDLGTQpdIJwbEVJbJ5SGiYhQ1YQ3zNx8eXtTudX1xaKjC8/j5mp
   KC1XOgbXLQolIXL3/BDcy+pAqg69MAXd6JjcobWi0MhcVH21HMJGPeD5x
   HoCalygDy1cMOGpZlmEe+uFpvPEiPCMzvvpL66oPNqQvt4S9pwaQ891nB
   L3y5NHk27QD1J7L0AKoSNJZ2CbmA8B1OSQfqeMyk10nF5urW1qm9RW6ql
   w==;
X-CSE-ConnectionGUID: WsgT3d0/TdW57OdDxR0Mow==
X-CSE-MsgGUID: uNZXPyW2TnWziG9DGbeBcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455610"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455610"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:58 -0800
X-CSE-ConnectionGUID: uEguqzD0R0Car2xd2EUrVQ==
X-CSE-MsgGUID: V15FK0OzQPaM/TDNtdtmzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693664"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004z3-2QVG;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:29 +0100
From: kernel test robot <lkp@intel.com>
To: Janne Grunau <j@jannau.net>
Cc: oe-kbuild-all@lists.linux.dev, Sven Peter <sven@kernel.org>,
 Michael Reeves <michael.reeves077@gmail.com>
Subject: [linux-next:master 15490/16297]
 arch/arm64/boot/dts/apple/t8122-j433.dtb: spmi@2e4714000 (apple,t8122-spmi):
 compatible: 'oneOf' conditional failed, one must be fixed:
Message-ID: <20261206001254.hne5gwHp-lkp@intel.com>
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
head:   29beb21c21ada7207692b2d69fc58dcd15dab6e9
commit: ab8224429ddd008acbc953cf3be69261d9f9821c [15490/16297] arm64: dts: apple: t8122: Add NUB SPMI controller and PMIC
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261206/20261206001254.hne5gwHp-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206001254.hne5gwHp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206001254.hne5gwHp-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/apple/t8122-j433.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j433.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
--
>> arch/arm64/boot/dts/apple/t8122-j434.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j434.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
--
>> arch/arm64/boot/dts/apple/t8122-j504.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j504.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
--
>> arch/arm64/boot/dts/apple/t8122-j613.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j613.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
--
>> arch/arm64/boot/dts/apple/t8122-j615.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j615.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
