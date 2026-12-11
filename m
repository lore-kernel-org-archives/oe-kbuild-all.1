Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996959;
	b=yQIHy4HvfzXf6PVDMacnNjn0hhp/r0B67jQgHZ5YRaX6oez3oQ/ivicRLCxrzq+3NxZ8
	 PlO54YYo7Fxzgmn6btVejs8UqMjXK3YDWaJvicHI06mxuCeVSSms3TpwjNxtet7luhn/0
	 /XZOoPwvkhgiPXIh4VeWNMfRoP+h/jSsbnDEK4P+FPcUVqLRrJrXMbD9QJC5tknf0b7sO
	 AD+Tm9Lfx4QYEpUVXKpPq2UENXJvInFAVCG+4E5A9xT7k29+ndRRipqcp8RY28ckegbyc
	 v5SG3IDYdzAYVkYjzgWMq/BxMcU4BIhcdYKKINkR3Cl/2b5WpzCc9botWRvcwNg33yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996959;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xrk+v9c9S7ztUZqML9K6ACEDF6yIFzR8gAuDWqV9MWI=;
	b=0h0rHabZbosy+piAYDKOkJq1hC11mxwG4sDcqxWFbNyHNEGCKp/3X7jm/fPiV6De4SBv
	 kIlCctvlfNLvzURLbOEI4QRqu0N0w4873OQnd4mSe0uleqbbzXlAqS8Mg6G7W3YnB544Z
	 Ar5DzARqh3gg6zl03XdjVjdiDRnmwa8MwreNbpNq/51a9j7wPogEFXuq7IrvCvzIUHXKi
	 3fex5RxnKqY19VawwsaQQ8ErQ3F4bFjFU1Y1aYm+AB7a12cQw7dkTjApLNzzwqc4UvCsQ
	 J+c8IaP/U5p9PO2ptCIhMYGJ/gnrqvFc/gtVtTVTBOporYwg71egf1Hszn+d3YnGCRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iK3BEjOJ;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90445606A32F
	for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 13:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90445606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iK3BEjOJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796996959; x=1828532959;
  h=date:from:to:cc:subject:message-id;
  bh=xrk+v9c9S7ztUZqML9K6ACEDF6yIFzR8gAuDWqV9MWI=;
  b=iK3BEjOJBeV5BgVYPLGLHF/oFxzq/zPK5CQFK63emjGZ1R+5wUsE3F01
   YCWvUUpmi4v3pGb7x0Nf0aM8CA8mKwSRrUrKVMgoXIgJr3vSOwAkeQbpr
   AB4UEOMF6ZyB+H9RslB06TxH9r8bdsWLIfLjQ2w4th0tdPsVPX6WosRdV
   IqcFacHImFgHHaCk2GB/rGWpf4BEw2Ji7pvDyW/wXjeY7bH7+7p3zJWwO
   /xvsjYsll0pDatD4Z/jixPOJLFkYJflY82u1/mjj1yFne06rozEK7P1JM
   Re3FEHirdiYs6fP/r5CPKM+jg03PpV8C9dPzBAbJ/MPmiDWkaYqVym366
   g==;
X-CSE-ConnectionGUID: PgKGGggNSD6XO35oulh+jQ==
X-CSE-MsgGUID: Ai/1CoRBTLSvHjtdh3JfsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6034332"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6034332"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 05:49:18 -0800
X-CSE-ConnectionGUID: Mti1mDQsR0q20tEJobAEUw==
X-CSE-MsgGUID: KLDvuUqHTdiztIiUbCqfsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15990672"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 11 Dec 2026 05:49:17 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc0zq-000000001ut-2S13;
	Fri, 11 Dec 2026 13:49:14 +0000
Date: Fri, 11 Dec 2026 14:49:09 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android18-7.3 37/37] WARNING: modpost:
 net/wireless/cfg80211.ko: symbol 'inet_csk_get_port' has no CRC!
Message-ID: <20261211143904.FRMq5pbu-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android18-7.3
head:   f9252fc3fb20efe886544e8048bdcca48dbe16cf
commit: 7c4839e2a53ad0877392babdd862bea8a4f5e89a [37/37] ANDROID: GKI: net: add a vendor hook for INET child socket initialization
config: i386-randconfig-2011-20261211 (https://download.01.org/0day-ci/archive/20261211/20261211143904.FRMq5pbu-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211143904.FRMq5pbu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211143904.FRMq5pbu-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: EXPORT symbol 'inet_csk_get_port' version generation failed, symbol will not be versioned.
Is 'inet_csk_get_port' prototyped in <asm/asm-prototypes.h>?
>> WARNING: modpost: net/wireless/cfg80211.ko: symbol 'inet_csk_get_port' has no CRC!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
