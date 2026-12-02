Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223796;
	b=ckK5ON7dV37Cxse9hoepX2S/7+VRYIULns9e74ABOiF7AKktv3cQvXyktNdlc/sDSw4N
	 gDQZUb9cG+Ypj7HHzysIeEaOeWuwsbWX/GjwfguwNQ36N7c2bMuL/Xr3T9kMuwmpZDGlX
	 Jga6eGW5e+cpBFok01KXAHWJfHj8wcLsIrV6386B8hCWb5aMunXeLvxv6zTW3Ns9PJO5T
	 iUWL1b+I1CsvCdLirclnJ6OUTbpvTY9eg14Y2M0dxq+0vjLuXYlcrRA4T9dcLK4YJ5kXM
	 A5eEPTROqVCDFgQnP2ffFfUhg8Zstzx1JCzsQ8SqhBfzJ6q34NCBmEZdV+FO5PcC7Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223796;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=mVkIFJV5rkPjBYLPjLnyi63uahMRk7QZvSQyxqW610c=;
	b=EkMOeBSaSzRxVgIQQxTInnu83vv0yWy9+0WSVF4QS9AooinAQsKMv6VFSsDEVlLnEL1O
	 xA4Iimu2WahXOlorZpNovTmdCKzjW3CW9kRpArtSm45O0Frqi4zicIN32bjaTSvOriG9o
	 nRJceKEYYCr7eY1+ex0iCBK315cjdICqhH5RmVRO88JTvTxz0QciJWT1dSTJyAV6nwnXf
	 IvsKj4w99apL1dn4+OsklpXPNG8djs3TY/xNd4nUmUql3RfUVpuB6s5pw2DtQx1469KuK
	 GaFWk4dqlaz/L4x9Bbxzl9AoQ4kH1oQNMjvJvB+cpUoaDl1ZSj6xrYXHmyj3DVjF+OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UOd8m7r9;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BD9606A339
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 15:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07BD9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UOd8m7r9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796223793; x=1827759793;
  h=date:from:to:cc:subject:message-id;
  bh=mVkIFJV5rkPjBYLPjLnyi63uahMRk7QZvSQyxqW610c=;
  b=UOd8m7r9aFEq17JUhrLvNHE0bEwE2OD1qZmnYwfaR8LmCPee5kpqPlSE
   a8FQNqcUWycO8NQVz8CApoMx5PRp4lmVLb6SPMKLSwtklz5G4QEx4uwj8
   NYsuIPq9bcrc9phRII9sMKe2cHLnBHH+kGXLftg3Xsw//IAvMC7JP8emG
   yxmxAKqqeL3pnr7oaOOvobn/q4U/G3iX7BkrPeH+K40JT6EhGzzRpvD5x
   /RSPcp0l/5csiN9aKZRpop13Nfu5MpRsPSK6m+8Iy25CERhFSwyW9RXrE
   YuSOrkhdCS81W4+7sS1HQoomMj+ui1C7Pl8gq2NVdPwHd87r1LyDqr6s3
   w==;
X-CSE-ConnectionGUID: KNgz5d4rS4GUEMRKHRJYlg==
X-CSE-MsgGUID: vmJlGupURgiUTDkf7Ib91A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="4996870"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4996870"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 07:03:12 -0800
X-CSE-ConnectionGUID: P4Ku9n4iRB+p1w+tE4K6cg==
X-CSE-MsgGUID: Bniixy6xTt2uajw0W7ZapQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13751982"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 02 Dec 2026 07:03:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYlrQ-0000000032O-32NP;
	Wed, 02 Dec 2026 15:03:08 +0000
Date: Wed, 02 Dec 2026 16:02:53 +0100
From: kernel test robot <lkp@intel.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bcain:hexagon 43/102]
 arch/hexagon/kernel/hvx/hvx_main.c:62:3: error: call to undeclared function
 '__vmhwconfig'; ISO C99 and later do not support implicit function
 declarations
Message-ID: <20261202155828.Zxn4v9oj-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bcain/linux.git hexagon
head:   82b1d711952768ad0734c46b4ade218fa43ad0bd
commit: 0c763e5077babae8563e83a0d4078441edca0cc7 [43/102] hexagon: add HVX coprocessor context management
config: hexagon-randconfig-r2101-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202155828.Zxn4v9oj-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202155828.Zxn4v9oj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202155828.Zxn4v9oj-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/hexagon/kernel/hvx/hvx_main.c:62:3: error: call to undeclared function '__vmhwconfig'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      62 |                 __vmhwconfig(HWCONFIG_EXTBITS, 0,
         |                 ^
   arch/hexagon/kernel/hvx/hvx_main.c:282:2: error: call to undeclared function '__vmhwconfig'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     282 |         __vmhwconfig(HWCONFIG_VLENGTH, 0, vlength, 0x0);
         |         ^
   2 errors generated.


vim +/__vmhwconfig +62 arch/hexagon/kernel/hvx/hvx_main.c

    51	
    52	static void set_hardware(int xe, int xa)
    53	{
    54		preempt_disable();
    55		if (xa == -1)
    56			xa = this_cpu_ptr(&extbits_cached)->xa;
    57	
    58		if ((this_cpu_ptr(&extbits_cached)->xe != xe) ||
    59		    (this_cpu_ptr(&extbits_cached)->xa != xa)) {
    60			this_cpu_ptr(&extbits_cached)->xa = xa;
    61			this_cpu_ptr(&extbits_cached)->xe = xe;
  > 62			__vmhwconfig(HWCONFIG_EXTBITS, 0,
    63				     this_cpu_ptr(&extbits_cached)->xa,
    64				     this_cpu_ptr(&extbits_cached)->xe);
    65		}
    66		preempt_enable();
    67	}
    68	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
