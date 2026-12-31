Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700097;
	b=l5TQoB6ho516Qd09kIJrCrZzxMsQ38pQWNHk0gOscLMaACIXio4v+mZwFLjpqSNW+8sN
	 jOnyqnjeRmBR1odYYkekV6KCmCZTcf9Oxwok8r6ojzpknS5K508GW9k3iEvEwWhyvkZTi
	 gAbHUWQLeNeOm2DG7j05jDWlmXGdYoRPfw3ShMlMYGGkWm0bvbvmiq9U0vwDkRu9klfei
	 9SNyM6VkMu+N0qvXN62hqjAT2RiXgk29DsN3VZyIZNOt5sSHWeb52gvBiXaKzRLXxHppA
	 +0K7lkLSda0sozB9EzhXSwUXTOgrQEeqAtSAd9wX/X75EYy4B8urZ81ENdJo6gz6hSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700097;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IDxR7rjuIdDgkQqfrcfwGYX/NXMJ2QGGcUMfYBU0yjQ=;
	b=iwDIoUd0hFXIj+ygvUeyNVxXKJ8EquHgPtCGwhT1LQQo6p6cYtDb/c+QBq2P0AN0BdZz
	 /iFbU1xwqmwVpsgll3JZN7V5kdocw4YxwlIf1030fSb8q0RnX9s5pClrxnF95Ew9VYiO1
	 sGRMdaBJFVbEDI80XDNNb3d1c7lsy+Z20TdaNBAlmNCZqE9FaBXXPNY4RmSIf6/dhvgoU
	 IS8y05zUQPOIFajSH8St8iGDyuIE9b8NpOvqFfjG7G7fwJ7jeHRGkfJWJVRpiOU3MSfB8
	 928HxJa1OAhRpWct3oYhDEm/Do0K+KJFdwl1Jd7jILYaM+3SE5Vpw+SczcY5w4XjT6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GXrDhUEy;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8BB606A688
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 06:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8BB606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GXrDhUEy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798700097; x=1830236097;
  h=date:from:to:cc:subject:message-id;
  bh=IDxR7rjuIdDgkQqfrcfwGYX/NXMJ2QGGcUMfYBU0yjQ=;
  b=GXrDhUEy5/3Vhu9qMiWIAdYUSw/ChPn3rUgk+VArYVLwSAM2nVX5s5A1
   zeDPj38RU9zDhQD1tn3d/xbgymY6/Mcxt4mySH+O8h0SXbSiOOEzaqz2b
   pX0ri7Z6XIanU0d3W8BUIT+KOOphHP0/U2fcEzAkoF5Io4Su0MC1cN9pC
   yowLjUHUceS9g9y4X6Qvo2aebL7TmksMAIWx/pS2l/I3Ivg698PVUggj3
   vont0cnxCAAcdPRly8Z52v7CsrBA0tbunv6/qh/fDSo3QkVZTAMlOe8Ay
   ZneS6Yutds/U04Gv3EnRIrq3odfFahlD9eyoE6ZJXO6DkK2uD0hZJTQnx
   g==;
X-CSE-ConnectionGUID: axmhDcYnTwWFhpaJ1q7WMw==
X-CSE-MsgGUID: hUEFnDU+RAWst2X3zYvoow==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7580626"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7580626"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 22:54:56 -0800
X-CSE-ConnectionGUID: PGtgnMMmQtaYHdeQFYeqng==
X-CSE-MsgGUID: MfLv3kCKSHmNi89D/sNkWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22811033"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 30 Dec 2026 22:54:54 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjA3o-000000000Jx-0hbw;
	Thu, 31 Dec 2026 06:54:52 +0000
Date: Thu, 31 Dec 2026 07:54:29 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-p3s] mm/gup.c:479:6: warning:
 no previous prototype for function
 '_trace_android_vh_mm_customize_longterm_pinnable'
Message-ID: <20261231075015.THfftgS8-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Pengfei,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android16-6.12-p3s
head:   3eabdc1ede08313687006ee04e29aa043b1c4bfa
commit: 792718bb234ac19db3efdbc3215485e874c41584 ANDROID: vendor_hook: Added hook to tune reclaimed huge page
date:   1 year, 5 months ago
config: i386-tinyconfig (https://download.01.org/0day-ci/archive/20261231/20261231075015.THfftgS8-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231075015.THfftgS8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231075015.THfftgS8-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> mm/gup.c:479:6: warning: no previous prototype for function '_trace_android_vh_mm_customize_longterm_pinnable' [-Wmissing-prototypes]
     479 | void _trace_android_vh_mm_customize_longterm_pinnable(struct folio *folio,
         |      ^
   mm/gup.c:479:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     479 | void _trace_android_vh_mm_customize_longterm_pinnable(struct folio *folio,
         | ^
         | static 
   1 warning generated.


vim +/_trace_android_vh_mm_customize_longterm_pinnable +479 mm/gup.c

   473	
   474	/*
   475	 * trace_android_vh_mm_customize_longterm_pinnable is called in include/linux/mm.h
   476	 * by including include/trace/hooks/mm.h, which will result to build-err.
   477	 * So we create func: _trace_android_vh_mm_customize_longterm_pinnable.
   478	 */
 > 479	void _trace_android_vh_mm_customize_longterm_pinnable(struct folio *folio,
   480			bool *is_longterm_pinnable)
   481	{
   482		trace_android_vh_mm_customize_longterm_pinnable(folio, is_longterm_pinnable);
   483	}
   484	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
