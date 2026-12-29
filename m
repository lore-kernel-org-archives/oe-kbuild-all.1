Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573688;
	b=wtigF6cUjcZTHFGALqvRkhhByhG1DuE95gNA4LdkX5xUq4MlJXpTriwooSyNMgPqe11j
	 UXTLtUT7IXUsgyLACH8z64Q0Ztackc9OhvsLwlovVNCtLOo5TPEWxANfpQ5MUnyQggSGO
	 vnLV0Us1vSXEou8O3IMmSGWaDfmrd9/YQD7GiXNms9oFLEIsKWqL1AtT+osBoknD1wElf
	 Fh/7M9919NVNABPIrrl7Rq5+biVGIBDEI2AkAnaB7sPFq5WROAjjbiOqb3sFp9JFcND2y
	 I5S+Iq2DhmV9o280QScYnmqUSCaWYmYmw+m3PR0GgZmZTjlW3ZXGctxh9HbXtr+nnBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573688;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=jWhgWyqW73JCumnTQX8aHmxOyg0G72TH7kMiZLrQaZU=;
	b=nGltpyQhoy0FwmpRv0eitz47ZtLaSr+crhA/SdrtVAz1dUfLde6U9HXPSJQsXT+9dzNt
	 PcPeOmesg7Xti3hsx5Fgeep/QffBR1gkEwotcpS/ElEtzvmPN2I/zIWprjV7Wduf4EvKg
	 tbWtxC0ozpe56slCvDMrUgi24477ySxqFPcqrFi2jemqSk4YA5/swQ1+naspnedwKXIfO
	 KYTyHEFrI2wLP+9AsL0XY1/TPq/cjDMRxZESlIwl0aWkeSXXIut04C5NSCaDKjSYFO+De
	 XgY1N5uT4XyOfM8Bvjqa4XCWZKP+KK4xOhT7IPD4pIy6hLCCZhx9tiqxhLwtmF+lh1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IheUVnhe;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945C0606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 19:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 945C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IheUVnhe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798573688; x=1830109688;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=jWhgWyqW73JCumnTQX8aHmxOyg0G72TH7kMiZLrQaZU=;
  b=IheUVnhe4HcH2Wy2hYGarSLRldrtX1yYZGkzAo5WcQCZlhZ/N8WN3kwD
   YeC8AQqiNlQqiYgWfzCY8GORWh5NlAmzR2crFI+rpiN0vRnCEvcwTcyLP
   GrAXSwRXowKi34XQfX+UDDVxoteEmoCAAaeRCpQPJizZWxfzG1JATTSh1
   qQdyt513jyZa93J7/qXMzgyvTCDBrk9gEuM9fb3ZcE5ztQIgy6KU0l+7v
   dGfgilvgXhJTHbLnTsCmnf2B09g4o5WNHyXKgd0Dq3uAdYaMP0ihlWe7E
   Zj4v8uWgVyiyfyzyoCw4mHMfxoJd0NHDOgmzXMHbYVzGrnwoj2o8qkO6l
   A==;
X-CSE-ConnectionGUID: CcA3s9EyQtettosqGwaVOA==
X-CSE-MsgGUID: hYlbsbiXT/uj1p0KLrPO7A==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7571548"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7571548"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:48:07 -0800
X-CSE-ConnectionGUID: U5G5vHTgT5SAakeLNSYfUQ==
X-CSE-MsgGUID: 8MMkN6RvRnKao/2GvR/wRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="22262260"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 29 Dec 2026 11:48:05 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xidAx-000000004K7-2FTp;
	Tue, 29 Dec 2026 19:48:03 +0000
Date: Tue, 29 Dec 2026 20:47:08 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh?= (Schneider Electric)" <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 57/64] <inline
 asm>:4:33: error: symbol '__export_symbol_tk_aux_capture_mono_conv' is
 already defined
Message-ID: <20261229203733.iNtxWNos-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/auxclock-nanosleep
head:   e8acf6dc4eb09f34d55db1fa93a8945f75107db1
commit: 7f901a590fad08d08f71a1dafbaa3a57e5869fd4 [57/64] deduplicate
config: arm-randconfig-r2109-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229203733.iNtxWNos-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229203733.iNtxWNos-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229203733.iNtxWNos-lkp@intel.com/

All errors (new ones prefixed by >>):

>> <inline asm>:4:33: error: symbol '__export_symbol_tk_aux_capture_mono_conv' is already defined
       4 | .section ".export_symbol","a" ; __export_symbol_tk_aux_capture_mono_conv: ; .asciz "GPL" ; .ascii "module:" "aux_clocks_kunit_test" "\0" ; .balign 4 ; .long tk_aux_capture_mono_conv ; .previous
         |                                 ^
   1 error generated.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
