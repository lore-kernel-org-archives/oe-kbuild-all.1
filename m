Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690693;
	b=bLA8KJkBEIs86f2SQeinQGsoJTi42v4uZJLNZQzHEBRt0uomYiBkCCSBvlvxQ2GDQ/EJ
	 /y0e+K6Ea3/yFdLDf4y0ImUoD1bWwYqdbwrtzwEZIANCXybMAwO745vw4Udz6JvLYBhz2
	 JuL7i9l9Lnr7pLWw0NuMP3NES1KySqv1HiZrc7cvwg0aPxa7/4vfy7EDpbl5I2YPWX/k5
	 0YBaAcaTxJuhsfYl1xDT7A2QLmwXiwwj+bsmHUqmEDeebFvdSHAjku74/xFKWNkGwcwKx
	 JsUUbi4ZH2qXLTAryfQ+r01Yhy10NsZPDAihMJlSsZIeY8MQnxPZTMtFXv73viHU2RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690693;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=9Lp7VvQJJyqAkzT3ZtRxI+D+2mcwRnOmrexhkOwEoIE=;
	b=vkt6CbHj6UypUA1NdHQlaYCPbDB8ehDjNr7pncPQvlzmW3lp/kq3vo6MJYcNf74Kaidg
	 B2rJ3FhYtFQydQoZ5prkzVODRaqQD+6Vx9rqWxacM1c3KJGl86nh50PLWVD5WNKziIt2k
	 H7/dB9JJonexpFDY3fLAS+KNQ11OpeeOUW9PK/aC/IDSSeP7WyCx3v6xVV3OFYfnZdazd
	 tbDNCClDBSklNu2Xm7aV5LZih8tZ+JUi3/Y42ge477thmSFoN/iNKfTwHuY18rgUAZyuI
	 tstryWzEVtHiraTYl32auRBLsz1SmgY0M0TxYG6y81FAnfhKqJEldzP+NkE+1OUX1gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hsiFxVZS;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B6B606A332
	for <oe-kbuild-all@lists.linux.dev>; Sat, 19 Dec 2026 14:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B6B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hsiFxVZS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797690693; x=1829226693;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9Lp7VvQJJyqAkzT3ZtRxI+D+2mcwRnOmrexhkOwEoIE=;
  b=hsiFxVZSu3B/v5gcEMtQDI1BnnJ9Bpgu4MhkpBdRXlRKZc3mT6v0Z6qk
   ADXQqbsBJkryxPfTIpAYncvtVD0uuvcsLnvY2BcFLcIEqhoYaif+Hqwtk
   b3I03jjp6hIXx2Z+UO+08lr7oy6PEWka0XfYBB78DmW5WjlAXT5P9INl7
   E+S3wJ4OggITzOXjBrldEl6nayxH9amrZJGWmiZpexq658rm+IQCJmPHp
   qkVc1vke4jpFkx1h2QwTSd45XWsc4ej8UAq3Q50V5aRRdYoCQv8jjpHoq
   17Tw5KAIXLM3uskwhy3x+EqgSuRIcYHibX/KPVa++vXBYm2/Dj41sSWbI
   A==;
X-CSE-ConnectionGUID: 8sXyncmYQFipcE+J/s4C6w==
X-CSE-MsgGUID: qW9Nej5YRSigdr4NtoLG7g==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6717258"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6717258"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 06:31:32 -0800
X-CSE-ConnectionGUID: 920Pe2tGQiydS6jqNvG8+Q==
X-CSE-MsgGUID: INUU5UwyRCyaP3ylQ7wYoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="19923858"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 19 Dec 2026 06:31:26 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xevT1-000000004yX-41Ft;
	Sat, 19 Dec 2026 14:31:23 +0000
Date: Sat, 19 Dec 2026 15:30:24 +0100
From: kernel test robot <lkp@intel.com>
To: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jordan Crouse <jordan@cosmicpenguin.net>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Jon Hunter <jonathanh@nvidia.com>,
	Romain Gantois <romain.gantois@bootlin.com>,
	Robert Marko <robimarko@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH v16 32/70] pmdomain: qcom: Add a driver for CPR-Hardened
Message-ID: <20261219151942.ev3zEIBO-lkp@intel.com>
References: <20261219-cpr3-gfx-v16-32-34de6f321794@oss.qualcomm.com>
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
In-Reply-To: <20261219-cpr3-gfx-v16-32-34de6f321794@oss.qualcomm.com>

Hi Dmitry,

kernel test robot noticed the following build errors:

[auto build test ERROR on 4ec6bc80cce1534fe02ad10f031a47952b7affa7]

