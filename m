Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275233;
	b=H4wj3sDMIfKcq3V3jCI7TkgCh+E2hQ/ves26vsOv9ydk+b9VoK2DWUFv5lkXrTvOin6n
	 m6VLyn6FIVMZHYqbxzmS90/pAKFX65bRGQ3H7jIBy7JkyxmFkw+uf/F+xcX7Uu6gBxSYg
	 LAiYjaSQ05VmkY6Aa+qhRwJx8sXE6SnRgHm10hIi45ziV4FTV+OnxIERj6f//ZZwpQfcT
	 qZ+6x6o9XoY6rkv2xKf6ySinPjXCs86TPiLV7LHCwRiJHudTs12TN7F+yCXigkhU/yuWc
	 zS6EvHYc8GIv2/bMYsSCYb4rGVdxz/yKEqW12myfSuciW5Eevcg39n/ISSClexFSaMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275233;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Bo2o8z0ugWj1XqIdVQGJFVMHli7Hc9QOJ6JEAQHM6z4=;
	b=NBiFUa+eHPA/kDtyXVq3ZEi99wnWaH3+0oLGUx96WUD7uXkyOkJu4ZytTLMBsLxOd7uf
	 Jln6jKkARkSwk7vAC80RIzpDVEss5c1R7jRt4zXF4Q4NaVjLPJ3WCt8N0fG8sfvUZo+nU
	 5UBl+HnDTCgyV592kLnlHPZInwiomJj1ukZiRtTEIl84BLrqc6fBLqoY54jSTBI6QCb20
	 f85IR+CcUnYcKq8Vr18rd8q91DE7OWaz9wb+6Ea5mvfzDk/U6RQE8TeZPi92CxL7gDDzY
	 JBjDSBlXVNPssfGmqNbWBIjoDJtWzfPDNLd0oJeMj/pbsRmfFjST4W5/NuXgRRWBe4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R0atlfuf;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA866606A321
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 19:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA866606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R0atlfuf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797275233; x=1828811233;
  h=date:from:to:cc:subject:message-id;
  bh=Bo2o8z0ugWj1XqIdVQGJFVMHli7Hc9QOJ6JEAQHM6z4=;
  b=R0atlfufjpAJpjEV1l7/TKnOshETR/S+tjqhNtTRRHh9O1dTqDJFsYr6
   kb7unY3vjUmzE+5/cVsQogOtvAhaeluOO12Dt8x+DkY8B+KaVT7VAQglU
   hgLtecf21FdpW+o+ZU6P+Ktew2jOEJc+LBqzatHaPtkZnfxKNXIcOChda
   7lTmWPSZxlLOLliIK6T27qqMsV2AMIEsXqCCHxAOYAPhXci2It2j/QwYJ
   ZhcdNI2gQILqlxbd1vkHLkPf9uW3eH1VyLECbgYVAJ5oViLRtKoASwitr
   /EuUgGrgfMXpXX2z9Eo2MYsqcf2vQ7YduV9b8etcz0xwzl+ZFXo27AOSI
   g==;
X-CSE-ConnectionGUID: CiBl/gQ/SwWBBQmKwFbUQQ==
X-CSE-MsgGUID: gUxVAaf1Tfa/rFPeNu3pjA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6327208"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6327208"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:07:12 -0800
X-CSE-ConnectionGUID: n1fTJCbcQsqFOeTJD7Aukw==
X-CSE-MsgGUID: elKzj6zuShCG9/+cN0GXog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16921908"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 14 Dec 2026 11:07:11 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdBO8-000000002x7-3wXY;
	Mon, 14 Dec 2026 19:07:08 +0000
Date: Mon, 14 Dec 2026 20:07:07 +0100
From: kernel test robot <lkp@intel.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [jlayton:localio-deleg 2/7] fs/nfsd/nfs4proc.c:1559:13:
 warning: 'nfsd4_file_mark_deleg_written' defined but not used
Message-ID: <20261214200241.chnT183d-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/jlayton/linux.git localio-deleg
head:   22386f107e1d7910841472eb15446284ccf40556
commit: 0d2e5119568d14fc677ed6c60bc76671f8e1f25c [2/7] NFSD: order the dl_written test after clearing FMODE_NOCMTIME
config: arm-randconfig-2006-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214200241.chnT183d-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214200241.chnT183d-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214200241.chnT183d-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> fs/nfsd/nfs4proc.c:1559:13: warning: 'nfsd4_file_mark_deleg_written' defined but not used [-Wunused-function]
    static void nfsd4_file_mark_deleg_written(struct nfs4_file *fi)
                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/nfsd4_file_mark_deleg_written +1559 fs/nfsd/nfs4proc.c

^1da177e4c3f41 Linus Torvalds 2005-04-16  1558  
e5e9b24ab8fa9e Jeff Layton    2025-07-30 @1559  static void nfsd4_file_mark_deleg_written(struct nfs4_file *fi)
e5e9b24ab8fa9e Jeff Layton    2025-07-30  1560  {
e5e9b24ab8fa9e Jeff Layton    2025-07-30  1561  	spin_lock(&fi->fi_lock);
e5e9b24ab8fa9e Jeff Layton    2025-07-30  1562  	if (!list_empty(&fi->fi_delegations)) {
e5e9b24ab8fa9e Jeff Layton    2025-07-30  1563  		struct nfs4_delegation *dp = list_first_entry(&fi->fi_delegations,
e5e9b24ab8fa9e Jeff Layton    2025-07-30  1564  							      struct nfs4_delegation, dl_perfile);
e5e9b24ab8fa9e Jeff Layton    2025-07-30  1565  
e5e9b24ab8fa9e Jeff Layton    2025-07-30  1566  		if (dp->dl_type == OPEN_DELEGATE_WRITE_ATTRS_DELEG)
0d2e5119568d14 Jeff Layton    2026-12-10  1567  			WRITE_ONCE(dp->dl_written, true);
e5e9b24ab8fa9e Jeff Layton    2025-07-30  1568  	}
e5e9b24ab8fa9e Jeff Layton    2025-07-30  1569  	spin_unlock(&fi->fi_lock);
e5e9b24ab8fa9e Jeff Layton    2025-07-30  1570  }
e5e9b24ab8fa9e Jeff Layton    2025-07-30  1571  

:::::: The code at line 1559 was first introduced by commit
:::::: e5e9b24ab8fa9e899d6627123d7d5ba0c317d267 nfsd: freeze c/mtime updates with outstanding WRITE_ATTRS delegation

:::::: TO: Jeff Layton <jlayton@kernel.org>
:::::: CC: Chuck Lever <chuck.lever@oracle.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
