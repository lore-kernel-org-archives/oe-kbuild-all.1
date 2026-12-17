Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480104;
	b=nDLKq5t9geBzAZRDo+5SNgKFLKOiF91RNMe7QY+D+E6CaF4pQoL1E6c3TCoaH5ZSB19l
	 haDjuVb4ajmOgPlGOj3/cxoE4Hyn7OEriWJ73DASwo4WmA7M8ccrDhORD/X+FuwmBv1qb
	 54yHkHICxpvwjTZUldy4ZJSbuZeBPrF29T/3f/t1802Am/yX0Laxy4RdyKS8G+ByZtznt
	 E3gXe1mTDCgMk6wqrnsStn7JGIlyN8KPQkdLFO6jifKoi+S06lZzfF9eb5tNLxkw0INo5
	 sCUw0014EHbmQxPVGrlg9YyaUOTCb4XWQiC4O2t/c1Sd7a0XWI2aNKdLS/f3KD3PX+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480104;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+VuCvE0c1XTHxPMve/P2MA2zfJWm/zuegxJ6mGLvh+E=;
	b=ZXLjN6z+dENAI+EPvuTDZYxGV9y8tLzvaVDsM0F/TlkNtSpnjA7oz5cbWQOXOPKVLeDO
	 BdVYNuvi4qsh/0Df53YWFABHUYwh4LoNcgS59E7xYOxn1VnRkPIXCK6mx0f7gnwfpZhlk
	 1UtMJuSQLNU2yhapsUmTt0gcjv78N+l5bkNmB1RoaBD6lKhtBrGupEq57uU41GXq6jdhw
	 qHK2iE97vwaGdeRIBKokwZqkg3/u90DZrruedgiXvmMGlqLy6jcl73V7JydVrpFiO+jN1
	 cCBmCtXf5QJxNnW37cGmXwx+8AjmRK8e2mZCIqnjCc/VHIhwGM0AKiN8+7MGKWTFNlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cT8YYC8j;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E859E606A31D
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 04:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E859E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cT8YYC8j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797480104; x=1829016104;
  h=date:from:to:cc:subject:message-id;
  bh=+VuCvE0c1XTHxPMve/P2MA2zfJWm/zuegxJ6mGLvh+E=;
  b=cT8YYC8jRD4odb4CB6AziWGTFGaigc0uSnm/si3tYMIGDwuT375WavOh
   6H51LDX3T36MKYPCTM64mMX15YdD3re6dnHQ179/0A9czDCFeN0aSsHIV
   z3wGrnh+5UO07IMWZa3RLiQa63cB/SmtGOJNnsgg3ffgFKOdWqfZ2+Ui3
   HynFE3RScSyXQdfRje3ZTdFrhcFhyq/XBtrhLaEEl/KI768PWDmQva9gC
   APEtJOBj4R82t+/ITG9wXK0D4oruKTLJeHwjMwRaO8GJxQKn2I356F1cB
   TJtvfmg2p9tDEY/o42V06DptnFD1M7aDgwMPoGdRStHlv7yPs8e8c4ucn
   g==;
X-CSE-ConnectionGUID: Zic2FKTWSBWqt8gaGN+uQw==
X-CSE-MsgGUID: JjdXE6PjRsaYtYS2q2Cv7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6593495"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6593495"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 20:01:44 -0800
X-CSE-ConnectionGUID: dvUjTykQTpqANNOLGQwUcA==
X-CSE-MsgGUID: /HWLp0Z+SzO6wGnzfyHB0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19190749"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 16 Dec 2026 20:01:42 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe2gW-0000000041v-0fiC;
	Thu, 17 Dec 2026 04:01:40 +0000
Date: Thu, 17 Dec 2026 05:01:34 +0100
From: kernel test robot <lkp@intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [linux-next:master 21912/22156]
 arch/arm64/boot/dts/allwinner/sun55i-a527-cubie-a5e.dtb: pinctrl@2000000
 (allwinner,sun55i-a523-pinctrl): interrupts: [[0, 69, 4], [0, 71, 4], [0, 73,
 4], [0, 75, 4], [0, 77, 4], [0, 79, 4], [0, 81, 4], [0, 83, 4], [0, 85, 4],
 [0, 140, 4]] is too short
Message-ID: <20261217045318.qfPLtF0I-lkp@intel.com>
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
head:   7689e5ba871e9f586cf016f475187f3a31f645bd
commit: 0ddc3f619a634427415a247b89ad6cb54e05e2a1 [21912/22156] Merge branch 'devel' into for-next
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261217/20261217045318.qfPLtF0I-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217045318.qfPLtF0I-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217045318.qfPLtF0I-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi:108.6-1146.4: Warning (unit_address_vs_reg): /soc: node has a reg or ranges property, but no unit name
>> arch/arm64/boot/dts/allwinner/sun55i-a527-cubie-a5e.dtb: pinctrl@2000000 (allwinner,sun55i-a523-pinctrl): interrupts: [[0, 69, 4], [0, 71, 4], [0, 73, 4], [0, 75, 4], [0, 77, 4], [0, 79, 4], [0, 81, 4], [0, 83, 4], [0, 85, 4], [0, 140, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
--
   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi:108.6-1146.4: Warning (unit_address_vs_reg): /soc: node has a reg or ranges property, but no unit name
>> arch/arm64/boot/dts/allwinner/sun55i-h728-x96qpro+.dtb: pinctrl@2000000 (allwinner,sun55i-a523-pinctrl): interrupts: [[0, 69, 4], [0, 71, 4], [0, 73, 4], [0, 75, 4], [0, 77, 4], [0, 79, 4], [0, 81, 4], [0, 83, 4], [0, 85, 4], [0, 140, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
--
   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi:108.6-1146.4: Warning (unit_address_vs_reg): /soc: node has a reg or ranges property, but no unit name
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: pinctrl@2000000 (allwinner,sun55i-a523-pinctrl): interrupts: [[0, 69, 4], [0, 71, 4], [0, 73, 4], [0, 75, 4], [0, 77, 4], [0, 79, 4], [0, 81, 4], [0, 83, 4], [0, 85, 4], [0, 140, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
--
   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi:108.6-1146.4: Warning (unit_address_vs_reg): /soc: node has a reg or ranges property, but no unit name
>> arch/arm64/boot/dts/allwinner/sun55i-t527-orangepi-4a.dtb: pinctrl@2000000 (allwinner,sun55i-a523-pinctrl): interrupts: [[0, 69, 4], [0, 71, 4], [0, 73, 4], [0, 75, 4], [0, 77, 4], [0, 79, 4], [0, 81, 4], [0, 83, 4], [0, 85, 4], [0, 140, 4]] is too short
   	from schema $id: http://devicetree.org/schemas/pinctrl/allwinner,sun55i-a523-pinctrl.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
