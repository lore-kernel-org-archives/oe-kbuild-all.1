Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319554;
	b=YAbmeQAkq6o/1E7QZ0xYVhQdfpBgwoRKXottb7jffmhPhAGVzqOeHqzGtBLQOVVkvcAb
	 sRFpjazhYJKefkpfEjplnUmqgFiw0aNtxtApJ81qArhTyKQ+n1IjcdcowSx9VLTdxo9Y5
	 k9UOKp4FZH3l8Ld/QeDz8PRBjJRf/H9kUjqbVG4g7TomjxT44crnU/bSNzCTZWQHt91Lr
	 m0Ub/2pHOXvUGcHRreBUB3Wygi0bqcVl0WCbjczkr1bH5jej/XRP1X5tZN642G0Ba5Vg2
	 crjSk/JswWPb6F6hVwYxFmu12TG2wIwQjz4hYbG0qG9z10klvqV8/ucYwz4B3pYG+JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319554;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=44e0OMj9kr4tlrRvJxIxth0ujGyTYVeIAQ9EHp0MuHs=;
	b=EUYcdXPuU9HgXPQx3/wA+nQe5Fgc2Vyz50cm+oZvt69LQrN8yRpq1vYJS2xadWGXeXQz
	 t3ctyv4YGSKPs4ulgSPY1uU+H4Mmi8FcYTfqL/bw2pDc3Atp0jKdhT0mpKe20n10lBQg2
	 XCZ09t9k12Kj9pRrvohi2nxBvpcCd4ZvjT2iTG/0DX4OEPtgyezLcaW2YvjXliRMno+HN
	 wfNh/3R1Fag6NIhfGObJWK3qSVEaj7GZlGU46xcxzpkfBNy8/m53mcLzHgn8TJZMgld+j
	 dEKSBA9Dq6jP+KA6EtL0cbA2BIXzGTOmUTY1CU+c1inyLn8aNYbsoEWO412JuR05vzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=POsrtkBt;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BC8606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 07:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0BC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=POsrtkBt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797319554; x=1828855554;
  h=date:from:to:cc:subject:message-id;
  bh=44e0OMj9kr4tlrRvJxIxth0ujGyTYVeIAQ9EHp0MuHs=;
  b=POsrtkBtCGaIcMYZbBoQkEr3CU2Beo6n7VHeMnPAan+DIhZ9PSQHUn6L
   XaysQUQGIUpvgP4oB+9VbNvRvKGvYDsukZp7IaNpVg6XfYdEixWE4EmtQ
   4kK2KX+Ebu6Am4V1eIXD45FhklgmMmn1BswZOR78wiyFKVnkcCcZPMgPy
   xEf+qiiWFB2Fqqr0jLVc2vehd5WjjtU78GBT8FZ7+xJwgTX8eFPD3eQvV
   l/cFHWNTt56HuPlRAVSDmjg1fTRw2M3m+7v+ixulskwir815sbCX5S8XJ
   Sny6GlEcy4HFKWH9ho1dS6pcIYfqo4FoJImucoma1zdmBYXXwfZNC1Cx3
   A==;
X-CSE-ConnectionGUID: 10Nn1tE8ReGiD2Af3tlUTA==
X-CSE-MsgGUID: uDYQfRX8SSSR2ST8d57dfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6282698"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6282698"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 23:25:39 -0800
X-CSE-ConnectionGUID: JjFtHjERQSag89BVW3bC3A==
X-CSE-MsgGUID: tzBlTCU6TjepcMZjmvW0OQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17071224"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 14 Dec 2026 23:25:37 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdMuk-000000003AH-2leA;
	Tue, 15 Dec 2026 07:25:34 +0000
Date: Tue, 15 Dec 2026 08:24:53 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1] fs/open.c:1181: warning:
 Function parameter or member 'user_file' not described in 'backing_file_open'
Message-ID: <20261215081539.P6F8T9gz-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Paul,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   17e911df94167eb60af4be8b5523b1eac8eb157b
commit: 41c5b269af8b1f0bffcab7766a793f294ae6764e [1/1] lsm: add backing_file LSM hooks
config: arm-randconfig-2004-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215081539.P6F8T9gz-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215081539.P6F8T9gz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215081539.P6F8T9gz-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> fs/open.c:1181: warning: Function parameter or member 'user_file' not described in 'backing_file_open'
>> fs/open.c:1181: warning: Excess function parameter 'path' description in 'backing_file_open'


vim +1181 fs/open.c

cbb0b9d4bbcfa96 Amir Goldstein          2023-06-15  1162  
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1163  /**
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1164   * backing_file_open - open a backing file for kernel internal use
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1165   * @path:	path of the file to open
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1166   * @flags:	open flags
35931eb3945b8d3 Matthew Wilcox (Oracle  2023-08-18  1167)  * @real_path:	path of the backing file
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1168   * @cred:	credentials for open
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1169   *
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1170   * Open a backing file for a stackable filesystem (e.g., overlayfs).
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1171   * @path may be on the stackable filesystem and backing inode on the
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1172   * underlying filesystem. In this case, we want to be able to return
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1173   * the @real_path of the backing inode. This is done by embedding the
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1174   * returned file into a container structure that also stores the path of
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1175   * the backing inode on the underlying filesystem, which can be
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1176   * retrieved using backing_file_real_path().
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1177   */
41c5b269af8b1f0 Paul Moore              2026-06-27  1178  struct file *backing_file_open(const struct file *user_file, int flags,
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1179  			       const struct path *real_path,
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1180  			       const struct cred *cred)
2abc77af89e1758 Al Viro                 2018-07-12 @1181  {
41c5b269af8b1f0 Paul Moore              2026-06-27  1182  	const struct path *user_path = &user_file->f_path;
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1183  	struct file *f;
2abc77af89e1758 Al Viro                 2018-07-12  1184  	int error;
2abc77af89e1758 Al Viro                 2018-07-12  1185  
41c5b269af8b1f0 Paul Moore              2026-06-27  1186  	f = alloc_empty_backing_file(flags, cred, user_file);
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1187  	if (IS_ERR(f))
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1188  		return f;
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1189  
41c5b269af8b1f0 Paul Moore              2026-06-27  1190  	f->f_path = *user_path;
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1191  	path_get(real_path);
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1192  	*backing_file_real_path(f) = *real_path;
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1193  	error = do_dentry_open(f, d_inode(real_path->dentry), NULL);
2abc77af89e1758 Al Viro                 2018-07-12  1194  	if (error) {
2abc77af89e1758 Al Viro                 2018-07-12  1195  		fput(f);
2abc77af89e1758 Al Viro                 2018-07-12  1196  		f = ERR_PTR(error);
2abc77af89e1758 Al Viro                 2018-07-12  1197  	}
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1198  
2abc77af89e1758 Al Viro                 2018-07-12  1199  	return f;
2abc77af89e1758 Al Viro                 2018-07-12  1200  }
62d53c4a1dfe347 Amir Goldstein          2023-06-15  1201  EXPORT_SYMBOL_GPL(backing_file_open);
2abc77af89e1758 Al Viro                 2018-07-12  1202  

:::::: The code at line 1181 was first introduced by commit
:::::: 2abc77af89e17582db9039293c8ac881c8c96d79 new helper: open_with_fake_path()

:::::: TO: Al Viro <viro@zeniv.linux.org.uk>
:::::: CC: Al Viro <viro@zeniv.linux.org.uk>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
