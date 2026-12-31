Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703218;
	b=mFLKWf7HqnxSi1ayL7a2XU3LpMPi+SfDHSkQJIS5QGek10cGBDHIx4cn50mSZppk+TVG
	 ilDNRs2CQdVZviM3aIXqrDGn1TXc6Rvv4R/a+7zI5eyeI93WnurSYgt2ej8BAZ8VRShlT
	 lNSHD7RtUg1vJduTUhKiyJHhH9CCmG8PAhDZMBLtITlhhTRCVTXWuHfio+hLZIWJ3lCCv
	 OHU2ZJ8mIVE1kfCCnfesdAFqOOYo+VsWWRmcoNYcTHWBcayynw7KRdl2wl/4a6ofvUjpS
	 5wGn8qOh5wFkIBFq2Pcz0qgdEv/Cf8TvLnBPtjMWAs+MpBlunVKqhfs53yvP6HFspsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703218;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ss58ehYwzvkIy3HJj+z6PA4K3oAjUWMLfOt5QyO9IN0=;
	b=Em0OeQ39BrOnC8ujPk++neSh6nNYZUKpl3KV7vCQhtv9d1bkw18jtcrMghGlp50Dia1l
	 5NbfMHtXq+t6mucNBggM8OD/u/d6GktSD9UFRLMIOdV1t7+krauD9LOWOcgqqcH0bRtUo
	 v85oyOG/b4tCWF8oTRfCiNlhGvFMNOTWUPOyGQhyqroAimIw241gLWRVLemN940H36Kl+
	 6ODgXhABo5EZqajOYCtfRMzCWsf51z6YZvLHKKKUBHgIUKWw43/qSM8k1l2iAnYl83lk4
	 AxNz4guLeV6N86iQ41vDyP/PAoUMxUITi9cn9R51UzhSfei24eHAaqOpntHvOjxLq8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="md0YUJ/T";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1325B606A686
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 07:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1325B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=md0YUJ/T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798703218; x=1830239218;
  h=date:from:to:cc:subject:message-id;
  bh=ss58ehYwzvkIy3HJj+z6PA4K3oAjUWMLfOt5QyO9IN0=;
  b=md0YUJ/TdMCBd02ATWk7+BtV71AdL1xx3ieiF0J/B/iBykQMWDc2+fLT
   D4y8RGhTHi/C4oIBcbWZYMTyXlqhpwVZnY/rJMTBtwdtkDnzKA5JW6bD9
   bK2HQWhF6DJAim45n6A7RNkxzsXQt92Y2He1OdievUbv2Zdi5lSTZRg8d
   G3VLUvm6O+oXaqcMZYBQUa7qIL86Y7kfM+P0WId96qa/1qraxr/BpcLoV
   qx4FmkQUx59DPGDaGLqGRLggClmeuZO3TxmEz6CnZumDQ++vAD3LFUcVe
   JFtxZoKhSpXotUAlhhxVXTwmouZv6YZbVZXDBaYG6qlJ4hEvv4/RpYDLJ
   g==;
X-CSE-ConnectionGUID: iOEsIs0AQV2fXTTSFVofWg==
X-CSE-MsgGUID: Ok18yrziShWuVydV4t1qhw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7583139"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7583139"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:46:58 -0800
X-CSE-ConnectionGUID: 7g0MQqt8TtGAfbQI5ru4jA==
X-CSE-MsgGUID: TljX3pBKR5aKQlEfO1FrhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="18035958"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 30 Dec 2026 23:46:56 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjAs9-000000000LP-3BvL;
	Thu, 31 Dec 2026 07:46:53 +0000
Date: Thu, 31 Dec 2026 08:45:54 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-6.1] htmldocs: Warning:
 mm/cleancache.c references a file that doesn't exist:
 Documentation/vm/cleancache.rst
Message-ID: <20261231084039.NbvCC0v1-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Suren,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android14-6.1
head:   55c4cdd7af47e3f623de3de344a4600651348277
commit: 71c7092b68fbeacad40d777cebd705621924e8a9 ANDROID: Revert "mm: remove cleancache"
date:   3 years, 8 months ago
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261231/20261231084039.NbvCC0v1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231084039.NbvCC0v1-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: Documentation/trace/coresight/coresight.rst references a file that doesn't exist: Documentation/devicetree/bindings/arm/arm,coresight-
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/mfd/da90*.yaml
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/mtd/amlogic,meson-nand.txt
   Warning: drivers/md/Kconfig references a file that doesn't exist: file:Documentation/block/dm-user.rst
   Warning: include/uapi/linux/dm-user.h references a file that doesn't exist: Documentation/block/dm-user.rst
>> Warning: mm/cleancache.c references a file that doesn't exist: Documentation/vm/cleancache.rst
   Warning: mm/hugetlb_vmemmap.h references a file that doesn't exist: Documentation/vm/vmemmap_dedup.rst
   Warning: net/netfilter/Kconfig references a file that doesn't exist: file:Documentation/kbuild/modules.txt
   Using classic theme
--
   Warning: Documentation/trace/coresight/coresight.rst references a file that doesn't exist: Documentation/devicetree/bindings/arm/arm,coresight-
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/mfd/da90*.yaml
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/mtd/amlogic,meson-nand.txt
   Warning: drivers/md/Kconfig references a file that doesn't exist: file:Documentation/block/dm-user.rst
   Warning: include/uapi/linux/dm-user.h references a file that doesn't exist: Documentation/block/dm-user.rst
>> Warning: mm/cleancache.c references a file that doesn't exist: Documentation/vm/cleancache.rst
   Warning: mm/hugetlb_vmemmap.h references a file that doesn't exist: Documentation/vm/vmemmap_dedup.rst
   Warning: net/netfilter/Kconfig references a file that doesn't exist: file:Documentation/kbuild/modules.txt

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
