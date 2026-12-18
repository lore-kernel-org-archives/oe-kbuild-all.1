Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590100;
	b=TnEWjRAmfIWV8Aj9yTBoAJtt+i65xMV0CtfCacbdRmBlzhI5U3pFcUpJMqJQZvbbusRc
	 QEIAYuNWbETM5qSgJDJZjgEUO6jdjuET1hmcgtuR5Z1KRJjEa1DlmrOWNRXBjEom8Df3f
	 4gNpVXqtSNiu56O98PoBIx1IfyJ3BH0em0IYh6q/lywmyCUh47JmwSxYbTbjhjMiNPHhm
	 wVf4BiWw6MbUwj9Avyqbo29N3QJIH2p8H6y6wlH7eEafGYXiv+//8pWmGmyIaF5CsTRes
	 9kaPqrpmvcHo0T7DjaPQTTQ+VP0W2R3NVGnl6mYp07c/c2qRK9fUDEDwtZowD4yiz8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590100;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TogfALu72ey1KMPVjGFaDCLCLkzfWJuy3ELRfW+uLqU=;
	b=KQ2/cWDjBH3bpYFIp7tEahT+VkuJYea8W76IDPoTohcH64SOSDNOpJfiS+wvwrX2iK5c
	 QJSwJEETw+7V2OThjUOyjlh+knGhtHjkIVpFo6UdkzWwxbGn5TQTls59DI/c+cyY+zlA+
	 +VTEoV5jy3e5cOlcdJsmaj4hkeGbHtxrfj41Bsq4eTkUrk/ItVNJt62QDCy9ZAACymKrC
	 QfihwyqBkFsrJXUv5J5XfAh76p1zeoMOO32MStG/YcTmwcGHVplVvOVmm/J0rGwe3tkjJ
	 0TfUL4KaUkKZBjMokXdHAYGa8SKlaJFW4nlg/wcKTKbni0GY5dNs5w5pdLu3y3kPaUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H43AlbHl;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EA9606A68B
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 10:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06EA9606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H43AlbHl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797590099; x=1829126099;
  h=date:from:to:cc:subject:message-id;
  bh=lFDMQbm7o5rdJulI3pvtL/3zg6N3wml3np1Qj43LvvU=;
  b=H43AlbHlEoWpNmRm8iqh4JC4e+EKLB2tcYPDYFYPAEsJ6NMTOLpmlSqi
   hn6mb6FCcLg7xl2FAtXJenhSuh3bqDiEZV0zjIaXYMkDsAmH3LNXrmDfx
   YyilPbhMxNRHKLoo1TEGL/+2dhECuJxMmmKF6YhGDv3LmDSPyIHJvt1tE
   9v2S9E59kw53bv0iyxALfAHAdi22UdxKzewvPzEInO+AmtqPzql8593Dm
   ZtfbrpuqXGin2jZT3Qkzra+c+gV7uKVhh09k+ezXRJYo0G5OIXQARFjUG
   Vp91d2NHVk2Ouf6yFS2Weeg5oIuep03suFk49Dyhs7os//SVXkHwp1qj1
   w==;
X-CSE-ConnectionGUID: x3UUQVTyRO6yYak57pUaNw==
X-CSE-MsgGUID: kRrFJlo4S1Girp3rbJuJPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="184429"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="184429"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 02:34:59 -0800
X-CSE-ConnectionGUID: HiJ462i4SF6gPz9KL3LI7w==
X-CSE-MsgGUID: v2/FCeoZSzaMVQogp8uOww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17871573"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 18 Dec 2026 02:34:57 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeVIc-000000004Yb-3c8B;
	Fri, 18 Dec 2026 10:34:54 +0000
Date: Fri, 18 Dec 2026 11:34:06 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1]
 kernel/module/gki_module.c:31:6: warning: no previous prototype for
 'gki_is_module_unprotected_symbol'
Message-ID: <20261218113301.aB7tbt14-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Ramji,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   5263ab2432735280df98d8e3577fd56879abf966
commit: e9669eeb2f4580e44226cf1b582340f4b6388387 [1/1] ANDROID: GKI: Add module load time symbol protection
config: arm-randconfig-r2306-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218113301.aB7tbt14-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218113301.aB7tbt14-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218113301.aB7tbt14-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/module/gki_module.c:31:6: warning: no previous prototype for 'gki_is_module_unprotected_symbol' [-Wmissing-prototypes]
      31 | bool gki_is_module_unprotected_symbol(const char *name)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/gki_is_module_unprotected_symbol +31 kernel/module/gki_module.c

    25	
    26	/**
    27	 * gki_is_module_unprotected_symbol - Is a symbol unprotected for unsigned module?
    28	 *
    29	 * @name:	Symbol being checked in list of unprotected symbols
    30	 */
  > 31	bool gki_is_module_unprotected_symbol(const char *name)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
