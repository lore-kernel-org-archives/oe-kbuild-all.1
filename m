Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798372972;
	b=W7tSYJXgCg0TPfbiuxI9gFs9ynErdqPStHcytIBn/9mcZFaEOYq/BSTXsvevUgV5B1zZ
	 404WbbPKqDjFpfYkVVHWjQz5IrcCztljdUQMHoJmTHfWSvQSitOMa0oe35/jCrBYGLsd6
	 KI2oDqhPixBxAWPBw83RfyD13Lt2bM2xNZY2Vap11ASPTwqn6CG7aaMEBdavDTy3tZ+i3
	 Zp9GvRqGNLF6D1OQ6CJTFgeMncDR+/DyqTOIIs1vat7HA+NuMUuA7TBpV5RXiWrJzZz5/
	 rUIwfCJnZSDMzSVtGwaYLFR6z/OfCnkiaDQyHgwu32K9YsHkULQTsDVf5nDYjNYcZ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798372972;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6E3OairozsZ3qebfix0fHZlFc8Yw/i9fpJp9R4qrleg=;
	b=EHzpH0pkl1Cyts4ECatT+PpWfyrIptTZUW6VTB2tu3dPCquBeK9TKVEb56Z5DAEe6Gmx
	 GRx2bTf/joinWWq+IRGkCw1N9PrLTBfA5tSbQNXb6F/P0CTIztERp52vb0R1lrAwZIAIZ
	 n4hUYheM3HNfRxCLtEfcqiLupfOePwqp/BdiAFDw5ZC4RLB8KIIamcO70HO+MzFgaxvSi
	 cah8+GBV6aPbkwJWH0Xb5Zk/3qwelcuDiry/wci2NDPs73IHKiSje/DLT8VPG0TZ4OrnL
	 aOmT65t1t2wqXXOiJBikmCu+Q1X76u36ydaibGFBBhY6MIh+YK6ThQn4lrZuOOTVmjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e+ANj981;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B2D606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sun, 27 Dec 2026 12:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e+ANj981
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798372972; x=1829908972;
  h=date:from:to:cc:subject:message-id;
  bh=6E3OairozsZ3qebfix0fHZlFc8Yw/i9fpJp9R4qrleg=;
  b=e+ANj981NTYmMe2IE8uOY5x/RQEAVJlV59HsnuXR6Va3nUkp9dBICmrO
   Ed88D6ktGQiu4vq/JeCOV+2TWk76sxN++5ipKFCwY9xhUk5Bm6X5AlEEb
   FfSNSJdHDTyZvDMgnNun3P/uIn2SYZ4kivVD4dZ4jqDe5WtPPwzUsmzLK
   Ioj0YhTBRZlg/qQQ/rpDOJaEym49XqVM/47qtezzVkNTMsOuW4eYRakc2
   2YP5skZjbJGSTb3JV0J7C8Oiuq+CplWJevGQZ2VYmQaxw5krm1YB5VIX4
   RhoVXA0UALaOSEY2SV9IZ2KmyaqPJ6tTCUTj4avPM1nTQZStNFg40/Wxp
   w==;
X-CSE-ConnectionGUID: ZQUPqs0oSXy9dRYSqlpZxg==
X-CSE-MsgGUID: XKSUCJtTRFeWnvlMEaDGcA==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7253987"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="7253987"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 04:02:51 -0800
X-CSE-ConnectionGUID: 5n2HT5ogQaG4YK2kXxsIJA==
X-CSE-MsgGUID: bKjCSTJMTBWP1olVXwvChw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="20552752"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 27 Dec 2026 04:02:50 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhmxb-000000003Ml-2k71;
	Sun, 27 Dec 2026 12:02:47 +0000
Date: Sun, 27 Dec 2026 13:01:59 +0100
From: kernel test robot <lkp@intel.com>
To: SJ Park <sj@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-doc@vger.kernel.org
Subject: [sj:damon-hack 239/241] htmldocs:
 Documentation/admin-guide/mm/damon/index.rst:7: WARNING: unknown document:
 'mm/damon/index' [ref.doc]
Message-ID: <20261227125839.g1S13pLU-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon-hack
head:   3d77c109a9a184c4e0a94c8407243eccf2a391e0
commit: 5884e8c2ee4bb27cfe66116d3f083d64d895955a [239/241] Docs/admin-guide/mm/damon/index: rename DAMON to Data Attr Mon/Op eNgine
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261227/20261227125839.g1S13pLU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261227125839.g1S13pLU-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Documentation/userspace-api/landlock:866: ./include/uapi/linux/landlock.h:24: ERROR: Unknown target name: "filesystem flags". [docutils]
   Documentation/userspace-api/landlock:875: ./include/uapi/linux/landlock.h:256: ERROR: Unknown target name: "filesystem flags". [docutils]
   Documentation/userspace-api/landlock:875: ./include/uapi/linux/landlock.h:279: ERROR: Unknown target name: "network flags". [docutils]
   Documentation/userspace-api/landlock:875: ./include/uapi/linux/landlock.h:317: ERROR: Unknown target name: "permission flags". [docutils]
   Documentation/userspace-api/landlock:875: ./include/uapi/linux/landlock.h:352: ERROR: Unknown target name: "permission flags". [docutils]
>> Documentation/admin-guide/mm/damon/index.rst:7: WARNING: unknown document: 'mm/damon/index' [ref.doc]
   WARNING: Unparseable C cross-reference: 'return'
   Invalid C declaration: Expected identifier in nested name, got keyword: return [error at 6]
   return
   ------^
   Documentation/gpu/rfc/gpusvm:70: ./drivers/gpu/drm/drm_gpusvm.c:70: WARNING: Lexing literal_block 'struct driver_range {\n        struct drm_gpusvm_range base;\n        unsigned int num_pages; // 1: inline_pages, >1: pages[]\n        union {\n                struct drm_gpusvm_pages inline_pages;\n                struct drm_gpusvm_pages *pages;\n        };\n};\n\nstatic struct drm_gpusvm_pages *\ndriver_pages(struct driver_range *drange)\n{\n        return drange->num_pages == 1 ? :c:type:`drange->inline_pages <drange>` :\n                                        drange->pages;\n}' as "c" resulted in an error at token: '`'. Retrying in relaxed mode. [misc.highlighting_failure]


vim +7 Documentation/admin-guide/mm/damon/index.rst

     6	
   > 7	:doc:`DAMON <mm/damon/index>` is a Linux kernel subsystem for automating
     8	:ref:`data attributes monitoring <damon_design_monitoring>` and
     9	:ref:`attributes-driven system operations <damon_design_damos>`.  The
    10	attributes include the access pattern and memory management states for the
    11	data.  The operations include reclamation and migration of the data'ms memory.
    12	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
