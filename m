Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168525;
	b=CYVf65lfIJkuCl3/YchPgrk9QF/D6Y23I/vz7gJdQcCsx8HgXrNxfBznn5ObFNvweDiE
	 0svqnDmCUxWO+/DbtGye361qwaiAu4TgMpj7Coc7ostVh75RnHushLF6maSvN5VsZoKqS
	 rma4q+IQF8QFSBiE46Sq8WQMBYFl3KSVQNHWzagFj6AX0R06/+kITS2P5sVwLOPvNZhr+
	 tHwuFEA9j6DWfIrpDtKDTz1+xOLG/yL01sxqFcMax96GyY+J1PNUp/HqIq5IX3nkd5Qz3
	 mBycODVX6VFK9tm+/CFTtwnSGL2tddC3NjSuI2C5o/EtjuQQ0CdbHE4dv8q6YkaHtEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168525;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=m35smH5Mx+R+c09plv20VBTQByMzu/Axjb9lBrCAMiQ=;
	b=l8eEJJggfUeAlP7rRQ3+wJuimobXoi0icrq/mdVWQgP0EKYPXMAybzSbrvrsQjwW7Rek
	 qtrg3ok6PRCF1f0MgdHnUyIbegq89TpCe8swr9vN65+/VqYHlc7f84Bd1Ghy8yaSSvKU6
	 asnz1UFrZrP8ywt4FyrczIiqx2WK8qy75ZqMVEXKVObB+HzkZHF33XLG6Jl79FuuSrz8B
	 Eg21i/cnmL8C6t6YLkP+Y2sCbsCLIKofENo1ycGXUGu3AYR7u8hpGe+cZ6ZeY1q/ShsO6
	 k0x9scy68ydttR9WoHAs+BYmsMrJE4NrjYxHv47sllHoFCRVDO4+myiuDK71MI0LbpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cwg4tXCE;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D6F606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 03:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03D6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cwg4tXCE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798168524; x=1829704524;
  h=date:from:to:cc:subject:message-id;
  bh=m35smH5Mx+R+c09plv20VBTQByMzu/Axjb9lBrCAMiQ=;
  b=Cwg4tXCEM/BQY032H/3rFALfA2l0MJNmnS/tJv3DBmSlUw9F7ZhVrzuL
   IC0uHfE6lySv3gTSWYbcfMeapriav26sON0YjoJhrpAVSV33OiYtecelB
   bkOZKIngoz0OXDplXixRIbPHQ+bs75e9Az7sj4Mdvnpm8qwgMBuBbw0m5
   fj+XQRZsiMx8N6ZladnocWXUKEABaPDLNH+xtXuSOnf8JVlyTtf90r4nN
   uSn9vd0PvAGbc5nac6vnZnoXFR/2qkByTb4/3dvRLqMNHJ5FvL3+QEAf/
   rok8vtDpijCmj4z3envxbVE9URAI0Zh7tGNaRLa7JiaM86kCmfXYUyMYc
   A==;
X-CSE-ConnectionGUID: DJaoeuwqRee9NFubX5Vz8w==
X-CSE-MsgGUID: frekfemLT5GHAqs4q4buQg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7152249"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7152249"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 19:15:23 -0800
X-CSE-ConnectionGUID: BHwbRBIiRY2PlK0eRvlXJg==
X-CSE-MsgGUID: 6jOOmcpGQdS3zB3QWWIV6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19814195"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 24 Dec 2026 19:15:22 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgvm3-0000000029b-2npc;
	Fri, 25 Dec 2026 03:15:19 +0000
Date: Fri, 25 Dec 2026 04:15:13 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 2/2] ld.lld: error:
 -plugin-opt=-: ld.lld: Unknown command line argument
 '-split-machine-functions'.  Try: 'ld.lld --help'
Message-ID: <20261225040511.HYcutlRi-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   48a0ac47d03ce38abba8ab9322d634389ab8a71c
commit: 7e1e70c42a88799b5cd626fdca863f639e2d3a63 [2/2] FROMLIST: AutoFDO: Remove the architecture specific config
config: arm64-randconfig-2004-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225040511.HYcutlRi-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225040511.HYcutlRi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225040511.HYcutlRi-lkp@intel.com/

All errors (new ones prefixed by >>):

   scripts/dtc/dtc-lexer.lex.c:641:12: warning: variable 'dts_version' set but not used [-Wunused-but-set-global]
     641 | static int dts_version = 1;
         |            ^
   1 warning generated.
   scripts/sorttable.c:452:12: warning: variable 'long_size' set but not used [-Wunused-but-set-global]
     452 | static int long_size;
         |            ^
   1 warning generated.
   scripts/mod/modpost.c:61:13: warning: variable 'extra_warn' set but not used [-Wunused-but-set-global]
      61 | static bool extra_warn;
         |             ^
   1 warning generated.
>> ld.lld: error: -plugin-opt=-: ld.lld: Unknown command line argument '-split-machine-functions'.  Try: 'ld.lld --help'
   ld.lld: Did you mean '--align-all-functions'?
   make[3]: *** [arch/arm64/kernel/vdso/Makefile:65: arch/arm64/kernel/vdso/vdso.so.dbg] Error 1 shuffle=4205571385
   make[3]: Target 'include/generated/vdso-offsets.h' not remade because of errors.
   make[3]: Target 'arch/arm64/kernel/vdso/vdso.so' not remade because of errors.
   make[2]: *** [arch/arm64/Makefile:212: vdso_prepare] Error 2 shuffle=4205571385
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:266: __sub-make] Error 2 shuffle=4205571385
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:266: __sub-make] Error 2 shuffle=4205571385
   make: Target 'prepare' not remade because of errors.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
