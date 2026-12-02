Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192991;
	b=4K6XPRkMwOYus2HtN80eCKQk6tsdgKgmbYSWgCOtLBy3rlFEyzWgFcL7XzZbeNcXQXgw
	 5/YJ7+Jx3sg1vIxLku6rMs8LIc93ym0OwRr6rGt6XuP3v1nuD8ZPhG3UjoZGUiXF5d7Oy
	 GLYZog7G+w0+U+RDwOmk52hUmd1AA4ItUuFrhDNuUkraps59YEUdkuLDk0mxb8xd5v5UA
	 qtq3iR+sZxFxmcnGcoc8Gz6i2QdirUTBkAp8vgoPFCdot6WK8ZtxZj2yq86AbE6EDChec
	 3izCgAo5mer7qcN4iMxbrbJgE4GbGy0iPVNtNQ/rTPiSqBA8A9zaqScZrioWriTyouQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192991;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=paLoGnXMkWB8tI5Ov3zhVSaKraK+tJGXLG1AAWEAt/s=;
	b=xb2GXKaGtgOMILxmjH2pkt3QYRgaFXWI2v02TprClHgsRkqedLwitbSXNJEmKaNt6p38
	 AqoDkBP9af7liobVbySneO7Nv8U4HeOyvB2zrywKFGewNPfd46gZx8poE1JSR2aMzWy6I
	 saKNw5QRGyhoSgc2xf/ncueISbDPF5Sl58EAIZDt2Ygh/VXmg15e0uLmHJkNYReDOlyGd
	 +nmMGM0SrbCle8Vj2ifjlohqGCmT/hoSIZlo22G6vp2MV+Ifk3v4Txi9LbDnAKiFRwvnr
	 Kr0mhsDn/3e0WTTL1r/K0RhNiJcYU9+O0wE/RFhSjF31waZ/r969dOpDQLQNnpgMJAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e1aOf73v;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD96D606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 06:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD96D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e1aOf73v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796192991; x=1827728991;
  h=date:from:to:cc:subject:message-id;
  bh=paLoGnXMkWB8tI5Ov3zhVSaKraK+tJGXLG1AAWEAt/s=;
  b=e1aOf73vx9aw64s9FJA9WjWRqpFd2Gaf6AUtWV2anmMchMHq41XtDSQn
   lHs1O67O7qYDuFJLAG8GOgpXAYKwIDi6uBbt7j54ojms6xpaGMg7GrMqo
   cMHKxJrI6IF5EuZ4jOFMtzJ4Hiw/OTWGlOPeyFqz4ea3/ChF5JPNCVVns
   JL4zSJ0XWVkf5dfSPfZRKCT1aVvG7kwEG1kjtU2eGwgychQsWb1z93mTQ
   YeeSDWj49TprVQaOsFtFk9vrj+U+80xeL3vQ9CVQj43js0BYQFYuA26rA
   n69S9cyNz6Mix3nzIJ80NiEL9qrInwVUoZhnEL3WEXTlCgfTBXyrlGwsH
   Q==;
X-CSE-ConnectionGUID: jRBpeNQhRwiGHgIXkTx5OQ==
X-CSE-MsgGUID: 1+tsaxqrQyOCkY9W69XzZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5007103"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5007103"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 22:29:50 -0800
X-CSE-ConnectionGUID: nt5386IJRcKHVjX9vLPzAw==
X-CSE-MsgGUID: PgYFQ4wCTC+qv2gEuktcBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13681260"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 01 Dec 2026 22:29:49 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYdqd-000000002qQ-0pSr;
	Wed, 02 Dec 2026 06:29:47 +0000
Date: Wed, 02 Dec 2026 07:29:06 +0100
From: kernel test robot <lkp@intel.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bcain:hexagon 31/102] Warning:
 drivers/rpmsg/qcom_glink_native.c:130 struct member 'open_work' not described
 in 'qcom_glink'
Message-ID: <20261202072658.YJqKvqCg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bcain/linux.git hexagon
head:   82b1d711952768ad0734c46b4ade218fa43ad0bd
commit: 1f18d679d8150e97ed3c8975a3b511d3ad314aa7 [31/102] rpmsg: glink: auto-open channels listed in device tree
config: arc-randconfig-2200-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202072658.YJqKvqCg-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202072658.YJqKvqCg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202072658.YJqKvqCg-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/rpmsg/qcom_glink_native.c:130 struct member 'open_work' not described in 'qcom_glink'
>> Warning: drivers/rpmsg/qcom_glink_native.c:130 struct member 'open_work' not described in 'qcom_glink'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
