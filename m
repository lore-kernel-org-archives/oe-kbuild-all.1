Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726093;
	b=yUbjS1Aiz+5QT2/WeE/dFmDtKzhmpozugFpveLjAZWLvENtGyeMo1ccFjCThe1yJRMZC
	 a+bx2acTrN5TQcnWv6y2X1F5+kWKBOl6egjknsulzFsj7Ayk3P9KOdkkHNBOjChHD4pZW
	 jtl88hEUsS91/5+iasVMCn5JiGxSdNtAzY6aZKdXzHBagtE/GapLSB5ILXYjPiYpG+7w3
	 wFwvuwODtQDi3eWn0UPnthY2/CqZjnuF7yCS78NgxQYMsXKgVbbHmW1MLVWPBmg/1TW2x
	 FsKsRnSP+LxmPUS/qpwBWWoB+0Tp+3kgiDY2uL1ji+IC7lGIeD66hC9rbxEk3Qn41FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726093;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zpFLAAM/qtvE6sCifoZT0ymVHnExC37oXYfA0vxzFpU=;
	b=5d3Tt9SBtIROgfxTladT7e1N+VOO4CKLwNBTiBoSLiFf/T5V8X+AYMFSti8z2PFZ6qPj
	 BWp565o8pLh2cltIA0j+jv/twlHFA+RZwPaOm3/NatkbluI3IDZLiR+iqsf1mo+GnbUWT
	 mi7VIZdsBcPJ5RYvulQfkNums34E81ug+YKG/TLyc2wxcnu0oPg2OAfyzaNI2pcRRcrVc
	 7S1u16brHgdbtG2xX7CAxTCDO3jF1q9Jzn82WWTZcARhfez6X4xSD/dpFFzhWZLlHMcc7
	 MGwYyZEybsAoZycUr1j2l9okQRd+4hRjsBujFn76ciGJ9AJD+2XlDa+75WGqzu9YKJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QCSI9b3Q;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBC2606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 14:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EBC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QCSI9b3Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798726092; x=1830262092;
  h=date:from:to:cc:subject:message-id;
  bh=zpFLAAM/qtvE6sCifoZT0ymVHnExC37oXYfA0vxzFpU=;
  b=QCSI9b3QvVHxTCZnPTBUkXC6jmeJ2ysnlgS6zjUCQ4RSkb48de9aQuq5
   8KerlfSzVmnc/WF25PHzP3DCnb1tGgM5j/oTNXKijgb4tZGpfD+sqLvGl
   maZpQ5XnMp6B1LXZCkVAOmZ5cIXphxPispz57XfGDi+sTeyetNxa5ZowU
   iETjn05KAQ/Zdc0YJt1QKDF55/Khxl897rEuZgYi4HuFm4g0UmK2pbsqb
   fOXznBFWGwb/17/Of5hWVFfCnREFIpE2uz17D0/Ycm1KDSxeKnyY15aT2
   Nzm7B7uduaGCuWNoDqWZz4qy++xdRqdNJU2aa2KltheoeRP+pmPnt0NQv
   w==;
X-CSE-ConnectionGUID: ocw+VJwGQLCCY5Qf2bJJUg==
X-CSE-MsgGUID: WGo9jRKGQpGXoqhg+OoEkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7547628"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7547628"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:08:12 -0800
X-CSE-ConnectionGUID: 3jyIOIb8Qoq9e1un8VVBdA==
X-CSE-MsgGUID: 4EFzJO4oSzSciuRsUEF6tQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="18080574"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 31 Dec 2026 06:08:10 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjGp6-000000000T5-2Fkm;
	Thu, 31 Dec 2026 14:08:08 +0000
Date: Thu, 31 Dec 2026 15:07:46 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-p3s] fs/f2fs/segment.c:1889:
 warning: Function parameter or struct member 'need_check' not described in
 'f2fs_issue_discard_timeout'
