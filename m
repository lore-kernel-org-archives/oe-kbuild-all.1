Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558624;
	b=vYhwtj9+wCGWG0ztTPzzWhMw5s/Hp63zUVpdvZupDncXEiTaBJnmBnplXRJKL2U2Tvlp
	 8tM6XLRmfMX4C9sMdBAsIEAaoUi7//sfEKcG7Se/TxgqSybWiHqAF2c1Rbb6CvSXahtBw
	 mCNVD3UkcvkWXgYq1Tg7aVcKe2Fz8RfHGpBpmfUi6fh4T38iUSgpI6pcS91qzxkn6v6su
	 e/KjTCz83++b+5tUUGb5DDPotuk9zI9EPCof4qAoF8vmd2zJARhYd/rEOvJjZhTR06F+j
	 RUX9ywoVdw84Be673PBQVmHPkCpe1lrrVCHrRJdPeJac/F/iu/L1Qy4+L9CYDm96kmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558624;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zrb1OdRzUzL36jzbmbCoN2xHBcyEhyZ0fvqtUqp6LyY=;
	b=Vzi9vKcDqDVLgqLBm2CpyxQQElfhJ/9kTdtUUHkTDnAfwEiilJDVLGLASWTp8DNzcsoY
	 Brbd9hCfMUQWXln+ZGObGPEWcuMzabCID1kneZPHaLPkKGKDXXcwniDk9hZ1U8WbG91md
	 BCmnPwSt1zeYy2/Z+J5E+YDHQdeGGXS2MQlSdT3wRLKLg1aX6u45GqUU8B/yVeDUlu+Cn
	 lvjquzX6+0QGU891UKHKN6TYR0hFlJSHKaXbH+tM/lKTK1sDH751bds5hXRobjgzeNyHB
	 g2WePZAjMKYKIREbMmQYy1uqVFd5FiC4up1ILQrishHjKzYbaBHRGd9RQ/Gzmh9Tvtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZKNd2cQG;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3AA606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 15:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF3AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZKNd2cQG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798558624; x=1830094624;
  h=date:from:to:cc:subject:message-id;
  bh=zrb1OdRzUzL36jzbmbCoN2xHBcyEhyZ0fvqtUqp6LyY=;
  b=ZKNd2cQGSMLd6cdQKuZJuY0r3auVfNGpIkfq1xz06iCxotvsFQOObpDh
   7q2kG9OG67Yn3Ar8TcdYOpeQhV47XS4OvtMCCFJJv1ERkxGkyIZ0XXsbo
   neHq0DuS/i789CiF3jR04yIjUmoTjUQeypmHoVCo/CgJh7Rlmm3sGo7tw
   VBXdvbApFB75oo1yROBcGp6DeMl9LZB8KSDHz+dzPPhBqrddpssKL2I+B
   7oSlhb/wKV+V/xxqkcCS566j1PCYH1Du9bpkmZ6eFbOlpsXi/KT+Cvklu
   mq2rHbjRrBqpgRgfBEUYjprVKb3pcTmmj/J9c1Wol6Zp1sn4SUqFgEwxx
   A==;
X-CSE-ConnectionGUID: c2HQsZEDRTuJL+lQOQkHqA==
X-CSE-MsgGUID: n6DhnHZgS7+cxQ3T79TXqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7424033"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7424033"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 07:37:03 -0800
X-CSE-ConnectionGUID: 8Kr3VoK9QLG92VymWnhOyw==
X-CSE-MsgGUID: p5wSPejFQGqE2rTymETAcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20820018"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 29 Dec 2026 07:37:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiZFz-000000004G7-2XCH;
	Tue, 29 Dec 2026 15:36:59 +0000
Date: Tue, 29 Dec 2026 16:36:13 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-main 194/204] versioncheck:
 ./drivers/misc/mediatek/connectivity/wlan/gen2/os/linux/gl_cfg80211.c: 3234:
 need linux/version.h
