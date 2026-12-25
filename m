Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217393;
	b=oL55cTKv8DqPaguh2+c7x45+8CQiBLZkvwOzz3+th34rRZAnSZK6JgxepzZFHxxXxt3y
	 eEhmDrMjQJYW4QjZiJCBSuvpINVkUK3+NeeJ2yoYPv0IQ2q3SC+uwzOHGSFTA6W2r41i+
	 i5Z25PkhBmbu28SV/2coUzgMuS51hxMR3lu2p/UvPHbUvh+nUc9Qp1EA8OGYiHKeTK2M+
	 DgKCtFGondGOVujndcCMcYRZ/2Mq7HgcedwZHJ64xhJw54m104MmT3ip/Y/pLUsjapI5l
	 Xl+V+3R/er/nPkXOoRQjPTbQTaYEIjQARtq1qJ3FEb8oi4UbmuzSsUlQQUqk9KiDuiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217393;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Y5f1UrWx9w8okThQHjcoeGRfZLpUIKPxKkDcFpYUtUM=;
	b=UzqW4WjOsSwkTp++VgY7jDxkHLIoDuQ/NBGE4/vqSji7F9iQpm9x3MMIjmoHS+MNjAqQ
	 M8ORT0Xq80u+8hIF+quiaL0kTP/GtPZGKU8hO1EHYF/j6XV+piL/QFE1YuMU6boDdt/+v
	 pF17urIT5z0NsaLuXOO6nSZgNZnAaKR3o3Kb3LYDiAI6G1R4TozD9syBE+NuqdElY0vhT
	 qCrE02wB9eap9F9HfMNQVtST0wkWxcM/6P8XW3a4FfLC/5m87Ybn50IyjbS/AomN2RqwA
	 1EeCM66MdDiiDcNMdMKKVaQL+cHPbWGm1LuHd2LLuWLygHcv0wdeuSXll3WNXmWwIyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZFBH5Px5;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B862606A327
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 16:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B862606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZFBH5Px5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798217393; x=1829753393;
  h=date:from:to:cc:subject:message-id;
  bh=Y5f1UrWx9w8okThQHjcoeGRfZLpUIKPxKkDcFpYUtUM=;
  b=ZFBH5Px5MUkcL784u6qrHjQkbgHqmFwYMIDXrKmN1lBqBfX5pVc247ac
   gzjlPW5d7I/a+APMl3YaluCSz6AOQyG47YpsgEradu5ruqyouqE8QZEK5
   dTZf3SG1VKif7du18obT3gGzWK4P9aXhtYBF2JvdHMc5/htl36XezZTQ+
   5hUJKGCQaiVrb94TeWOIuWvO5MBwb9dJBwfAEbD6Qe5WJcoPDbH3FrpFK
   mnxgKoIsOH5xPij4t5cs/YwaR7RtLpwESz6zV0UAJmJc4cAXSdmym6lPj
   /iNr1pYKU+Szf7+BooRWM4oLb603nGSL75lDE0UJUXVgmTDNP/MjuSsnq
   w==;
X-CSE-ConnectionGUID: JxrsNE/GQmeOpkcXuB/74g==
X-CSE-MsgGUID: J9M0ilTfRx27Nq3a60VbKA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7302641"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7302641"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 08:49:53 -0800
X-CSE-ConnectionGUID: rQndVQVCQ/ui2l9lRLW8Ng==
X-CSE-MsgGUID: 9ogwVsVgQ3KFzTQfAMe2fQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19826020"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 25 Dec 2026 08:49:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh8UH-000000002Uz-1u4v;
	Fri, 25 Dec 2026 16:49:49 +0000
Date: Fri, 25 Dec 2026 17:49:07 +0100
From: kernel test robot <lkp@intel.com>
To: zhangmeng <zhangmeng.kevin@spacemit.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>
Subject: [spacemit-com:k3/hmp-on-7.4 1/6] Warning:
 drivers/soc/spacemit/hmp.c:199 function parameter 'allowed_mask' not
 described in '_set_cpumask'
Message-ID: <20261225174650.Sz2gmPmJ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/spacemit-com/linux k3/hmp-on-7.4
head:   3eddd7122707043cebed80b035548928864abb4b
commit: 26e177835e19eecc18f8d0f7085e1d6db584db71 [1/6] riscv: spacemit: Add HMP (Heterogeneous Multi-Processing) support for K3
config: riscv-randconfig-r2111-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225174650.Sz2gmPmJ-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225174650.Sz2gmPmJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225174650.Sz2gmPmJ-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/soc/spacemit/hmp.c:199 function parameter 'allowed_mask' not described in '_set_cpumask'
>> Warning: drivers/soc/spacemit/hmp.c:199 expecting prototype for hmp_set_default_cpumask(). Prototype was for _set_cpumask() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