Message-ID: <20261231145901.cns15chg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Chao,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android16-6.12-p3s
head:   3eabdc1ede08313687006ee04e29aa043b1c4bfa
commit: fafade22860a53255061eb537f1ca3b3469d18d9 f2fs: fix to do sanity check on dcc->discard_cmd_cnt conditionally
date:   8 months ago
config: arm64-randconfig-2002-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231145901.cns15chg-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 15.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231145901.cns15chg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231145901.cns15chg-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> fs/f2fs/segment.c:1889: warning: Function parameter or struct member 'need_check' not described in 'f2fs_issue_discard_timeout'


vim +1889 fs/f2fs/segment.c

d431413f0031991 Chao Yu     2017-04-05  1879  
b1c5ef26e4e8027 Yangtao Li  2023-01-13  1880  /**
b1c5ef26e4e8027 Yangtao Li  2023-01-13  1881   * f2fs_issue_discard_timeout() - Issue all discard cmd within UMOUNT_DISCARD_TIMEOUT
b1c5ef26e4e8027 Yangtao Li  2023-01-13  1882   * @sbi: the f2fs_sb_info data for discard cmd to issue
b1c5ef26e4e8027 Yangtao Li  2023-01-13  1883   *
b1c5ef26e4e8027 Yangtao Li  2023-01-13  1884   * When UMOUNT_DISCARD_TIMEOUT is exceeded, all remaining discard commands will be dropped
b1c5ef26e4e8027 Yangtao Li  2023-01-13  1885   *
b1c5ef26e4e8027 Yangtao Li  2023-01-13  1886   * Return true if issued all discard cmd or no discard cmd need issue, otherwise return false.
b1c5ef26e4e8027 Yangtao Li  2023-01-13  1887   */
fafade22860a532 Chao Yu     2026-04-25  1888  bool f2fs_issue_discard_timeout(struct f2fs_sb_info *sbi, bool need_check)
969d1b180d987c2 Chao Yu     2017-08-07 @1889  {
969d1b180d987c2 Chao Yu     2017-08-07  1890  	struct discard_cmd_control *dcc = SM_I(sbi)->dcc_info;
78997b569f5625f Chao Yu     2017-10-04  1891  	struct discard_policy dpolicy;
cf5c759f927dc92 Chao Yu     2017-10-04  1892  	bool dropped;
969d1b180d987c2 Chao Yu     2017-08-07  1893  
25547439f1dcc3d Yangtao Li  2022-12-02  1894  	if (!atomic_read(&dcc->discard_cmd_cnt))
b1c5ef26e4e8027 Yangtao Li  2023-01-13  1895  		return true;
25547439f1dcc3d Yangtao Li  2022-12-02  1896  
8bb4f2535cf7c3e Jaegeuk Kim 2018-05-29  1897  	__init_discard_policy(sbi, &dpolicy, DPOLICY_UMOUNT,
8bb4f2535cf7c3e Jaegeuk Kim 2018-05-29  1898  					dcc->discard_granularity);
78997b569f5625f Chao Yu     2017-10-04  1899  	__issue_discard_cmd(sbi, &dpolicy);
cf5c759f927dc92 Chao Yu     2017-10-04  1900  	dropped = __drop_discard_cmd(sbi);
cf5c759f927dc92 Chao Yu     2017-10-04  1901  
9a997188ff7ab21 Jaegeuk Kim 2018-05-24  1902  	/* just to make sure there is no pending discard commands */
9a997188ff7ab21 Jaegeuk Kim 2018-05-24  1903  	__wait_all_discard_cmd(sbi, NULL);
2482c4325dfe03b Chao Yu     2018-07-08  1904  
fafade22860a532 Chao Yu     2026-04-25  1905  	f2fs_bug_on(sbi, need_check && atomic_read(&dcc->discard_cmd_cnt));
b1c5ef26e4e8027 Yangtao Li  2023-01-13  1906  	return !dropped;
969d1b180d987c2 Chao Yu     2017-08-07  1907  }
969d1b180d987c2 Chao Yu     2017-08-07  1908  

:::::: The code at line 1889 was first introduced by commit
:::::: 969d1b180d987c2be02de890d0fff0f66a0e80de f2fs: introduce discard_granularity sysfs entry

:::::: TO: Chao Yu <yuchao0@huawei.com>
:::::: CC: Jaegeuk Kim <jaegeuk@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