Message-ID: <20261229163214.lPfd2Ilm-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-main
head:   cf4fe46caf95da51aeb8c665d9a845450e0e457c
commit: 8f36cc56dbc5eb3b56c80ef4a65b408c180f2924 [194/204] mt6625l: fixes for 7.4
reproduce: (https://download.01.org/0day-ci/archive/20261229/20261229163214.lPfd2Ilm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229163214.lPfd2Ilm-lkp@intel.com/

versioncheck warnings: (new ones prefixed by >>)
   INFO PATH=/opt/cross/rustc-1.96.0-bindgen-0.72.1/cargo/bin:/opt/cross/clang-23/bin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
   /usr/bin/timeout -k 100 3h /usr/bin/make KCFLAGS=\ -fno-crash-diagnostics\ -Wno-error=return-type\ -Wreturn-type\ -funsigned-char\ -Wundef\ -falign-functions=64 W=1 --keep-going LLVM=1 -j32 ARCH=x86_64 versioncheck 
   find ./* \( -name SCCS -o -name BitKeeper -o -name .svn -o -name CVS -o -name .pc -o -name .hg -o -name .git \) -prune -o \
   	-name '*.[hcS]' -type f -print | sort \
   	| xargs perl -w ./scripts/checkversion.pl
   ./drivers/misc/mediatek/btif/common/inc/mtk_btif.h: 17 linux/version.h not needed.
   ./drivers/misc/mediatek/btif/common/plat_inc/plat_common.h: 18 linux/version.h not needed.
   ./drivers/misc/mediatek/connectivity/common/common_detect/wmt_detect.h: 18 linux/version.h not needed.
   ./drivers/misc/mediatek/connectivity/common/conn_soc/include/wmt_stp_exp.h: 17 linux/version.h not needed.
   ./drivers/misc/mediatek/connectivity/common/conn_soc/linux/include/osal_typedef.h: 24 linux/version.h not needed.
   ./drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/bgw_desense.c: 15 linux/version.h not needed.
>> ./drivers/misc/mediatek/connectivity/wlan/gen2/os/linux/gl_cfg80211.c: 3234: need linux/version.h
>> ./drivers/misc/mediatek/connectivity/wlan/gen2/os/linux/gl_init.c: 3542: need linux/version.h
>> ./drivers/misc/mediatek/connectivity/wlan/gen2/os/linux/gl_p2p.c: 4685: need linux/version.h
>> ./drivers/misc/mediatek/connectivity/wlan/gen2/os/linux/gl_p2p_kal.c: 1322: need linux/version.h
   ./drivers/misc/mediatek/connectivity/wlan/gen2/os/linux/hif/ahb/mt8127/ahb_pdma.c: 33 linux/version.h not needed.
   ./drivers/misc/mediatek/connectivity/wlan/gen2/os/linux/include/gl_os.h: 527 linux/version.h not needed.
   ./drivers/misc/mediatek/connectivity/wlan/gen2/os/linux/platform.c: 104 linux/version.h not needed.
   ./drivers/net/wireless/morsemicro/mm81x/core.h: 14 linux/version.h not needed.
   ./drivers/net/wireless/morsemicro/mm81x/mmrc.h: 9 linux/version.h not needed.
   ./samples/bpf/spintest.bpf.c: 8 linux/version.h not needed.
   ./tools/lib/bpf/bpf_helpers.h: 446: need linux/version.h
   ./tools/sched_ext/include/scx/common.bpf.h: 1267: need linux/version.h
   ./tools/sched_ext/include/scx/compat.bpf.h: 585: need linux/version.h
   ./tools/testing/selftests/bpf/progs/dev_cgroup.c: 9 linux/version.h not needed.
   ./tools/testing/selftests/bpf/progs/netcnt_prog.c: 3 linux/version.h not needed.
   ./tools/testing/selftests/bpf/progs/test_map_lock.c: 4 linux/version.h not needed.
   ./tools/testing/selftests/bpf/progs/test_send_signal_kern.c: 4 linux/version.h not needed.
   ./tools/testing/selftests/bpf/progs/test_spin_lock.c: 4 linux/version.h not needed.
   ./tools/testing/selftests/bpf/progs/test_tcp_estats.c: 37 linux/version.h not needed.
   ./tools/testing/selftests/wireguard/qemu/init.c: 27 linux/version.h not needed.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
