Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823814;
	b=mdo+M9y2a8Po6U25o3ZhzisU27J08ynTUIOnm6tD5upnM7/Nb6Vq4DKVgQueNBa+UWxa
	 fNbQ9s83rjBu4on9ltl3e0alPzZmFA5RHTIISYdKzLiHEbTrA4sm8LuTBh9/Gb5uXIVLb
	 2M/qPCQieqh6un6ELYCXLKT+k74c/Nm6iv6CZwKbqD3FW/TAGwEFMG/U2JroCjGfborDA
	 yid6tE5AfzaIrcCPNs+GkXJLJFPEH9MP0xtsRjPVeSs6SNQoJqbHPsfKXlmbhZAz+tZZz
	 XaH7cwIKN1H2d3mJMKzOBW6XQSV4YzydWTQBlPeRwZpnFHtRR1YuzV21OujoGtwR+6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823814;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Mf80ITXYZOgKBUQwj2dPS2iSw3Dmzer2Dx0Xm2rRcKs=;
	b=Mro7XiPO6umK5Eu91WsG17cyOCNt+wVhh4HeN+3DWvQyGv1CnPhl7MDjI5ZzZgqGli9b
	 WVMSNjyM6pkkt3XooF6DxiQMLgvcUwUTKQGXFGeMUHXymUivx7ENsCEzB6FHZedDOHPBq
	 T1zi/pt/8HSEmkiG+Kuwaza2/ejkskVKz0aK3fG2FayEaxnjM85aPFhvyxMTGUAR5ZanT
	 1LQ0PbtaRsc18yeG976hpQF/+plB+3Bef/zM5/f+FQNpqOXECcyXeLBVVGT/niVn0i/Iy
	 h+P48fCy2KhZExR05RA8qDdQ2KS/x0qfq73xQ5USb9pS7Ti4M0tL+ZQKx+EBGmGTH2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BeLAimnl;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9379E606A683
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 17:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9379E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BeLAimnl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798823814; x=1830359814;
  h=date:from:to:cc:subject:message-id;
  bh=Mf80ITXYZOgKBUQwj2dPS2iSw3Dmzer2Dx0Xm2rRcKs=;
  b=BeLAimnl0JnNtEt07P/RbtDkiAQJy494nE+QcQXpSCr7v2cKKCjx2iCz
   6+COwssxbzYAPfGOEJEya5r7iJs5Ra23btvfeczs0pBhltB/3zBs62pb8
   3+ZH1AYdn78qJfOfDcAVknqDXqJc68uOTVUSZD4/IgWabYCildje8uDaS
   6nn56HIZ6Ec2OiHAfVZSCTVLSqis+0VWyvY8YJ7dLsJ59eVN4IKoz4juw
   mOBSSxu/TA7ErSVQLpeqgGZt9fNu0B6ASh71yLg0TnlZvQh3j0r7aKTrl
   wdVLf9N/3CAJjPSiK/DPi17FCpkizms9lIj/M4ELIv9Z9RaxTGy0u5RVF
   w==;
X-CSE-ConnectionGUID: Nk09Ii6qThC9f9pam7IMbg==
X-CSE-MsgGUID: TACupzUETWCMv3ygyH0cSw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7571678"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7571678"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 09:16:53 -0800
X-CSE-ConnectionGUID: yNbyvdo6Ti+NmimRTjGZ9Q==
X-CSE-MsgGUID: v1Ul6AMhRemmuvW4ldYtEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21143227"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 01 Jan 2027 09:16:51 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjgFE-000000000zH-3eqV;
	Fri, 01 Jan 2027 17:16:48 +0000
Date: Fri, 01 Jan 2027 18:16:02 +0100
From: kernel test robot <lkp@intel.com>
To: Jiri Pirko <jiri@nvidia.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Leon Romanovsky <leon@kernel.org>
Subject: drivers/infiniband/core/device.c:449:1-26: __alloc_name_id()
 asserts &devices_rwsem is held but lacks __must_hold(&devices_rwsem)
Message-ID: <20270101181344.fMV7vyPk-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: fa8f67f797d53dbb2ad921049b9d8efcc894c340 RDMA/core: Handle device name conflicts when changing net namespace
date:   5 months ago
config: hexagon-randconfig-r2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101181344.fMV7vyPk-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fa8f67f797d5 ("RDMA/core: Handle device name conflicts when changing net namespace")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101181344.fMV7vyPk-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/infiniband/core/device.c:1918:1-20: assign_client_id() asserts &clients_rwsem is held but lacks __must_hold(&clients_rwsem) or __must_hold_shared(&clients_rwsem)
>> drivers/infiniband/core/device.c:449:1-26: __alloc_name_id() asserts &devices_rwsem is held but lacks __must_hold(&devices_rwsem)
   drivers/infiniband/core/device.c:1050:1-20: add_compat_devs() asserts &devices_rwsem is held but lacks __must_hold(&devices_rwsem) or __must_hold_shared(&devices_rwsem)
