Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556538;
	b=THrdCp/xOrjLL16UXVeFV5ias5jZA2SLmp8/8PrivDbEfVW06I7TTA81KD0ELEhDIOe/
	 YhQk/vzi2SQ5S0QC/ovKI3BvOadtFpiEOWIdRSMxmzyc03KRO3PlFXvi1UmzACa0OzgTI
	 ic8EwterpcvHR1FTk7AwHzVfkXQU1uLiAxPAdWgBoakcYUFd1PnB7iZ1GMQVFV9Xs11H3
	 MsFoGq5tSdcYeSVwlz+/jM8uqd0sjBIG5CknieE+L/DSNv6LdrfcZnn0RsyIX/3SfhIG2
	 JnCMLkXetigC6oKxB5k95ki10dQ1lzlf6cEqic5bn31HoviaBHvVQ7p9zbTPxuPo5xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Jt0BXkLjPm0bflHT37xBJLgbfs1nLzcx6MjOdg7BZF4=;
	b=awhflxzM/3Ir/AIyYwgZoGzhVId1JYN7GeQlSe+zlpyKdr2oN8OsT+QnK/n8qSs2LTZs
	 Pgrwbat5yfTpbj2Z5v+8rimk66CJf5NsJ/gPo/U6K46dzIivpT/GSRG35SrZXiT+A8NpQ
	 eeYRJmonI05Foed05CaucrH/viChEovbkKGLSOGBPMJNEtdyDXvQ91xSjwiyWtAQaCkg9
	 pVZpPrLShJc1pXelBruPQ7HErmjcmYiDJLV7yeCVAP8Bj2l7jVhvpXpjO47K6kMU8cW9k
	 8rZU9BFQic7TtS5fgPT83VIpNmkVGkr6gFzwEc1c1vsAr+0+JzJ7wvVhuRQPeSRrtow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="oCc1vm/y";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81636606A33A
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81636606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oCc1vm/y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556538; x=1828092538;
  h=date:from:to:cc:subject:message-id;
  bh=Jt0BXkLjPm0bflHT37xBJLgbfs1nLzcx6MjOdg7BZF4=;
  b=oCc1vm/yN5hhspAXVQOE8g43mhspwcfwcAerNmGtbhxgqNmJ0krnZRQb
   PYYcbMSBSKBvP6j8gKy1FO70Q9F4pgbh6IUDlLJYZX4MHiFeuemD4yyUB
   RE9X/cOydbUNMUarbul0FbEiBueXNQWxPtLB2zVfSfa3u1TkIXTsBnJdo
   89Q9QHHkzmXs594pmgGEqZDuxKEbpDKMaL9UmKjajDXfHekrtsExKFh6f
   G/+3IynLSRjnAxBb0iYv+pDRHs2yMZ5M6N8/OCrVmNyswpdeabIvSitAt
   Y0tMnFaQNDzR4jxZBBRW/rVogKkJkdY2Wd5zlZ9vNX4pVB9+rlljOQDam
   Q==;
X-CSE-ConnectionGUID: SvZFcY7hSlOmACwgoRQLpQ==
X-CSE-MsgGUID: T4Dx6iywSNmNQrFx6q0HPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393286"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393286"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: 6GrReKmDTnKR3PjZIsbDVg==
X-CSE-MsgGUID: bXOqPLXcSFO2k5KIBJqtuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930777"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004vN-03CZ;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:41 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12 1/1] mm/filemap.c:67:6:
 warning: no previous prototype for '_trace_android_vh_unlock_mmap_bypass'
Message-ID: <20261205100138.Ktpm82FW-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi zhangbo56,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android16-6.12
head:   a1937e6fef34d96ccbd14616597e1909310c6bfa
commit: 38a6fa97bf2e5dc01ab158ebd3a048bb628103b7 [1/1] ANDROID: mm: add vendor hook to bypass mmap_lock release in page fault
config: arm-randconfig-2000-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205100138.Ktpm82FW-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205100138.Ktpm82FW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205100138.Ktpm82FW-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> mm/filemap.c:67:6: warning: no previous prototype for '_trace_android_vh_unlock_mmap_bypass' [-Wmissing-prototypes]
      67 | void _trace_android_vh_unlock_mmap_bypass(struct vm_fault *vmf,
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/_trace_android_vh_unlock_mmap_bypass +67 mm/filemap.c

    61	
    62	/*
    63	 * trace_android_vh_unlock_mmap_bypass is called in mm/internal.h
    64	 * by including trace/hooks/mm.h directly, which will result in build-err.
    65	 * So we create func: _trace_android_vh_unlock_mmap_bypass.
    66	 */
  > 67	void _trace_android_vh_unlock_mmap_bypass(struct vm_fault *vmf,
    68			struct file *fpin, bool *bypass)
    69	{
    70		trace_android_vh_unlock_mmap_bypass(vmf, fpin, bypass);
    71	}
    72	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
