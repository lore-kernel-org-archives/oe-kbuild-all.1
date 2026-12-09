Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796725;
	b=u+EoJ+7U4pYU8GMCSFwLvy/R1SBI/gCoyHuw/I2cd7xmpbdiK66IhDSJKoFeYMlRG42r
	 GG6ZdxOVobnGRfv9xK/Cilbhj+6yjdKxeMjf1eO6Rfr1LnFD/prt+RvM7E1jddzTGWNh6
	 bAR3rqZmJ4eG6+DZnEZ4JtcbntcnWBtQJc0qnuzK51TL/wMqgX4bU98My/ue4YxrMfGw6
	 hEq8+g/kDEuODgyAoMePP4uziVZcisJ1lD5Kmt/l/N5ywaRVdCwhWs1cZwzEiyMqRWQvo
	 lJuV72GFLVviXTrRZU7BQgUeSRDDx6SEvKE/xLj55m8ThE/3YaUWCIojtTuD+b5jLgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796725;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=sAEfZUOC2JXU+I/QDMwuGgjEJ31Iv5vTvvAT9U0CEpg=;
	b=wlqFC766QuNLGXVcYvq53jT+lJZubHG+HCZYWUYT5KdDuB+kBxOLLVVNA34QR5yVGWWo
	 ogENMHi2vWAG/GgV9w26GHM/saqwxn6PdW/vvh9Kg1KLW1dA2Ek3S5v/ZTMu1K8evAX/Z
	 Rdkn5dbHOmHg9y3QCIiC8iGYhI2Fl/D0S20IE8ZSy3U2r57SWgQXy0ZT1Bujo5hvShTHB
	 KVGizdOo9+cToxwpHQ25ugR1rvaLtE/kDSOQzcKRX8sQ3uuBWGl7vcf0pK/KOgx7/BaDl
	 SrjTbxTs58uho4abu3y5Mx8/DBbDVANS8Z5f9qjfDrCNrn76mDrKMNGTrMu3jiiMbCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gySOQCkz;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2F6606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 06:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC2F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gySOQCkz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796796726; x=1828332726;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=sAEfZUOC2JXU+I/QDMwuGgjEJ31Iv5vTvvAT9U0CEpg=;
  b=gySOQCkz/CGg9Kl2np5BxY3AxFNWLMRZjfiqau/0USvWq1tJ9gnBfHAE
   NPbxSh/l48nwn+a9lrOu3zHmDj+AYfhJJ/OEvefO4NmZNwWp3rvB21I4y
   NoZXy+snbPWxqHZ+4KdxfQLZ4PYJUD2sYrh0v3u7/6AxUwBgN8WciaTte
   MZ3grrIRwgoGDE7/S3hxY7jbIoFvNDW86NvmN4Ss6ArI9QKGF4/03up6q
   nqaOfmTwq2LU5cBN2SBSKVKrEBktlPBuWgpoIT+ZM4DP5jI5rsfCmg0kM
   hZZ1j68cWvs4CRqlZaYDKIiEJC6ojTcMFZgXDZtW52s7Slb43ERCFy1OW
   A==;
X-CSE-ConnectionGUID: AQ37djjsTaWVxZxOouvXoQ==
X-CSE-MsgGUID: xq4xQWADTe+0GDtsezNJpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5695286"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5695286"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:12:05 -0800
X-CSE-ConnectionGUID: NHZXK5cST/CTz2GvNssWRw==
X-CSE-MsgGUID: lclvVfRRRDm+KAsfY26VRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15195134"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 08 Dec 2026 22:12:03 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbAuG-0000000025P-2dw4;
	Wed, 09 Dec 2026 06:12:00 +0000
Date: Wed, 09 Dec 2026 14:11:05 +0800
From: kernel test robot <lkp@intel.com>
To: Armin Wolf <W_Armin@gmx.de>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Ilpo =?utf-8?Q?J=C3=A4rvinen"?= <ilpo.jarvinen@linux.intel.com>
Subject: dell-wmi-privacy.c:undefined reference to
 `devm_led_classdev_register_ext'
Message-ID: <20261209140907.TmmboDVr-lkp@intel.com>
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
head:   36727e33dc6a7655d52370afb22696a0b418d70c
commit: ca9338dbc64759b30741b12017c050b33c94dfa2 platform/x86: dell-privacy: Fix race condition
date:   5 months ago
config: i386-buildonly-randconfig-1003-20261208 (https://download.01.org/0day-ci/archive/20261209/20261209140907.TmmboDVr-lkp@intel.com/config)
compiler: gcc-12 (Debian 12.4.0-5) 12.4.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209140907.TmmboDVr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ca9338dbc647 ("platform/x86: dell-privacy: Fix race condition")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209140907.TmmboDVr-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: drivers/platform/x86/dell/dell-wmi-privacy.o: in function `dell_privacy_wmi_probe':
>> dell-wmi-privacy.c:(.text+0x5a8): undefined reference to `devm_led_classdev_register_ext'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
