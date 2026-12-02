Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233221;
	b=iryf3GdfbaVwtzJJM7mhShK8t9roYAqtJ7pk9eI5NcrQ+IBap2pjQJFfL27T3uTqiKHR
	 dtj6KoCPZEZdHuRVu1QI0GIphWNI2VB0zjsmAhOs8/+xLRdYf9IJCfhd2PnvSrduDX1HY
	 yNZJQl66kDENHmRW93gOkUt3RZTBB1T2/9zFm53gKIGC1kKLy+avIw1jqy0tSm4fcKxzH
	 4WE4QPRontoPkxqpL1cfS6sGmnAfwGPGoewQ96uLlqJoS9Vxz4zbWEDt4yHVi2/eISrZa
	 0R+tD3usWN42GjwWS82HQitj0UQ4QQJowwLXfpojyA4HDJ+YEk5wtmmjwcoKXyPJefw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233221;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NWFbort2JJCkZwo7vcPbD+KmHyBL3uWoLYTpX9avdUE=;
	b=3BSMwcvyQbgJJ+96R+NbvOwRs/17q0fCv3IIWOiyRBaOhOyYxrQsffOG5KhZqrMnipBy
	 pVqEekc2U0clgFFGtBGzDx39HDnnXVYII7a8jZ7ufFMF/njnABbOdM4h8Qdc5AJglpMtl
	 BtyFCDlw5nlIb9vOjbL2UH0HMX/93usWygGHCsO79LFdenr7KwMTn0L+0Ont4zti020im
	 YbhQ10GktlhSLKyfZNov8uX7elWG7vE/ZoraSQ8MSgqibun36x+CEMiizYJdjXFy7OUXX
	 ZRIRcphtJctHIzmGyzEGttVoQNT/Bbvl/p55zFuoAK412Yy4de0aoqgN1wn5hKGDYOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DvUPJvVr;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C19B606A322
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 17:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C19B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DvUPJvVr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796233220; x=1827769220;
  h=date:from:to:cc:subject:message-id;
  bh=NWFbort2JJCkZwo7vcPbD+KmHyBL3uWoLYTpX9avdUE=;
  b=DvUPJvVrk0K3Wmoq5qOGBeDGINLZql5BlLE++K8G5tHqKB4UszNq//Tm
   4nuTX8okZheZXgwe71Hoi3G7fG9HtiTpZMESsTMeRVcdc1r95Avxn76TH
   np6nR/z22XMjfClrxoWe2kc0vVpv7GJFmAubdU0KnrwlzvHPge5ufT7w9
   di8+L+D4rlPhhLpmiYiU9mp+ZIJoOxdv7Jcuk1u9Po3SiIiMHqgcjOakE
   OJ6boUpCBLv8c7BmdlH4tcqmJvbKw/g4jWZwPtSPCgt8qVujCBe1W7TQ6
   rhma5tzjF75E2GJrb2dVBVLpAkEXcurFOWtu/dFq9CjrmfJS19b7tneci
   g==;
X-CSE-ConnectionGUID: aatT5h3lRCG2KUEDm6pPXw==
X-CSE-MsgGUID: Hp0romezReeADfYBs1jdwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5053820"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5053820"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 09:40:19 -0800
X-CSE-ConnectionGUID: RZBqVSSRQLSbBp4/4fVr4w==
X-CSE-MsgGUID: a7UNDNntSiGe0T4Zih3w7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13374407"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 02 Dec 2026 09:40:18 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYoJU-0000000036k-0YoX;
	Wed, 02 Dec 2026 17:40:16 +0000
Date: Wed, 02 Dec 2026 18:39:26 +0100
From: kernel test robot <lkp@intel.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bcain:hexagon 53/102] arch/hexagon/kernel/h2info.c:281:2:
 warning: ignoring return value of function declared with 'warn_unused_result'
 attribute
Message-ID: <20261202183831.K854T5rB-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bcain/linux.git hexagon
head:   82b1d711952768ad0734c46b4ade218fa43ad0bd
commit: a817049dd365b09d31241351d228558a8ea6d17a [53/102] hexagon: export what the hypervisor tells the guest, for debugging
config: hexagon-randconfig-r2102-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202183831.K854T5rB-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202183831.K854T5rB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202183831.K854T5rB-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/hexagon/kernel/h2info.c:281:2: warning: ignoring return value of function declared with 'warn_unused_result' attribute [-Wunused-result]
     281 |         sysfs_create_group(kobj, &top_group);
         |         ^~~~~~~~~~~~~~~~~~ ~~~~~~~~~~~~~~~~
   1 warning generated.


vim +/warn_unused_result +281 arch/hexagon/kernel/h2info.c

   267	
   268	static int __init h2info_init(void)
   269	{
   270		const char *pmu_names[ARRAY_SIZE(pmu_regs)];
   271		const char *cpu_names[NR_CPUS];
   272		static char cpu_name_buf[NR_CPUS][8];
   273		struct kobject *kobj;
   274		struct dentry *dir;
   275		int i;
   276	
   277		kobj = kobject_create_and_add("hexagon", kernel_kobj);
   278		if (!kobj)
   279			return -ENOMEM;
   280	
 > 281		sysfs_create_group(kobj, &top_group);

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
