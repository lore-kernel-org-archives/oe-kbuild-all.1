Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108486;
	b=i/BwUtnBaoAEo/+PJeCgRjteqy1kBa4K/V6xZloyzfALldclHoO2wQ1Wpwaii3Y7jCbu
	 PMGl/zkujXKzaqqk5PamjSIQipgZSlBFc64qG8bcHRA5NoY5B30reT02Y+xvRSUAutqoq
	 jKYg4MF5IDszk/aqf2qg/1kpaq7QZJs13UzFBNcyeoquVS5iaPyAsBglO0tyIAGcKcHsa
	 0UBv6SrF3t9ZCIWMRFSxrMUVlntLIJCCR4MtHB3oPo0c0Jkqik+yO2/KyuMpa0lFoF4Tn
	 JJ9ejOAnzI5bbvPBgcqkx6gJt/kinaDBkhl1vF/1A9W2W+subILQAQW9Hv3tZ3o+/Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108486;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=Z2JmIRk4fvsbClK6ve/B2pMYVa8g/zthyK0K2oeYlng=;
	b=1CPrbyAZ8xm+zLWJvWHG19W4j29iFtalKdTWE5P1afJjfyyy7/PMXtmBwW4Hpenfmhtx
	 /8pbvEgFtRPRrThRM9H+DQDmQX61g0xtRcVipuhuLc0QZdUxe6GX7QyU5XyiwQGen+X3F
	 f1Bw+OKBk9JWwBe1+3SU6ZOyOxmruldnGNdqY1hgoaU1QHlj7NKj+WorCnSuJFbgXKlwB
	 r1dCghQa9q9FEA5IKi5FJPchL4Tekkp9oLgaG/KVIj+07MvMq1ufpQEKrEmaOoi9QsXeF
	 7nFSPIK/3S90CI9ybaFpckLzr3j+ZwqtCjfAHWFuoljzfLsGiml9W/x7jeLJ3hStxoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jEt2PjpX;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57086606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 20:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57086606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jEt2PjpX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797108485; x=1828644485;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Z2JmIRk4fvsbClK6ve/B2pMYVa8g/zthyK0K2oeYlng=;
  b=jEt2PjpX27K0VCk4hqO7c8lnCdwUv3FZYgaAEM/SOvE68p+A0EaHS2UR
   jhDz/mMo1b4hoXvdpyKF1R2y4t4p6g9ul3tE3dE7ObZvHFOY9O3wXl3Vk
   JJwZlTO1bvBGxQ2cfDaZWYo1VpE++eTAJhP/hpgtbQln6VCiQF/9XOzXP
   mdBaG9Ukks3CjjC6bwVU3FqqVA1wWePgpHSOu2irDmwn/VMPTDWJOtMS6
   Jc5jJwsohBByLXEzdTTSCpoiQULNYDJRlUlHk7A6tjuQ+Fb9YTRRIIA5M
   +cEyySkF+tM1eD32h2mE+hsDEkbtsfS5otkMXNtTVnhGy9qd9HQspNWAg
   A==;
X-CSE-ConnectionGUID: JugXvJbdSRyTY78oqXkPVw==
X-CSE-MsgGUID: ttACnN8IRC6QD9np3Mf5Lw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6036141"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6036141"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 12:48:04 -0800
X-CSE-ConnectionGUID: xogBBe2rS7GTGSw0n3eHpA==
X-CSE-MsgGUID: le/+SfM3QUG0pcUaQ251Tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="7717789"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 12 Dec 2026 12:48:03 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcU0e-000000002ER-2HcS;
	Sat, 12 Dec 2026 20:48:00 +0000
Date: Sat, 12 Dec 2026 21:47:10 +0100
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Ilpo =?utf-8?Q?J=C3=A4rvinen"?= <ilpo.jarvinen@linux.intel.com>
Subject: drivers/platform/x86/lenovo/thinkpad_acpi.c:1888:13:
 warning: variable 'hotkey_input_enabled' set but not used
Message-ID: <20261212214329.udUV9n8h-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   368c8aaaef5e76664339c54d364cd65e0a1970b0
commit: 81cdaedb97199f31d8c29733cca74cdc0ef0a0a5 platform/x86: thinkpad_acpi: fix deadlock in hotkey input open/close
date:   9 weeks ago
config: x86_64-randconfig-r2310-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212214329.udUV9n8h-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212214329.udUV9n8h-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 81cdaedb9719 ("platform/x86: thinkpad_acpi: fix deadlock in hotkey input open/close")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212214329.udUV9n8h-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/platform/x86/lenovo/thinkpad_acpi.c:1888:13: warning: variable 'hotkey_input_enabled' set but not used [-Wunused-but-set-global]
    1888 | static bool hotkey_input_enabled;
         |             ^
   1 warning generated.


vim +/hotkey_input_enabled +1888 drivers/platform/x86/lenovo/thinkpad_acpi.c

  1880	
  1881	static u32 hotkey_orig_mask;		/* events the BIOS had enabled */
  1882	static u32 hotkey_all_mask;		/* all events supported in fw */
  1883	static u32 hotkey_adaptive_all_mask;	/* all adaptive events supported in fw */
  1884	static u32 hotkey_reserved_mask;	/* events better left disabled */
  1885	static u32 hotkey_driver_mask;		/* events needed by the driver */
  1886	static u32 hotkey_user_mask;		/* events visible to userspace */
  1887	static u32 hotkey_acpi_mask;		/* events enabled in firmware */
> 1888	static bool hotkey_input_enabled;
  1889	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
