Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807132;
	b=MaVowBPGrl/q3+85K8HjGSGG6Bhd2jljdzt8JtEjbH1y/LFgT/dHMG7zGqp7ab5xMDWD
	 Ek/TSs1GriR96zVvkMUDi+0V3RCeRStfM79q9P6dkJNSMn4ab4j+KAUxmn8zL5lQvFpqm
	 hV3BBusuIrcXzEqLViJ5OC19E4g3n0siQun1SGGQ4XdBWLpPsbU3wCcZ5xzqqWd580rTH
	 VdQRuE5hUWPWS9UQZaU6a+PTtFhOdwa/lADtUn1b95fzw4K4TcHcLekQRkhj/HzGXf37z
	 iwhzQbANddpwaxmoyUvZ5RoDynICfqt3dIX8cfld2uFUPKrW97NJoHTl1auqltPhJLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=s1iMtmy3W33sWbVmpN5BcpplHg+M0FBp4BqNdV8YtSI=;
	b=nzTOGB5G2oSf9MIc0swvPp64HGLSIKRvIsVajQ1I35s9JJ0ypbEwwesFaX2W34EHAdh0
	 M4+dPt/L7M6/QY5fAWJVOt7gjYpstoQtlk60w8CwybDPKrLKfNk7/Sc/J0NpPs7lBs98y
	 tO3RcrZeCyhX6zbl/1HjEPy2QUwAfiqCXZBZKpbZGy8U44oC4Hh9A2SNw58Q8JPNMWoht
	 rAVNf0PIL6pAFa/DiloyJHV7JyhyXc2iAGTTb+MVjrHApITYUmiMSAdcw7mcWStpTATqU
	 tzJC1hLpoFXa88EfFlv/beUe4JypJjhzDzfysJuOe9X+wfdYrYPsBxmtH9Ft1FzStqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lJfxZcE1;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CE1606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 12:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6CE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lJfxZcE1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798807131; x=1830343131;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=s1iMtmy3W33sWbVmpN5BcpplHg+M0FBp4BqNdV8YtSI=;
  b=lJfxZcE199l+cc2c3Ipu8sokdAICn6AE214ZUaDjLOgDHr3qzH2UFMPv
   OLTDjwvKcr+ONSNqa8ZCxIJ9zY7sz8yx1K8coQ2hUEHHokC4ZymSBS1pN
   FCMvZulpssfrw3UK5WEJgX4ZrrgVzNsDJNBneuFlHC1D4l2bRR+J9JgN5
   ldgvXjdagYYqv+b0RMgEj0nKlJ0+BKuf/X1GAtLNE4Kg/4xlE9C5dJ0DG
   2QV9dNSiKIdAC4hlJpPzlA2aMY2bt+7pI18bF8b+FInHc+40A5ko0tSvj
   Ys3UdGvEhmbUdgBZXLz5MkD+oad4XxJKaxrkqUKvu5N+2/U/xPSfpgT47
   w==;
X-CSE-ConnectionGUID: GwCIvscXRg+ZtGxXsu9Sqw==
X-CSE-MsgGUID: 4zEP8uY1TMKUHuyr1NWDnA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7718158"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7718158"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 04:38:50 -0800
X-CSE-ConnectionGUID: 7VH9OujWQkO3iaPb0yRK7A==
X-CSE-MsgGUID: NDdVnstQTOKwkmLkyyYUhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="18254437"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 01 Jan 2027 04:38:49 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjbu9-000000000wF-46Vm;
	Fri, 01 Jan 2027 12:38:45 +0000
Date: Fri, 1 Jan 2027 13:37:51 +0100
From: kernel test robot <lkp@intel.com>
To: Heiko Stuebner <heiko@sntech.de>, ulfh@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, heiko@sntech.de,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] pmdomain: rockchip:  drop build-dependency on
 HAVE_ARM_SMCCC_DISCOVERY
Message-ID: <20270101133635.YVfxDz0t-lkp@intel.com>
References: <20261231235525.927531-1-heiko@sntech.de>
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
In-Reply-To: <20261231235525.927531-1-heiko@sntech.de>

Hi Heiko,

kernel test robot noticed the following build errors:

[auto build test ERROR on rockchip/for-next]
[also build test ERROR on linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Heiko-Stuebner/pmdomain-rockchip-drop-build-dependency-on-HAVE_ARM_SMCCC_DISCOVERY/20270101-005524
base:   https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git for-next
patch link:    https://lore.kernel.org/r/20261231235525.927531-1-heiko%40sntech.de
patch subject: [PATCH] pmdomain: rockchip:  drop build-dependency on HAVE_ARM_SMCCC_DISCOVERY
config: sh-randconfig-r2105-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101133635.YVfxDz0t-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101133635.YVfxDz0t-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101133635.YVfxDz0t-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   drivers/pmdomain/rockchip/pm-domains.c: In function 'rockchip_pd_regulator_enable':
>> drivers/pmdomain/rockchip/pm-domains.c:707:16: error: implicit declaration of function 'devm_of_regulator_get'; did you mean 'devm_regulator_get'? [-Werror=implicit-function-declaration]
     707 |   pd->supply = devm_of_regulator_get(pmu->dev, pd->node, "domain");
         |                ^~~~~~~~~~~~~~~~~~~~~
         |                devm_regulator_get
>> drivers/pmdomain/rockchip/pm-domains.c:707:14: warning: assignment to 'struct regulator *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     707 |   pd->supply = devm_of_regulator_get(pmu->dev, pd->node, "domain");
         |              ^
   cc1: some warnings being treated as errors


vim +707 drivers/pmdomain/rockchip/pm-domains.c

db6df2e3fc1626 Sebastian Reichel 2025-02-20  698  
db6df2e3fc1626 Sebastian Reichel 2025-02-20  699  static int rockchip_pd_regulator_enable(struct rockchip_pm_domain *pd)
db6df2e3fc1626 Sebastian Reichel 2025-02-20  700  {
db6df2e3fc1626 Sebastian Reichel 2025-02-20  701  	struct rockchip_pmu *pmu = pd->pmu;
db6df2e3fc1626 Sebastian Reichel 2025-02-20  702  
db6df2e3fc1626 Sebastian Reichel 2025-02-20  703  	if (!pd->info->need_regulator)
db6df2e3fc1626 Sebastian Reichel 2025-02-20  704  		return 0;
db6df2e3fc1626 Sebastian Reichel 2025-02-20  705  
db6df2e3fc1626 Sebastian Reichel 2025-02-20  706  	if (IS_ERR_OR_NULL(pd->supply)) {
db6df2e3fc1626 Sebastian Reichel 2025-02-20 @707  		pd->supply = devm_of_regulator_get(pmu->dev, pd->node, "domain");
db6df2e3fc1626 Sebastian Reichel 2025-02-20  708  
db6df2e3fc1626 Sebastian Reichel 2025-02-20  709  		if (IS_ERR(pd->supply))
db6df2e3fc1626 Sebastian Reichel 2025-02-20  710  			return PTR_ERR(pd->supply);
db6df2e3fc1626 Sebastian Reichel 2025-02-20  711  	}
db6df2e3fc1626 Sebastian Reichel 2025-02-20  712  
db6df2e3fc1626 Sebastian Reichel 2025-02-20  713  	return regulator_enable(pd->supply);
db6df2e3fc1626 Sebastian Reichel 2025-02-20  714  }
db6df2e3fc1626 Sebastian Reichel 2025-02-20  715  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
