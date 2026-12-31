Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708740;
	b=R9DBq2XrfLU+VMX9R81lvqDSb27c0Js4QN76MBt3DgIlIGV7fVvAL+V1Sfpas5yXv8IF
	 qnkra4V5nGyfgIzTpadRoqDqBk/399ihFWsG0L7SOKj+0DdNmPYaOGspVvNnc102zyMl3
	 lalkpAtf8oU50jPrO/wQhX5v/phoGCUjHd0DSpELYHq7lwcmkEuxriwj/s1jPcgCKwu8L
	 XucI71ls4viy2dUhcZWRfUn3zED05WEsDdtfbF/27jzoyRCvdnLkziiayxFx9V4ZdrBQ+
	 YOs7bN0ChClD4n4wsmNuDTyf4ZedobnmUXylptnIZXV7zyDITiR7ngOI//dAbthSPUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708740;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=MKdJpEKwX5dxrt3CNwY5Dse1xtXLkziZXUzBsJ+IdSw=;
	b=LKH2Sw4X8v7dv5wNLmjcaTTCJca8LcTSAqVzrI7TVHp9l2nYXcN2u3iERMmK1GZuqOsd
	 oycjzrbmc232PtI9/MPKTwTBzjQa0Ds41s2/MfKhoPJm8lgtOejp3MeE9XIsf0hUCyrqo
	 BfhTh9hmqqBVey9DIWmNwEtwl0Dufd5lMDIx8/YuUjdl91OdWHZDhYfsB1bDmd27Okew3
	 8NVQI2mbBRXeF78t219gbWdxlkYY/CCZWnelSXa9lowv2drkDopOwEDKFiIRnrkMIgs+r
	 NBhnPPhpSdmTMV57uFPtWSwJ73A7PwN+JzSXm2wcdMI0jfS0O1l53Rl2FzLddK0V7Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="BBnW6/me";
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6ED606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 09:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A6ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BBnW6/me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798708741; x=1830244741;
  h=date:from:to:cc:subject:message-id;
  bh=MKdJpEKwX5dxrt3CNwY5Dse1xtXLkziZXUzBsJ+IdSw=;
  b=BBnW6/me6XfTeo2psgvcRvy/hvwwpbq6jFAMZpsypeHw6IgLfKDo5GAl
   qmXYqmQNVtIT5raKQJi93SfCmh9Cz/iPAef57+gVtww5A1vm8//3PkRaL
   RpilVAMu9P5vLlZkGbQ1s7rYdQ4QQ+sSe9Ytjsj+iOYXECsSCs8CKiZ3Y
   N4xQf+nHe8XUaFIXfEtln5RkqRYNNOFyk3KgZOpkg2DcKfMW8BusHG0nf
   Z+QaI/60+zlwDVV9mZCDMQuHGDKID4H1lStcbXe83hC0kpFvbv0bWmKId
   nlbQ4Iu24/oOBYDp7i6FcnSFfXH/UZpWKDXTlhM5IlHPZt6rA+2PW4UmS
   Q==;
X-CSE-ConnectionGUID: hEhkgaFaS+WtRQFbrPFeMQ==
X-CSE-MsgGUID: PqwZF4DISlOlm64Ih6fT8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7642262"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7642262"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 01:19:00 -0800
X-CSE-ConnectionGUID: hkaUZtbIQXyQAfFX/Q0esA==
X-CSE-MsgGUID: bkUO2aA/R4WmIgO7MPvKww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21040302"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 31 Dec 2026 01:18:59 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjCJE-000000000N5-1rYf;
	Thu, 31 Dec 2026 09:18:56 +0000
Date: Thu, 31 Dec 2026 10:18:44 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-p3s]
 drivers/vfio/vfio_main.c:437:14: warning: variable 'ret' set but not used
