Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529364;
	b=3kjTgfZ7NwhSspeSFXS3w4RweA8ymYDy7p7m6wTxPy5CLyamas8Nz/Jg4j3oDKi8cAGS
	 uKq3vTywfg+gzjgxXMS5h4xaqz/eLf7hmyQr9NzwEfmDFZVji7ClJam4KvIhGsrWoFdiN
	 IEsVOY75+HwYq2ahR3F9aBc9C+0waa7tSyLolGVft1iW9tAxhgE0vTxf6NhA6qBun1/sT
	 UHevhfWsVEIAqILAHQBCcMzZgwnvmRRs+zTOTN4oX1GXG0qN7PD6eK3R5pRmaHJxByUrc
	 46hWdx/BgA1qe+5xHhxB+YpIxfZPNuppuP3iW/xa+AWJBeGuHSmuKCMDc9kxcUaIIXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529364;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=C9XL9ugaLxf+ZvFWgq0PXzah/nOcZm+6cdxYanv6qxo=;
	b=3/EGFOdvK9axNuiDfD6Rt3ql2oeNhlQeexXHvo7FU4iMiHH2hrQGa/P8am0Me7NTY0or
	 4NCUJqLfdwTxkM45D8jZahIp1S3UmfQabP9zAL1HVE8H30tgBcwiK29J+w8HWiwO2KPjP
	 vNGtPr2gfAf7aTlWAvDUJJ3mOfpaiiqJC3cPXQyfarRKJ79nJ7ZcdIb9MN1PkznRwVOZk
	 YDlEcC1BK8mgphvtQbUd9TGLFO4LLY7P82lAkE4jqxWN2PRFGBxMTyMJI2hG66U3enV7c
	 BaCki3QGcaayFUJm/lWHfyeHvDQUKmUaNVBFk5YjmC4zucYqE8UKx/MANIbd22Mfiow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=gkPtE2PG;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C7E606A330
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 07:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C7E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=gkPtE2PG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=C9XL9ugaLxf+ZvFWgq0PXzah/nOcZm+6cdxYanv6qxo=;
  b=gkPtE2PGscdO5hSiviz9BzSdacvTx2oTvKwMKiGvWpVWXHuAfWGkc3T8
   BFSdMP7SWtOhgpwW3okEnIwoEqJEw9lCOPym+L1fPNUqWRy/XJXGCJbeD
   Pw3fOTJ3VX9DcrHZFRX9WOix9Bm6cbtz+7mpt9/KJcRdxRA47/eAMnz/W
   E=;
X-CSE-ConnectionGUID: 15Lg6Kf/QsSrNbDDNLyEjA==
X-CSE-MsgGUID: BOfD/iBORySV/Kd44bgjPQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="166660755"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:29:19 +0100
Date: Tue, 29 Dec 2026 08:29:18 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Jeff Layton <jlayton@kernel.org>
cc: Chuck Lever <cel@kernel.org>, linux-kernel@vger.kernel.org, 
    oe-kbuild-all@lists.linux.dev
Subject: fs/nfsd/nfssvc.c:275:1-20: __nfsd_startup_generic() asserts
 &nfsd_global_mutex is held but lacks __must_hold(&nfsd_global_mutex) or
 __must_hold_shared(&nfsd_global_mutex) (fwd)
Message-ID: <5567399b-58ab-4f3c-ff26-a686c997c8fd@inria.fr>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold allows clang to check the call sites.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 08:03:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/nfsd/nfssvc.c:275:1-20: __nfsd_startup_generic() asserts
    &nfsd_global_mutex is held but lacks __must_hold(&nfsd_global_mutex) or
    __must_hold_shared(&nfsd_global_mutex)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Jeff Layton <jlayton@kernel.org>
CC: Chuck Lever <cel@kernel.org>

Hi Jeff,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: b2e509c3a64c256625acb0b5387526427b55ee5c nfsd: rename nfsd_mutex to nfsd_global_mutex
date:   2 weeks ago
:::::: branch date: 13 hours ago
:::::: commit date: 2 weeks ago
config: sh-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229075333.FFM1QBbS-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b2e509c3a64c ("nfsd: rename nfsd_mutex to nfsd_global_mutex")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229075333.FFM1QBbS-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/nfsd/nfssvc.c:275:1-20: __nfsd_startup_generic() asserts &nfsd_global_mutex is held but lacks __must_hold(&nfsd_global_mutex) or __must_hold_shared(&nfsd_global_mutex)

vim +275 fs/nfsd/nfssvc.c

4ad9a344be2291b Jeff Layton          2010-07-19  270
0ffc313d018bbd0 Jeff Layton          2026-09-22  271  static int __nfsd_startup_generic(void)
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  272  {
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  273  	int ret;
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  274
b2e509c3a64c256 Jeff Layton          2026-09-22 @275  	lockdep_assert_held(&nfsd_global_mutex);
0ffc313d018bbd0 Jeff Layton          2026-09-22  276
4539f14981ce02d Stanislav Kinsbursky 2012-12-06  277  	if (nfsd_users++)
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  278  		return 0;
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  279
65294c1f2c5e72b Jeff Layton          2019-08-18  280  	ret = nfsd_file_cache_init();
65294c1f2c5e72b Jeff Layton          2019-08-18  281  	if (ret)
65294c1f2c5e72b Jeff Layton          2019-08-18  282  		goto dec_users;
d9499a95716db0d Kinglong Mee         2014-07-30  283
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  284  	ret = nfs4_state_start();
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  285  	if (ret)
501cb1849f86596 Jeff Layton          2019-08-18  286  		goto out_file_cache;
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  287  	return 0;
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  288
65294c1f2c5e72b Jeff Layton          2019-08-18  289  out_file_cache:
65294c1f2c5e72b Jeff Layton          2019-08-18  290  	nfsd_file_cache_shutdown();
d9499a95716db0d Kinglong Mee         2014-07-30  291  dec_users:
d9499a95716db0d Kinglong Mee         2014-07-30  292  	nfsd_users--;
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  293  	return ret;
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  294  }
bda9cac1db8ab04 Stanislav Kinsbursky 2012-12-06  295

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
