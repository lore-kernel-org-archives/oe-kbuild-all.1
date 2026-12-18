Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568899;
	b=G+LgUt5XfF/tyH0G6LCTsjavu9SkukjFVC0UBzLE+7o/09XmZ9MSOuRi6FYwJsiwvlW/
	 iKOhPm/erXOo0WozBPBsMKFdNS+dZiwZ4LLPg0ZyhyXbezGxlKATwdnsIRrLbqRN1uKV/
	 QxrXDee1NyNNDmTrY/mOL1rx2wZnSIBMiy0dCI0ntMxdyGCijSk41IYkXVQ+92O0Re0zU
	 OcEp3SWHHjZEyA7v6UXnBmgmcv3cLTZ9wSbPBGYfsoAXD9DcqBmHbar+21OTjQUkWXayd
	 ztOB6/dr5Wiyte27SCFPFqWyBHqibzc//AJAkBN9WR+NFJwowC55Tlgk3uJDhY1QPDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568899;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JFgtovSYcQjmPRgFX/AlK37h30WhqqjTLkXXCjzWiLg=;
	b=gVHDNRh3Gm2p5CCte7NjEAM9nHKuaY7P5mU+HHHTFhketDo+cdkCq6x9NfVn+QISjiWE
	 tWtaI1IvQ7LgcmB4JPMaeHeiAyvxvfYv/8ivLxAKsU7eYdb6fUB6YrZZ0vNvvFgLjCl23
	 C3W9Qg8Hc7MCRCk9zqf0899dbbES5HtMzexD0f8tuVaafNxsW3uGqURSrCOoc8rlyCHva
	 sX5XFj1COqftbo/r/2lhT+sL44wao6ThWjh3/EVhaBlb3heQDKX+xd4nzAzdesq47/VV4
	 MMUp6cRzLonF3FHmJCMdcFD9zR+NYtOYsieGDcOETtWjIskXroycZ7t7wSfBtdIBQMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VxsZzlbJ;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA39606A32D
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 04:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA39606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VxsZzlbJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797568899; x=1829104899;
  h=date:from:to:cc:subject:message-id;
  bh=JFgtovSYcQjmPRgFX/AlK37h30WhqqjTLkXXCjzWiLg=;
  b=VxsZzlbJIP4JrqszVwQvpul0Ct3PsQfKei2gaHyhFDI+DRKbgsDkB1yZ
   F54FXpVwH1eTo/knxkyV8RYQldar2UZgNW8XCfvL5GZnITkte1PS03vla
   1IsE6VS+rchNzs62eKWPZhDuXhMIC88MVq1r9C/TKT4i8QsPAbOHrwqXs
   iM0ySEPtqZSK/ZNcfKVPozJwucKhBsxaYM741NgGeXsJMzz8+sihWbtqt
   5xzlnKmcja0IoK4rbTc486VLW6SrTTiFxf1ilnOIvuTC3HDRWhEg5WCsU
   rkNwSBse0s+Gpq3+cWvYPLV23azQnC/NU8ElSX/y6CEDQdJubN1DuSek1
   Q==;
X-CSE-ConnectionGUID: Ul2FSlTzRMC4rn9hYDfvzg==
X-CSE-MsgGUID: sV/VvDNVQyiMlEN+Neqs2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6580135"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6580135"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 20:41:38 -0800
X-CSE-ConnectionGUID: 5eT3sQdqQ4u8tNq5Rr5E8w==
X-CSE-MsgGUID: vIdq7aNXS3qprOLGjNEWgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9416238"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 17 Dec 2026 20:41:36 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xePmf-000000004Qr-1Zbj;
	Fri, 18 Dec 2026 04:41:33 +0000
Date: Fri, 18 Dec 2026 05:41:23 +0100
From: kernel test robot <lkp@intel.com>
To: Alexei Starovoitov <ast@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [linux-next:master 14401/22923] WARNING: modpost: vmlinux:
 section mismatch in reference: strncmp.part.0.constprop+0x2c (section:
 .text.unlikely) -> initcall_level_names (section: .init.data)
Message-ID: <20261218054010.aVAT4cIP-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   4ec6bc80cce1534fe02ad10f031a47952b7affa7
commit: cd0a0f04b3ba018d619ed12ad2edf653675dabf1 [14401/22923] bpf: Keep the state of may_goto per invocation
config: sh-randconfig-2004-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218054010.aVAT4cIP-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218054010.aVAT4cIP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218054010.aVAT4cIP-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: vmlinux: section mismatch in reference: strncmp.part.0.constprop+0x2c (section: .text.unlikely) -> initcall_level_names (section: .init.data)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
