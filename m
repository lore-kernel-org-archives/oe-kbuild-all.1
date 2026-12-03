Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281569;
	b=KtJLeE5hQ7pON8BqAYqRvHVuhIwBvlUAI7ZTS4BGykpDRzkGFSXlGvRi7BXxEtQ0pyPT
	 Q13k4EdrhDKlEnklm44lFczSXuweZ6FTu+J8/RDDmJe354BBdVcDhiSCjSYlcIotY/gFg
	 VKV/avOzR5qYpuApPbJockzxEzJ2dlqmE2D1/5be38C4/mqXWRLM9yWdsZzhd8BXr3h8S
	 XNgDm82BOdabWTx1MIb9oabxJiYo//Uucy4DnCx2RBuFn25+BS11VPrFjM6Q3jXo4yxUG
	 AOww4SW9ipw4/oUNL7dYrb/F3Yb6lQITJnFpVbDVk1zXQIin9GEiBoL6u3y3YfdlDMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281569;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=4o6+lVBK00MvPf2BVLutjrCcQ3ZUjFCsm6jvubqrDlU=;
	b=t3eAgJvWfIKFSSCA5bwjjGFaslZCUto1+dgiELwBvh7Cxx/aQjj5OOpZZJXDnKo4zHGa
	 zc7Rg+kQGmAlFdMbTH3wlhR9IFUGXMEdV++hcGF2QhGgs9J1lT2DVkQRN5NA55wRrurQC
	 sef9876RU40eTZ38BQ2QWz8FuG+MFuR1XqmH3KYg+LV0Ad5nrgLvNNvZWRxpfngUOPW8u
	 wkBcHUYTTBMf8ROBhplrWmw23ykt8A+HItCErrEAf25xAuJbudNbf0qw8hhpfO87h8Utn
	 HpmYeqPuzPJWnmjIlBMJOTFQuuQWpxeNUAXbUSQCDbfTYnF83O9iVvB/6Ug1BGet7pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aNb6L0lC;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CC0606A32C
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 07:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CC0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aNb6L0lC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796281569; x=1827817569;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=4o6+lVBK00MvPf2BVLutjrCcQ3ZUjFCsm6jvubqrDlU=;
  b=aNb6L0lCp4sexT5AKSY549QUvaUQsgZuQin+Zo38qSMYlIAy38TwikDi
   omtX4rxh1aJOQtqOXGedHyAsnUU+63vLoTqmq4o8iHkKBPijz+0nCR6rc
   Uhq56eACRWO4tAeMjIEiKUYxpwZfLVcL4VZ22sRLtlhg9aU43SoJ1mzmg
   ixl5RrjhhtYviao6OXowBb2jK3Mty+0FVtDg0/0qZbdlc+q0PDVw3asTJ
   5zydneNigroHUn7MdB8xskckiJRCfZQruFjWPbE3+kM9Mp1IjfJPYjGEN
   VyPGZffrtH85WnLDEsNcdfiyfBC/ObPplDEb0Y7+xw74VXNYAq6iphfEv
   Q==;
X-CSE-ConnectionGUID: wGZtLO7gSB2pxgvu7m6yfA==
X-CSE-MsgGUID: UWwRjACYQ5WX3GgVsS4yJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5088898"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5088898"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:06:08 -0800
X-CSE-ConnectionGUID: 9d3whPXfQvayrqUMD3dP9Q==
X-CSE-MsgGUID: CjBx3jPpSOOSW/gT0ZR0RA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13924933"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 02 Dec 2026 23:06:07 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ0tI-00000001h6V-32ID;
	Thu, 03 Dec 2026 07:06:04 +0000
Date: Thu, 03 Dec 2026 15:06:03 +0800
From: kernel test robot <lkp@intel.com>
To: "Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= (The Capable Hub)" <u.kleine-koenig@baylibre.com>
Cc: oe-kbuild-all@lists.linux.dev, Nicolas Schier <nsc@kernel.org>
Subject: [nsc-kbuild:kbuild-next-unstable 12/18]
 include/linux/page-flags-layout.h:6:10: fatal error: generated/bounds.h: No
 such file or directory
Message-ID: <20261203150145.0zsgspfg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/nsc/kbuild.git kbuild-next-unstable
head:   73d83cea1b6a47fb34128393b074d9a703c4b17f
commit: cdfdbc11552b99dbc5c45c55f62a76527ffcc73d [12/18] Move struct cpu_feature to <linux/cpufeature.h>
config: mips-allyesconfig (https://download.01.org/0day-ci/archive/20261203/20261203150145.0zsgspfg-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203150145.0zsgspfg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203150145.0zsgspfg-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/mmzone.h:20,
                    from include/linux/gfp.h:7,
                    from include/linux/xarray.h:16,
                    from include/linux/list_lru.h:14,
                    from include/linux/fs/super_types.h:7,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from arch/mips/include/asm/elf.h:12,
                    from arch/mips/include/asm/cpufeature.h:11,
                    from include/linux/cpufeature.h:30,
                    from scripts/mod/devicetable-offsets.c:3:
>> include/linux/page-flags-layout.h:6:10: fatal error: generated/bounds.h: No such file or directory
       6 | #include <generated/bounds.h>
         |          ^~~~~~~~~~~~~~~~~~~~
   compilation terminated.
   make[3]: *** [scripts/Makefile.build:185: scripts/mod/devicetable-offsets.s] Error 1
   make[3]: Target 'scripts/mod/' not remade because of errors.
   make[2]: *** [Makefile:1416: prepare0] Error 2
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2
   make: Target 'prepare' not remade because of errors.


vim +6 include/linux/page-flags-layout.h

bbeae5b05ef6e40 Peter Zijlstra 2013-02-22  4  
bbeae5b05ef6e40 Peter Zijlstra 2013-02-22  5  #include <linux/numa.h>
bbeae5b05ef6e40 Peter Zijlstra 2013-02-22 @6  #include <generated/bounds.h>
bbeae5b05ef6e40 Peter Zijlstra 2013-02-22  7  

:::::: The code at line 6 was first introduced by commit
:::::: bbeae5b05ef6e40bf54db05ceb8635824153b9e2 mm: move page flags layout to separate header

:::::: TO: Peter Zijlstra <a.p.zijlstra@chello.nl>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
