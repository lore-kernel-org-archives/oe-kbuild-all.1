Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795948757;
	b=p04EbfNKxA1hOOhzsOjIOe6IjlrOmeSCah9qcQbu/pGEvAcsZGhTtzaHmIZy9bs+gRZ2
	 +1gd+f7acy8KZvq0XHQAozDIuqwUdomfHs5zSLJXTUwiyfmU/5atxfBntjZzD2nt+WCrr
	 a5ynmbCzB3Y1H75HJkYXECkZ6AokTPzZ84Dz09siMznIVOZ9T7GiZ4Wj9MbXr2sWNH8F+
	 3VeTGolj0HXTtF2MlDadg6I+4cv1OKMfHCHu+l2bvM6hxzsvBCTjmZl6/jZJmk8r3V1/J
	 tPM+/rcZQRjRNtutRK6mnkFVHL/+u7pisuS1l5bW9XZsmoeYvNzLXf56fSzlqAccKIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948757;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NxYA41lOLyr3+2ECLMz6mAa+sRFrD2PFX21XIXoj1tY=;
	b=BDR+t2PfQMaKXgGKxnnUfb4bLQdWD0DNG91Ns0X7IjgPPv6l8h3VHGLaZIqtvsIF6w90
	 hISjHu854NRVis1R7a4y7xIIUNvhubFGpPHtOpgORxP4W5VaocHSGwVQUEn7JtY3ZH4EU
	 v2QBtjI5hh1JTebapzeBrc/Zu1c4doKsxlu2cMnXDko/dziuytRb1KibPix1SM6lQuRKg
	 S6MJ2jbmXYjwrAhC7dnWqWQe38pqyhyNaGi0hc7qav4vJGqn0DhrYFOxJLnLyan0suVWU
	 7D+FuGlPARDpwogQOArPZQCJSmrN4IKwTboEqI2SD+yfFS2cgY1ycnai7bo9OftV7cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R312forr;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1E5606A31C
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 10:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1E5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R312forr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795948757; x=1827484757;
  h=date:from:to:cc:subject:message-id;
  bh=IrOxDvAWJvbhy8GbuRQnN8+nwdHPpy4RTZIMDoGoPms=;
  b=R312forrASghqt36xy0JfyNgTdSzcrjW9zTt4YnoKXCeLr5Mp6Zy3Pmo
   4R+15IvBJ/aMaq4/lKNsJbgNVOzsdnZEk53tzeh9CIKyaN4kGiA2tpOi8
   7ace9nyjQ3nc9Ng2p2czEY9fTbwnKTWGGdHggvfFajjUiV3iJ4sVJYy9v
   hkaRdiExjN6ertAHKhjNHv9j3nbzn2f42i/Ru9GJ/SG0XVCEvQooVEOa0
   UKuu5WCJtsKpiXnTDchhHSWLMmOelbblYJ9N2e011w2f4cYIAmMwLpcpw
   2kqX6+XNCEJVMIbOk3ZToI3x0WpcoEYKCuUJa5AYDOhWLjUw2ggTwd6ys
   w==;
X-CSE-ConnectionGUID: PydIDOywTuCZxPnrvYyb7g==
X-CSE-MsgGUID: LDTkiWz/Rt6T8TSymrJbSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4882366"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4882366"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 02:39:16 -0800
X-CSE-ConnectionGUID: ksg2nFP0SfGxkhgp4FJnYw==
X-CSE-MsgGUID: y3ChY6WiS16WL28xfM9tBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="12957988"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 29 Nov 2026 02:39:15 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXcJM-0000000012M-3rWw;
	Sun, 29 Nov 2026 10:39:12 +0000
Date: Sun, 29 Nov 2026 11:38:42 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:xrp-ext 117/185] .tmp_gl_pci.o:undefined
 reference to `bpf_stats_enabled_key'
Message-ID: <20261129112942.tWMJj54L-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux xrp-ext
head:   8f4a18d558eae3d5fb4828eb8f85d1e7b4fa53e2
commit: f6f83905a287ba9fc1dbfb1ff529a6b6ea15afd2 [117/185] nvme-pci: Resubmit an XRP read from its completion
config: microblaze-randconfig-2200-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129112942.tWMJj54L-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129112942.tWMJj54L-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129112942.tWMJj54L-lkp@intel.com/

All errors (new ones prefixed by >>):

   microblaze-linux-ld: drivers/nvme/host/pci.o: in function `nvme_xrp_resubmit':
>> .tmp_gl_pci.o:(.text+0x2448): undefined reference to `bpf_stats_enabled_key'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
