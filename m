Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485630;
	b=beJgH/pT190Tz7GxhdzwLESgODkmt3cpL5/LlU2I5ophxSl+jJ0/IYeGpr7dMp2HHv6Y
	 Ed/G0w0AuiCzTwTE70PQI6xyGk/Fpj0IsnoJjryDIetrrHNF9vU1EldgH39ULL+TKL74b
	 t42ne1xLDtR4ub3LT0nfmbsO6giP+/TD0TlnJpnuXJIo3UPrNzpE5sApnxC6Gl2FRGjX5
	 uGe3A2dicCvZTlIWa4OteNXvG9kJd2luEnJxSgQoz/KxwrABQeiw9g6r3TAIY4oBTimt6
	 UN8M+EnA6QmQHrTlHqSCdm96JyHsq69U91K4wtIiHlYtXe9gWMHFsPKxQNEzbztOeEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485630;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=iVaFAAkWk9ip5EX38d25NsLl1TVdrmpxfK8Gqo5OSQk=;
	b=sNI9lWasZxObqoooA3VZfBJrsVJQtODmhk77pmftl/aHZJ/d79xhu0oIkdRwon1NltR+
	 kxdn3lGQBr7/FmfnBk5z4w8S826AuAnc/bT42O3Juo8rKowK3mRO98e0hvLW6KQA0uVaH
	 5lHevyoObRQPXawh2R5R3Xi6zAY1swzsxuMBLFFrkGfpzyGkyAU/nu1vhTGlXXW6sv29I
	 /oeSHnR9//yTrDHIcaY4AltAuIcrPUW0xyMAQ34zmtfkkJzt9MfRuzmWtQxp0ubXbQqg2
	 /MoSwjEPAdQLp3LVCnJzI/s4Br1jFe23MkPsovAcUj5H8xCzlKxuXAX+UniugMSxaxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V6vD9S0L;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFE0606A321
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 05:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFE0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V6vD9S0L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797485630; x=1829021630;
  h=date:from:to:cc:subject:message-id;
  bh=iVaFAAkWk9ip5EX38d25NsLl1TVdrmpxfK8Gqo5OSQk=;
  b=V6vD9S0LAHAGbVjVJqXnFtHVok++A54Of35LmbD+dSUaKT9nDnGyZBVD
   AeyCNGhggoygN+jGTDzckjDsa1hFEnvHz1Rws9CTJtJa2im8uHWUFpWS+
   0K6ZPCGghAxCOxyDRRHnaEkitzA9i5eCiNqZ7b3wZe3zTueaTYmrRGXa9
   5RtzSdlcZcYOH9n4p0Tfmi3I8lieweH8u6KSXUyj6i6JIlKGPtY6d4ucR
   uBzt1IGmwr0Pc2JvJ01KIkCVNqQvg89NP5Pwgx7jLYUGh3ZWn+DQikZ5S
   oD+J0Ijz1pUeXi9IIgKGCb9DR+3FTmX38zIkvvhvSG97CmPmmVtOquxnR
   g==;
X-CSE-ConnectionGUID: i6qGSnnGTYGBdRc/KsaaQA==
X-CSE-MsgGUID: utH9nyp6REaAkxFBrn2ypw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6598601"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6598601"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 21:33:47 -0800
X-CSE-ConnectionGUID: 7JwkyrmDTUe85lDRaiJWkQ==
X-CSE-MsgGUID: MltirImMSmW0vbDuoEnFKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19554057"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 16 Dec 2026 21:33:47 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe47c-0000000042t-0fgj;
	Thu, 17 Dec 2026 05:33:44 +0000
Date: Thu, 17 Dec 2026 06:33:31 +0100
From: kernel test robot <lkp@intel.com>
To: Li RongQing <lirongqing@baidu.com>
Cc: oe-kbuild-all@lists.linux.dev, Joerg Roedel <joerg.roedel@amd.com>,
 Vasant Hegde <vasant.hegde@amd.com>
Subject: [linux-next:master 13674/22156]
 drivers/iommu/amd/iommu.c:1082:34: sparse: sparse: incorrect type in
 assignment (different modifiers)
Message-ID: <20261217063026.k4XRpJWO-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   7689e5ba871e9f586cf016f475187f3a31f645bd
commit: 7b97eb55d71c47c290fc9093cad70fa82a462821 [13674/22156] iommu/amd: RCU-protect iommu_ga_log_notifier
config: x86_64-randconfig-2301-20261217 (https://download.01.org/0day-ci/archive/20261217/20261217063026.k4XRpJWO-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217063026.k4XRpJWO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217063026.k4XRpJWO-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iommu/amd/iommu.c:1082:34: sparse: sparse: incorrect type in assignment (different modifiers) @@     expected int ( *notifier )( ... ) @@     got int ( [noderef] * )( ... ) @@
   drivers/iommu/amd/iommu.c:1082:34: sparse:     expected int ( *notifier )( ... )
   drivers/iommu/amd/iommu.c:1082:34: sparse:     got int ( [noderef] * )( ... )

vim +1082 drivers/iommu/amd/iommu.c

  1055	
  1056	static void iommu_poll_ga_log(struct amd_iommu *iommu)
  1057	{
  1058		u32 head, tail;
  1059	
  1060		head = readl(iommu->mmio_base + MMIO_GA_HEAD_OFFSET);
  1061		tail = readl(iommu->mmio_base + MMIO_GA_TAIL_OFFSET);
  1062	
  1063		while (head != tail) {
  1064			volatile u64 *raw;
  1065			u64 log_entry;
  1066	
  1067			raw = (u64 *)(iommu->ga_log + head);
  1068	
  1069			/* Avoid memcpy function-call overhead */
  1070			log_entry = *raw;
  1071	
  1072			/* Update head pointer of hardware ring-buffer */
  1073			head = (head + GA_ENTRY_SIZE) % GA_LOG_SIZE;
  1074			writel(head, iommu->mmio_base + MMIO_GA_HEAD_OFFSET);
  1075	
  1076			/* Handle GA entry */
  1077			switch (GA_REQ_TYPE(log_entry)) {
  1078			case GA_GUEST_NR: {
  1079				int (*notifier)(u32 ga_tag);
  1080	
  1081				rcu_read_lock();
> 1082				notifier = rcu_dereference(iommu_ga_log_notifier);
  1083				if (notifier) {
  1084					pr_debug("%s: devid=%#x, ga_tag=%#x\n",
  1085						 __func__, GA_DEVID(log_entry),
  1086						 GA_TAG(log_entry));
  1087					if (notifier(GA_TAG(log_entry)))
  1088						pr_err("GA log notifier failed.\n");
  1089				}
  1090				rcu_read_unlock();
  1091				break;
  1092			}
  1093			default:
  1094				break;
  1095			}
  1096		}
  1097	}
  1098	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
