Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980807;
	b=tthDObH4FpgQFMGAws/jYxRSlUJUxIxjjjDZC6pPOUYtilFExVBqZBy6P9Jcs6YYhqxs
	 2eFYoOrz6krDD7H7k8+UqpHxZUlXpx/QxA36dqN4+xTNvt/n+SDx+b9t4PhSgZ/F4xuce
	 7XHDu9BN4rkdXl6eyy4m9LEgrJvJj+BSuQN+2j9lThkIfTgAYTQAWa/wcLslks6lqGpRA
	 jS2cvtwC+Jalpmf7F/ZehxpD7wpX2GimJAhJdmSEMDBNQcDcxK6c4HSdPoJYKtMO1Jli1
	 4UFi0mXzPmPNwyvAZ+3E1zZQDIJYc/0WNK/XGrUIeLOIedzxWa8zG7/pWWiKqy56VeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980807;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wOPbiWO+VvsR5vzQu20naA9MRJ/UpGCUO3yzPw2fm+I=;
	b=GAYX7QGzLNsdFDVFUYzgXI8xJNDbZ5W+5KsbQvrMh/ODz+H4i7jwQKeN/vHcqm1V+z09
	 4jzLRZRAvDSBAPSU+nqcoXKuyML6xRwABBWvRpCITVOnOpWnEOSgpEgxzCLAcrtPTS4Sp
	 PLPzcUpDLLlCsH0xY+0fOtwnSANI6yfKE1CmqaIMZui31Opo5rQjeC56lS+zLUde0H8yc
	 8gAjEgyUoOAXB4uMVEyFVm6D41R9mNWCbemVpQ4DDW95nujXSRZ1F9BTbMShxft6pADrG
	 x+PzJFiUAUMK7fkjWutg0XlCcbzYRol7NpoVW4lAT4wi+fAeGcKhYeLOaJM2d33X4Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nztNTSHs;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898AE606A31C
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 19:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 898AE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nztNTSHs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795980807; x=1827516807;
  h=date:from:to:cc:subject:message-id;
  bh=VIViBceWZodlQzgU0c6V8qszyGgknz+ogm9NrdL26Zw=;
  b=nztNTSHsIg3cX1kXdDrKcQDt8Uxn6t0VXdBeo9nlVL6rRvpYgy0sO0jk
   L644HnZKfpzakKfbhsQ2jBKOgH1dNNz7rLOoHgcNmKbIBS37JNQ/Fos/h
   XGTlou0w3kn4mWNN12bKPery4F6rlByQP2q9BxAqL8B8ZsIe2z9IvmbQZ
   QqO+Q7UhB3mph7ptBk5XDOF2gnGkHQTl4SMnTQKBsZ3hqK4lo9HGpeOjy
   8N+t9W9I4bKt/nC8X40tJrR6qh8ab42sbrc8bKX4D5uKN590sVg6feRDH
   Ecr8QHE5t6/8E3b7xKHwR2+Ogg8Me/YS5vT5C/APVW4+MY95loz4IyGJN
   g==;
X-CSE-ConnectionGUID: OUxgcgYyT2W91ANQlYdLiw==
X-CSE-MsgGUID: 4XeZMqAMSaqKzjqV0IAe/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4719841"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4719841"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 11:33:26 -0800
X-CSE-ConnectionGUID: sUHO4MkaQqejAwbYvxmyCA==
X-CSE-MsgGUID: GHuoU9AATBuhZkuFyWZt0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12895329"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 29 Nov 2026 11:33:25 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXkeI-00000000178-3xsx;
	Sun, 29 Nov 2026 19:33:22 +0000
Date: Sun, 29 Nov 2026 20:33:20 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:fermata 401/444] ERROR: modpost:
 drivers/nvme/host/nvme-tcp.ko: symbol 'blk_mq_bpf_resume' undefined!
Message-ID: <20261129202613.gmIdV9wF-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux fermata
head:   a93b167d1893f89b1b1e647dac9b51925f94c2e5
commit: ab51fc17ec98547b2d1aee70d7097086be681687 [401/444] nvme-tcp: Let a struct_ops hold a request, its frame in the request
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261129/20261129202613.gmIdV9wF-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129202613.gmIdV9wF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129202613.gmIdV9wF-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/nvme/host/nvme-tcp.ko: symbol 'blk_mq_bpf_resume' undefined!
>> ERROR: modpost: drivers/nvme/host/nvme-tcp.ko: symbol 'blk_mq_bpf_keeper_unregister' undefined!
>> ERROR: modpost: drivers/nvme/host/nvme-tcp.ko: symbol 'blk_mq_bpf_keeper_register' undefined!
ERROR: modpost: drivers/net/mdio/mdio-cavium.ko: symbol '__delay' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'devm_of_clk_add_hw_provider' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'devm_clk_hw_register' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'of_clk_hw_simple_get' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
