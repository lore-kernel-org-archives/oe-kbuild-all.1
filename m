Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294924;
	b=t5o+dxKABCT98D9VN/HS2wlJsV4ScTrLcn2Npo5V/AlNXronJ0YSVJiMbub+5021yM9y
	 1zLzRuS/zTrb9a9uucWaigOxpCSS7HlZnoy3Iunr/9vku0q/RZw8t8c3q9Na5gcCHA/WS
	 1QZ+ZJaTnKWrSmdc44/tC43/UvcUREoAFvk3rR2ku/rLDUQ1won1fnmT8sFBkKNQ+xS6W
	 UeTT9g1GOPbEngMrSOOZvvkRoJMjywHSoGjZyrnh4Zt32V5JaOtqhB/KjNjALPlc1MiYS
	 Wkzk8t2mIVM8btj7HYOT1xSHwzNlqBAjXL1qTtjJ1jc6wJHaXoQV5dOB7+HFYlJuflw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294924;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=VjTkpqYB4N0cotEPYRV9S+KZ7QYgy048BbH9dxTtByI=;
	b=ES9jl9EfQnKnxrQ738/Vs6wnFX2Of9K9t8Nyl2LbKXjv/3eIaLgmvTi0GKGFsIUwlVoj
	 ZSbZKS7LWFIkAg/3iz8S+w7ZJSY62OWQuVDPI15MoNjdPkRXlfLhq9QR8Nkysr3k9ELUt
	 9TEo4q/9sj9YSsF64REMj10Lf4blpIbbU2/3uYn/aoENuyQYZM/qo0X8iUjltYPAiB3e+
	 afl+xf0NFjYg0/14imXwZkCMPEKOxWwFsB4cfOnsUycZFyueictc9LIlVQqki4ajcPFRs
	 uVF30XXanScHppAl6dc2awvvMt60ZCGWxNcjOUeNiBT2i4kBiXLYdSGkhWu1WlAy57w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NcETJp56;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB81606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 00:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB81606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NcETJp56
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797294924; x=1828830924;
  h=date:from:to:cc:subject:message-id;
  bh=VjTkpqYB4N0cotEPYRV9S+KZ7QYgy048BbH9dxTtByI=;
  b=NcETJp56ktLv0K2wnOCP92HLjTVjqHr9Tv7PgB/1p2/B1DXm97LY7zgO
   vOFgEJaKFML1z8Ov4LHumMvJzZfZFg9Sqih53fMGHoWZQGdthvZ8EWg1R
   RHnBzDU/rXkvN1eXC55bodslBLgJiqfdmLJEegvj0VUrvrSpz+tsC1hot
   3gMQnWVeHTFB8TvY5GoAcN4bAYsZlW3C33EkpEJSjozCUwEjwSi0RmVeX
   dzDuMtN/Hnx1e8NRWKPqUwNFL3YQCXTkHCF4S7i2hnDaFZO60JqY1hJ+I
   6aNeG0/1t9ahlMG15OkD0k3NkwQTM5FUtLaV8WKfy/pkH1WcRpAuqKwS3
   Q==;
X-CSE-ConnectionGUID: f68uXk2rT4W9F05gIM+eEw==
X-CSE-MsgGUID: GBD/296jSW+f2PjR8dGRlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6323066"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6323066"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 16:35:23 -0800
X-CSE-ConnectionGUID: 1QgNA6GeR96yCgxZyXatng==
X-CSE-MsgGUID: Ir3QYCrHQM6JxIZYKwQUDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16847224"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 14 Dec 2026 16:35:21 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdGVi-0000000031p-3WnF;
	Tue, 15 Dec 2026 00:35:18 +0000
Date: Tue, 15 Dec 2026 01:34:49 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18-2026-09 2/2]
 fs/9p/vfs_dentry.c:112 __v9fs_lookup_revalidate() warn: inconsistent
 indenting
Message-ID: <20261215013304.Yj95YsTh-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18-2026-09
head:   ba1bd9c5e93e9d0cc355677a7429717b76678fa4
commit: 43c36a56ccf6d9b07b4b3f4f614756e687dcdc01 [2/2] Revert "fs/9p: Refresh metadata in d_revalidate for uncached mode too"
config: x86_64-randconfig-2200-20261210 (https://download.01.org/0day-ci/archive/20261215/20261215013304.Yj95YsTh-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 43c36a56ccf6 ("Revert "fs/9p: Refresh metadata in d_revalidate for uncached mode too"")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215013304.Yj95YsTh-lkp@intel.com/

smatch warnings:
fs/9p/vfs_dentry.c:112 __v9fs_lookup_revalidate() warn: inconsistent indenting

vim +112 fs/9p/vfs_dentry.c

    63	
    64	static int __v9fs_lookup_revalidate(struct dentry *dentry, unsigned int flags)
    65	{
    66		struct p9_fid *fid;
    67		struct inode *inode;
    68		struct v9fs_inode *v9inode;
    69	
    70		if (flags & LOOKUP_RCU)
    71			return -ECHILD;
    72	
    73		inode = d_inode(dentry);
    74		if (!inode)
    75			goto out_valid;
    76	
    77		v9inode = V9FS_I(inode);
    78		if (v9inode->cache_validity & V9FS_INO_INVALID_ATTR) {
    79			int retval;
    80			struct v9fs_session_info *v9ses;
    81	
    82			fid = v9fs_fid_lookup(dentry);
    83			if (IS_ERR(fid)) {
    84				p9_debug(
    85					P9_DEBUG_VFS,
    86					"v9fs_fid_lookup: dentry = %pd (%p), got error %pe\n",
    87					dentry, dentry, fid);
    88				return PTR_ERR(fid);
    89			}
    90	
    91			v9ses = v9fs_inode2v9ses(inode);
    92			if (v9fs_proto_dotl(v9ses))
    93				retval = v9fs_refresh_inode_dotl(fid, inode);
    94			else
    95				retval = v9fs_refresh_inode(fid, inode);
    96			p9_fid_put(fid);
    97	
    98			if (retval == -ENOENT) {
    99				p9_debug(P9_DEBUG_VFS, "dentry: %pd (%p) invalidated due to ENOENT\n",
   100					 dentry, dentry);
   101				return 0;
   102			}
   103			if (v9inode->cache_validity & V9FS_INO_INVALID_ATTR) {
   104				p9_debug(P9_DEBUG_VFS, "dentry: %pd (%p) invalidated due to type change\n",
   105					 dentry, dentry);
   106				return 0;
   107			}
   108			if (retval < 0) {
   109				p9_debug(P9_DEBUG_VFS,
   110					"refresh inode: dentry = %pd (%p), got error %pe\n",
   111					dentry, dentry, ERR_PTR(retval));
 > 112			if (retval < 0)
   113				return retval;
   114			}
   115		}
   116	out_valid:
   117		p9_debug(P9_DEBUG_VFS, "dentry: %pd (%p) is valid\n", dentry, dentry);
   118		return 1;
   119	}
   120	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
