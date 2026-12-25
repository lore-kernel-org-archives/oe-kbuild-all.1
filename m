Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173506;
	b=U2fvRrCweKpaTjYvc0uVddsJ0g+LZRYdOiRnKGENpmiDJlSLRmSenWC04j5wz/lPCCPy
	 9YPms+KpgAS4edITU18dX4sMaIUYpJQ0OvqBJ5FoSBck7yxngvpZZ8kdqmbl1lnx8i7tS
	 BLuclSZYWpXm8nfLLJgf5ac12LjeZcIgFYMf2XlYr2OPxjrHprFnWvBM+BD1DpkApI0fe
	 F+P1RPnoSam1fY8rHUqD3GuRRM8v6cYOdTO0Pu6RV8zmQ7ltubfnUCxqTnk2W2cR6TQa8
	 2R5MkHHDr1Xb7Ux/T1SVsG52JmYCm89oyxd9JTTwNKdz8oMKnmL7V5xsoJxaYPZbgUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173506;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=btNqCexFVc6LkTwzYaZQDsPxNajDUbKycswzRCRUBBM=;
	b=Eaj4PFDJ8YKKcbQcfTJMEuCweQ+K6kPNryAp9TvPmdcovvFw8B1yNKVS1JcZhSL8ErH3
	 lwKIzeOiVzeee9U9QkdM682eBqiOQvkdnflWuJEzh+KM9DpKu8teKK+9rZIneoE2pNj/B
	 mU4BnuvGWsKQHeO7b70i5rH0zqvF/LwVY/ZhT9jfEOE8u6wN+mx8Y9gEURPq4evMkv7aZ
	 S7m3cZO3Cmm1+dMBxFggi9rwfmt23CzkHNiyYSJ73MfAiROhhh5oalio6G2BI66WICLbH
	 l5dUtnc3UpEdsCNWbOoRVjLwqHVxlfMamD0uAsrT+TOFZSkcdzLh98u2qmr1yopN+Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hg6GgnJY;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3566606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 04:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3566606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hg6GgnJY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798173505; x=1829709505;
  h=date:from:to:cc:subject:message-id;
  bh=btNqCexFVc6LkTwzYaZQDsPxNajDUbKycswzRCRUBBM=;
  b=Hg6GgnJYrO+kreTz1oT2KWicDsLXJ/fu0SLKm80Ujm4mzjp4kYRnCc4F
   En6/D6jn9BlxbK88LbsXidBKe1CVvIq7jvRnkMzEQVG69b++ZceM/1g1W
   cm6OCbimHmhKZStigPLaCRi/2tOWqz7yQSy8TTqQ4m4OI/YJDAc3XYRHU
   6xHBKmdFgvMrlot4G8dAs3G6GWJM9EA5+RIDqY1EsFpYN6WhTTqMg8QA/
   V88BybPVNJoY7X+FONRbhESxB8KDm62sUDGnenb8I15PoJImApYz6Rqs9
   0HOEgpPGCeEZYyujSdmXYLJ6A/w8X+lIjt3YS5plAHGrHktQCbISJkcMH
   g==;
X-CSE-ConnectionGUID: JNyLScrjR1+5+bO5jSv8EA==
X-CSE-MsgGUID: v/vOzf2iTsSvKUhNqWy+bA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7289941"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7289941"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 20:38:24 -0800
X-CSE-ConnectionGUID: iWwaHQGFTtCpNpksv8j/XQ==
X-CSE-MsgGUID: 47W924FuQVKlelaPSHkFig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21391844"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 24 Dec 2026 20:38:23 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgx4P-000000002BH-0nWF;
	Fri, 25 Dec 2026 04:38:21 +0000
Date: Fri, 25 Dec 2026 05:38:19 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 70/84]
 ERROR: modpost: drivers/spi/spi-ti-qspi.ko: symbol
 'spi_mem_compat_data_dummy_nbytes' undefined!
Message-ID: <20261225053233.LpYnklE3-lkp@intel.com>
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
commit: cf19e57a7db3b43ba9d4b2dd3d1f9a0045182c91 [70/84] spi: ti-qspi: Consume dummy cycles directly
config: arm-randconfig-2004-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225053233.LpYnklE3-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225053233.LpYnklE3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225053233.LpYnklE3-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/spi/spi-fsl-qspi.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
>> ERROR: modpost: drivers/spi/spi-ti-qspi.ko: symbol 'spi_mem_compat_data_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-rockchip-sfc.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-rockchip-sfc.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
