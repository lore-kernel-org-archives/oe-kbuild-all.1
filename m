Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088832;
	b=SfDVUqGuX6euNPGRL5pIoSS2QRvxA1n0kKBzaiuY27/XaAqRf4duQFnl4lUyzEJ9EdeN
	 YTUthcng6zHewsSX5etW7V3kDCsM7vzJduoqIB83dTyzHdAcXTkeP1tbSG5nertgoTXWp
	 tLhstP1HBGqsxBhihs1sHrX8aiM6/Ur+H2leoCg2jwRB8QK74XxyVPV65s00Trz3fKJWN
	 R4019/zVbpo02nbKflg+Clzvx3sEI+U2/wBF1imXEjntNmFOofJdTbNRzz3FwrfYh4V3m
	 jFnspOA0ESd+u6pd0stHY7PrZFnOr3Yy5uDG4Di1M2S++c3nGEkqb8TY2/qAYweRQIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088832;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qIxPRNQGqHVUQIRtnd1hHqo7PCyz9tbdymg8MtXs07k=;
	b=wOko47l979ZcLcOHfuk1iZHHTWbrML1NyEoBzHmPYQEER5TTz8k5xQebOeyR0fAiRm5Q
	 vPTBQRAUuB4rxm3K2IotxCCENLIE82PDRtyV8m6BzBNCn/4gy9FhFi/B9ZunROO6DEVaf
	 dq6sBB/uxMAYqCEbV//vOIJUHKiryXfww8i+q5s3Gt9uIM6ilVvuoVU3ZW1jEFGQTUYmp
	 0NiyCm0h2n3r9ribmfgqwso5wCqVfqki7z6aVjarTzmj4zkjEG0eczvmEDiN7Y3WhCC7T
	 uQhXF1CNIzowLSR0Lhx9YbDs2SB7TF1f/FSXckSXaYLFQNDrjP+DHK8ZayEMD3vc/zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aBBk846G;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB2D606A69C
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 01:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB2D606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aBBk846G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796088830; x=1827624830;
  h=date:from:to:cc:subject:message-id;
  bh=qIxPRNQGqHVUQIRtnd1hHqo7PCyz9tbdymg8MtXs07k=;
  b=aBBk846GiYi8eNG06UxrxeIbh7ASAehfKnDjba/qg3FoZMz340VxJpMH
   oziU7Xf28TT4X1nHrYEQD/bzkPepeQ29IrJc6cQlgZLlBGXp+pVJIgTNy
   +FU+w7li4yMQbuM8s06hjL98RDWgoCkiOnPN1HOs9ExxcEK4MZ3uRluaj
   L9rjzuyzpg9eLwHTv5b6re1wUciRMxxqArqpAT+pGTT+e7mzbcUDYPRPs
   BD5LFfZGNEg0ZzcaJNQdS7lfwjIlnpBq16Fcntb08CtCoUoKxCX1Ekpu/
   untX1gPgm7Thm6o0SEURhBC50blHEbnXVwIV/zzNZSDL4P95CCdAdCiKw
   g==;
X-CSE-ConnectionGUID: 9kLNd36IQaOTb4XJ39VFHQ==
X-CSE-MsgGUID: Jf1u9BjURsSmdL00YNvzJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4905977"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4905977"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 17:33:49 -0800
X-CSE-ConnectionGUID: 9hWL3nraRjq8RAaHn1G+Xg==
X-CSE-MsgGUID: NV96d9tXTpiEm4NR8ckE8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12946431"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 30 Nov 2026 17:33:46 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYCkZ-000000001XO-44SR;
	Tue, 01 Dec 2026 01:33:43 +0000
Date: Tue, 01 Dec 2026 02:32:53 +0100
From: kernel test robot <lkp@intel.com>
To: Keith Busch <kbusch@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>,
 "Martin K. Petersen" <martin.petersen@oracle.com>,
 Christoph Hellwig <hch@lst.de>
Subject: arch/arc/include/asm/checksum.h:27:26: sparse: warning:
 restricted __wsum degrades to integer
Message-ID: <20261201022523.l8wOXSwY-lkp@intel.com>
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
head:   19cc08c1a6a650f8e54c0461ff198be6448f425d
commit: 203247c5cb972af5d46bdb7d41ef40078048810b blk-integrity: support arbitrary buffer alignment
date:   9 months ago
config: arc-randconfig-r2302-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201022523.l8wOXSwY-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201022523.l8wOXSwY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 203247c5cb97 ("blk-integrity: support arbitrary buffer alignment")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201022523.l8wOXSwY-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   block/t10-pi.c: note: in included file (through include/net/checksum.h):
>> arch/arc/include/asm/checksum.h:27:26: sparse: warning: restricted __wsum degrades to integer
   arch/arc/include/asm/checksum.h:27:36: sparse: warning: restricted __wsum degrades to integer
>> arch/arc/include/asm/checksum.h:29:11: sparse: warning: bad assignment (-=) to restricted __wsum
   arch/arc/include/asm/checksum.h:30:16: sparse: warning: restricted __wsum degrades to integer
>> arch/arc/include/asm/checksum.h:30:18: sparse: warning: incorrect type in return expression (different base types)
   arch/arc/include/asm/checksum.h:30:18: sparse:    expected restricted __sum16
   arch/arc/include/asm/checksum.h:30:18: sparse:    got unsigned int

vim +27 arch/arc/include/asm/checksum.h

ca15c8ecd588dd Vineet Gupta 2013-01-18  18  
ca15c8ecd588dd Vineet Gupta 2013-01-18  19  /*
ca15c8ecd588dd Vineet Gupta 2013-01-18  20   *	Fold a partial checksum
ca15c8ecd588dd Vineet Gupta 2013-01-18  21   *
ca15c8ecd588dd Vineet Gupta 2013-01-18  22   *  The 2 swords comprising the 32bit sum are added, any carry to 16th bit
ca15c8ecd588dd Vineet Gupta 2013-01-18  23   *  added back and final sword result inverted.
ca15c8ecd588dd Vineet Gupta 2013-01-18  24   */
ca15c8ecd588dd Vineet Gupta 2013-01-18  25  static inline __sum16 csum_fold(__wsum s)
ca15c8ecd588dd Vineet Gupta 2013-01-18  26  {
d4067395519b40 Jinchao Wang 2021-06-26 @27  	unsigned int r = s << 16 | s >> 16;	/* ror */
ca15c8ecd588dd Vineet Gupta 2013-01-18  28  	s = ~s;
ca15c8ecd588dd Vineet Gupta 2013-01-18 @29  	s -= r;
ca15c8ecd588dd Vineet Gupta 2013-01-18 @30  	return s >> 16;
ca15c8ecd588dd Vineet Gupta 2013-01-18  31  }
ca15c8ecd588dd Vineet Gupta 2013-01-18  32  

:::::: The code at line 27 was first introduced by commit
:::::: d4067395519b40d4ee9b7c26347233e4ae59f900 arc: Prefer unsigned int to bare use of unsigned

:::::: TO: Jinchao Wang <wjc@cdjrlc.com>
:::::: CC: Vineet Gupta <vgupta@synopsys.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
