Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284434;
	b=AYomrprKXXGUGrwLncEX3UIa6iHg3Br5AVF5cQdQhRLchGhHh9G6fNBPQzxrT61DoGgo
	 BX43Q9AXbivSqyOYB6aKR3N4Xn+rrlddaZhsGoeWb73uXTZWz+1dRDCerZ3kUGU70qIR6
	 QiVhPR4Wk+xBk8PnsU3z83l2MLmQGNNN3jmHssYmbg1OaM/r8Za6FETFsqCzykXOnEgVn
	 xMW2NJvskE6senMpJMQJiSD6r8ol77/BSA7fGMvypE6HnGIGJW5jkMq8S2W3KkkdRKB7C
	 B0LteVx//swhM7B5GG27ZiI8nLm4JzCjGO91IeQmrSYXuWnXdoZxj0SVWt5oiwR9GeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284434;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vPSEiVTRIEreXIZ1Lb+ZhZ/gX6q3nuq+0JdIV9QjZ0M=;
	b=Zfk1AWszmArNjpHDJ0Y9TIELVNvCFzCagUyFAqHyebqo/5z0ov92UrpgsycHOsZOpyq6
	 QlJY5CdkHgkaP9Is9gMNon2mLJDjRQUXvYDGrtRmOp/nT13dAaGdwzFS1AA9PcogulmsL
	 utjYxUiJo6hLk52gPfsnHeLYROv+SqxmnURHxeu3l2fY/wFSITQlw8KwhrLSSWMxeZQhD
	 mKiZNTm6ewKLFPHgK4tIrD/K0A3R4NjyBQJFY+yzIK6x0VTbp2Odp2agngLZssoDzpjrJ
	 hZrQv3sBcWXPZe7XLxS4Zl5VJtMsBXT11eeNSjXpgMe9JhPoJx1lfO1kUfC+b9ybB+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZjTxMh9h;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E226A606A32D
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 07:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E226A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZjTxMh9h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796284433; x=1827820433;
  h=date:from:to:cc:subject:message-id;
  bh=vPSEiVTRIEreXIZ1Lb+ZhZ/gX6q3nuq+0JdIV9QjZ0M=;
  b=ZjTxMh9h6DBlIzrlfAatvTPU1zQRqZb8rkShs4zO3pkoOxzVhAQwygEp
   zXiXmCcFIQP6E4ClrCO/CRdmd2wVunGeig/QJ+2YlNYha09JFsVUX5qlw
   WeLjmLTDAlrHBuIDERq4HjXNYbhEVQmUE27a/NwFfhh2xU1ZqWvr+fqQM
   hAkcHxuci3oGusokSAi1E9KoGFsx6AzRZ7jj5ZcGGhlAVMCE5z4aikrxP
   Ab51cgM8gWvdAKQ0vZpeEojS/yViRdBnPGp5GfvsXhvU3kmwo6Q9T2g39
   UAehd87+Jv9DqQZp0sjJDOjtb6Z6EoHfg2IWZN5/D1gzhJjKrRPVjHLCP
   w==;
X-CSE-ConnectionGUID: sKrFBDOvTOalXmZaquuj9w==
X-CSE-MsgGUID: xsa0/WhuQDaVYUUbc3W5jw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5239309"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5239309"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:53:52 -0800
X-CSE-ConnectionGUID: 778X1fgRSG6+oVm1c7jDgQ==
X-CSE-MsgGUID: 3zca3zpjQAegXSzxKRLd4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13989435"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 02 Dec 2026 23:53:51 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ1dV-000000003cW-1vFi;
	Thu, 03 Dec 2026 07:53:49 +0000
Date: Thu, 03 Dec 2026 08:53:44 +0100
From: kernel test robot <lkp@intel.com>
To: Chris Morgan <macromorgan@hotmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Neil Armstrong <neil.armstrong@linaro.org>
Subject: drivers/gpu/drm/panel/panel-anbernic-td4310.c:238:9: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261203084504.JmvTbAcK-lkp@intel.com>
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
commit: a81b4fe69e7bd2667524182e76c635f04c1ead7e drm/panel: anbernic-td4310: Add RG Vita Pro panel
date:   6 months ago
config: powerpc64-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203084504.JmvTbAcK-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203084504.JmvTbAcK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a81b4fe69e7b ("drm/panel: anbernic-td4310: Add RG Vita Pro panel")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203084504.JmvTbAcK-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/panel/panel-anbernic-td4310.c:238:9: sparse: sparse: Initializer entry defined twice
   drivers/gpu/drm/panel/panel-anbernic-td4310.c:242:9: sparse:   also defined here

vim +238 drivers/gpu/drm/panel/panel-anbernic-td4310.c

   236	
   237	static const struct of_device_id panel_anbernic_td4310_of_match[] = {
 > 238		{
   239			.compatible = "anbernic,panel-vita-pro",
   240			.data = &anbernic_vitapro_info,
   241		},
   242		{ }
   243	};
   244	MODULE_DEVICE_TABLE(of, panel_anbernic_td4310_of_match);
   245	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
