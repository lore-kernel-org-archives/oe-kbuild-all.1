Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158019;
	b=tMUCXYoEE/wXivbGgZkZfpUy0Qlx4cf4NokWB9mtOSN9mDBmKwuxSvxUL1ASCcNUP+AA
	 EAUefuy0+rOaQBROTxROQtC4uDd4etFXqaHBcBvXBWjJUeeFzmRNn/NAqTUabXJgHZ9wb
	 berKj3wLGD5MQvef5JDec/NM53JM6q2mJDJtnWUj68ClR3I25ZwK+R9VshrYE343oBBKn
	 rNPtV9WpOs/Z+eBQxV+vEvjFrjvvAKR1H3ucRMjfQ+odAMBZoGQ/5aEId2rwdADwLT1uc
	 Uc3jrBgVHaxdnftI1VE2PERTIb4XQUaV3rhFeyPUrfVnpaL9G2q1xoue6eZew5r/RXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158019;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=KJSgxAy7eXsEphGbH4US930y5SZE8x54FMIJaSRLvbs=;
	b=OS1kdDzxIpeQZMdBc5cVvW/TVNay5QT9nGH8VLLdhtc9cBvbU8eXzpC5stlA+XGfSRwt
	 xTzBIp3S2CaM/SxkReRxL+ZFxJHkw5JsmqXjOhHWUqJ7z0e5dERbEhFJizoKmjDdsLntV
	 s6Je8YG78GJcRgbGJQyLcqFccprtI8QRvwePP9zvlgQWAfzSv8T8uKqp+H1wjeLDAqkFG
	 G3vJxqhZVhNcvfDKiMwG1IvwRLzLwRjWoSnCHixO/rIAPuTfqKC2k91TneTjcVWmu/Q+F
	 CB1Pxhao2IZDpkdonKX3yzPn6Qy1Xe9OBRbZMirVGnTND04A5pgwR7wQ4EqCtiOu0Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFcudDuU;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AED4606A320
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 00:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AED4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFcudDuU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798158019; x=1829694019;
  h=date:from:to:cc:subject:message-id;
  bh=KJSgxAy7eXsEphGbH4US930y5SZE8x54FMIJaSRLvbs=;
  b=KFcudDuUSzB9SxvAoXjD3zYKnLGRnxyMMIUpsIfHjGnWoZZ6cLSH6doB
   GcWrnaWIj1TNnOjs7lOLzfm1Zg1vSFYZpHhBngrxnwoDf6YbgYuiq4Gjd
   Ftdg/LMEp/LtB5JhYkuo8uUZhdIbt7ldbnzOpWxZOPdnBGyHGDtrlNzIy
   jE8oxRyVtsRY2UuRmmMzQ4LZXBY2i1nnOa3h72ZyXgT+Ag9rWENbuDo+h
   kfij9zR2RIdlrSCLun40bKKTUKUAGQ/RWip6xnd8ZjDeLkMQOYdeAMw34
   cq5NyFFaeRPk85RgKnjx6jIYr1dOAmeg/Cr4fRotu8nCiEReE23lweLie
   Q==;
X-CSE-ConnectionGUID: aoZrnC96THS3bA6ttoIbaw==
X-CSE-MsgGUID: jCJXHJG1Q2qlqZ6p8wvPzg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7197694"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7197694"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 16:20:18 -0800
X-CSE-ConnectionGUID: nBOXgI/qQ86Qso41EZ/y7A==
X-CSE-MsgGUID: mOSFU3aaQYihBmgt7bzxdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19722463"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 24 Dec 2026 16:20:17 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgt2d-00000000253-08EU;
	Fri, 25 Dec 2026 00:20:15 +0000
Date: Fri, 25 Dec 2026 01:19:32 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: oe-kbuild-all@lists.linux.dev, Haibo Chen <haibo.chen@nxp.com>
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 34/84]
 ERROR: modpost: drivers/spi/spi-fsl-qspi.ko: symbol
 'spi_mem_compat_dummy_buswidth' undefined!
Message-ID: <20261225011344.Ng2DKBBp-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/miquelraynal/linux-0day.git macronix/upstreaming/spi-mem-cycles
head:   f3ae4ecf33642ae2cfbdf230fab1a66d39f74d44
commit: 6e394d52af529c3b4306d659a6a7daeee8509ee6 [34/84] spi: fsl-qspi: Consume dummy cycles directly
config: arm-randconfig-2004-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225011344.Ng2DKBBp-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225011344.Ng2DKBBp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225011344.Ng2DKBBp-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/spi/spi-fsl-qspi.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
