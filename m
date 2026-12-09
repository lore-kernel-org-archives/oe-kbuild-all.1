Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835596;
	b=m6+OvuzxSjXCBAHtUukzJj78G055U8EgNUR5mzk82UBCL2Gd3TbyilhWuROlt7TPPpTj
	 Y9R4iLijehc05M9HwZdEWmdVWo6Tt2y2wtzLdzCP58GOsYBnesC7hbQDurImyBvxfsxD5
	 3HzVTckJVWJS9Z1oTIOS1uQ1NGNwUi0QpZxOkwUjLyyiaaG26lnDJUgGyt0Gwly0sI/1Q
	 +jrfVb8okG43SXBRwJTl3uMKctUj+w59DkEPNESf6I4Hvor14hlfWshOjI99FzuPM+oqk
	 c2aN4MOKlpihfoX7QplwNVvnp1nvU6HWmxQAbkwinKojDUY9iNdOVoEn2QA897oY8Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835596;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=nErTc7P2UcG6l3PdsNrgIMP6j3XsmlqThT1z7mh+iN8=;
	b=B3+VyyCxWgWE7VhmbN+Om+Pn9CRAqNpVfhefX0A8ZqdJELGAzklmYukoNwxlm/wNyMZd
	 YOuT2yXZyoYUXLu+5Z7oAtXouccbFqabuiWDDySH7UCfdVJwGpDNZC6kf4jl0S+le4W/7
	 k6+y1bm3Szn9RIb37vmuVKgd2ikgT7v7ZDouYALeyzjL5VfeKn/xGUM5yKD1+h5gjHByj
	 48n9Vrs5wWOIicCpYsriapTT1STMY3v3BXNwnSecKA83kVutB6bWWKSdbZVCZRnsFTfK5
	 t8AbSI31vpfoLeULffMOco9f37RDfEv3v8so6c6CFJvaarq82eHeTNvONySeDAED92A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bWhHFYlx;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0052A606A32D
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 16:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0052A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bWhHFYlx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796835596; x=1828371596;
  h=date:from:to:cc:subject:message-id;
  bh=nErTc7P2UcG6l3PdsNrgIMP6j3XsmlqThT1z7mh+iN8=;
  b=bWhHFYlxlL4XoE3EQ23cLJk2w0uV4+9v2edvPpItvJbCE29qx7vdWY1z
   kW/SdObuEVbIHLhG9NVHd+Aou8rDbeuzwFkSIGv7/LbNpq8dt5EVWjIpq
   mOBRM0hCgYnCUwfSfiAsYbpUQBgrnsHN/TBdStQff5ppyVIafzAllAzXf
   hh1tfoSBluKGBgZ1hb5wZY8epsuQzoR5H944g1c7bWYDoRA5O4h2v+Jnr
   lWY7J5Ei53BlVQ7XvV2/QIJL1PF9epfe56hm3/s2Glqe0O862PSmrKPsj
   6y/0D9gofxkspWrg1RHoEoGKekLkHJJsHq9EwBykY+cYFFPjHS45rU56p
   A==;
X-CSE-ConnectionGUID: gM4aSTTNSIKIr7VF6Bjwxg==
X-CSE-MsgGUID: JG1BII+9R46v+OaLaF8WRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5732782"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5732782"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 08:59:55 -0800
X-CSE-ConnectionGUID: jrq+R0qXR0CQ6PmA+uKV8g==
X-CSE-MsgGUID: RQw1nnqcSj+2+idR/TPC/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16952232"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 09 Dec 2026 08:59:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbL1E-000000001Id-07Oo;
	Wed, 09 Dec 2026 16:59:52 +0000
Date: Wed, 09 Dec 2026 17:59:31 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android13-5.10 19/19]
 drivers/usb/gadget/function/f_accessory.c:1503:5: sparse: sparse: symbol
 'acc_ctrlrequest_configfs' was not declared. Should it be static?
Message-ID: <20261209175804.owQcf2L7-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android13-5.10
head:   58f4c30edef95aad1bff97b91c8d9a1e4f6ffdfa
commit: 03f232dcf8d411cd1b7fa6207018b706dbaf8229 [19/19] ANDROID: usb: f_accessory: Avoid bitfields for shared variables
config: arm64-randconfig-r2306-20261209 (https://download.01.org/0day-ci/archive/20261209/20261209175804.owQcf2L7-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 7.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209175804.owQcf2L7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209175804.owQcf2L7-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/usb/gadget/function/f_accessory.c: note: in included file (through include/linux/sched/signal.h, include/linux/rcuwait.h, include/linux/percpu-rwsem.h, include/linux/fs.h, ...):
   include/linux/signal.h:155:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:155:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:158:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:158:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:161:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:161:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:185:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:185:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:197:17: sparse: sparse: mixing declarations and code
   include/linux/signal.h:210:17: sparse: sparse: mixing declarations and code
   drivers/usb/gadget/function/f_accessory.c: note: in included file (through include/linux/scatterlist.h, include/linux/usb/gadget.h, include/linux/usb/composite.h):
   include/linux/mm.h:163:17: sparse: sparse: mixing declarations and code
   include/linux/mm.h:166:17: sparse: sparse: mixing declarations and code
   include/linux/mm.h:169:17: sparse: sparse: mixing declarations and code
   drivers/usb/gadget/function/f_accessory.c:372:23: sparse: sparse: Using plain integer as NULL pointer
   drivers/usb/gadget/function/f_accessory.c:779:35: sparse: sparse: Using plain integer as NULL pointer
   drivers/usb/gadget/function/f_accessory.c:793:23: sparse: sparse: Using plain integer as NULL pointer
   drivers/usb/gadget/function/f_accessory.c:835:23: sparse: sparse: Using plain integer as NULL pointer
>> drivers/usb/gadget/function/f_accessory.c:1503:5: sparse: sparse: symbol 'acc_ctrlrequest_configfs' was not declared. Should it be static?

vim +/acc_ctrlrequest_configfs +1503 drivers/usb/gadget/function/f_accessory.c

483cb5629ea789 Benoit Goby 2011-12-19  1502  
483cb5629ea789 Benoit Goby 2011-12-19 @1503  int acc_ctrlrequest_configfs(struct usb_function *f,
483cb5629ea789 Benoit Goby 2011-12-19  1504  			const struct usb_ctrlrequest *ctrl) {
483cb5629ea789 Benoit Goby 2011-12-19  1505  	if (f->config != NULL && f->config->cdev != NULL)
483cb5629ea789 Benoit Goby 2011-12-19  1506  		return acc_ctrlrequest(f->config->cdev, ctrl);
483cb5629ea789 Benoit Goby 2011-12-19  1507  	else
483cb5629ea789 Benoit Goby 2011-12-19  1508  		return -1;
483cb5629ea789 Benoit Goby 2011-12-19  1509  }
483cb5629ea789 Benoit Goby 2011-12-19  1510  

:::::: The code at line 1503 was first introduced by commit
:::::: 483cb5629ea7893f94481511e630ae14a5c0d1c0 ANDROID: usb: gadget: f_accessory: Add Android Accessory function

:::::: TO: Benoit Goby <benoit@android.com>
:::::: CC: Todd Kjos <tkjos@google.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
