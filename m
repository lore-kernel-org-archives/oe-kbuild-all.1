Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660352;
	b=SxKrRXUqfBejDGhzyg7MxpdzeoMoZ90Rg13nAtVWat32tde5Ztsp6JkAw74cGqo3WCpl
	 Gbxp6y81ZvsOikgyE/Dg8IR4MN1EBjRn8fHxxBUod6g5IxRgHjpz2qRebCOFaxWOcFudf
	 jZ+N3lEpJa0urZKjF7xkPAqeMDMvigKk+SIcGZ+rv8Xqg11BjF+3M6cflMwNhzEtKTsll
	 4/h5VN8vs+v77HUngbQw33iWujmgtCuUpXoHPirk2pAjV69QV1rcUYSD9j1Pd1pzMIm60
	 ycmlL+PP30Fl08528Ddk/OG0RmQ43JVKwMUr+rXFmVJAyki8u5DG+UKmsNKJ7qFqJhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660352;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=B8GWAjs1MRKJwi/V3GuciFi1d38uQr3M/1Jrs8XBJVY=;
	b=pVY0XzmaaE3JrzlNt/sMyj7bT412lG2F3CRkqpwiU9pBzXDoN9clJHYYas3hfwyhp2Dj
	 Ahf45IFMFCOrtLadvxMTPDXw5sPxuCZptr7TCnYy/Nqbu3f3E/yyFN1+Hc/5sYGwtsSf0
	 /7y9dZPgM/u8kxSRCDIio6RH1BAney3trGCAptjW4h5PvXusVFbx8TMdR5Onkr3dwHrhD
	 vkPb/i+Em9lfAn7KtRa53ZoNhjizC2eSE/K/jK5SZpwVO3XqY7omuVwVA5kdrbUByuuz3
	 tjrcbYnmtJw7PEvMbLcb3SVd6rKT/ee8F2hKLDZnS2nV9tbueZ+v1ameAv6dEXF+VvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HzeVgZXP;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484C4606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 19:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 484C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HzeVgZXP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798660352; x=1830196352;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=B8GWAjs1MRKJwi/V3GuciFi1d38uQr3M/1Jrs8XBJVY=;
  b=HzeVgZXPaJysqYdkKch734eT8RsROVR7cmre0dyWpqlKTIDuxsT0idr/
   WTZoDK9KvrkBXg66mAm+MIWxsWGPkTJJ1aqSqucMfXGITVQ2szJ1OHpKT
   r7QupDicE/IZaO+0UogMayj6b0Vrwc1HyT1UXNlDfyNXb+ffuHXAdOagn
   SXs5Mn/0hcCdxrD+NcGwbKvR7gVQIjliNn15ww8ieECmvRmEXvNbnpLaZ
   7XUwFtR+fnVMLr0aCkFEjAOh7O2VKSRVmC1cUnFQU5H0IxA/I9Ne+8dxW
   IEXYftE13DKh56sj/5gCQjx2XHqiz4inhc/ph5F5G6UQjpVT4tU7VIoDo
   Q==;
X-CSE-ConnectionGUID: x3uoO90zQjqszb2hnhdUmg==
X-CSE-MsgGUID: HTuBV0toR+KPPhXk1sK/1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522882"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522882"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 11:52:31 -0800
X-CSE-ConnectionGUID: 2hl2LHnsRyOS/M3MhIoo1A==
X-CSE-MsgGUID: rwWlnNx2TUOQ4c5B/Rp3Lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22404526"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 30 Dec 2026 11:52:29 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xizil-0000000002K-1JrZ;
	Wed, 30 Dec 2026 19:52:27 +0000
Date: Wed, 30 Dec 2026 20:51:47 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh?= (Schneider Electric)" <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 51/70]
 kernel/time/timekeeping.c:3704:1-20: tk_aux_resume() asserts &tk_core_lock is
 held but lacks __must_hold(&tk_core_lock) or
 __must_hold_shared(&tk_core_lock)
Message-ID: <20261230204523.cd62cYXH-lkp@intel.com>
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
head:   e3e7ec0bc55df8de8e504192e574e6ff3d772740
commit: bbbae4f22da82907543634109cda46686e6794f6 [51/70] resume
config: m68k-randconfig-r2107-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230204523.cd62cYXH-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 11.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230204523.cd62cYXH-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   kernel/time/timekeeping.c:286:1-20: tk_aux_update_core_mono_conv() asserts &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold_shared(&tk_core_lock)
   kernel/time/timekeeping.c:1059:1-20: tk_update_leap_state_all() asserts &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold_shared(&tk_core_lock)
   kernel/time/timekeeping.c:1138:1-20: timekeeping_restore_shadow() asserts &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold_shared(&tk_core_lock)
   kernel/time/timekeeping.c:1146:1-20: timekeeping_update_from_shadow() asserts &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold_shared(&tk_core_lock)
   kernel/time/timekeeping.c:3671:1-20: tk_aux_update_clocksource() asserts &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold_shared(&tk_core_lock)
   kernel/time/timekeeping.c:3691:1-20: tk_aux_advance() asserts &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold_shared(&tk_core_lock)
>> kernel/time/timekeeping.c:3704:1-20: tk_aux_resume() asserts &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold_shared(&tk_core_lock)

vim +3704 kernel/time/timekeeping.c

  3701	
  3702	static void tk_aux_resume(void)
  3703	{
> 3704		lockdep_assert_held(&tk_core_lock);
  3705	
  3706		for (unsigned int id = TIMEKEEPER_AUX_FIRST; id <= TIMEKEEPER_AUX_LAST; id++) {
  3707			struct tk_data *aux_tkd = &timekeeper_data[id];
  3708	
  3709			if (timekeeper_is_clock_valid(&aux_tkd->shadow_timekeeper))
  3710				tk_aux_update_core_mono_conv(&aux_tkd->timekeeper, true);
  3711		}
  3712	}
  3713	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
