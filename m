Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167323;
	b=UmeyyvQP/Dh8o/iV3gtU/12B4UREJuX8cCsZ2HCZT7Jh8h6koOJV3OUSe1v/vl0hIig+
	 83zxmv0nJ46uIM6Ad1fDPuqLsTWXYSDsxo9hrDx3Yoy9l910v6WFtGV/tslaphO92wlKt
	 PYBhTiMfCV9FcFzqXrhovUbRiaGLz2Mxj0HPDYfr1AmPX7yiMV+R9Et9ea2afxyCiMgvB
	 AwcraEbeni1ebCzSdGd0ZkD3TVVju3yJfRqP5sYenhQZl4dq01lX6KV5utoU/AHA5Hi2C
	 7Rk91EGTeNDOpegsze6TIuRFn21gMfORtrg9wkQERpIwZ5BSIMtatSAOoOBA5LH2MGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167323;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=A/xdWmps9LpNshsk02OK2Wtap/rDc7wEYWJUho1qXO0=;
	b=zTaYh32JF97QCMq6PwVSdCZ29s5iGhhALPlm3P2w58+o+UhWjsNWZDbpMaCF6aVEhNC6
	 FIaktOM76X/MvsQLojRIS3U9R9tc9wyO/+UtGxekFnKaXxAY0Pq/afxykrc2KCo2/HkBg
	 P2w0jqFnZlukr/qQHFnonT4dvHdEHst0319LBeIdKNidj8UOIkMfOoQqrShoie8/7AlXL
	 tDRxAFknLujSx3p38ZtFNvUdIKSggcgnfLJWL7uixfw5O4aSioUIIw2LkUGZ42Liy2JI4
	 /MqvRXV2sGn2ewr5DQl/NYCaaWCc4oo8GVuP35juK4rbE0BF3iilGeQIf//+V4OEBAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RXAWr4ST;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F1B606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 02:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F1B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RXAWr4ST
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798167322; x=1829703322;
  h=date:from:to:cc:subject:message-id;
  bh=A/xdWmps9LpNshsk02OK2Wtap/rDc7wEYWJUho1qXO0=;
  b=RXAWr4STMny6BcZaCDytSfZ9UOagDfUwnFhWW8wmwsIsRSQ5w1RtVDpl
   4HFjML2dLCYFp/9wWL0V5uYZKusRGetHiEs9xWXTshpXpfjhCppre9JHO
   qeGNRHLkJwGKG39m9ffZNWl+Qvo66MZ2ab4AyGgjf1boOh0pNP0Us36Tj
   098R6SeDhJF29VfDF2/yRzhkzSU/wh+m4CLmJWnmtb1f5dIiHHKmyAKVq
   8XzJAOJC6NDhJfIiaOyaIBUHwMECaMAVZyL8AD8XRuaPz6rmie5DBWjq3
   js6lrrKifVAqVd6YK+nZVmSpKHo35qVFBh0z+AOFnbH1b9LRT4qekeulM
   Q==;
X-CSE-ConnectionGUID: xHaeksy5Q1eWQvaVyFooJQ==
X-CSE-MsgGUID: RQkutXE/QsSJ1CZBvTJOgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7192435"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7192435"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 18:55:22 -0800
X-CSE-ConnectionGUID: pu+xfTw0Tt6Cj23u4wK9Cw==
X-CSE-MsgGUID: +zsX9/nfQ06lDZf6BcBiPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19733049"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 24 Dec 2026 18:55:21 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgvSg-0000000028p-3yab;
	Fri, 25 Dec 2026 02:55:18 +0000
Date: Fri, 25 Dec 2026 03:54:35 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 57/84]
 ERROR: modpost: drivers/spi/spi-rockchip-sfc.ko: symbol
 'spi_mem_compat_dummy_buswidth' undefined!
Message-ID: <20261225034410.OVOcFJK3-lkp@intel.com>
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
commit: 23da862023f567c8783bb8a0cdbe4d62ac8612af [57/84] spi: rockchip-sfc: Consume dummy cycles directly
config: arm-randconfig-2004-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225034410.OVOcFJK3-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225034410.OVOcFJK3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225034410.OVOcFJK3-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/spi/spi-fsl-qspi.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
ERROR: modpost: drivers/spi/spi-rockchip-sfc.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
>> ERROR: modpost: drivers/spi/spi-rockchip-sfc.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
