Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798135750;
	b=4f+fcxz5Fu5hcnt2Vtpe1aSZ5UcLNw/JtxxEMN9K38l9GevPRhUwNf1gtQPkzoQABhbY
	 uiibIRhHlMpjmSLSC2lwyodl6gQVxsU+Yzzx9Z3DpiAS9Ap0EtO8HV3aymk+o/J+5y/9L
	 g0lxTKWQgR9PKYO0y43PGr2CD6fd2VgohzWMJQ/qEK32bRXHAWGd6b9oYLmmMivpjHGtT
	 vxNaw5PpohoJMEUZIuAUxbQawllppci/Ubx7kuJKqZnJorAccMWJXOXQkaQv07n9Q2wUc
	 Ilr0Ahumbyu+kmls0Tcbe9RVRkcqtbSRAk22jbHWHpRdeykCVnovRCLHZ7ZJXBWZJcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135750;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6nLvx8iMDsHo6AFwQi9YYOan8n8m03xCZy6e1soR34U=;
	b=1FgojtsW9Wej+B0XiHS/HuSFkP8dMYSx7mTwPXvBvYdaeoN1/tePtMexJ/DJE9+a7Oht
	 nD0udvOBOBb9DhydwbV7okxgHXrIvpO2W13qJO5qNiJm5ik+TcPf040/qqNiXdvkT4tJN
	 HhAzQZSJd2dp9TORw5V6Tg72Dj9mcdJhD3zpChDU6c02edMQUA+Q5lYs2Koadm9m167fg
	 ypdvNM5cx2U/3JcBAvlzdD5oqFkwJ8bDr8tw1WpcYHzhZLExemjQ7wj12HMsSBqAnV93W
	 lqeeZFVv3HGXtTIVWYn/CAzSWJSSlKfoXiV28pahgIcD20AKzZGe7Vnv+b+cNWjlLvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UehTI7uG;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864E7606A326
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 18:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 864E7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UehTI7uG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798135749; x=1829671749;
  h=date:from:to:cc:subject:message-id;
  bh=6nLvx8iMDsHo6AFwQi9YYOan8n8m03xCZy6e1soR34U=;
  b=UehTI7uGEJ3Wsu/pHzBuWCcPL42NNkT3t+b8zzRrQdUi12PDQZZRQR5g
   HEouiw6Iwj8gH/N7VTJJbum9SngTB5gXK9xO8PX3/jCGzQDAPbHtFdK17
   l8lfum0eSOPvtT9GgzARwmTPNwRM2GOKffFngsDqxRFBpiZR3sDUuKZb2
   b0RtjFQRMMB3E4XYH7O02U8/G3nTQifWeXQYUhhTyeMc4UtRyqnz4xGsJ
   4PaB5kAiFPx+WwnrpJBybHFf92oV7hr69PkojllxjY12avfSEPWIgzbdZ
   YWq7a/lQ+PeFLXKM6emvuAi38AoXdVPF8MZG9BEHItTMd/ctmlMObo/ox
   g==;
X-CSE-ConnectionGUID: dj6PX/wpSRCjsYm/S7DcxQ==
X-CSE-MsgGUID: xnEu65jdTbSkQsQ7Ria/IA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7106909"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7106909"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 10:09:08 -0800
X-CSE-ConnectionGUID: YjcNeM2/RvyNhaDesvAkXQ==
X-CSE-MsgGUID: 9CgozvWgRvGKJPok2Lh88A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19747741"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 24 Dec 2026 10:09:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgnFQ-000000001vL-0wr7;
	Thu, 24 Dec 2026 18:09:04 +0000
Date: Thu, 24 Dec 2026 19:08:55 +0100
From: kernel test robot <lkp@intel.com>
To: Sasha Levin <sashal@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>
Subject: gen_lineinfo: error: no known absolute relocation type for
 ELF machine 94; refusing to emit line info from unrelocated DWARF
Message-ID: <20261224190129.pw4If1QJ-lkp@intel.com>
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
head:   19ccdec18fd37b0d8444f1eccf231f2e344450a2
commit: 407872437c31fa810fabc1257f0863383ccb41dc kallsyms: extend lineinfo to loadable modules
date:   2 weeks ago
config: xtensa-randconfig-r2305-20261222 (https://download.01.org/0day-ci/archive/20261224/20261224190129.pw4If1QJ-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224190129.pw4If1QJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 407872437c31 ("kallsyms: extend lineinfo to loadable modules")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224190129.pw4If1QJ-lkp@intel.com/

All errors (new ones prefixed by >>):

>> gen_lineinfo: error: no known absolute relocation type for ELF machine 94; refusing to emit line info from unrelocated DWARF

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
