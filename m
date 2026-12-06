Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556540;
	b=Ji5kHwNPSy3oT67Td7k87NXO8fb9qZOhO/h5GvPBuDjs53Ovtc9wxRoy6IT0p3gevSoK
	 MbpFhBbrVmgM7TnaJP2sW+xfMcrb9XGsLA4EChwT/D5DqoX1gUzbQSksDv/jAJgKEtJ43
	 OEBx7+2C3D9AiWpLYxxqnmC22orQhRRkEYJZ64wR7ix6C25XgAyJkBSO2h8ZLNgHHAvDt
	 crr+2sJ4G9Nw/YE9WWsGPGbtVd63+V2g7ZvjBpCdraKA/6MVqAroK5RY5CIc47iiMiJwO
	 Ibvp/+mpVGbJ8LlomwEeRn6cPeN362vAj5bJR3HKEko6/hRFuzp0FXD0hH0Y3EyBsTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556540;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=fvF6aLLx2u6Umrtxd367UM7S8N9vDF72DhtvKJkrObk=;
	b=eGZL6DLqwJKNS5fl9vVGrCvYZ5BqpJE82gqVpBddcwW3PAPxJ0eQqpgK1tyneID1yQpx
	 29Be/Ex6fkh1IcDGsnO0gcRmgZHzU/qlV4GlOlnsYpav9p0HG0LrKg44vkUtAFqDHevCq
	 vROqVrl8xG3fQOKGDp3upCIA7+VVtGM6n+Q2Mb+GniGgb2xNN8E8YOjNCroXlTPBSDZSm
	 GAmomq/7LP24wooJf31/9jIn8vlieH9oCOephPwAlo7z6WoqRJ6QNs0Pf+0xIs+w3SWnR
	 o07Xp81mMhtx14bDOcoPYHu8WkHZKhySLo48lEaoB/rT4CVm/2tr/1O62Y4DYt2daIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S2+CrzjT;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DB0606A6B3
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DB0606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S2+CrzjT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556540; x=1828092540;
  h=date:from:to:cc:subject:message-id;
  bh=fvF6aLLx2u6Umrtxd367UM7S8N9vDF72DhtvKJkrObk=;
  b=S2+CrzjTrhsCz6AHz5vCgeMdUB/PMVsUqYQ6icyqUUFoe8uz0iYHSeBS
   dBIsEwLeBx49wQD+5m7bl+LDGd+H1AQZ4z3XydQ243VJWPzfRKgStOuIw
   sGGgXULEOfb4Act9DQB8pq7pJMOweezl7ECQGjHjEt58SduLdmJ7efukh
   rkwV3Inh/0hTZRYQPfXjzQCMyz/CEJshnwHfvHDwp37dcY0sNUmFmSz8u
   NFr8uI6vcfX+p+3ZA3HCRMk4G9JPPU4Cn35URby0NHpsphKo+NouQcM9L
   WV4bf3Z89NE7oi+aywR1akIiNinQE+lNQuA2v+RDHJPvj2GW1M7v/CPJg
   A==;
X-CSE-ConnectionGUID: DZ9MENVLRjiCX16se4jhCw==
X-CSE-MsgGUID: bpKWgx3vQw+hPBzRatsj2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393320"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393320"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:57 -0800
X-CSE-ConnectionGUID: c4bCfJ2XSIWbkGmhARwbTg==
X-CSE-MsgGUID: iORtLHN3R6Szo2o2zuYL3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930827"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQH-000000004wp-1IuN;
	Sun, 06 Dec 2026 11:28:53 +0000
Date: Sun, 06 Dec 2026 12:28:33 +0100
From: kernel test robot <lkp@intel.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Felix Fietkau <nbd@nbd.name>
Subject: drivers/net/wireless/mediatek/mt76/npu.c:487:15: sparse:
 sparse: incorrect type in initializer (different base types)
Message-ID: <20261205065756.MAVmJQWB-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Lorenzo,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   28a23309c8e40d651faf4cc3cc9b71458a11b987
commit: 377aa17d2aedc98d1c3bbe7e49b22a0c76308b0e wifi: mt76: mt7996: Add NPU offload support to MT7996 driver
date:   1 year ago
config: arm-randconfig-r2310-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205065756.MAVmJQWB-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c99f32ca9e5361a2006927ca6839a4eb93832d0e)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205065756.MAVmJQWB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 377aa17d2aed ("wifi: mt76: mt7996: Add NPU offload support to MT7996 driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205065756.MAVmJQWB-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/wireless/mediatek/mt76/npu.c:487:15: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct airoha_npu * @@
   drivers/net/wireless/mediatek/mt76/npu.c:487:15: sparse:     expected void *__tmp
   drivers/net/wireless/mediatek/mt76/npu.c:487:15: sparse:     got struct airoha_npu *
>> drivers/net/wireless/mediatek/mt76/npu.c:492:19: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct airoha_ppe_dev * @@
   drivers/net/wireless/mediatek/mt76/npu.c:492:19: sparse:     expected void *__tmp
   drivers/net/wireless/mediatek/mt76/npu.c:492:19: sparse:     got struct airoha_ppe_dev *

vim +487 drivers/net/wireless/mediatek/mt76/npu.c

7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  479  
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  480  void mt76_npu_deinit(struct mt76_dev *dev)
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  481  {
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  482  	struct airoha_ppe_dev *ppe_dev;
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  483  	struct airoha_npu *npu;
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  484  
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  485  	mutex_lock(&dev->mutex);
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  486  
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17 @487  	npu = rcu_replace_pointer(dev->mmio.npu, NULL,
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  488  				  lockdep_is_held(&dev->mutex));
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  489  	if (npu)
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  490  		airoha_npu_put(npu);
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  491  
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17 @492  	ppe_dev = rcu_replace_pointer(dev->mmio.ppe_dev, NULL,

:::::: The code at line 487 was first introduced by commit
:::::: 7fb554b1b623c7da845521604bd05fa9570d07bc wifi: mt76: Introduce the NPU generic layer

:::::: TO: Lorenzo Bianconi <lorenzo@kernel.org>
:::::: CC: Felix Fietkau <nbd@nbd.name>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
