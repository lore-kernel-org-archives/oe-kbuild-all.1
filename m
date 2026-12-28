Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476514;
	b=RacvXX6Jzkm2d21nA7xSUuxxlar5ZN5ovBPUgxEOsKOkakBVGPtr9du7XGzUXXpJXzSg
	 6c6dyf31HBKAMmemX7kQFxqEQe8bWmmnLupEGTEjjuZ1X6hODrNmCeuQvHy+xGvm/JMMe
	 5GxQpmo/hAUqkzZYQ5fwteVPYJ/+Epij7I8XlzdwnbrJrT8OdYe+09nbkQX5mQrMgz0HS
	 z73zGu1S4TecgOzoA3kiXp3Zj7+v6vyX0ihllYYAp270EZR2fzIHxGXIQ5qphRIbtF/hF
	 wKGR+1UZ2MEowv5AgaOeWmeqzOAvWt9N+ABVqR6G/HLMExSEyTDqphDuXv2iryn71mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476514;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zWXc8vG2MUDU3Ozlo/mEWU0jkhGodfPV2wHmRRPb1d8=;
	b=jV+zrziRTAfhpmil6PNMeKzPWXx4OAO5BICX8i1qIR4aZayThcu9LNmuDPewoNScjQUL
	 jG1PJQdUNSFgLlYy/wnRG9EUiBsn/3BZY6jWyvuTM3nXMxn8PlTboVdan7cPyvSE/srgP
	 2kBoSawL79BlY+ugzkRuG0wf4sfU9jZ5xDpWgocvJgg9G3WCYQN0PtjzAkgLBoND6jSJR
	 /54b2nuqFa7mg2jk8dd9+kUc7HHnnVQYnO7VIocvRi7PhaeUC//TfQOOpAWAv+C8Bf1eh
	 i5tsnRtr1RKG/lj21GI3mjoPyFYnc0m0pIZz2q+WWi0OYQRM5/R9zhX0Z63oCd2iD7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Tz/eCqhQ";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B499606A31F
	for <oe-kbuild-all@lists.linux.dev>; Mon, 28 Dec 2026 16:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B499606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tz/eCqhQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798476513; x=1830012513;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zWXc8vG2MUDU3Ozlo/mEWU0jkhGodfPV2wHmRRPb1d8=;
  b=Tz/eCqhQNcRcDjbUenUrMfqA+tCon2NLeTGq4fWlBOAeDdhp7xVkL+eZ
   LlzAInGC1mT6bk9L/WYD83Dvy03/spq30a5ZY6Sz42l1S1y+hUSriZ4IB
   zhVvlEe2AK9e/5zgQMIb1JaaetWnngeGMNvPt7SxMZxOQGL+box7xNB74
   v+lewajrokl16y2oAM0Bmu5eBe7V/a1Km5pb2BpoW70BV/OpWNbuQow01
   CHDqiC0ufRCmwl+8ZRoRLXOnD9a80F8siFTXzd5j/E5zClNr1t9mVzVw8
   dCgxXGy9lYMl6Sd7L666em6E6ThPeqUh6wTIXX+v++/bylZGtv39XIME/
   g==;
X-CSE-ConnectionGUID: Be8l+p5sT4uSpPh0T96VcQ==
X-CSE-MsgGUID: Mk9olPfXTyWaZo1tppuN2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7376513"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7376513"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 08:48:32 -0800
X-CSE-ConnectionGUID: DP0weGVCSD26VR5mIUXTZQ==
X-CSE-MsgGUID: +bLzgKNyTaev7i56g9726w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20141972"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 28 Dec 2026 08:48:26 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiDtY-000000003mN-0r9C;
	Mon, 28 Dec 2026 16:48:24 +0000
Date: Mon, 28 Dec 2026 17:47:38 +0100
From: kernel test robot <lkp@intel.com>
To: Andreas Kemnade <andreas@kemnade.info>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Marek Vasut <marex@denx.de>, Aaro Koskinen <aaro.koskinen@iki.fi>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
	hns@goldelico.com
Cc: oe-kbuild-all@lists.linux.dev, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Andreas Kemnade <andreas@kemnade.info>
Subject: Re: [PATCH v2 07/11] drm/bridge: tc358762: read back ID register
Message-ID: <20261228174405.tt6h1vXF-lkp@intel.com>
References: <20261228-b2-panel-via-bridge-v2-7-d33db8c0c0b5@kemnade.info>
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
Content-Disposition: inline
In-Reply-To: <20261228-b2-panel-via-bridge-v2-7-d33db8c0c0b5@kemnade.info>

Hi Andreas,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 9ca8ec2d657977718af097b914509fa4fe7e482a]

url:    https://github.com/intel-lab-lkp/linux/commits/Andreas-Kemnade/dt-bindings-display-panel-Add-panel-for-Epson-Moverio-BT-200/20261228-120954
base:   9ca8ec2d657977718af097b914509fa4fe7e482a
patch link:    https://lore.kernel.org/r/20261228-b2-panel-via-bridge-v2-7-d33db8c0c0b5%40kemnade.info
patch subject: [PATCH v2 07/11] drm/bridge: tc358762: read back ID register
config: sparc64-randconfig-2001-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228174405.tt6h1vXF-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228174405.tt6h1vXF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261228174405.tt6h1vXF-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/linux/device.h:15,
                    from include/linux/blk_types.h:11,
                    from include/linux/writeback.h:13,
                    from include/linux/memcontrol.h:23,
                    from include/linux/swap.h:9,
                    from include/linux/suspend.h:5,
                    from include/linux/regulator/consumer.h:35,
                    from drivers/gpu/drm/bridge/tc358762.c:20:
   drivers/gpu/drm/bridge/tc358762.c: In function 'tc358762_read':
>> drivers/gpu/drm/bridge/tc358762.c:140:21: warning: format '%d' expects argument of type 'int', but argument 3 has type 'ssize_t' {aka 'long int'} [-Wformat=]
      dev_err(ctx->dev, "gen read failed: %d\n", ret);
                        ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:110:16: note: in definition of macro 'dev_printk_index_wrap'
      _p_func(dev, fmt, ##__VA_ARGS__);   \
                   ^~~
   include/linux/dev_printk.h:154:49: note: in expansion of macro 'dev_fmt'
     dev_printk_index_wrap(_dev_err, KERN_ERR, dev, dev_fmt(fmt), ##__VA_ARGS__)
                                                    ^~~~~~~
   drivers/gpu/drm/bridge/tc358762.c:140:3: note: in expansion of macro 'dev_err'
      dev_err(ctx->dev, "gen read failed: %d\n", ret);
      ^~~~~~~


vim +140 drivers/gpu/drm/bridge/tc358762.c

   128	
   129	static int tc358762_read(struct tc358762 *ctx, u16 addr, u32 *val)
   130	{
   131		struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
   132		ssize_t ret;
   133		u8 addr_buf[2];
   134		u8 buf[4];
   135	
   136		put_unaligned_le16(addr, addr_buf);
   137	
   138		ret = mipi_dsi_generic_read(dsi, addr_buf, 2, buf, sizeof(buf));
   139		if (ret < 0) {
 > 140			dev_err(ctx->dev, "gen read failed: %d\n", ret);
   141			return ret;
   142		}
   143		dev_dbg(ctx->dev, "read return %02x %02x %02x %02x\n",
   144			buf[0], buf[1], buf[2], buf[3]);
   145	
   146		*val = get_unaligned_le32(buf);
   147		return ret;
   148	}
   149	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