Message-ID: <20261231101707.aXetFSSm-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Mostafa,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android16-6.12-p3s
head:   3eabdc1ede08313687006ee04e29aa043b1c4bfa
commit: e43f03eb172d7e8ecac55bc3f9547c18f436ea82 ANDROID: drivers/vfio: Call KVM directly
date:   11 months ago
config: arm64-randconfig-2000-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231101707.aXetFSSm-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 15.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231101707.aXetFSSm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231101707.aXetFSSm-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/vfio/vfio_main.c: In function 'vfio_device_get_kvm_safe':
>> drivers/vfio/vfio_main.c:437:14: warning: variable 'ret' set but not used [-Wunused-but-set-variable]
     437 |         bool ret;
         |              ^~~
>> drivers/vfio/vfio_main.c:436:16: warning: variable 'fn' set but not used [-Wunused-but-set-variable]
     436 |         bool (*fn)(struct kvm *kvm);
         |                ^~


vim +/ret +437 drivers/vfio/vfio_main.c

0bfc6a4ea63c2ad drivers/vfio/vfio.c      Jason Gunthorpe 2021-03-30  431  
09e33b045526085 drivers/vfio/vfio_main.c Paolo Bonzini   2024-01-04  432  #if IS_ENABLED(CONFIG_KVM)
5c6de3ea73768d1 drivers/vfio/vfio_main.c Yi Liu          2023-07-18  433  void vfio_device_get_kvm_safe(struct vfio_device *device, struct kvm *kvm)
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  434  {
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  435  	void (*pfn)(struct kvm *kvm);
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03 @436  	bool (*fn)(struct kvm *kvm);
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03 @437  	bool ret;
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  438  
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  439  	lockdep_assert_held(&device->dev_set->lock);
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  440  
5c6de3ea73768d1 drivers/vfio/vfio_main.c Yi Liu          2023-07-18  441  	if (!kvm)
5c6de3ea73768d1 drivers/vfio/vfio_main.c Yi Liu          2023-07-18  442  		return;
5c6de3ea73768d1 drivers/vfio/vfio_main.c Yi Liu          2023-07-18  443  
e43f03eb172d7e8 drivers/vfio/vfio_main.c Mostafa Saleh   2026-02-03  444  	/* See kvm_vfio_file_set_kvm() */
e43f03eb172d7e8 drivers/vfio/vfio_main.c Mostafa Saleh   2026-02-03  445  #if IS_BUILTIN(CONFIG_KVM)
e43f03eb172d7e8 drivers/vfio/vfio_main.c Mostafa Saleh   2026-02-03  446  	ret = kvm_get_kvm_safe(kvm);
e43f03eb172d7e8 drivers/vfio/vfio_main.c Mostafa Saleh   2026-02-03  447  	pfn = kvm_put_kvm;
e43f03eb172d7e8 drivers/vfio/vfio_main.c Mostafa Saleh   2026-02-03  448  	/* silence compiler warning */
e43f03eb172d7e8 drivers/vfio/vfio_main.c Mostafa Saleh   2026-02-03  449  	fn = NULL;
e43f03eb172d7e8 drivers/vfio/vfio_main.c Mostafa Saleh   2026-02-03  450  #else
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  451  	pfn = symbol_get(kvm_put_kvm);
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  452  	if (WARN_ON(!pfn))
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  453  		return;
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  454  
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  455  	fn = symbol_get(kvm_get_kvm_safe);
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  456  	if (WARN_ON(!fn)) {
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  457  		symbol_put(kvm_put_kvm);
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  458  		return;
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  459  	}
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  460  
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  461  	ret = fn(kvm);
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  462  	symbol_put(kvm_get_kvm_safe);
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  463  	if (!ret) {
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  464  		symbol_put(kvm_put_kvm);
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  465  		return;
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  466  	}
e43f03eb172d7e8 drivers/vfio/vfio_main.c Mostafa Saleh   2026-02-03  467  #endif
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  468  
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  469  	device->put_kvm = pfn;
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  470  	device->kvm = kvm;
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  471  }
2b48f52f2bff8e8 drivers/vfio/vfio_main.c Matthew Rosato  2023-02-03  472  

:::::: The code at line 437 was first introduced by commit
:::::: 2b48f52f2bff8e8926165983f3a3d7b89b33de08 vfio: fix deadlock between group lock and kvm lock

:::::: TO: Matthew Rosato <mjrosato@linux.ibm.com>
:::::: CC: Alex Williamson <alex.williamson@redhat.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
