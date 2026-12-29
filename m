Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556104;
	b=jb/V3J44flJHKCkUT94vN8X90lCaahkI96ByYN0/Sugm8gkZdJf+sJ8OXyfkNbswlFRu
	 XSPpF619PDzrv+lz97+LxexslDxyf959hu0Vd+9ISprEszbO7/7BEs9v9OFx/4EFJhqz8
	 YQYzRgouj3k/w32I9A7vPw29CYFtwaW5AuSp6O5ese3Bz6gDhtCIkW7OohCZj7lqKwKag
	 w+iBJOanbMz1sRq3T7IleF0F+Frt8DHcI2oVkZoX4EHx0uAvZVjQ5FopcFUfgkTQR5+O4
	 h9Vsh6FatTdexYWGnGFeG6tS/OKmnWNM7WuWd6gLZC6/S9mu3jyh0gD4GaBEWbWLD8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556104;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WicMQKjnVEntY7Dw3QO41VKDOIrqvYdjtTMv/ZdLPRM=;
	b=5O6Muzcfwz1NLC/Au0f2gTsGDUI/mDF1PGUSbioCbyKyGNyY3yUzTnhJuCx8Uh3BV8Mx
	 GESG+V00nY+UmDC2+ddJFGixFdOLDV1Wv3D3EF0DFrbOnI7srUTeB3wZD89O7JmPbcLus
	 V+I/gDhQ7x1HCoptfQZdB1IupAzdWwXF5z7q47UwGbanZC0yeIkE107gesJzgAfWwQr65
	 dZap6hGanr15Eu/32mfSZ3XETCbyXnhcKE5X9nITjD8d14DgyDpi869BTO9jtJ/7iaNtL
	 fpqSjzq9TyIWyvwf2kEWjVx8/buNUC9XlPk54ViCA4lEb0K6ix/x+ed4bZEo/dJkufA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="hX/17LE+";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E56606A683
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 14:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E56606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hX/17LE+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798556104; x=1830092104;
  h=date:from:to:cc:subject:message-id;
  bh=WicMQKjnVEntY7Dw3QO41VKDOIrqvYdjtTMv/ZdLPRM=;
  b=hX/17LE+GopHQl+0stQFRKn+mZLh2CWo4OMW5QiD41BhMSxyYKqCa8Xu
   R66NmmYJJoyNjOZx5RPxf5skl3mm7jNyPoqSByzm7vt2bZ2iLq1fCdmj1
   03i3guMxXziouko8M6CAisnG4QVDV1+4Qn9AkqSqbjGlZ8V1l0n8MJDjO
   56m/mKLIL0vzJl5TA+nY8iMTTrRXXB8061FhwgH4rsWRPcoz6K6fhbK/A
   F3cw9B7O4OAVlUNwcjskKtZdapDMQ25F0/u3oxFg3pdpm2cTziEcWZFcb
   6r+3dIXMrGGf8ZyVeBAqCvGRsr9CtRpCJfb8vrDOXcVsWjfnrXeCaUb0Q
   g==;
X-CSE-ConnectionGUID: TNrt3KEwRiGEi8K1PeguWA==
X-CSE-MsgGUID: a7VBZn5mTtitGvY5xj4Q/w==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7526414"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7526414"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 06:55:03 -0800
X-CSE-ConnectionGUID: APNLI8ICQbaN2yBmqf4MsA==
X-CSE-MsgGUID: iMLBuiy9SmiizBpd7o5Y4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="21001145"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 29 Dec 2026 06:55:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiYbK-000000004F9-3Ldq;
	Tue, 29 Dec 2026 14:54:58 +0000
Date: Tue, 29 Dec 2026 15:54:13 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-main 193/204] versioncheck:
 ./drivers/misc/mediatek/btif/common/inc/mtk_btif.h: 17 linux/version.h not
 needed.
Message-ID: <20261229155005.zDMnKjgg-lkp@intel.com>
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
commit: 77a8445e2c3cc936f98ea17add14f8a97075d878 [193/204] mt6625l: add ported consys driver
reproduce: (https://download.01.org/0day-ci/archive/20261229/20261229155005.zDMnKjgg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229155005.zDMnKjgg-lkp@intel.com/

versioncheck warnings: (new ones prefixed by >>)
   INFO PATH=/opt/cross/rustc-1.96.0-bindgen-0.72.1/cargo/bin:/opt/cross/clang-23/bin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
   /usr/bin/timeout -k 100 3h /usr/bin/make KCFLAGS=\ -fno-crash-diagnostics\ -Wno-error=return-type\ -Wreturn-type\ -funsigned-char\ -Wundef\ -falign-functions=64 W=1 --keep-going LLVM=1 -j32 ARCH=x86_64 versioncheck 
   find ./* \( -name SCCS -o -name BitKeeper -o -name .svn -o -name CVS -o -name .pc -o -name .hg -o -name .git \) -prune -o \
   	-name '*.[hcS]' -type f -print | sort \
   	| xargs perl -w ./scripts/checkversion.pl
>> ./drivers/misc/mediatek/btif/common/inc/mtk_btif.h: 17 linux/version.h not needed.
>> ./drivers/misc/mediatek/btif/common/plat_inc/plat_common.h: 18 linux/version.h not needed.
>> ./drivers/misc/mediatek/connectivity/common/common_detect/wmt_detect.h: 18 linux/version.h not needed.
>> ./drivers/misc/mediatek/connectivity/common/conn_soc/include/wmt_stp_exp.h: 17 linux/version.h not needed.
>> ./drivers/misc/mediatek/connectivity/common/conn_soc/linux/include/osal_typedef.h: 24 linux/version.h not needed.
>> ./drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/bgw_desense.c: 15 linux/version.h not needed.
>> ./drivers/misc/mediatek/connectivity/wlan/gen2/os/linux/hif/ahb/mt8127/ahb_pdma.c: 33 linux/version.h not needed.
>> ./drivers/misc/mediatek/connectivity/wlan/gen2/os/linux/include/gl_os.h: 527 linux/version.h not needed.
>> ./drivers/misc/mediatek/connectivity/wlan/gen2/os/linux/platform.c: 104 linux/version.h not needed.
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
