Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915931;
	b=hfGigh5rtfWV7q+zLVMJQRmO8Gt5sQzfpf+oCOU8DPhCYzBbzlBqgU/2sOZGsGNudI3s
	 jBDPA6Z5g5Hm2AoaJJ+EPfqEQBcDfFB399T4PbGjasg7zYnKy+9MjIs2qhld7g+oa3WXr
	 Q4xdm/y1zCtwuNQMmoUfxaX3USxwbp0ejwyx9z56Bh79EZlEr13RPTZ2PZU2ZpECYFrmk
	 bBWKnjr6o3sfcfjEykx2iiES1m7tvGnfcVvrTKaP6AP8lj0a54uwL5r7OQYHDQZ1D+QO/
	 NA8Or/0nfcsgd2sUPYi1QWbTOCOzscocoLOKUCO3MlYYek8G/smNqomboYZGNGdv7QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915931;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bor0h5SzVO8rcbnjg4sT9ZEeKebUJVcOvhserTUSIhE=;
	b=HFUear6akas8NCGlyon3Ou1YEvjExov45XRETxxfXLTx3poSXAafw3cv9EqMLW33RUT7
	 Ma6Fknv2EcHHMxvxuEX82vNMWCtWpVBLVvUKDHPMWIRl3ZuHlTb/qBRW/JWqkrZQJpMQg
	 EgadV4cg9oS4i4p1Z2d64OjF84YWXrueECPNrDpKGvPm0lS5Z+2PHTW/8VCnNLtf6uThS
	 vvua0Cuqyb01utGoJwPzxKKMKWqhx/Xw+6UzPUFosgebQ60LMtgxOqVVKL/RSyGWBaD5I
	 o8auh1q+uQAd0zZj3pB9rgoyueOrXBnDW+qbDEXOyQwKMcVjqgpbWEc1amQtdL6Y5FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P2v6seEY;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EA6606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 05:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43EA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P2v6seEY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797915931; x=1829451931;
  h=date:from:to:cc:subject:message-id;
  bh=bor0h5SzVO8rcbnjg4sT9ZEeKebUJVcOvhserTUSIhE=;
  b=P2v6seEYsmfmjF7IYoJsQHDCl9jylf+eZIreL7VvjY3wuyM/YXOI7C7t
   l+ceeYl8T+bsYWUkpHQoVbSG/ycB6kfcwSyekSijelDYZiyCxoLXpxEho
   Yrp3GMWBRdXB5pfa1XwmO2Of2yex5iFA1hy/UJ9PtOyP78boNdM4Gy6PB
   prOkuvr9XlN2HEA+3WCOGrbxIXMiPnf+61yD8XlyqRykhY+rwZAa+j11p
   XYgBPlWOHoChbKdM3QacOZAS1aSwDu6Z5ZPBdRUL4wjHgibxO0y+dpQWh
   Em9HCuRfaVKf8VEjAgLRnfFObXYvabjG22cJ8N2ovvAvpq5LLgOOK5eki
   Q==;
X-CSE-ConnectionGUID: LJ/wfZIDT9Sgkv7YJqp5IA==
X-CSE-MsgGUID: OFnb50v3R+a67uWcYIavGw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6901680"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6901680"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:05:30 -0800
X-CSE-ConnectionGUID: 2eItHRCsRyWionFqh4eZjg==
X-CSE-MsgGUID: umsDtfpITkKRnup7+Xx/JA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19667689"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 21 Dec 2026 21:05:30 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfs3z-000000000fL-30du;
	Tue, 22 Dec 2026 05:05:27 +0000
Date: Tue, 22 Dec 2026 06:05:21 +0100
From: kernel test robot <lkp@intel.com>
To: Alexander Lobakin <aleksander.lobakin@intel.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [alobakin:libeth 15/15] Warning:
 drivers/net/ethernet/intel/idpf/idpf_lib.c:2198 function parameter 'uc' not
 described in 'idpf_set_rx_mode_async'
Message-ID: <20261222060230.yv7KB8rd-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/alobakin/linux libeth
head:   4edd43afd98412a3f4502aed01eec5dde274f481
commit: 4edd43afd98412a3f4502aed01eec5dde274f481 [15/15] idpf: switch to .ndo_set_rx_mode_async()
config: um-randconfig-2200-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222060230.yv7KB8rd-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222060230.yv7KB8rd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222060230.yv7KB8rd-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/net/ethernet/intel/idpf/idpf_lib.c:2198 function parameter 'uc' not described in 'idpf_set_rx_mode_async'
>> Warning: drivers/net/ethernet/intel/idpf/idpf_lib.c:2198 function parameter 'mc' not described in 'idpf_set_rx_mode_async'
>> Warning: drivers/net/ethernet/intel/idpf/idpf_lib.c:2198 expecting prototype for idpf_set_rx_mode(). Prototype was for idpf_set_rx_mode_async() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
