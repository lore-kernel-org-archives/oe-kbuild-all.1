Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595081;
	b=Hee84Ohh3GwsTgpw4XYZV8zNEYnXu9Yh26e1n97+Z9cioSUhuhApCYJsCZ+nhaoqAbRQ
	 cgiD5EaV7RnGO70oWGZyrWLfIz9tVIVjdK+QE37AIes9TlgzrqHPkoro3prvxA1NzxdlV
	 tIK3VRDAsMCBJfOLB7hcl33lUd/K2aeBnxqK2lKQCoCQewVAB5eismeCyuYAdQp5yCUUy
	 3W7tE4KNDzC6Bxnqi7JcC1SwIcvtqul4kktf2Syy6NdeS0xk+rgV+0Z7YOgohiLwuxpoC
	 D0YbK8wfI72t671ONIwNmb/nGhjqVmTUjcL3pAlKGTQtkKRJNqepcwHvmqa/5/W1snA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595081;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CZr5CQNgVzD/L0tjittIwM6bhH8whJX+lkJsRQLD7c4=;
	b=FJa9CeZEJ0RcTVOGTyPmGbvv8ipoF9qF5PtB5udJsrnqEKdUFc8+mqkwtC3giPHMdy2Q
	 i8w2PXLzXqDZxrLN8wNY+pad4mn8ctqRJ4wdCLiJuOV3Z28Sj0G8PZkk9iz5DLbGJXE6Z
	 v2wmcnk6javw14vHKt2GpckilP6JlB13u74XkYC9Ez8yZKcswBLyUI9f5B1QKQ9KCJR/w
	 OTCrbUGHW6Oo6JDdf6qDztDTR9/hExANnC65RrTH2nr1IitXCBrwbwPrgVQWcv6nmDWY6
	 /ZTCjb8kPZ8aHWQpFxuHKgVfvt4FLKHfNTBxxMlbQAjbU+Jxt/Swr2kyn5xK7ykhTjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=izrYq0wK;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C2F606A32F
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 11:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C2F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=izrYq0wK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797595081; x=1829131081;
  h=date:from:to:cc:subject:message-id;
  bh=CZr5CQNgVzD/L0tjittIwM6bhH8whJX+lkJsRQLD7c4=;
  b=izrYq0wKUDGw8dloJKp6D6bI4d2E+k2BJn0x0i4OJ/spNAg4hbQQLirs
   ksDcxks2pMB6pnEzsfK30/iSj3UFTL5jqZPkBdyaEt2EqhK1ciD/uZ6GA
   PD/XdCcuw+/SwjuZ0wy1rCrmNpSWVIbrtZQi8R0Mc1k/uZfQ7W88+FCXh
   6RuUWpkDyvAOUpyToUoYiVl42cJezorayp6PD9XFk9fFQL3BBAkAW6WqK
   xOzqFCvaf5H48yw58CC9wWCiMghUU9EqzqYFA1GSfoxwHHpW9yYBbTfuv
   zaXKdy1d7J1ZSKcNLHz41PnzEEmpIAXkAhk9lbYDaeFjxW/Y88NUbKY19
   g==;
X-CSE-ConnectionGUID: oaX+ClndRC6tS8WrWmkWQg==
X-CSE-MsgGUID: Q/pQGidES6WzUu+F+HqRSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6619877"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6619877"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 03:58:00 -0800
X-CSE-ConnectionGUID: 5hXQlBLuRR+fX1K3ddq7gA==
X-CSE-MsgGUID: JT8j1cLNQjK5YyTJB3QZxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17873811"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 18 Dec 2026 03:57:59 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeWay-000000004ax-3kWM;
	Fri, 18 Dec 2026 11:57:56 +0000
Date: Fri, 18 Dec 2026 12:57:16 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1]
 kernel/module/gki_module.c:35:6: warning: no previous prototype for
 'gki_is_module_protected_export'
Message-ID: <20261218125625.bFyWzd5G-lkp@intel.com>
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
commit: 3c8e4d6ed0bc1ddec6a4b9c5c5145707dc7696c7 [1/1] ANDROID: GKI: Protect exports of protected GKI modules
config: arm-randconfig-r2306-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218125625.bFyWzd5G-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218125625.bFyWzd5G-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218125625.bFyWzd5G-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/module/gki_module.c:35:6: warning: no previous prototype for 'gki_is_module_protected_export' [-Wmissing-prototypes]
      35 | bool gki_is_module_protected_export(const char *name)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   kernel/module/gki_module.c:46:6: warning: no previous prototype for 'gki_is_module_unprotected_symbol' [-Wmissing-prototypes]
      46 | bool gki_is_module_unprotected_symbol(const char *name)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/gki_is_module_protected_export +35 kernel/module/gki_module.c

    29	
    30	/**
    31	 * gki_is_module_protected_export - Is a symbol exported from a protected GKI module?
    32	 *
    33	 * @name:	Symbol being checked against exported symbols from protected GKI modules
    34	 */
  > 35	bool gki_is_module_protected_export(const char *name)
    36	{
    37		return bsearch(name, gki_protected_exports_symbols, NR_PROTECTED_EXPORTS_SYMBOLS,
    38			       MAX_PROTECTED_EXPORTS_NAME_LEN, cmp_name) != NULL;
    39	}
    40	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
