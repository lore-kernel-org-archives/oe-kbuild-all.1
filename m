Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283171;
	b=U5LGkhuIrmNvELy1uEnR4CLxrbclMrov3gvl0DN5Wx2wM2aTD8IT7xyzTUusmWrFRT0z
	 oPNOpSlV4spmiZzaxplT4FRrV8uXvJ7WFM6zSu47fqlBS+JGLuzYoPrQrMIHOMqswayQ2
	 wIOm9t7TbebAodKrHhPNCUVBXD5QcbfMCoKkVy+YdrfH4Vvgc1eXCTD00pkh0SOo2bDhj
	 74UIZoFnmrH7nspEg83On8s2pmtFRSyhYJ2edsNwr/tNl5VjAr21AntuNZTPMzJC3U85f
	 s2Er0QMIFyRa8yI+8iPTT9IlaXQTTnpwNIKhNFpG8A8rIBqSEwFY5dpKIYu7Mp54ZxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283171;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Leh5aTRfIPfnMy+rtdieEcNEk+6EvFGh+QpDp+N2Sec=;
	b=5RVOIHYtpCDsmbCkQgPWUskyBpF3uyjG9IYLDFn0KZ2B+rqctmSwCBRcxKb1QSW/6TED
	 Xs8+JMCL6HdTn4OUUEKzHDHHIgvvzdRPbu6TB+sJcuCHKS32qwi4j5fzOCq58TjM/+8ke
	 2kvgVK5zXxTeQyV0nf/eaNYfK+OQ/vpj2KLDWZENWlSow0nwXTLpMW+RlOXQ2p1+5Ym3i
	 chan8ktZoXa9yNCwWvKuWPxil7cfmVVmXWMwsu4hvKTPvTF03VjWPQnivk4z7sj26Q5Tv
	 CBqIvMElA1SsDiaqHjhGlo+DcjOoaxf+RJ25/ST7xBYbSmLKOQbhTxDiAWmfrWvJDFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="FW2G3/Un";
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84182606A330
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 07:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84182606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FW2G3/Un
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796283171; x=1827819171;
  h=date:from:to:cc:subject:message-id;
  bh=Leh5aTRfIPfnMy+rtdieEcNEk+6EvFGh+QpDp+N2Sec=;
  b=FW2G3/UnCtcPQ9PTZASXA9JxPcDzpfz2Z1iscqhXas2QMK6iSRmv4oUV
   6/GrYfcG/VbHwG4TlVzwiVkUEGzkrNrdrThspTyF0CXhu22k/uwMyw3Re
   WolLYHFIvKShDwzfTLXYoeqSwG4A8T5Se6jHnORMQJ0mtZME3OliODclA
   7hCijL2YNecuTFYljw+sFp4Qm5Lm4A3sNR+2u02LIn2X7nyZ+cHeUcplX
   Evx0O+8zRBiLzDXTzM+gV9qpFXCrzN3lQa9o1GR4+NG9060YWdDJOkGmN
   96aENoHnQdGbsVAWpSWgY+7JWboWcwIVPpBbZSsadSOlIV6teTEInC53Q
   A==;
X-CSE-ConnectionGUID: qefNAFw9QKiKOCJTn1lVlg==
X-CSE-MsgGUID: vZeNxEImRWGSn9cJEfHluw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5244376"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5244376"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:32:50 -0800
X-CSE-ConnectionGUID: TzglRXuoQaGchR4iuocngw==
X-CSE-MsgGUID: 0N8B6327TGyE52vTMZy9ww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13983953"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 02 Dec 2026 23:32:50 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ1J8-000000003aq-3ZYw;
	Thu, 03 Dec 2026 07:32:46 +0000
Date: Thu, 03 Dec 2026 08:32:04 +0100
From: kernel test robot <lkp@intel.com>
To: Ishu Brar <patches@brar.si>
Cc: oe-kbuild-all@lists.linux.dev,
 Neil Armstrong <neil.armstrong@linaro.org>
Subject: [linux-next:master 1376/14229]
 drivers/gpu/drm/panel/panel-samsung-ams644vk04.c:340:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203082655.O7XPSvGL-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: a72e7d5b3d038915e05a1c459b513e40f7e06ec2 [1376/14229] drm/panel: Add Samsung AMS644VK04 panel driver
config: microblaze-randconfig-r2308-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203082655.O7XPSvGL-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203082655.O7XPSvGL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203082655.O7XPSvGL-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/panel/panel-samsung-ams644vk04.c:340:9: sparse: sparse: Initializer entry defined twice
   drivers/gpu/drm/panel/panel-samsung-ams644vk04.c:341:9: sparse:   also defined here

vim +340 drivers/gpu/drm/panel/panel-samsung-ams644vk04.c

   338	
   339	static const struct of_device_id ams644vk04_of_match[] = {
 > 340		{ .compatible = "samsung,ams644vk04" },
   341		{ /* sentinel */ }
   342	};
   343	MODULE_DEVICE_TABLE(of, ams644vk04_of_match);
   344	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
