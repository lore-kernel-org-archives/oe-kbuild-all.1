Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547160;
	b=GEVh9KiBBe+u9E7WJ0dT+Ga2b0rr08+tIvkQRRRG54e38CJnbZghKVZ6QCA+6450Y+Wz
	 LgXIoq4IGHLBQVYT/fFWAsoo9rDOiggPsfoKPBTrex+Cf9EhNBz14Ii0hnFPTkeLqB0Xy
	 tXGO8c5MfP31omvtPQiwrEvNcUDSqNG4iOQB0ad8lIC2pwOguLuVVnXw+pD9GTilizk2r
	 XQnkTKZvnAE5dzOezXM8t8uiSzykTGVXwKTRudGrMS6mMU7C5hkHh7lh7C3XsnFkjFYCb
	 DZZspO72hyGF6KqabAn/iQHsUhay0cZgKFiYyvIUTr++LNRR/zXFMQPRkM1XuMkgLqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547160;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+IYSyE3POPsqLOMwN/3Ov9+zjrTfkF3vx7qgEN7G6Y8=;
	b=AdlhUURrd3uEDc3a1H3rsTU2z+gEqeBSg38zpf6ePkIVgl0W9S2sXXPxoBexUoBS5d7s
	 KCsUopSnCDhYm30uUf0iD4l2hLGqgHI2Wf7eyWEalxRMVHSSELcU37A5P0gqELvCYPGC/
	 flvClm/doITGXr5Iq8O65Udfc/JDLRlhzsM6XIbV7Ti7QzizxXZLZ7goV9Bf5cbtA6Xe5
	 dfgVIaqU2hiNgcUdjhZvH8Ry2uyCHpZhfJir4Y11DcPfLQAiZ10mULdxpLUONiDSyrXj6
	 SXI67SAVwNKZoxFyxLLR2qkWgrI9oTcKkI6KgPNNzVQnDbYc8Ga5Aco6kvhClxarTMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="L/7Hji7D";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C9D606A31D
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 22:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L/7Hji7D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797547161; x=1829083161;
  h=date:from:to:cc:subject:message-id;
  bh=+IYSyE3POPsqLOMwN/3Ov9+zjrTfkF3vx7qgEN7G6Y8=;
  b=L/7Hji7DtjmGUER3IATBUoxRBXSwVUYBrc1OHsELpGzbqaJg9LYRqicD
   TwVoc3LAYqXC6BimrZdarIEyBtKas0pZPS8TlNj9rxRoI2vY9ZJfQ9M3H
   VM8I3X9t2JQ2UJ+LbugAHOWMkCUcZSTx7VCVGp78E18NX92IEma4IumZN
   EZlvxMLJk0Htvs/mIkDVdiDXtAWVZv8HVDxV7g3Wb4Os7Tog8KwnVibEr
   AUpq6KulHxdviyPDNWk/yUKygvdInkSEKz5IjEqXgWll4br0V09A+cyK7
   DvdeTPSTRIz0RJ3R/gCysVIxX3gV0ABl92FdtjME9VLZgqXAdSIBWns3C
   w==;
X-CSE-ConnectionGUID: yOHp9OlLQsSVrX2Xf0TwKw==
X-CSE-MsgGUID: BNg4UxIbTCmzuRMoG24N4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6696159"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6696159"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:39:20 -0800
X-CSE-ConnectionGUID: vwvIcxM5QRO5J46yATt2RQ==
X-CSE-MsgGUID: Ne+MuVZ3TMOyKi4H4rgaCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18054562"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 17 Dec 2026 14:39:19 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeK84-000000004Gz-132Q;
	Thu, 17 Dec 2026 22:39:16 +0000
Date: Thu, 17 Dec 2026 23:39:07 +0100
From: kernel test robot <lkp@intel.com>
To: Chao Yu <chao@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [chao:bugfix/fscrypt 2/2] fs/fs-writeback.c:1310:47:
 warning: suggest parentheses around arithmetic in operand of '|'
Message-ID: <20261217233328.b90Dj6FG-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/chao/linux.git bugfix/fscrypt
head:   0f5e41afda028d193616081c270432c2e701f6b4
commit: 0f5e41afda028d193616081c270432c2e701f6b4 [2/2] fscrypt: wait for in-flight inode wb switches before reporting busy inodes
config: i386-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261217/20261217233328.b90Dj6FG-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217233328.b90Dj6FG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217233328.b90Dj6FG-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from ./include/linux/mmzone.h:11,
                    from ./include/linux/gfp.h:7,
                    from ./include/linux/slab.h:17,
                    from fs/fs-writeback.c:21:
   fs/fs-writeback.c: In function 'cgroup_writeback_wait_switches':
>> fs/fs-writeback.c:1310:47: warning: suggest parentheses around arithmetic in operand of '|' [-Wparentheses]
    1310 |                                 TASK_KILLABLE | TASK_FREEZABLE, 0, timeout,
         |                                               ^
   ./include/linux/wait.h:286:11: note: in definition of macro '___wait_is_interruptible'
     286 |          (state & (TASK_INTERRUPTIBLE | TASK_WAKEKILL)))
         |           ^~~~~
   fs/fs-writeback.c:1307:15: note: in expansion of macro '___wait_var_event'
    1307 |         ret = ___wait_var_event(&sb->s_isw_nr_in_flight,
         |               ^~~~~~~~~~~~~~~~~


vim +1310 fs/fs-writeback.c

  1277	
  1278	/**
  1279	 * cgroup_writeback_wait_switches - wait for in-flight inode wb switches on @sb
  1280	 * @sb: target super_block
  1281	 * @timeout: maximum time to wait in jiffies
  1282	 *
  1283	 * An inode wb switch holds a reference of the inode until the switch is
  1284	 * completed by the worker, which may prevent the inode from being evicted,
  1285	 * e.g. inodes attached to an offlined cgwb are switched asynchronously by
  1286	 * cleanup_offline_cgwbs_workfn().  Wait for in-flight inode wb switches on
  1287	 * @sb to complete so that their inode references are dropped.
  1288	 *
  1289	 * Unlike cgroup_writeback_umount(), @sb is still active and new switches can
  1290	 * start concurrently, so the wait is killable, freezable, and bounded by
  1291	 * @timeout to avoid livelocking or blocking the task freezer.
  1292	 *
  1293	 * Return: 1 if waited for in-flight switches, 0 if no switches were in flight,
  1294	 * or -ERESTARTSYS if interrupted by a fatal signal.
  1295	 */
  1296	int cgroup_writeback_wait_switches(struct super_block *sb,
  1297					   unsigned long timeout)
  1298	{
  1299		long ret;
  1300	
  1301		might_sleep();
  1302	
  1303		if (!(sb->s_bdi->capabilities & BDI_CAP_WRITEBACK) ||
  1304		    !atomic_read(&sb->s_isw_nr_in_flight))
  1305			return 0;
  1306	
  1307		ret = ___wait_var_event(&sb->s_isw_nr_in_flight,
  1308					___wait_cond_timeout(
  1309						!atomic_read(&sb->s_isw_nr_in_flight)),
> 1310					TASK_KILLABLE | TASK_FREEZABLE, 0, timeout,
  1311					__ret = schedule_timeout(__ret));
  1312		return ret < 0 ? ret : 1;
  1313	}
  1314	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
