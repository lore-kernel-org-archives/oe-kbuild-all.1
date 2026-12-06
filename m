Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556540;
	b=BRoBaQa7skvHMRY/HeXZh25zFq0mjp5zy78/QiI80ovjkY7fdFDsglqpn8La4Bdiu8oe
	 pU+Rlca1IdJ1138ANb3tC/NyPlLyL0Cn0jfFDYM7dGgfNUSh/tbL5wUlqQzh8EiTsM+3Y
	 FOOS+m7IvQTHQGVZuE5BEZjKYPK0fbRsY732PxbMsoFXLSvv2VklOKA8WkY3wfAvoi2eG
	 ZfOiy3OwJ5QidBHqsAtpD8WBjCT/2lNjhuW5YQqdQ1hyngODlprriQoSMoJXL7MUL0FsL
	 2LbozYOF9QrKvL6V38mA5Rp+TaT2OMwtP8BOwTT94DBLpbMywobx3R8ZCgQxjjnrB7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556540;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NVynN3X94Z97R5yBv0jnRn0kTjdDyw1MgYc/N2ay9Jk=;
	b=b07lqLaqMTwrUVRXLhy9ReU9DdBRPJZjqnec6G7p1+AJgu7tf2c8A7+4bChVSBps0Yor
	 /TzEbgiDmU/FLDw/dNDikDcXMiuq+GqerEFtMxqyAkhgRslFrPTO3oYw8ZmjV8TcjfPgY
	 06GHcMTejcdL2g6fftD0VViH8fJ2ntYnwnpmiEC8o4wdr/blxuQ8aPLbMQZPcf9ATnROY
	 h7Bc2uaccrqQjeNTWvKrv9JxWwyGei1QFHt+4ACn+PNzEAVcAbv+tye/3Alxmi+yn5GKe
	 gIm64PxVME0+FPW3mB6GKstcnF6Rq5PfLblthTjWNkfyPfqA523mNzlu5RYPklkolCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YbehWBH6;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E875606A692
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E875606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YbehWBH6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556540; x=1828092540;
  h=date:from:to:cc:subject:message-id;
  bh=NVynN3X94Z97R5yBv0jnRn0kTjdDyw1MgYc/N2ay9Jk=;
  b=YbehWBH6DlotRxFhkkFFWrJZaHne2S3NDZwZ6u4QLaTMYvcipeiW4U+C
   4vo+smARcT7KqXwH00akH4UznxlyN3BWcMxqNaUwdHPTWUVYpQkPCPtwt
   mrUFKTbpOswB5tK36cMvjyRDnyLmsXsIgC9JOot0Pr57YjJFrMJzJ6V4F
   X0Oo3qrGlQQ8iFFgvMD1pyQjRMx2U2JjHHyalcWGAd0pZ9683gjxMTSZM
   uJEjC2RyPWsX2OWbPAyVucwRgElKxMmt8W50Y4eJrHVLH9UC1Fj6MEWi2
   +ss3GrfJQWgAi+Ll6JD1cBwCLN4Sg4RpZdexodkRDyFI4psZXrHL36Baj
   Q==;
X-CSE-ConnectionGUID: vfMjUvL8SbeMi/QhKdNvLg==
X-CSE-MsgGUID: ozGaE147SP2zBrSron78LA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393316"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393316"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:57 -0800
X-CSE-ConnectionGUID: yZ/H4bMKQr2Rmcg9GGSmGw==
X-CSE-MsgGUID: oC8qXafaQV6r/C0F378Y7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930825"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQH-000000004ws-1U8E;
	Sun, 06 Dec 2026 11:28:53 +0000
Date: Sun, 06 Dec 2026 12:28:38 +0100
From: kernel test robot <lkp@intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Srinivas Kandagatla <srini@kernel.org>
Subject: drivers/nvmem/core.c:1061:15: sparse: sparse: incorrect type
 in initializer (different base types)
Message-ID: <20261205085222.ng09iXZK-lkp@intel.com>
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
head:   28a23309c8e40d651faf4cc3cc9b71458a11b987
commit: 6a7b4134fb7ad56c62dcce032607eda51f2ced24 nvmem: protect nvmem_device::ops with SRCU
date:   9 weeks ago
config: sparc-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261205/20261205085222.ng09iXZK-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205085222.ng09iXZK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6a7b4134fb7a ("nvmem: protect nvmem_device::ops with SRCU")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205085222.ng09iXZK-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/nvmem/core.c:1061:15: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct nvmem_operations * @@
   drivers/nvmem/core.c:1061:15: sparse:     expected void *__tmp
   drivers/nvmem/core.c:1061:15: sparse:     got struct nvmem_operations *
   drivers/nvmem/core.c:1084:15: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct nvmem_operations * @@
   drivers/nvmem/core.c:1084:15: sparse:     expected void *__tmp
   drivers/nvmem/core.c:1084:15: sparse:     got struct nvmem_operations *

vim +1061 drivers/nvmem/core.c

  1047	
  1048		blocking_notifier_call_chain(&nvmem_notifier, NVMEM_ADD, nvmem);
  1049	
  1050		return nvmem;
  1051	
  1052	#ifdef CONFIG_NVMEM_SYSFS
  1053	err_destroy_layout:
  1054		nvmem_destroy_layout(nvmem);
  1055	#endif
  1056	err_remove_dev:
  1057		device_del(&nvmem->dev);
  1058	err_remove_compat:
  1059		nvmem_sysfs_remove_compat(nvmem);
  1060	err_put_device:
> 1061		ops = rcu_replace_pointer(nvmem->ops, NULL, true);
  1062		synchronize_srcu(&nvmem->srcu);
  1063		put_device(&nvmem->dev);
  1064		kfree(ops);
  1065	
  1066		return ERR_PTR(rval);
  1067	}
  1068	EXPORT_SYMBOL_GPL(nvmem_register);
  1069	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
