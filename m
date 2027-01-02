Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896017;
	b=xixHwY3ViZ/+X2n2Tg3XRluBVpNP0eqO27Skji+7dbzGvQZXGdlCmgQQXFW8mp8fJlKQ
	 rAdvHTVMCZWf1g3J6rRoYRDdVPmwc+6vi6yYBTud44zanELnWol+ma7dAGqMMr8JFemQ8
	 mBLo0CFYwKy+7f+nfoZcF0dq/bDUhfLBHx9p0x8Cx4F/n8ElYSGUn/lZhqSkHhnb43yOK
	 MBL4tW3tSARU+WGjq/KKqxSfjDkO26F1n0XdpqFiPAjaipkxey39/clmaJ5UxhGiFusOM
	 4+V3Qy/2Jj8kyucsWQCTpy4if9N+GPY+jt7z7dUgw3CXuEHmuRRF4LbJRvNEg8tF2GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896017;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=uH1DEvPegvORt9AQx9nLpEEG2ESGRCmanqz796Ey23E=;
	b=5emDUVcDZl0pSySy6JEoH189u/kaLPR29/WPyvQX00LXXP+XGhLgW+jIKxohtF4NZZr/
	 taL1RL61WaJUIImr1oxi3nWAchUad05B/MxkRdE1xwv9B/f6IGYpyqYvaHjTrKTIjppWq
	 FWOVsOWwSLwgX42Nl5ATkI6h9Sy3Gfmst893ROrJU5FlfFFK1feqUc1rCciu2C4J0NCx4
	 g+/FIs7twXNiygOzs94/JHUI3gQZSIq3TwZ4MmMVEHR3jUKWoza+RPBKbGlJNXw/UxcU3
	 lRSmAsALMCGI8IUXbm07xLQKXq+4oVlbRgmFhR/ZBTxkawGIJfV7eMB+HMm39Un5qcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y1dcCfHY;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897CA606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 13:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y1dcCfHY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798896016; x=1830432016;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=uH1DEvPegvORt9AQx9nLpEEG2ESGRCmanqz796Ey23E=;
  b=Y1dcCfHYB6buCexcjSAED16WU0gd7ZSJCnMqYzU2iQnUCnA4OEicVan0
   MvsDcAHTFmJRLTbIg8X3lZ8kj5R2FoJkFCIbFkciM/Z+D8+eaPcAmoz2r
   KCz0N0pMeH/My1tMsf6SXUIoB/E92aOGbLyTVOVAENYrW4Hv8Btc3NieB
   9WETZcX0mxNzK1SLks2Mva++41r2thSHzlXiXxD4EY9JFmYXQSGi68slQ
   lRn059+sJjIikfafRm9XsG91jJOwK2HtY9VfRI/R0j4aCMh4R08Wuhf+0
   DDPoMoIXLCqNwruKevcyxtobaZT7oYFCSKo5/A80fCEwv/UPkQPKTNp07
   g==;
X-CSE-ConnectionGUID: QVGsVbQkQkirGVeTPm+wwA==
X-CSE-MsgGUID: 1yqJzSQIT2mOBsVwXLIDrw==
X-IronPort-AV: E=McAfee;i="6800,10657,12013"; a="7726319"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7726319"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 05:20:15 -0800
X-CSE-ConnectionGUID: HaqslSjxTZeVwcGetjLp/w==
X-CSE-MsgGUID: GjyOsCP4T267TC4m6wMayA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="22968193"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 02 Jan 2027 05:20:14 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjz1n-000000001I3-2iL0;
	Sat, 02 Jan 2027 13:20:11 +0000
Date: Sat, 02 Jan 2027 14:19:58 +0100
From: kernel test robot <lkp@intel.com>
To: "Stefan =?utf-8?Q?D=C3=B6singer"?= <stefandoesinger@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [stefandoesinger-zx297520:dlink 48/154] FATAL ERROR: Unable
 to parse input tree
Message-ID: <20270102141413.kpd1PfYZ-lkp@intel.com>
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
head:   e670c28bf33fb8a93621dd2537cffbcac687087d
commit: f8a0e6e9c5726ccf9b9b8286a221c72ae46e6b14 [48/154] ARM: zte: Add a driver for zx29 watchdog timers.
config: nios2-allnoconfig (https://download.01.org/0day-ci/archive/20270102/20270102141413.kpd1PfYZ-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102141413.kpd1PfYZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102141413.kpd1PfYZ-lkp@intel.com/

All errors (new ones prefixed by >>):

   Lexical error: Documentation/devicetree/bindings/watchdog/zte,zx-wdt.example.dts:18.15-20 Unexpected 'Ipsum'
   Error: Documentation/devicetree/bindings/watchdog/zte,zx-wdt.example.dts:18.15-20 syntax error
>> FATAL ERROR: Unable to parse input tree

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
