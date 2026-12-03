Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298364;
	b=28hF8nVbjgaAe4oqVfvyTAfV0XQ00UzrBfWdg3QbaUn1kvmsRezfopHPdkku8+ZdIK1O
	 7xVD7jOXxffgxDXnttkmDtRrt+Cl5YqZSegogSyr4y4pizIwmrCi04iX8nrFqCjxfg6fB
	 3h0Bk1u/QdpP7OXzkCYOnUo7HxgmYUfZ7VKiq1vj31RZGdVNpls+kUPUSLIt3WH3H8X/G
	 w7MOiuAvC1OnQHrkL+7Q1+qAd93yKX1Eyj0lkwUBgHg/pE9Rfw9VeNUYAI3v0FkOVgxxZ
	 G9HJ1TWJ8KfSmrAoUxW4lag2Q7N6Xkh18aIu3z26TDbo+1+EZjcOI3eMr9brXD4o9rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298364;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cGLv8GAJ8fMnx4tvwXnRtFJQEz0Ok9E/3P8bEj2BFxM=;
	b=EIdNZUUtXw9AJPSOw5hjXG8a1bJfkm4CvFVOBPt33csfUordA3EUuwnEBCYjQNiNto3b
	 WKOjRmS5ejVEvD03iZw2cjWkQqqtketGwZKDOOkOLxGAAVP3JxCidKAkSi6Fu8qV21+Cp
	 bqSUgxCIgUsAZbyty8NSX2ASpmKkU6J7O9Fvbpy7fQncdaLrNy33q1f/ZipK8L75hr6LR
	 mm5Wt8Iw+YJCj1L2zlrKJyY84eNoOCH72EO5De0Wtfs1UDjPZu7Flygt+SPeB0G0MS/Ka
	 pLWAdGmFn3aRMn0SVvi53X02fxPTA/fcsflUUTzB6mOkKcLXRcSD3u9aZw3hRyQXjIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CAxTsj11;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED30606A683
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 11:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED30606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CAxTsj11
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796298363; x=1827834363;
  h=date:from:to:cc:subject:message-id;
  bh=cGLv8GAJ8fMnx4tvwXnRtFJQEz0Ok9E/3P8bEj2BFxM=;
  b=CAxTsj11Asrt9ueZLAloZ2Q+r3NBEqsH9XxACpd5C/IVfDNqYctnnu48
   VrM9Lv1elDWk6TKpL5kuGVQbAqkXnBugNZuwNdKAP6f7kNnSYBy3lTIyn
   0qJmxFtYbHu6oMPqjIuXkxU6KLTPsI/F5oje9pFUqJzETyqgiHeBFNbNS
   hkYl07a5yBmImpKZeT+Q3Q8UMt8lB0cF5xH1yM2EcUpOMaEFvO3rdXcp4
   8ZL4ehMngVjCc/R5Y1sUEHpf6edM2J1qGYlThxOMMkAM0/LeIkJ4QTGqQ
   CyiUdaK+t2EGGOzkwA3IDPF01WLWfa/VrgA7uBNDWbo0dP5rsgZZm37VY
   Q==;
X-CSE-ConnectionGUID: K/PD2eRJRuijRPvQlmwjEg==
X-CSE-MsgGUID: XgKDoCOJQPGqN8e6ftGDqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5104501"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5104501"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:46:02 -0800
X-CSE-ConnectionGUID: SksL/eXaTjmB/0T853tgyQ==
X-CSE-MsgGUID: P0DPML0bRVqbA00aA5aOGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14061799"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 03 Dec 2026 03:46:01 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ5GA-000000003iY-3CLV;
	Thu, 03 Dec 2026 11:45:58 +0000
Date: Thu, 03 Dec 2026 12:45:58 +0100
From: kernel test robot <lkp@intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Linus Walleij <linusw@kernel.org>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>
Subject: drivers/pinctrl/meson/pinctrl-amlogic-a4.c:1093:9: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261203123655.oKOTKRys-lkp@intel.com>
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
commit: d184b5fef6178e721c8c3d0f65eed63aba419f74 pinctrl: meson: extend build coverage with COMPILE_TEST=y
date:   11 months ago
config: sparc64-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203123655.oKOTKRys-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203123655.oKOTKRys-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d184b5fef617 ("pinctrl: meson: extend build coverage with COMPILE_TEST=y")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203123655.oKOTKRys-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/pinctrl/meson/pinctrl-amlogic-a4.c:1093:9: sparse: sparse: Initializer entry defined twice
   drivers/pinctrl/meson/pinctrl-amlogic-a4.c:1094:9: sparse:   also defined here

vim +1093 drivers/pinctrl/meson/pinctrl-amlogic-a4.c

6e9be3abb78c2f Xianwei Zhao   2025-02-12  1089  
6e9be3abb78c2f Xianwei Zhao   2025-02-12  1090  static const struct of_device_id aml_pctl_of_match[] = {
6e9be3abb78c2f Xianwei Zhao   2025-02-12  1091  	{ .compatible = "amlogic,pinctrl-a4", },
1f8e5dfddaa794 Xianwei Zhao   2025-05-27  1092  	{ .compatible = "amlogic,pinctrl-s7", .data = &s7_priv_data, },
1f8e5dfddaa794 Xianwei Zhao   2025-05-27 @1093  	{ .compatible = "amlogic,pinctrl-s6", .data = &s6_priv_data, },
6e9be3abb78c2f Xianwei Zhao   2025-02-12  1094  	{ /* sentinel */ }
6e9be3abb78c2f Xianwei Zhao   2025-02-12  1095  };
bd7c2312128e31 Alexey Gladkov 2025-08-14  1096  MODULE_DEVICE_TABLE(of, aml_pctl_of_match);
6e9be3abb78c2f Xianwei Zhao   2025-02-12  1097  

:::::: The code at line 1093 was first introduced by commit
:::::: 1f8e5dfddaa794c97a80b2a9952be368d8fdee6e pinctrl: meson: support amlogic S6/S7/S7D SoC

:::::: TO: Xianwei Zhao <xianwei.zhao@amlogic.com>
:::::: CC: Linus Walleij <linus.walleij@linaro.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
