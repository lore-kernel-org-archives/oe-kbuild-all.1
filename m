Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290797;
	b=azK/aHm7nL5r2pf3TTjHuzIni8Z3zKjfOhLTkQVVYnty6gsHsYg+q5HYdFonq9v986XU
	 7tjfPSfa8+mbMcgE+YUGpWvimJV1wsZbAapK2lzj0bfShygE5R+b9ijr/VBrBuPiS7gJA
	 6jHWRWN5hTGylkQf73J7JoW2z8IKYWseB4Fv/7buV8An1NNXtlD2EJjvWtz776TXlLw7j
	 g5VReCDrO8e310dpylLYVj+nAGTTgq5zUdFXTfVI/ulgmpcpHPIm35fBLqgi4UNyQDqEd
	 4pFIf7WGWzMkdjadrwMjhbueBm901YVg9ruy4AI0X0aJHJ2wehl1aw0zPgcHp2Cpusg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290797;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0+h3e2OpvnwqGmgxyjDT0rq+v5AMf9Gso6qSKICFSno=;
	b=IPsQYQnx1wXXvrvbuonsl9nZ1TB9eTGp303dLy7cRTXZ8DnW5EQVmMFQ6+Zwy+abDEaG
	 mPJAU9nChoR7V+dJCGwGHqdUFT5DQQrYqCjhoMHrFmTqm4T9pZiIiEMOcN0CS01h8YApL
	 4X4Z8h7U2JgIzFJ42LwNDwKlylGq671cUdGmJRp1/3+JdjDEFmUCN+Jznth9yFIZo+L84
	 ST4m7Z50ytDKwG34D0hnhZMLkBKwBbLjbbfVVggheGXws4IxxU8TPEK7CfPd9jJ6+uZsk
	 pmhcz1fZX5tlTW0X+W+fPcCphJm2YMyICyVvghg/y0aT0Sw6wskg2/K636rPY7LX60w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FhChtHBj;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B01606A332
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 09:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B01606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FhChtHBj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796290795; x=1827826795;
  h=date:from:to:cc:subject:message-id;
  bh=0+h3e2OpvnwqGmgxyjDT0rq+v5AMf9Gso6qSKICFSno=;
  b=FhChtHBjsA+udlFPsFXE4hEPBIyQqsVyemSB32wsNES+WkuJAjyH1LFM
   mTTJjxd/Yp7MwHzG2aNhZjjiyldCBlW/V/pP6IZKMAt/oiIWJk407Sz0N
   QYs8wViGGitKCcZRaupWnI8p2afQ3CQBaZPFNqxA6FAgeWuniHdMAjoum
   vTToU6re3mWvK/6+XR8sT8AAJIgsVWOOmr0fn9uI7VJBTfzbjKBhEyeng
   GUICN6hHntBY8rtaofdUkcObIPyEbIXD0TgLD/WP3iNCBfU9jU8UGha+w
   JomUqRbTJoWaKW8ZWGmR95s/hCDUG+bA7cTBUle6hBEM1r/ByVGESXLhD
   g==;
X-CSE-ConnectionGUID: V7EXqAQIQYivUwVCVZMKUw==
X-CSE-MsgGUID: dcnFue/+ShmpalGVpegEFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5347976"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5347976"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:39:55 -0800
X-CSE-ConnectionGUID: m5J87SilSJ21jQBcFqRLpw==
X-CSE-MsgGUID: 8wKQEj/FTgaHq51XesIWpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14159109"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 01:39:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ3I7-000000003eu-30ya;
	Thu, 03 Dec 2026 09:39:51 +0000
Date: Thu, 03 Dec 2026 10:39:18 +0100
From: kernel test robot <lkp@intel.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Neil Armstrong <neil.armstrong@linaro.org>
Subject: drivers/gpu/drm/panel/panel-ilitek-ili9806e-dsi.c:547:9:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261203103336.YheDGZik-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 3bdd847ac2278d675e86000fced794fd61159974 drm/panel: ilitek-ili9806e: rename to specific DSI driver
date:   8 months ago
config: csky-randconfig-r2311-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203103336.YheDGZik-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203103336.YheDGZik-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3bdd847ac227 ("drm/panel: ilitek-ili9806e: rename to specific DSI driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203103336.YheDGZik-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/panel/panel-ilitek-ili9806e-dsi.c:547:9: sparse: sparse: Initializer entry defined twice
   drivers/gpu/drm/panel/panel-ilitek-ili9806e-dsi.c:548:9: sparse:   also defined here

vim +547 drivers/gpu/drm/panel/panel-ilitek-ili9806e-dsi.c

2108cdcee58b064 drivers/gpu/drm/panel/panel-ilitek-ili9806e.c Marek Vasut   2024-07-24  544  
baf272bac637d32 drivers/gpu/drm/panel/panel-ilitek-ili9806e.c Michael Walle 2024-06-26  545  static const struct of_device_id ili9806e_of_match[] = {
2108cdcee58b064 drivers/gpu/drm/panel/panel-ilitek-ili9806e.c Marek Vasut   2024-07-24  546  	{ .compatible = "densitron,dmt028vghmcmi-1d", .data = &dmt028vghmcmi_1d_desc },
baf272bac637d32 drivers/gpu/drm/panel/panel-ilitek-ili9806e.c Michael Walle 2024-06-26 @547  	{ .compatible = "ortustech,com35h3p70ulc", .data = &com35h3p70ulc_desc },
baf272bac637d32 drivers/gpu/drm/panel/panel-ilitek-ili9806e.c Michael Walle 2024-06-26  548  	{ }
baf272bac637d32 drivers/gpu/drm/panel/panel-ilitek-ili9806e.c Michael Walle 2024-06-26  549  };
baf272bac637d32 drivers/gpu/drm/panel/panel-ilitek-ili9806e.c Michael Walle 2024-06-26  550  MODULE_DEVICE_TABLE(of, ili9806e_of_match);
baf272bac637d32 drivers/gpu/drm/panel/panel-ilitek-ili9806e.c Michael Walle 2024-06-26  551  

:::::: The code at line 547 was first introduced by commit
:::::: baf272bac637d3275bb83c17ac849b44a4590655 drm/panel: add Ilitek ILI9806E panel driver

:::::: TO: Michael Walle <mwalle@kernel.org>
:::::: CC: Neil Armstrong <neil.armstrong@linaro.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
