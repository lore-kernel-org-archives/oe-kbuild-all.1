Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556538;
	b=bE+9v8vB+v7vA3taM0F6RdQWCktQKfuD9J3nJudm1gH4xZfNQ15T88rgeQu7fnlttoHa
	 cJd3A3I2ClUafe++UahnFyAj0N5+Lh2nJ07ou+Ttho4VLPmLzU0pQwZus98hVJ3L5Cala
	 cTjWVkMQfMNtm/U8fAHqT2VoO6YrEHXPAkFDcdkTGVmUdIj+4pAdcuz2acqHY2PyVhWxc
	 Jpld733Iww3dCP0o1/mhDCdZ5KiD+EyAagCr1gWm+4Aj4ntJZRzhKNn49ySsvkksS/E0A
	 Mo2Bic0eh/LPD1JHhwmGaOQjJNEOPyoMIfJKbDdKjALS8daYTKlxta5SHiUOT1pQU6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kJpStj4mTtHE9nLZq791tCLahwN7T+M+gx9B/FFtv78=;
	b=EmhwuOahxr7qncVRDlDoDp3/k7z/ZxnQTgAmrSnedmrIH3ukK+bCQ/dMXi07ZjBEBXSP
	 ufZIhSbNO4J9regralvCoEX9bB4DD6IvHAj8ztpK/ZjA637xkEp7d0bd0ZBIvpV8+Znyk
	 SPxIgdh28b0NXpUBOtmkGWG3NLep/MkyW/zzU11lY1mjrXeubFdXaD8E/+KU2XAwwkdBh
	 GYEzsQZ4KGgRS5z2gSn6rNtRvuug/WM9l4sveHT3+3slvQDVjhliV1A3pTdT/H7N/bdcT
	 Gbek7RmAgV9jeZMZ+hO1hQc39VpCx1mOz7/2NUNLx1apPbH4N72G3FOvVI6z04w0qNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TCretM9M;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E259E606A336
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E259E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TCretM9M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556538; x=1828092538;
  h=date:from:to:cc:subject:message-id;
  bh=kJpStj4mTtHE9nLZq791tCLahwN7T+M+gx9B/FFtv78=;
  b=TCretM9ML2+WhMC+92y5DYLTaRoxpVp7oAh9m+zJlvDmSiu2m95Nw2k/
   Z3GpyQxENk9xgvjMQH7hCNeVbejNGB5rqQDbIPiOsU//OuhhTOFOPOqrR
   cSyU5Hq+jJO4Y0fdfIuR/ZbFfBp8mjXPEuf/qCi4C1ROOQq3zaWP0z8QT
   Qmp4ny6tSj0aj3AfsPLxZrdb6TIs9sFFiar+dOGyO2niom6AT+/CDSR/c
   qbSGBlKRohKSuHTCa7flBFQnjZIC6bMCde2D67mlpT7xn/i4oz9G0BZqn
   UhCQASfBHcFTXU2pvfHhYVoXKW5wg9PM877u2JVlnr8lf9K44lZykVkaQ
   Q==;
X-CSE-ConnectionGUID: unjLLmJ1RCuGbXdtwkheOQ==
X-CSE-MsgGUID: qYjeRP/pRUSlkn8W0YKzgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393290"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393290"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: SYAFp2QVQt20xa9UGYnzNQ==
X-CSE-MsgGUID: Z7zwbE3vT9Cj0vo9XEq28g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930784"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004vQ-0E33;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:43 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12 1/1] mm/filemap.c:67:6:
 warning: no previous prototype for function
 '_trace_android_vh_unlock_mmap_bypass'
Message-ID: <20261205103118.AXjqFU1S-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android16-6.12
head:   a1937e6fef34d96ccbd14616597e1909310c6bfa
commit: 38a6fa97bf2e5dc01ab158ebd3a048bb628103b7 [1/1] ANDROID: mm: add vendor hook to bypass mmap_lock release in page fault
config: arm-randconfig-2001-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205103118.AXjqFU1S-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205103118.AXjqFU1S-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205103118.AXjqFU1S-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> mm/filemap.c:67:6: warning: no previous prototype for function '_trace_android_vh_unlock_mmap_bypass' [-Wmissing-prototypes]
      67 | void _trace_android_vh_unlock_mmap_bypass(struct vm_fault *vmf,
         |      ^
   mm/filemap.c:67:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
      67 | void _trace_android_vh_unlock_mmap_bypass(struct vm_fault *vmf,
         | ^
         | static 
   1 warning generated.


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
