Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905615;
	b=SpIR7Cs0OZ1PcWvKgKlzx/ceKjje2g90iQJccGC49gvmoS/2ZhoKT8wLat+ACGF8Mx2P
	 dv2c8bT5zyau3wXnjuAKYNFwOkTp+R6Llc88RHj17GKBvh0g656riqnwNFLjsOjOOubnd
	 86ICiTm76ubZ1YbjahjhCDxbKhbfRe93MXzemfek3IP6N/oXXBhcpgKeAuGo3aoZXEevT
	 OMrsHan3kKY6BsQy+Ggxpjt8//uIn0VPIsYhPWxWV1YPhrVqoHmlv1xieQKPzqR9LVobo
	 K59zNa0eMzfnzIvhfC7NrSlKxX5XIKF/HM/jJwK17LtD5cgyZ4/kzGKPcn30m+u5zLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905615;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ksYPqMiZVlEwSh1sDNWAk2HMsBV1SpkGVkLBbKzpnCw=;
	b=ECy0f/Dqta2QQ7w74EPro6D3AP1RtvqO9TiewyTx6Wsleqok/2t4SWGPTjUh0pyu5NkA
	 Jah0FdprpH8Fb2Zczs1GPYY71BskuGQdELwqPVZtbUR6/sqOCQKX6Z8vkuR0FZkhBvPp5
	 rPmB406gHj4AVVFx03PKFFWLv0eWe/RH8if1LXhlnN3qienYypo4nl1u1a8Fun5ac67/G
	 GEvzdu7apNI2WXjOZUrLmpfHJGJrtpeLnTvi3bQYV+y0hdb+RC9RpnN+uJvF2BRgyenhS
	 LE4J83CQOFzwZ2yjp0nxpxat+3PVHKelFR6jBiPKj7FSRkyDOfm9+L+3S6BDTGwieaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VzTlbUbj;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B1E606A31D
	for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 12:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B1E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VzTlbUbj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905615; x=1828441615;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ksYPqMiZVlEwSh1sDNWAk2HMsBV1SpkGVkLBbKzpnCw=;
  b=VzTlbUbjLqMpbW/zuyc6sV1O1JxYiMj+FQFECSzo7WlLBxNnhcdm/yPT
   rtw5pabaxJ34aTP3wVf3uyFQz6CWEhMkAvX3Ps6GxN6L+ruwXkHgiiJGy
   oYUOhC0ktyVOzz4fmZBefFwsjwhH+j/I+0YLdfZEY1TIeC72v80WM8nJy
   81GfxP9gW2gprSAjZxGvyVaKAokN7bfDWC9eYe0X6B59YwUHMIPwkgDRj
   /JPGlFmesYBpnyXoxZNHaYdShsbYa32JQhTO7ci+HTb7RaxfmpWGXz8KB
   hy6BGn5OT2NY8h+bh/3oUf1NPQCE2va5cuhG+NkM0ovSMPqEomRWH81Va
   Q==;
X-CSE-ConnectionGUID: gD69h7/hRBSifdMyMq/Ulw==
X-CSE-MsgGUID: Isr9R64LRKa58eMNFIqMRw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5805201"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5805201"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:26:55 -0800
X-CSE-ConnectionGUID: gRUkG3WWR02pnAls2qG5EA==
X-CSE-MsgGUID: S2/PBOsVQY2uGLBD5F2xEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15592810"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 10 Dec 2026 04:26:53 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbdEY-0000000061X-3SkV;
	Thu, 10 Dec 2026 12:26:50 +0000
Date: Thu, 10 Dec 2026 20:26:43 +0800
From: kernel test robot <lkp@intel.com>
To: Dmitry Baryshkov <lumag@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] regulator: qcom-rpmh: don't read back XOB resources
Message-ID: <20261210201619.1tlW7XZ5-lkp@intel.com>
References: <20261209-fix-sm8150-rpmh-v1-1-181f292c1ce4@oss.qualcomm.com>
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
In-Reply-To: <20261209-fix-sm8150-rpmh-v1-1-181f292c1ce4@oss.qualcomm.com>

Hi Dmitry,

kernel test robot noticed the following build warnings:

[auto build test WARNING on d14d00a5fea1ee2540be6a2238314b7ba1e41f86]

url:    https://github.com/intel-lab-lkp/linux/commits/Dmitry-Baryshkov/regulator-qcom-rpmh-don-t-read-back-XOB-resources/20261209-153923
base:   d14d00a5fea1ee2540be6a2238314b7ba1e41f86
patch link:    https://lore.kernel.org/r/20261209-fix-sm8150-rpmh-v1-1-181f292c1ce4%40oss.qualcomm.com
patch subject: [PATCH] regulator: qcom-rpmh: don't read back XOB resources
config: nios2-allmodconfig (https://download.01.org/0day-ci/archive/20261210/20261210201619.1tlW7XZ5-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210201619.1tlW7XZ5-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210201619.1tlW7XZ5-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/regulator/qcom-rpmh-regulator.c:508 function parameter 'rsc_name' not described in 'rpmh_regulator_is_xob_resource'
>> Warning: drivers/regulator/qcom-rpmh-regulator.c:508 expecting prototype for rpmh_regulator_init_vreg(). Prototype was for rpmh_regulator_is_xob_resource() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
