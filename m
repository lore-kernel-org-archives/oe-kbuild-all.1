Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067505;
	b=q7Cia69IrgGeciS4kRbmHowsj8++e3cKJBHmR4HtlZWM6Yuj31KKFK9AZLgBRBWLpxK2
	 Ks4upnDUY4opP6T5W2m0/7U7t9nllnsbZUT8slNp4j7EzbHxkQ5sMP2Rs559ykCTFYAIJ
	 /vS79UZoVlFGloYAbByO8nLu78dDFn13wEw9c11lOCcFSWPOzrkGlKeURPAmlx06UPTi0
	 JYcEqNIIsac8o2uRSObRIVKTtcpICwK06R4WU9++b346uYldBBkmQeLyvEuFhxoRtJtxQ
	 l0cq0c6vOYbvrfMc/PC0StelWuqQtM9tX5p3XfYMDIlmPJa+zNuNUv+fl7h/lN9EHcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067505;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=N4C9C311F48+Etz4fvUULVLzpeQ7srKf2fM2aqqanZM=;
	b=Zor4czdZ5ofZP/ClDRWtM/vP0wRnMIHFf3CmQg5v+t7w6T9NZQ6kfozXXdQOScxxfAdP
	 HhnoXgoWgqVbawEcRuvkjxg+PyrS9s9OusdPjjhl04YjWWfOck6sTcsKeRWnG1ghQNjmz
	 RiJmyHXTD8Smk4KDeKz6a1jw7PCMMSL7xgKwN2ElilwZAN0J3QlxoFkjWXzew7E9Ov9KT
	 6Lnq6GvZAN8X8bwnvWzvW2TVeFrk6nkzy+OzFo97MnLFqvmCtky+EdVZ6yM8ob9sktAZh
	 XORruUZw2biTEEB6fK8/5A3hfrXI+SIfozSfTM6Qz4dIwYZYEBF/xn0FjRzNrYvv4VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cz0Z8MG3;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95605606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 23:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95605606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cz0Z8MG3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798067505; x=1829603505;
  h=date:from:to:cc:subject:message-id;
  bh=N4C9C311F48+Etz4fvUULVLzpeQ7srKf2fM2aqqanZM=;
  b=cz0Z8MG3AMhmLm1BbmqN1pHhMDo7ldkjU6WOrTuJAP/5Bq9zOR/TuK4n
   7rY3Wm9QZqiPifijIUVRm8gSXskUk5A7COsT/RZqS9LfqzVDBVbboQlvo
   GF9wICdoiDWdPkqdJftF/pdEIN0yLXGe9iD2Z1qy0XvQgf7boz20xG5LE
   Wl5m8ckqaAIWJub+aZLkCmTY5JoMij+X4VKjevnGk3g57k09mBfr/Y+q2
   wacuuBNzRVeqp9ASvXZ1Eh6+7RuHAqDA390St16IS6O+Agr0fsCKli3Ec
   sxRQl7QZhbCXQegFZF43pe17Aag7v/AA4V8Z3QZz3NytAGxQGDP2CKBop
   g==;
X-CSE-ConnectionGUID: hPl+ae21SCaKafZ04RJADw==
X-CSE-MsgGUID: SjjQA9+DQqWFth9SrlgTLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7203988"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7203988"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:11:45 -0800
X-CSE-ConnectionGUID: uNqasd+mT4iKJKdhiTzVPA==
X-CSE-MsgGUID: lx6qMVDPRMa4Fmxr1tBaNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19702667"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 23 Dec 2026 15:11:43 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgVUi-000000001Xd-2UZp;
	Wed, 23 Dec 2026 23:11:40 +0000
Date: Thu, 24 Dec 2026 00:11:19 +0100
From: kernel test robot <lkp@intel.com>
To: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: drivers/bluetooth/btintel_pcie.h:569:2: warning: field 
 within 'struct btintel_pcie_dump_range' is less aligned than 'union
 btintel_pcie_dump_range::(anonymous at
 drivers/bluetooth/btintel_pcie.h:569:2)' and is usually due to 'struct
 btintel_pcie_dump_ran...
Message-ID: <20261224000640.mq6M4TKq-lkp@intel.com>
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
head:   86d355d34e65da9a2d131bbebaa247b6b049823a
commit: 65248e97c8b4afe8640a0563149f96f94a17bbe1 Bluetooth: btintel_pcie: Allow COMPILE_TEST without ACPI
date:   2 weeks ago
config: arm-randconfig-r2303-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224000640.mq6M4TKq-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 64c41754d504403311cc333e8aa322736fb3e8c3)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224000640.mq6M4TKq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 65248e97c8b4 ("Bluetooth: btintel_pcie: Allow COMPILE_TEST without ACPI")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224000640.mq6M4TKq-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from drivers/bluetooth/btintel_pcie.c:30:
>> drivers/bluetooth/btintel_pcie.h:569:2: warning: field  within 'struct btintel_pcie_dump_range' is less aligned than 'union btintel_pcie_dump_range::(anonymous at drivers/bluetooth/btintel_pcie.h:569:2)' and is usually due to 'struct btintel_pcie_dump_range' being packed, which can lead to unaligned accesses [-Wunaligned-access]
     569 |         union {
         |         ^
   1 warning generated.


vim +569 drivers/bluetooth/btintel_pcie.h

07e6bddb54b48e Kiran K                 2025-03-03  563  
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  564  /* Per-fragment range descriptor for dump regions.
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  565   * Binary-compatible with iwl_fw_ini_error_dump_range.
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  566   */
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  567  struct btintel_pcie_dump_range {
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  568  	__le32	range_data_size;
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04 @569  	union {
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  570  		__le32	internal_base_addr;
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  571  		__le64	dram_base_addr;
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  572  		__le32	page_num;
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  573  	};
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  574  	__le32	data[];
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  575  } __packed;
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  576  

:::::: The code at line 569 was first introduced by commit
:::::: 9ea41cd5a6397544620c185d52d23ec556e37d02 Bluetooth: btintel_pcie: unified decoder coredump format

:::::: TO: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
:::::: CC: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
