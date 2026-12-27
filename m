Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360069;
	b=MQq37M0ZGc+23sVgoLpicw/jtAtxfR/ZvcueYWb7CqDqgz6rToWpbyb1478fQGuSPB2E
	 e940dWRwfLDv+Tjwh/4QvqQL8JNUfSRYu9OEK8xRjtqq8giPmfe5PPZs1VxnuDShdMJYV
	 vBwDhPg5G5v2HJBRUk5Pl+8oCJ9xBy5auWqoxBM8f59XJDXezuO+DwBWYiJmJwdFFgVWm
	 Au0ZK6mCxsALo62yKDEF9t+pPb3pkT3968/8BRqPtR3JZPdJO0nmz9bu09pyrv6MBF5X1
	 aXK5a8nAlsfg4Nd6LSoD0VXvGW82SHIgNvevvMvg3uKjJgwHdToN2nNoDk2vTn0t45w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360069;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=18z69FaNUaAmrFpNwFp17/E6BMgARWnV/ml0Dj1Qe+I=;
	b=naUAJjX1F9tYe91zkr+mwn+H1NzQKLukmIyt99GL0Af9JxN4faZ9mBoWOsIGNnguA9ME
	 D/73jgAVecq/KG0XwoBowdAIxNFm2kaLZdBj2qzQTb2yF9gguKBfcJY12zFWacgRNvILY
	 YmI9YQdayK2HEFzkhHdF1WnBJ4iJYRPd5H7w6JGI3vBWJT/VQlHkOGJaWbIv0Hx/xf7n6
	 VdgWcL6VrWcvPCRv1zu81NZ0Asky7HczvoExppk7eMfBs6cuYHPy+22/Tcq287Zelrtwx
	 TTFcW65FpaEYw6AGFCVezfcT2XZu2wtX4Kw+4MtcmWltz4V2cX14W270UDAPmhxJSCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XwJCkYOM;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E9D606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sun, 27 Dec 2026 08:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XwJCkYOM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798360069; x=1829896069;
  h=date:from:to:cc:subject:message-id;
  bh=18z69FaNUaAmrFpNwFp17/E6BMgARWnV/ml0Dj1Qe+I=;
  b=XwJCkYOM+TtIIhnT4lBOSCpb+SfGReuF37arymuX+WPgbbBgakAU8M6x
   gBjHfXq91RZ/iS415hJtpENSZSKooj7twVy56S9QeYg3a+0Ugwk1s9ak1
   g+HIDmGJ8lNnvBnq+hoebl05eUZr9fo+m7AxHTCNsfGq8MGHfPwCi1bBM
   mHPS/Nk76SL7RnY4xhA9zEsZCxKvPN0w9ngqtqTvI/2gBQZcv4CPm6MGH
   j+sd2vY2CutTIuZyFsSlN3e7krSDpkVkKfFTR+5l2aXaEPDjS1tL4b5BH
   UiA9Lk8WH6oCScYCwG86ZIlqHjQ/XWPuCsaDz26I4+92gf5srEZcOBy5j
   g==;
X-CSE-ConnectionGUID: i2vYNHnTR/STmVUoKmZKrQ==
X-CSE-MsgGUID: od+ciafJRg2/9MiHdYyYyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7351917"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="7351917"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 00:27:48 -0800
X-CSE-ConnectionGUID: kOIVdIdoRTidIgotQjbZ8w==
X-CSE-MsgGUID: sFGSgE5PR/epY98CExfaxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="17810831"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 27 Dec 2026 00:27:47 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhjbU-000000003JT-17jQ;
	Sun, 27 Dec 2026 08:27:44 +0000
Date: Sun, 27 Dec 2026 09:27:38 +0100
From: kernel test robot <lkp@intel.com>
To: SJ Park <sj@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [sj:damon-hack 226/241] Warning: mm/damon/core.c:870
 function parameter 'c' not described in 'damon_schemes'
Message-ID: <20261227092659.T9QB2KrQ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon-hack
head:   3d77c109a9a184c4e0a94c8407243eccf2a391e0
commit: 44125a32e7fbb0a5c12ed2a3898abbe3254f238a [226/241] mm/damon/api: introduce damon_schemes()
config: csky-randconfig-2200-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227092659.T9QB2KrQ-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261227/20261227092659.T9QB2KrQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261227092659.T9QB2KrQ-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: mm/damon/core.c:870 function parameter 'c' not described in 'damon_schemes'
>> Warning: mm/damon/core.c:870 Excess function parameter 'ctx' description in 'damon_schemes'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
