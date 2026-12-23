Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038994;
	b=v7T1jihvB3QraqXylKQcBHCJcdRU+DP5dp8RiPji37rfSqShhaT34U2CsH9IL97Q5IrY
	 B870v1WiFLFz3+Am0wngIA+C+XzcjJROPKN1KddTXvlQzencMWo7pg3nuvXF+d8zbLtjQ
	 IKsfg2qyq4IG8Ouy7h2UHdwg96Q9f/o3byGmB1iJ9LEGLi75aPaznTcqY7vtD4fssXWLK
	 c3ZJjreLV2fjNMZXXBcm/DCj1L95r+su3DW1NO770we7m44GvmffOmtWcr5gfTVAY3rgB
	 I92r3lpgOu0tFQIT1cIS7G1scxbANicoYhPKlOUc6Ipqub0moJkP4APV2jDZVpcDI2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038994;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=C41DPQLtnpx+ohOkSHS+ORINMCmmfz+AL2fIB/CgNX8=;
	b=RMGf4sDtQeS8N8631wGrAeU2Th7B2E7HdjC35grjhceCxr4ebIzdVkUnyRAm44JEJSfp
	 WgsBCJH6hGYx7lMv6/T6QapKqXAaBOvL6FwXaqohIus+qoufvPPrl7nFhrRmyL3+zKEtu
	 NrFiO5zoXY0lOqGfZREzK5juFZw3TOY+1GsFyT0zE+1GbyxpaQtnrDFrJDacGx1cQY70d
	 e3//kQOnrvBds/JneqVaR5Nf5D/SY1UiCmpPA5eKUW3YMBKQEYH41ZeW5oPzPPIN+hoP2
	 F9UKei2L0L+iQYzniwa0ru+EpmduNIv2ZHJZhNJr4oOpeUHaBZOia5+jRyPnUNCXZfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mlwDCc2J;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C81606A333
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 15:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C81606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mlwDCc2J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798038994; x=1829574994;
  h=date:from:to:cc:subject:message-id;
  bh=C41DPQLtnpx+ohOkSHS+ORINMCmmfz+AL2fIB/CgNX8=;
  b=mlwDCc2JbgPzrt0O1lAUIvmeMCw17uvOyG7nl5cbw3RuQIQlb7/7Y19C
   H6l239g0pUqFbu3k0QBuRb9JYJjw/Z3kJrdqsgpER3VaiEuRn1Z9dNQJC
   Ydn64ziZISTlrMr2hxfHszTlSKr42Dy+atiu8bkh+1+4o1+yCvh//sI2A
   EPYpLGPHP8GdvElZSNyPLudrNARnnd1IQSA4E28OjveaSy3mVYzI4gGCu
   O6+SlMAtgk/8pLZXE8/sZQwXdOwORJmL2bpm5emcHAixNF0KnRGLPS7aY
   tMxbScVdnK2+uPCF1xdsNTdqGP+1QT++D9NsPJwssVUSzy+5KF1CPUJUN
   A==;
X-CSE-ConnectionGUID: YOHsuk53QmmUr/zKlLFOoA==
X-CSE-MsgGUID: qrOKV+GqSpay1ixihVKYag==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7130029"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7130029"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 07:16:32 -0800
X-CSE-ConnectionGUID: //lmdW28Tg68GWy6Uss6PA==
X-CSE-MsgGUID: COuZWMACQRqkinGhj20/CA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19616910"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 23 Dec 2026 07:16:32 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgO4r-000000001Md-1mzE;
	Wed, 23 Dec 2026 15:16:29 +0000
Date: Wed, 23 Dec 2026 16:16:16 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 18/18]
 kernel/workqueue.c:371:13: warning: variable 'wq_topo_initialized' set but
 not used
Message-ID: <20261223161554.V3WxeCK8-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   24ed9ed6cd5a870ca1d9053c5df39830c31aa767
commit: 4b667807deb0dfae3aa33429e50ee0431dddc7a0 [18/18] workqueue: Skip redundant unbound updates during CPU bringup
config: arm-imxrt_defconfig (https://download.01.org/0day-ci/archive/20261223/20261223161554.V3WxeCK8-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 64c41754d504403311cc333e8aa322736fb3e8c3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223161554.V3WxeCK8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223161554.V3WxeCK8-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/workqueue.c:371:13: warning: variable 'wq_topo_initialized' set but not used [-Wunused-but-set-global]
     371 | static bool wq_topo_initialized __read_mostly;
         |             ^
   1 warning generated.


vim +/wq_topo_initialized +371 kernel/workqueue.c

   369	
   370	static bool wq_online;			/* can kworkers be created yet? */
 > 371	static bool wq_topo_initialized __read_mostly;
   372	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
