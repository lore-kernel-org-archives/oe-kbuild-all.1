Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622393;
	b=hD2SaZ3KVUU6Ah+LHk/zlFhR2+4zV6026efUE1FDT10tqOJY9g04J5bI3B1KOccIQU2i
	 1Zudc6C2dwbNx2AN5TnmNgmwgdTWAFSQUV+mloKITtpgVjgk2MrWC+FX57wsA7U7XCoAi
	 LuSCodyzGE9bvwWU9Q1eKbPk2grP2TAwJu59nDzBxqVsG3BOUdLAG9WW+Bi14sd3i3p9G
	 4THu6LE/NunjIG5nh2uWVv4AhF6JfYq9/oeoWeuUxhR2wXWeUVAOzzzFJyx1Z40whmsTi
	 RLlltR+u6EHw1QgWPtlfXgJZF1pN7KHpNkByT/JZdcJt+Hm6OYmo7O78dtu80TrrwUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622393;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=8e0+iZgiVDjP4svnkLJ57vmA97XiHu4AlmPyMt+qeaY=;
	b=Vbu/C420HU2vDU/MD226FhQNTFuwoC7koh/5241mu45usEw+kTt3Il/PdjfH0FoU70De
	 SRqoz4JWK0HUyIU1Mt0Qvfn4PuVnPS5unz9weu6Q60rOXo+soud8dY70fzR+/7HElCCbn
	 +9oTRq/R2yV3VwhV5a8+5pAQnY2C4afkKdlP+ep5qUN5qvfU9owf2oVzTPjdufATZvkmn
	 qVRrU5SgqVfwJoijq8ueQueKn2JAzBI6dpIrlFaH3zufN7fvnibdz3fy78YUPh6bROMvl
	 qfKTm48/Fnzy8FpRgFfGwBaTgyjJ8uEgi+z4VUIfQ0S9T2lZ9NCek0qVBaCSSOz22HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jVD3wXsy;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCAF9606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 09:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCAF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jVD3wXsy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798622393; x=1830158393;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=8e0+iZgiVDjP4svnkLJ57vmA97XiHu4AlmPyMt+qeaY=;
  b=jVD3wXsyUpMDofhIL5+nfjiU+5C+r3VVzRvm8zW+4JZT9u/FISXi5jh6
   wVyTV8AzCpcEAzxgVJqs4M28ElwlbLx2eEokw7DaZoyTyRzVF0bDKBQop
   6OroyjW8E+QplwZPlm+i1cj+MKyOQr4gCgdpKeN7uVjGr5g9SNLQdUVlH
   6TFdJSOeWKUPKbQvtu49kfAioXlUcF7DtoPaGtYc5TPHNMZbEFPEIEvHS
   wxXxTAkfQmIocVarebO6Kk7Ek2RPYkhG87RJAdoFj3UnINkB+RbdhAk+R
   uKiO4Rx7DBTP7QLwPezF90vx7z3DEd+9SU3yPSv5m7+PobVbqZH3iwF7Y
   g==;
X-CSE-ConnectionGUID: Q8zpszNJR76wYdqSxgeZBA==
X-CSE-MsgGUID: Y6qvTJPQTzeiCnoXsNGntQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7437106"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7437106"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 01:19:52 -0800
X-CSE-ConnectionGUID: ffKXEIOxTs2dB72QVY5rzQ==
X-CSE-MsgGUID: x+CznHafS3Cb5jfQRsW6jg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22299792"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 30 Dec 2026 01:19:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xipqW-000000004ZJ-3FhD;
	Wed, 30 Dec 2026 09:19:48 +0000
Date: Wed, 30 Dec 2026 10:19:40 +0100
From: kernel test robot <lkp@intel.com>
To: OpenCode <opencode@localhost>
Cc: oe-kbuild-all@lists.linux.dev,
 "Stefan =?utf-8?Q?D=C3=B6singer"?= <stefandoesinger@gmail.com>
