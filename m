Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916466;
	b=wE/DsjHhJ65uXb90K0GKNIzWMMBJlW6FQunv6aTShfJO5hWtHzblZrX7HMYrV2v4qLvl
	 jLJ+RiUsGYiPIvMm0i5wyRTKdy9WVihsEsr6IOVfGluM0M45FZtAdnt392n6ut/t04tBT
	 WPc+mbWdilS0ESKYFVlBXOvzuDdhkhLBNq1r5XfwQMArOgewcIz+NK/UJxHHf6JcByLfX
	 G4U4AzfkhWPgFcYokF3EAMFVb1zRkLom43ZwQ8S4MVGnV3MLvQJSjHvIS51SBNa8Ga9an
	 Vvb0BOt6zN+tMX34V6ZrNK2y+1nkst9uwKDdK6fpR//uICknzoK7uWN6cyLV9EWn0Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916466;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CXNuzHas7BALPU2Y22ohZeNmvq6698T4lVoPIRJAwWA=;
	b=sWw0tX8J8YTmYB1pDFhDGyEV7ne62eYYwJ0SHIT8kbhs3Gep+P6g2wzC+ufk23+/Vc6y
	 99AqZv8HCLvLGddkcW0mnRf7Aj2OeH7dge1jt8rvUysAipyQlmbI+0MCYqbB1O5AoSLCw
	 qIDg9r9qVj5IG74BWv+KfskBA6lt17hlN6OCb22qz3O6fdFR4qHG9sqzfeSrXUXyjckEh
	 wERfqAZUr92hREgMDqiBJDs3kTRxwiqK8k+OtoMrNde/3oogt9KchMrx+4A05J9B5amWR
	 CPWaXcfN8JiwL/gfg0z8i0QttdH008S7GKv/NUyJzBvoTP/RvpUYnvobCVY+VxWkuvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XAF+y5ew;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57093606A329
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 01:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57093606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XAF+y5ew
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795916465; x=1827452465;
  h=date:from:to:cc:subject:message-id;
  bh=bHUI+J9th27kRDz55oBT79qI3eg8S2/P7ehbAXdnbwk=;
  b=XAF+y5ewk6kInyZDT6oybwwQ/JWP5vMJxMf4N3+b+UQiO55rqRNiDpZA
   emUxeOF6N1K8fAKF4hs1vAZNm/t/NMaOodoNjuGajCvOsj72jYdOTDssm
   fxt8qV/4oSxx9Pgff8fNboS45kgdFSpD22wjy0lv9iLxES0Nlj8l/c0Bl
   U8hwI1c2FMoOB7/ra5SI5AsBUbaNhoRx2WhwL2OBHMwNS5Lk/x2Hljpn1
   3N/4OwuJcocaPwbBsisPZUtuZhQ1OG5xroJBzCQAMPx5LpAJMOWKepVjT
   6uoiG5xYk8Rt3XUHsmHyjMPgM+/LRQ/r+OWiII/nE3VHdVVHaa72P9bcE
   A==;
X-CSE-ConnectionGUID: 8aZQjVQuQLG81cWqkeUwig==
X-CSE-MsgGUID: biYE1t3uSuSVf1RNPrOOfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4684074"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4684074"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 17:41:04 -0800
X-CSE-ConnectionGUID: kxBTQGohTA+5hn2dRLWb7Q==
X-CSE-MsgGUID: Yq8hYGneT5K/aeVG+yTZdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="12944715"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 28 Nov 2026 17:41:03 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXTuX-000000000tm-0xeO;
	Sun, 29 Nov 2026 01:41:01 +0000
Date: Sun, 29 Nov 2026 02:40:37 +0100
From: kernel test robot <lkp@intel.com>
To: Richard Weinberger <richard@nod.at>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [rw-misc:muse-wip 8/9] drivers/mtd/muse.c:1001:6: error:
 dereferencing pointer to incomplete type 'struct file'