url:    https://github.com/intel-lab-lkp/linux/commits/Dmitry-Baryshkov-via-B4-Relay/drm-msm-a5xx-power-the-GPU-down-again-when-its-resume-fails/20261219-011127
base:   4ec6bc80cce1534fe02ad10f031a47952b7affa7
patch link:    https://lore.kernel.org/r/20261219-cpr3-gfx-v16-32-34de6f321794%40oss.qualcomm.com
patch subject: [PATCH v16 32/70] pmdomain: qcom: Add a driver for CPR-Hardened
config: arc-randconfig-2007-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219151942.ev3zEIBO-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219151942.ev3zEIBO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219151942.ev3zEIBO-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/pmdomain/core.c: In function 'genpd_queue_power_off_work':
>> drivers/pmdomain/core.c:1004:13: error: 'pm_wq' undeclared (first use in this function)
    1004 |  queue_work(pm_wq, &genpd->power_off_work);
         |             ^~~~~
   drivers/pmdomain/core.c:1004:13: note: each undeclared identifier is reported only once for each function it appears in
   drivers/pmdomain/core.c: In function 'genpd_dev_pm_qos_notifier':
>> drivers/pmdomain/core.c:1265:25: error: 'struct dev_pm_info' has no member named 'ignore_children'
    1265 |   if (!dev || dev->power.ignore_children)
         |                         ^
   drivers/pmdomain/core.c: In function 'rtpm_status_str':
>> drivers/pmdomain/core.c:3942:16: error: 'struct dev_pm_info' has no member named 'runtime_error'
    3942 |  if (dev->power.runtime_error)
         |                ^
>> drivers/pmdomain/core.c:3944:21: error: 'struct dev_pm_info' has no member named 'disable_depth'
    3944 |  else if (dev->power.disable_depth)
         |                     ^
>> drivers/pmdomain/core.c:3946:21: error: 'struct dev_pm_info' has no member named 'runtime_status'
    3946 |  else if (dev->power.runtime_status < ARRAY_SIZE(status_lookup))
         |                     ^
   drivers/pmdomain/core.c:3947:31: error: 'struct dev_pm_info' has no member named 'runtime_status'
    3947 |   p = status_lookup[dev->power.runtime_status];
         |                               ^
--
   drivers/pmdomain/governor.c: In function 'default_suspend_ok':
>> drivers/pmdomain/governor.c:90:17: error: 'struct dev_pm_info' has no member named 'ignore_children'
      90 |  if (!dev->power.ignore_children)
         |                 ^

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for PM_GENERIC_DOMAINS
   Depends on [n]: PM [=n]
   Selected by [m]:
   - QCOM_CPRH [=m] && (ARCH_QCOM || COMPILE_TEST [=y]) && HAS_IOMEM [=y] && QCOM_SMEM [=m]


vim +/pm_wq +1004 drivers/pmdomain/core.c

c8f0ea45169c57f drivers/base/power/domain.c Geert Uytterhoeven 2014-11-10   994  
29e47e2173349ee drivers/base/power/domain.c Ulf Hansson        2015-09-02   995  /**
86e12eac1f7f84b drivers/base/power/domain.c Ulf Hansson        2016-12-08   996   * genpd_queue_power_off_work - Queue up the execution of genpd_power_off().
a3d09c73492e57a drivers/base/power/domain.c Moritz Fischer     2016-01-27   997   * @genpd: PM domain to power off.
29e47e2173349ee drivers/base/power/domain.c Ulf Hansson        2015-09-02   998   *
86e12eac1f7f84b drivers/base/power/domain.c Ulf Hansson        2016-12-08   999   * Queue up the execution of genpd_power_off() unless it's already been done
29e47e2173349ee drivers/base/power/domain.c Ulf Hansson        2015-09-02  1000   * before.
29e47e2173349ee drivers/base/power/domain.c Ulf Hansson        2015-09-02  1001   */
29e47e2173349ee drivers/base/power/domain.c Ulf Hansson        2015-09-02  1002  static void genpd_queue_power_off_work(struct generic_pm_domain *genpd)
29e47e2173349ee drivers/base/power/domain.c Ulf Hansson        2015-09-02  1003  {
29e47e2173349ee drivers/base/power/domain.c Ulf Hansson        2015-09-02 @1004  	queue_work(pm_wq, &genpd->power_off_work);
29e47e2173349ee drivers/base/power/domain.c Ulf Hansson        2015-09-02  1005  }
29e47e2173349ee drivers/base/power/domain.c Ulf Hansson        2015-09-02  1006  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
