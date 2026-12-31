Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798759710;
	b=eCRlkQBhAd1Ou8KqGVj/BUOnQU3WoBnpBhoDJCUNtOe0ENoqvoTEWsaKNqF9YKxx51V1
	 HVkHg/QJxD8pYg9eIYgZWkypWiwqzFEQfZZlkfxybv13Sqbr2ndw08gkeJksjFMEZAvoR
	 UlTCfnNdcycDTzt+2txswVdBWlKEkr1AfJRxr2wcwS9dO7UfSJivu8929/RcIJgj9E6AZ
	 idxSZ1tm8rfUFQokw4P4XbP88g2z/3GhCqNjvs3JsLXZo/u+Dfmyc2rN6JmTY95hOZS3D
	 7BcpEu2HWC4ophPVfO3FVm5XNchZxunUsCkCzQs273sxQX+FtM0oLaRGJsfe24dGN6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798759710;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=YihaC/uPxsg/f8ytYgUEzaybQn6ka5SEF4co5Y+jZwM=;
	b=ob0V9Jy7wuPNqRYepnb9bYLAbE0Ejbxp/eeETYdPg1fakmcEthVB7MDDbpfqD8V34wN4
	 WQfavX2BXQiunxHldlU7wV5nf4eJ2adG3byjTTKqiuYla9pcLwjZa9z/mu8xJhOWRkNTc
	 9/fy3wo71mDdDAxS+NsNYjnqe+i3f8wAXGeCK1iQLNP+HTTaTzxIg/L0uikEV97AiURd2
	 JvkLYgIKMP2FkEyWcPKdeKzoIoU+PytYi1QxJRV/AKAmmW6pu5oZjsA8R91h/E1rYqpQ6
	 7PiZi2MdtKIAq01H10uQ+pLd8AXW26dSmSfbQE/4n11kxCeGhiwoV8dMKcuDdCIX7pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VgIZgHbi;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0684606A683
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 23:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0684606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VgIZgHbi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798759710; x=1830295710;
  h=date:from:to:cc:subject:message-id;
  bh=YihaC/uPxsg/f8ytYgUEzaybQn6ka5SEF4co5Y+jZwM=;
  b=VgIZgHbiNcrZ7R8duXFA+MpRIML2BfcjvpRlpUFGDeMI1/JiTLsfvRw8
   XEa6/ZBbp4q5YJPH1QFvFfeNeOSmCtNYywI//XL7s7r6MqTMJTmF9TBtT
   QxYqjGZNifRchyk9LsQxM93Li9NeJ5jC9JEJXQSgG1h45wV2qrMoTTKNW
   6c1RXjpNyj9gjynF4NCm5JwVARKwE45i6Bfw5enbsnPuavgsnfmNMiCq7
   lMg3dBP9LK/tPrt7Ilbk4zJcz2kv9uHpOuImvoQZMiPbEeEVr3vk+/DAT
   yPTAhhTEVYkdJCitoCC463VBRzLIoK3ZNrVveVBkbDLhlj+UvoAWpRRUm
   A==;
X-CSE-ConnectionGUID: njQvqOkcQyWlIFIOUClqIw==
X-CSE-MsgGUID: 0jr2H7n/SGCuBdNYkCPYFg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7556186"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7556186"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 15:28:30 -0800
X-CSE-ConnectionGUID: 8t/A3eJpQpKrhlSYdnPbRQ==
X-CSE-MsgGUID: uO0D5qyVQfaKkY6SF1RH+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="18162602"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 31 Dec 2026 15:28:28 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjPZJ-000000000hF-2dcX;
	Thu, 31 Dec 2026 23:28:25 +0000
Date: Fri, 01 Jan 2027 00:27:48 +0100
From: kernel test robot <lkp@intel.com>
To: Daejun Park <daejun7.park@samsung.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
 Benjamin Coddington <bcodding@hammerspace.com>
Subject: fs/nfsd/nfs4layouts.c:351:1-20:
 nfsd4_recall_file_layout_locked() asserts &ls->ls_lock is held but lacks
 __must_hold(&ls->ls_lock) or __must_hold_shared(&ls->ls_lock)
Message-ID: <20270101001818.5OsZYrkm-lkp@intel.com>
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
head:   60033c8dd82da88b3dc7bfdd0895dfcea7017078
commit: 24d263105cf8e1b8fcf896dc51381f2514e13871 nfsd: fail a LAYOUTGET in progress when the layout lease is broken
date:   3 weeks ago
config: x86_64-randconfig-2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101001818.5OsZYrkm-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 24d263105cf8 ("nfsd: fail a LAYOUTGET in progress when the layout lease is broken")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101001818.5OsZYrkm-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/nfsd/nfs4layouts.c:351:1-20: nfsd4_recall_file_layout_locked() asserts &ls->ls_lock is held but lacks __must_hold(&ls->ls_lock) or __must_hold_shared(&ls->ls_lock)

vim +351 fs/nfsd/nfs4layouts.c

   347	
   348	static void
   349	nfsd4_recall_file_layout_locked(struct nfs4_layout_stateid *ls)
   350	{
 > 351		lockdep_assert_held(&ls->ls_lock);
   352	
   353		if (ls->ls_recalled)
   354			return;
   355	
   356		if (list_empty(&ls->ls_layouts))
   357			return;
   358	
   359		ls->ls_recalled = true;
   360		atomic_inc(&ls->ls_stid.sc_file->fi_lo_recalls);
   361		trace_nfsd_layout_recall(&ls->ls_stid.sc_stateid);
   362	
   363		if (!test_and_set_bit(NFSD4_CALLBACK_RUNNING, &ls->ls_recall.cb_flags)) {
   364			refcount_inc(&ls->ls_stid.sc_count);
   365			nfsd4_run_cb(&ls->ls_recall);
   366		}
   367	}
   368	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
