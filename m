Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406298;
	b=eQAB/3uWwJPqEVPL23ew5rXl/Qg6G9Al8PGTeOLUexLBgylsRjXVOztSLKvoZhRPi544
	 FT1k4cadn0lPYzrgYYg1jnrhW6TXeZznqV5bOb+8ttMomCxaGBG+3Ug82B523U60qGWQD
	 tPxod3nQYsoJ/2hH8AprSOXWvaQu4yzN64Jajz85hOV8wEJvgO8nPZVzNGin0Ebu5tH0R
	 jVRYNzl0of12/mp71GNFxnR0tURDolWHSGGrbrcwfhz+AuR+BAhR+BPwl0DkpHCXrt6Th
	 6ntqPze3onCvVAeXhKG/RJ1jqcsj3u+FL08YhUay+HpGTEMvGkukb6RTppNxHncydzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406298;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/hmvSscY+5LOmiFpEEY5BuKJ06BJIjpC3gRKvh7TS8Q=;
	b=H/FJH5rZe741egZ8IByH7yyq/OJ9+uhHbw8Si2e6gkoLSd9qRz/Y+V1TgqKnZ+bkaPZy
	 yWEtXomrIqxz4r16o647xiIxyNpwWgxijYHBKQVQQv9kjv0RkSYfhNcX7wixRNq8Rl1B3
	 6Yho2piGTLA1d28KrdU20CQ2yf47Pb/H3dn+LMldCsYguddAX7NzOZfE2swbDECF0W/Kp
	 sDbpaQ8S6GjR6YJsDoRgIT6CtQaZ3maact92plzwYHS73AaLXIXQsOsO6cYMHYkWRavYK
	 PLLUifsR/yXL5+tTEEKyEfDjD5z4Ko5mqF3k02+ECkVqPmj1+HnR+VVYMNhlnH8oICQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FyCFC9xf;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE64606A320
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 07:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBE64606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FyCFC9xf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797406298; x=1828942298;
  h=date:from:to:cc:subject:message-id;
  bh=/hmvSscY+5LOmiFpEEY5BuKJ06BJIjpC3gRKvh7TS8Q=;
  b=FyCFC9xfputR0EJMjhnGkok1UDNiX4cLlfOf3u3GRH+7QZMToxUoyiry
   JWacQVVbjdgHR6oZQV/5MZJBazGPOGGG6pYOybT8mTjjtDPk8nzyxMPXr
   am/CYqDIML4cW/4OM4nRz/nEYUJopyJdn7ENIJmhW7K906pesm1LbWLR3
   xKA366EzkyFbgJmgBTCunsnjDt2yazdQHAsQaQy913YCQ3FV02D2JMGU+
   Vjk5Y3ULscYAtHwF+sgCxe/P0IBM7GzAWxy7QMqgM+vg1mXQ5J90JVeJF
   GIXdvuNOLkkow787mRvY/xh9PL50R0IQpZqo2ACN3sJoYkrF5kF3nbMaG
   Q==;
X-CSE-ConnectionGUID: YnxelbrrT+KXS0EFoR/nNg==
X-CSE-MsgGUID: kQxoZ9gtTGOJ6Ji64E/dSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6405979"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6405979"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:31:36 -0800
X-CSE-ConnectionGUID: DBeHYQgYRr6M/j16Tvt0Vg==
X-CSE-MsgGUID: DHODSvXCT5u4tsiDRnDExg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="18994640"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 15 Dec 2026 23:31:36 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdjU5-000000003bh-3oGp;
	Wed, 16 Dec 2026 07:31:33 +0000
Date: Wed, 16 Dec 2026 08:31:27 +0100
From: kernel test robot <lkp@intel.com>
To: Sasha Levin <sashal@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [sashal-next:all-next 28/45]
 asus-wmi.c:(.text.throttle_thermal_policy_store+0x164): undefined reference
 to `platform_profile_notify'
Message-ID: <20261216082415.XLxwkPDV-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sashal/linux-next.git all-next
head:   fe370b84b04f4e45486caa264ce68731afc3db13
commit: 375554ae39ba3ccd120d145ddadc67b23fd678f2 [28/45] Merge branch 'pm-next' into all-next
config: riscv-randconfig-2003-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216082415.XLxwkPDV-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 15.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216082415.XLxwkPDV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216082415.XLxwkPDV-lkp@intel.com/

All errors (new ones prefixed by >>):

   riscv64-linux-ld: drivers/platform/asus/asus-wmi.o: in function `throttle_thermal_policy_store':
>> asus-wmi.c:(.text.throttle_thermal_policy_store+0x164): undefined reference to `platform_profile_notify'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
