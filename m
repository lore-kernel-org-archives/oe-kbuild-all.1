Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483231;
	b=t9oFStHfRqsgwwLrkRBa42mlSXJLSJPO+K4aqr3ECn3IDIvFV+dUmYjhj9b49KQXsYi7
	 6oHZe6OjaAe79Sv0O4Hm603aRVaOEyphqXkOoQ34dgfFFLVQ/c0h/1XK0d9yTHAUXiH04
	 0Z1HIdTmRfLjKjF+tUD62/BPYq47uiVLyGDivucFXkal60TwItgEb9vbIcXJxU7Gu4kny
	 QZFMzdfKFGkoHvHENrDjyHkG6S7ObA7PHaEq/Fv6LxDV53wTp9atDQbhvrsKR/e2lN+FI
	 5vfm7WlrRDYdYgAFR2B9poHDtZdi0MWK/nk1UslvzREjKgDz/pIx7Th/5IeYFknfxtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483231;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=aILx/umZKaB+p3L3xxYWoP2veHoNksoJBBVM0Ytc4lw=;
	b=Q4fPFIYoGZ3ml1ihigE4Dg3CEC+dZfsdFgFa5urGkubLAuTl/SSQQrfPsHcNsWm6BQTs
	 JsIFzMupH0u3TH5MQ1vqqfBd17FJVrrYRgw9pg5KiJEKAatiJOSp9Wv94CAZS07c5f1mH
	 zNDCG2s3oiehhU07PyR/Nme5fcrTMYX7NkBr57Sic27JdatLTY+s5hIOgwX9XfJ/z5eJG
	 mH/RDHi6awJN+gjfaAemLh5Ee82sSs0h19GDt1mXhPglGhdZYTpphE40lV0IIW5fPKgUs
	 62UtFt2x7zeqOCRyGu4gVs50jXd+sVsagm97Lj6d0FqgTt1nvFyYDK9pf9CCTomP3Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EhHCX+4q;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF7F606A335
	for <oe-kbuild-all@lists.linux.dev>; Mon, 28 Dec 2026 18:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF7F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EhHCX+4q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798483230; x=1830019230;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Wc6vyS7jRtuuWhNNAZARi6uHvtwmkKt4XXBq/qkdETM=;
  b=EhHCX+4qStuowm9NlDnyJEiSum6Qnrrt1oLylii7DhzkvYPGp1f6XPcN
   8su+3N4dYiV9PXM4lPltGGcsl5RQ9LyGvolD9XdKZywDyE5bVRFaWeiJz
   ErseIMazyi+sVUgNJIIVT7VERIXsJVZBk76bFDmW9olc2GqG9P0VbpAZL
   pczRZzCurFj6Ib4vMSA4sA3w1VLLbZtss54MD1jd3WgCf5YiTZmJXbGF2
   gokC7F0Oylu/BtbtB1Mkxsp1yE4qyuBsvcz4aBuBmfm6Rs5xIZEDPxyQW
   cC1v97GWNH1iEhaEQbJtoCrG4EmZqV0qLGldraxSlbxyeEwpleO6I6Nn8
   A==;
X-CSE-ConnectionGUID: 7XBBMseOSxeXZ8SBcRRdHQ==
X-CSE-MsgGUID: C1gUZXb3T9yy13xg1IQTZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="1147139"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="1147139"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 10:40:29 -0800
X-CSE-ConnectionGUID: LfFEmFveRLWc+dQvxxJ31Q==
X-CSE-MsgGUID: 1SIJlfR2RE2jbI+2w3x3XQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="22010602"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 28 Dec 2026 10:40:28 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiFdy-000000003o9-1uid;
	Mon, 28 Dec 2026 18:40:26 +0000
Date: Mon, 28 Dec 2026 19:39:40 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/vdso-absolute-reloc 14/17]
 "lib/vdso/check/vdsocheck": "arch/loongarch/vdso/vgetcpu.o": Invalid
 relocation 100 in section '.rela.text'
Message-ID: <20261228193246.zDmvoAnu-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/vdso-absolute-reloc
head:   320d8193a41f735b72d29cfc47a55936a82b8ed9
commit: 9588a7820aad04dc7da72ac5232dcc5d72ade310 [14/17] 1
config: loongarch-allmodconfig (https://download.01.org/0day-ci/archive/20261228/20261228193246.zDmvoAnu-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228193246.zDmvoAnu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261228193246.zDmvoAnu-lkp@intel.com/

All errors (new ones prefixed by >>):

>> "lib/vdso/check/vdsocheck": "arch/loongarch/vdso/vgetcpu.o": Invalid relocation 100 in section '.rela.text'
   make[3]: *** [arch/loongarch/vdso/Makefile:76: arch/loongarch/vdso/vdso.so.dbg] Error 3
   make[3]: *** Deleting file 'arch/loongarch/vdso/vdso.so.dbg'
   make[3]: Target 'include/generated/vdso-offsets.h' not remade because of errors.
   make[2]: *** [arch/loongarch/Makefile:206: vdso_prepare] Error 2
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2
   make: Target 'prepare' not remade because of errors.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