Message-ID: <20261129023822.M4AIMQAp-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/rw/misc.git muse-wip
head:   77047033a75a5bf807b2376d08edd9ce12ed67ec
commit: c1a3aa10457c384873e85a0f50cb8a5065689c3a [8/9] mtd: Implement MUSE - MTD in userspace
config: arc-randconfig-2002-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129023822.M4AIMQAp-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129023822.M4AIMQAp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129023822.M4AIMQAp-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/mtd/muse.c: In function 'muse_process_init_reply':
   drivers/mtd/muse.c:892:16: error: implicit declaration of function 'task_tgid_vnr' [-Werror=implicit-function-declaration]
     mc->creator = task_tgid_vnr(current);
                   ^~~~~~~~~~~~~
   drivers/mtd/muse.c: In function 'muse_ctrl_open':
   drivers/mtd/muse.c:972:7: error: implicit declaration of function 'capable'; did you mean 'PageTable'? [-Werror=implicit-function-declaration]
     if (!capable(CAP_SYS_ADMIN))
          ^~~~~~~
          PageTable
   drivers/mtd/muse.c:972:15: error: 'CAP_SYS_ADMIN' undeclared (first use in this function)
     if (!capable(CAP_SYS_ADMIN))
                  ^~~~~~~~~~~~~
   drivers/mtd/muse.c:972:15: note: each undeclared identifier is reported only once for each function it appears in
>> drivers/mtd/muse.c:1001:6: error: dereferencing pointer to incomplete type 'struct file'
     file->private_data = fud;
         ^~
   drivers/mtd/muse.c: In function 'muse_init':
   drivers/mtd/muse.c:1049:17: error: 'muse_ctrl_fops' has an incomplete type 'struct file_operations'
     muse_ctrl_fops = fuse_dev_operations;
                    ^
   drivers/mtd/muse.c:1050:16: error: invalid use of undefined type 'struct file_operations'
     muse_ctrl_fops.owner = THIS_MODULE;
                   ^
   drivers/mtd/muse.c:1051:16: error: invalid use of undefined type 'struct file_operations'
     muse_ctrl_fops.open = muse_ctrl_open;
                   ^
   drivers/mtd/muse.c:1052:16: error: invalid use of undefined type 'struct file_operations'
     muse_ctrl_fops.release = muse_ctrl_release;
                   ^
   drivers/mtd/muse.c:1054:16: error: invalid use of undefined type 'struct file_operations'
     muse_ctrl_fops.unlocked_ioctl = NULL;
                   ^
   drivers/mtd/muse.c: At top level:
   drivers/mtd/muse.c:1036:31: error: storage size of 'muse_ctrl_fops' isn't known
    static struct file_operations muse_ctrl_fops;
                                  ^~~~~~~~~~~~~~
   cc1: some warnings being treated as errors


vim +1001 drivers/mtd/muse.c

   962	
   963	static int muse_ctrl_open(struct inode *inode, struct file *file)
   964	{
   965		struct muse_conn *mc;
   966		struct fuse_dev *fud;
   967		int ret;
   968	
   969		/*
   970		 * Paranoia check.
   971		 */
 > 972		if (!capable(CAP_SYS_ADMIN))
   973			return -EPERM;
   974	
   975		mc = kzalloc(sizeof(*mc), GFP_KERNEL);
   976		if (!mc)
   977			return -ENOMEM;
   978	
   979		mutex_init(&mc->ref_mutex);
   980	
   981		mc->fc = fuse_conn_new_dev(&init_user_ns, muse_conn_release, mc);
   982		if (!mc->fc) {
   983			kfree(mc);
   984			return -ENOMEM;
   985		}
   986	
   987		/*
   988		 * From now on mc is freed via muse_conn_release() as soon the last
   989		 * reference on the connection is gone.
   990		 */
   991		fud = fuse_conn_install_dev(mc->fc);
   992		if (!fud) {
   993			ret = -ENOMEM;
   994			goto err_conn;
   995		}
   996	
   997		ret = muse_send_init(mc);
   998		if (ret)
   999			goto err_dev;
  1000	
> 1001		file->private_data = fud;
  1002	
  1003		return 0;
  1004	
  1005	err_dev:
  1006		fuse_dev_put(fud);
  1007	err_conn:
  1008		fuse_conn_put(mc->fc);
  1009		return ret;
  1010	}
  1011	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