>> drivers/infiniband/core/device.c:1706:1-26: rdma_dev_name_in_netns() asserts &devices_rwsem is held but lacks __must_hold(&devices_rwsem)
>> drivers/infiniband/core/device.c:1729:1-26: rdma_dev_pick_netns_name() asserts &devices_rwsem is held but lacks __must_hold(&devices_rwsem)
   drivers/infiniband/core/device.c:953:1-20: add_one_compat_dev() asserts &rdma_nets_rwsem is held but lacks __must_hold(&rdma_nets_rwsem) or __must_hold_shared(&rdma_nets_rwsem)

vim +449 drivers/infiniband/core/device.c

f8fc8cd9c612c3 Yamin Friedman  2019-07-08  438  
8d010293845e21 Jiri Pirko      2026-07-16  439  /* Pick a free index for the '%d' style @name pattern. */
fa8f67f797d53d Jiri Pirko      2026-07-16  440  static int __alloc_name_id(struct net *net, const char *name,
fa8f67f797d53d Jiri Pirko      2026-07-16  441  			   const struct ib_device *skip)
^1da177e4c3f41 Linus Torvalds  2005-04-16  442  {
^1da177e4c3f41 Linus Torvalds  2005-04-16  443  	struct ib_device *device;
0df91bb67334ee Jason Gunthorpe 2019-02-06  444  	unsigned long index;
3b88afd38e88d1 Jason Gunthorpe 2019-02-06  445  	struct ida inuse;
3b88afd38e88d1 Jason Gunthorpe 2019-02-06  446  	int rc;
^1da177e4c3f41 Linus Torvalds  2005-04-16  447  	int i;
^1da177e4c3f41 Linus Torvalds  2005-04-16  448  
9ffbe8ac05dbb4 Nikolay Borisov 2019-05-31 @449  	lockdep_assert_held_write(&devices_rwsem);
3b88afd38e88d1 Jason Gunthorpe 2019-02-06  450  	ida_init(&inuse);
0df91bb67334ee Jason Gunthorpe 2019-02-06  451  	xa_for_each (&devices, index, device) {
e349f858d29f30 Jason Gunthorpe 2018-09-25  452  		char buf[IB_DEVICE_NAME_MAX];
e349f858d29f30 Jason Gunthorpe 2018-09-25  453  
fa8f67f797d53d Jiri Pirko      2026-07-16  454  		if (device == skip)
fa8f67f797d53d Jiri Pirko      2026-07-16  455  			continue;
896de0090a85f4 Jason Gunthorpe 2018-09-20  456  		if (sscanf(dev_name(&device->dev), name, &i) != 1)
^1da177e4c3f41 Linus Torvalds  2005-04-16  457  			continue;
3b88afd38e88d1 Jason Gunthorpe 2019-02-06  458  		if (i < 0 || i >= INT_MAX)
^1da177e4c3f41 Linus Torvalds  2005-04-16  459  			continue;
^1da177e4c3f41 Linus Torvalds  2005-04-16  460  		snprintf(buf, sizeof buf, name, i);
3b88afd38e88d1 Jason Gunthorpe 2019-02-06  461  		if (strcmp(buf, dev_name(&device->dev)) != 0)
3b88afd38e88d1 Jason Gunthorpe 2019-02-06  462  			continue;
3b88afd38e88d1 Jason Gunthorpe 2019-02-06  463  
3b88afd38e88d1 Jason Gunthorpe 2019-02-06  464  		rc = ida_alloc_range(&inuse, i, i, GFP_KERNEL);
3b88afd38e88d1 Jason Gunthorpe 2019-02-06  465  		if (rc < 0)
3b88afd38e88d1 Jason Gunthorpe 2019-02-06  466  			goto out;
^1da177e4c3f41 Linus Torvalds  2005-04-16  467  	}
^1da177e4c3f41 Linus Torvalds  2005-04-16  468  
3b88afd38e88d1 Jason Gunthorpe 2019-02-06  469  	rc = ida_alloc(&inuse, GFP_KERNEL);
3b88afd38e88d1 Jason Gunthorpe 2019-02-06  470  out:
3b88afd38e88d1 Jason Gunthorpe 2019-02-06  471  	ida_destroy(&inuse);
3b88afd38e88d1 Jason Gunthorpe 2019-02-06  472  	return rc;
^1da177e4c3f41 Linus Torvalds  2005-04-16  473  }
^1da177e4c3f41 Linus Torvalds  2005-04-16  474  

:::::: The code at line 449 was first introduced by commit
:::::: 9ffbe8ac05dbb4ab4a4836a55a47fc6be945a38f locking/lockdep: Rename lockdep_assert_held_exclusive() -> lockdep_assert_held_write()

:::::: TO: Nikolay Borisov <nborisov@suse.com>
:::::: CC: Ingo Molnar <mingo@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