Subject: [stefandoesinger-zx297520:dlink 139/150]
 drivers/net/wireless/realtek/rtl8xxxu/8192e.c:523:62: warning: 'snprintf'
 output may be truncated before the last format character
Message-ID: <20261230101239.oPvhrQ90-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://gitlab.com/stefandoesinger/zx297520-kernel dlink
head:   7a71e9d1e0809b556ecdf13499a76dc95f3524f7
commit: 7d432dd7156fe16c0b3b977726461734f3fa31f1 [139/150] wifi: rtl8xxxu: Add an experimental RTL8192ES SDIO frontend
config: powerpc64-randconfig-2000-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230101239.oPvhrQ90-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230101239.oPvhrQ90-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230101239.oPvhrQ90-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/wireless/realtek/rtl8xxxu/8192e.c: In function 'rtl8192eu_identify_chip':
>> drivers/net/wireless/realtek/rtl8xxxu/8192e.c:523:62: warning: 'snprintf' output may be truncated before the last format character [-Wformat-truncation=]
     523 |  snprintf(priv->chip_name, sizeof(priv->chip_name), "819%uE%c",
         |                                                              ^
   drivers/net/wireless/realtek/rtl8xxxu/8192e.c:523:2: note: 'snprintf' output between 7 and 9 bytes into a destination of size 8
     523 |  snprintf(priv->chip_name, sizeof(priv->chip_name), "819%uE%c",
         |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     524 |    priv->tx_paths, bus);
         |    ~~~~~~~~~~~~~~~~~~~~


vim +/snprintf +523 drivers/net/wireless/realtek/rtl8xxxu/8192e.c

   495	
   496	static int rtl8192eu_identify_chip(struct rtl8xxxu_priv *priv)
   497	{
   498		struct device *dev = priv->dev;
   499		char bus = priv->bus_ops->type == RTL8XXXU_BUS_SDIO ? 'S' : 'U';
   500		u32 val32, bonding, sys_cfg, vendor;
   501		int ret = 0;
   502	
   503		sys_cfg = rtl8xxxu_read32(priv, REG_SYS_CFG);
   504		priv->chip_cut = u32_get_bits(sys_cfg, SYS_CFG_CHIP_VERSION_MASK);
   505		if (sys_cfg & SYS_CFG_TRP_VAUX_EN) {
   506			dev_info(dev, "Unsupported test chip\n");
   507			ret = -ENOTSUPP;
   508			goto out;
   509		}
   510	
   511		bonding = rtl8xxxu_read32(priv, REG_HPON_FSM);
   512		bonding &= HPON_FSM_BONDING_MASK;
   513		if (bonding == HPON_FSM_BONDING_1T2R) {
   514			priv->tx_paths = 1;
   515			priv->rtl_chip = RTL8191E;
   516		} else {
   517			priv->tx_paths = 2;
   518			priv->rtl_chip = RTL8192E;
   519		}
   520		priv->rf_paths = 2;
   521		priv->rx_paths = 2;
   522		priv->has_wifi = 1;
 > 523		snprintf(priv->chip_name, sizeof(priv->chip_name), "819%uE%c",
   524			 priv->tx_paths, bus);
   525	
   526		vendor = sys_cfg & SYS_CFG_VENDOR_EXT_MASK;
   527		rtl8xxxu_identify_vendor_2bits(priv, vendor);
   528	
   529		val32 = rtl8xxxu_read32(priv, REG_GPIO_OUTSTS);
   530		priv->rom_rev = u32_get_bits(val32, GPIO_RF_RL_ID);
   531	
   532		rtl8xxxu_config_endpoints_sie(priv);
   533	
   534		/*
   535		 * Fallback for devices that do not provide REG_NORMAL_SIE_EP_TX
   536		 */
   537		if (!priv->ep_tx_count)
   538			ret = rtl8xxxu_config_endpoints_no_sie(priv);
   539	
   540	out:
   541		return ret;
   542	}
   543	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
