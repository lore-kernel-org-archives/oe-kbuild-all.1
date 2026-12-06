Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556541;
	b=Awr55kChNwEaiMWsfi7PEIwEeFagMYEvRaHx4V3clEIqh52Ln5h9PSv7ZhEy5Mvg7wr8
	 aQ9XAyqubIQ1FXSeXXj/48NYRaqwW+JcAsQVJgNh3VclMO1TPPPYLHBnpwP9TXAZgse6v
	 OvntvgW0sRSASMCGyuGabD/yf6krxbDp/SkSSsx3teweCPa846Ij7Lbv10tAGMI5VwNIX
	 Hks5c8mvglV33UQ8lPHA8EZYyYRA3LaJDrq5NR4vrE5TPym720vypgHQoEIh7ZxXP9FGF
	 iE5se6twIhc3k0EzQYLLatFwK8EN7oU+7+UgVchSpqsifivRXqZh3lne4miznuUcgeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556541;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=It0FGTtk2m3migvxinoNMR338p4veS4WANOXcGsmqyE=;
	b=gJWYsikbaD/+IB9WhnijIC0BQzxxdLLCyzsu5ji/zaeZcFTW0EVKtH7DjfiMZkzwf28w
	 q3bPQQGJQgQ4Mk3UJukF2wUAm+CbIqYZOIfsVztrupA055HcNOr5Qy22I2XzfWUd14V+u
	 MfPD89VPfABLhhCbe4JnQDW+sGI3+NphqS5FCHWt5bU5MxusdjJ9L89HVbhOZJbnjqELE
	 36KzcKBzDCYKnejBVbT4PH8JThaUKt5E5zxVL9k8QjOoLLz2Ph8KOubav70LWOmsSNCOq
	 Y1nBu9NOiofo4VHKu2UCYDyqY8BAWorJe974epRkEtSfcQA8DmCh5kIsvay9UJ2cY3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LnGoR3yZ;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0607606A6B5
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0607606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LnGoR3yZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556541; x=1828092541;
  h=date:from:to:cc:subject:message-id;
  bh=It0FGTtk2m3migvxinoNMR338p4veS4WANOXcGsmqyE=;
  b=LnGoR3yZBzpciEsTdYr1Y5slaVB42TcoRY+DQNQvU0cOkiVkp97T3KhV
   rmp3PbW6YsBEKK8jd4uAsFdCiUMRQZGPQF9GdlLRgUilb29TitCDvSFSk
   ++0N3QHxLJ5WKBoMzTuv6ZNYIAxB2SABLhkyeL7uwQVY0BN61rudJU7VF
   pzU5lUjpkGYmlX3mJzdalsoCZG3A8vxNmF74DgwzdxAC3ODKrq5NUiNO8
   0zoq7fYDVZllkNBtvXpJY823Chtltx3c1DdIYSH4IrZNuFWqmAMx7qgJH
   Q2XvAysk2WTT3q8ij2a4tjwECZOmab6ys/iV+JdtzM8Tcti7P3nxlWc3Q
   w==;
X-CSE-ConnectionGUID: Y4/lrh5ZSIad6gHZYZ9OaA==
X-CSE-MsgGUID: 2VTjusUyS/WCNluQM/5YOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393328"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393328"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:57 -0800
X-CSE-ConnectionGUID: iRP4B/sNTP6LyJOJ8Cg37w==
X-CSE-MsgGUID: OQM+VkyTSjyfLf1GUjrjXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930831"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQH-000000004wg-0iPu;
	Sun, 06 Dec 2026 11:28:53 +0000
Date: Sun, 06 Dec 2026 12:27:54 +0100
From: kernel test robot <lkp@intel.com>
To: Michal Wajdeczko <michal.wajdeczko@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse:
 incompatible types for 'case' statement
Message-ID: <20261204170017.QQiwIAbL-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 1151b9f6f46570650bdda5931380320119ae97e4 drm/xe/log: Add component/location decorations to dmesg
date:   4 months ago
config: alpha-randconfig-r2311-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204170017.QQiwIAbL-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204170017.QQiwIAbL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1151b9f6f465 ("drm/xe/log: Add component/location decorations to dmesg")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204170017.QQiwIAbL-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_log.c: note: in included file:
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:171:9: sparse: sparse: bad constant expression
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:43:9: sparse: sparse: Expected constant expression in case statement

vim +/case +43 drivers/gpu/drm/xe/xe_log.c

    37	
    38	static const char *log_component_prefix(u32 component)
    39	{
    40		switch (component) {
    41	#define MAKE_XE_LOG_COMPONENT_CASE_PREFIX(_CLASS, _ID, _TAG, _SIG, _NAME) \
    42		case XE_LOG_COMPONENT_##_TAG: return #_TAG ": ";
  > 43		DEFINE_XE_LOG_COMPONENTS(MAKE_XE_LOG_COMPONENT_CASE_PREFIX)
    44	#undef MAKE_XE_LOG_COMPONENT_CASE_PREFIX
    45		}
    46	
    47		return component ? log_unknown_component_prefix(component) : "";
    48	}
    49	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
