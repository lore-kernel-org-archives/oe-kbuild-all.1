Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565724;
	b=5SkhKQKAuxwYPdid8WB4VkCwSAaO0wzZpSD8cDgqYzujDTaOKFdbiGuAYyaXMp5pqmgm
	 KQ3syaQQ4bmtRhY/CkRBMgtsiJYRXASmKPkccd745/gPUP+q7VDx3wVcE/NebSqB909sq
	 cXOdWuDkkCilTYGk8RrZpiJ2zWM/JvXZGdyGW/QDJfJdhz0uNuW5CPdWnV6Lmm60EuFsw
	 t1y2bTeghj4VG5lqtdfb5gUsUV9M6+PZhCZ8nKUEYKHhp9n6LHUSQNQeXv+wWWCFFa70s
	 aVdyZpqoyCcIX2ej+lqpXQX2llrt0ssNKop8sM8ZAwkTbxGT19mOvU/2/VJu3/cag8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565724;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=YUI82aBkc0Exch48y+/L5/gC5MBmgFIL3NEwD7VS4p4=;
	b=Ow7tPTUOLvl102LivM6kn44it060yShbG033X+znfY1o50ecokkMt+71LKr8GpzjVkNC
	 2/HOWs0WXrRyy1utnNp//CPcLYOdrwwaEgeQMtNMWrJmd3+mmMSjthGv8IuFl9AXWYL8e
	 lE+cBi7paDCe5a7yoGSqXFqzs9dQFwQKMFFG1AhMmjwNysfMZbEHDmSUysFZ6jsTr51LU
	 9TobIBO7Np7vTWFXBbcoLIpOQKl1Jut714xrG00bP90vB4HM/9/h07PrjUQfpvAcP3g/A
	 r/v0CjZxz4FlF8FUCpFoA3AjO3T/xDUUhVpVhrfg0sPgWTiFSf3t6oEoyjhhSySihyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I1Fqlpal;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8F5606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 14:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C8F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I1Fqlpal
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796565722; x=1828101722;
  h=date:from:to:cc:subject:message-id;
  bh=YUI82aBkc0Exch48y+/L5/gC5MBmgFIL3NEwD7VS4p4=;
  b=I1Fqlpal/5miu+aGUa2JgAgVeKChp92BfshBmSUXcJUfoMoCgyqngAVq
   8Dzgw+++Q6d8cNPqF5egJJoxaXMy+BWyX1JN33rzPdh8vkntoybGzypTH
   BGYOaUk5nO3b3ySjfG+rqmDZZaeR7OLWEOlGONkxOnZ3OuznYHhHzefp2
   21x/MDte990ssXc+MlxgREPDovWqKZwPACrgqSkvnh2REvOyCaHNYefHt
   f1fJoDEqp+jqkneCV/X8O5k4YsF1/oBSATf5sqxcOGyv6mppijHguz8z4
   yPhWXam/+sbldnrNYkV3Hr6J0hx6NwjUMCd/lx5MGOfj4hsdrmC328/8d
   w==;
X-CSE-ConnectionGUID: tFvuOeaPQxODEk9SJxiPVw==
X-CSE-MsgGUID: ABEuoTzAROG3EzJt8z/BlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5372747"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5372747"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 06:02:02 -0800
X-CSE-ConnectionGUID: blvJN9wVRVqI5MR4XA1Hxg==
X-CSE-MsgGUID: WErhzG0yTxyKGmLAztEytw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14384322"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 06 Dec 2026 06:02:01 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaCoQ-0000000052m-29bO;
	Sun, 06 Dec 2026 14:01:58 +0000
Date: Sun, 06 Dec 2026 15:01:28 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-pcs-v23 163/163] ERROR: modpost:
 drivers/net/pcs/pcs-mtk-usxgmii.ko: symbol 'mtk_xfi_tphy_valid_ctle'
 undefined!
Message-ID: <20261206150015.FhNa7pzu-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-pcs-v23
head:   cb5720c4c38140ac0a56c307ac8e7bfb22be73fb
commit: 71ebc34157f52de481ea2bfa16a4b15b26ff0469 [163/163] net: pcs: mtk-usxgmii: check link status and phy ctle before reset
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261206/20261206150015.FhNa7pzu-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206150015.FhNa7pzu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206150015.FhNa7pzu-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/net/mdio/mdio-cavium.ko: symbol '__delay' undefined!
>> ERROR: modpost: drivers/net/pcs/pcs-mtk-usxgmii.ko: symbol 'mtk_xfi_tphy_valid_ctle' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'devm_of_clk_add_hw_provider' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'devm_clk_hw_register' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'of_clk_hw_simple_get' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
