Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660630;
	b=ZWXz2a1Y6GqF2MCCFY6yvR9Dd0fOyo/EMdSAAQ3959pykdw8771byzBsBAy++weTEsav
	 AL979pPDrCqEiqYY3SwKynarDBOuKMAUljvQgrCJF5x0iuSEcviQpGlTxW4Gt32CZShfc
	 dJ9O+cM45nZf9XROIjOewLeI/autZXzfDvn/Ckm+9P26foO5mE+PTy6wfdsQYaE3+gmyI
	 YIuJpMv4zREbvcEjKdpSPQW3c+AIse+hEQWeHHrn5eJz2H16nhUxjzwAcII4grXCrP+qD
	 3dgp+tYB0gkPWlkEBnjn02a5rsagrK79yYo4LALSEqxDf0wGQOszDrXS3fh3INuwhoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660630;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3obr81ENENveK9nia+XGtGsv8JmiAK0+S6tFwrB4kN0=;
	b=W1OIvgG12OITI8KgN4jM3ht8pLPMp6pT/mkiE8GKrxRSRV2RMYO72/KL48bwlovs58qk
	 BDwoXbO6LzWKn6wAepbG85iF0xrJ+OcjX95YEIreZj55nkG7OT7q1wDljE4HSmV0bFikU
	 xyWps7vC4LJySmhtYekHN9pueBeNe7BQiutb8FgybHMr6jAa/tZLUB9BTXW+0wzG2lqnc
	 qANscx/hkRr8hQxjo1p1SPXg2EfDvops1xUh/PvffNUAW8EfQ1t59X4Xv6dE11cz8WvQS
	 D8MbozRYYVHruzIpSXJy1C3koSrTxjfzWD225ns0Kp+z4XL/ua6rrPzlNU1HIu+VNxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HVDfXvxD;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B9C606A31F
	for <oe-kbuild-all@lists.linux.dev>; Mon,  7 Dec 2026 16:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16B9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HVDfXvxD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796660630; x=1828196630;
  h=date:from:to:cc:subject:message-id;
  bh=3obr81ENENveK9nia+XGtGsv8JmiAK0+S6tFwrB4kN0=;
  b=HVDfXvxDGJzDjgTuGRl1/xkbsYf1vJNCQ1cw3niiCaUyrou7Sj/F0dcM
   4eCSZuWN2gCG7plBcQyJW88hv/FhFtlBbnD5JeGTB6ChaRRISVfwcQD+6
   PFS/F1K+BenNMbYTFXHKe7AaU9h49Ttw9qRai/54XwMvMQVl47Ptp1iEY
   CH+bCx490cP61Z1Gbp4Viqre1zd+biJRQbuYPSBopqYHlQCKuEWwSvFkN
   a5XHuZay93QxIs2gIhlBEVguEZ+xszFnCyqly8kZpoOe5xB5pWAqBv8Uj
   opQR/aheyzF4A5EzsU14KwJpKj3+AXrMFIItEFRS5tB1qOcBNQUQZLLBm
   Q==;
X-CSE-ConnectionGUID: bQoOho7cSKmmRRxZdKc7ew==
X-CSE-MsgGUID: 4ucwu+giQ2K5AY1oCMXPsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5682820"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5682820"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:23:49 -0800
X-CSE-ConnectionGUID: AH2gLKuISHerGY3lmTSTiA==
X-CSE-MsgGUID: RltoroqmT6mN3104162KuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16490446"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 07 Dec 2026 08:23:47 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xabVA-000000005ZG-3fSE;
	Mon, 07 Dec 2026 16:23:44 +0000
Date: Mon, 07 Dec 2026 17:23:08 +0100
From: kernel test robot <lkp@intel.com>
To: Scott Mayhew <smayhew@redhat.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Anna Schumaker <anna.schumaker@hammerspace.com>,
 Christoph Hellwig <hch@lst.de>
Subject: WARNING: modpost: vmlinux: section mismatch in reference:
 0x711c (section: .init.literal) -> ikheaders_cleanup (section: .exit.text)
Message-ID: <20261207171941.O8nx8vgR-lkp@intel.com>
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
head:   292ac9b693fa0ccb541abb54c60a8507507ce364
commit: 65a83a613c4630232fb3e382229719df8558f7ae nfs: split up block layout and SCSI layout support
date:   9 weeks ago
config: xtensa-randconfig-r2302-20261205 (https://download.01.org/0day-ci/archive/20261207/20261207171941.O8nx8vgR-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207171941.O8nx8vgR-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 65a83a613c46 ("nfs: split up block layout and SCSI layout support")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207171941.O8nx8vgR-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: vmlinux: section mismatch in reference: 0x711c (section: .init.literal) -> ikheaders_cleanup (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_define_generic_fields+0xf4 (section: .text.unlikely) -> initcall_level_names (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: nfs4blocklayout_init+0x3c (section: .init.text) -> pnfs_unregister_blocklayout (section: .exit.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
