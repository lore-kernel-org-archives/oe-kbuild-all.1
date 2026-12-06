Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556538;
	b=U5sb8tDczIW3xeZ/QEPEoDVTQByhoL/BYiTGnqvKiWS7FE8PXwluFL3j1uZSbP9XLDo0
	 av0djB3+3x2Bxmrma64KAtZ1Sar1K63OmuahXNExXLUnBIcLljMlK0PQzYnOoSnn/r+K4
	 3jMqT8n1rpLm5TQV0jH3VekR/+n/MUde1vEM25L9wZyuTFv4kvZp025GzlqdZg9rPy0Uz
	 +S5q9JN513e2QVRX/jJ7b7SnOrFpYkiO/hmmTSPmKnJ+qcxF0Ddol6ag+da531a9vnP6V
	 cwwSZE7k+k9SK9fUF/lpCQhVCml6TuyA2niY/UjT14LDObtVzcd/9OmjlPigc/7NWvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=C2RVDUSrw2n5FqdFUkVmv+5W6pJs4Or4prFvqc2r2Pc=;
	b=Tw/Rvx5y4EIYRBbm4bCI8JITjGy+gwlAW5S6Xyeqyih7NU86f2iDO7ORVgZCre2EABgO
	 VCbxFPq3NhAFeHm1tcqJkcHWmO0DDQqtRZvC7fI96XsJS5GFB/iD/s44VdmwxLrP+YCIb
	 m+DQlN0WuK1Jc/nsvvRR8ejmf2Kj9gwFAqjuy43jHwC7G9bsjaLsyJRVN8BGn45+GZBYn
	 Ez/2Bc+3oERSRpFU8wDJSM78CvTeSHop7AGvFUnAT+xfy03oUCV9e3vBebsj8nPCp1RbX
	 h1mvaE/ixtC/pUMFCV7rftIpra3XfFFSNMHGxbaZiG2cwhnSJljinGIjo624701icrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WtevRcVN;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129DC606A322
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 129DC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WtevRcVN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556538; x=1828092538;
  h=date:from:to:cc:subject:message-id;
  bh=C2RVDUSrw2n5FqdFUkVmv+5W6pJs4Or4prFvqc2r2Pc=;
  b=WtevRcVNB3wRZY270p7K7OuL0E8X5HgaBh2RGzN8clSuXq8IbRPvufC6
   ROAUeOz6YeJz4C4GMoyRODe17OtGBcAD5p4YGv2lsOaBf1UJJJa0b6aFD
   2P53Lri+39KOZJhUoFBEKzRTt/Y30tGuETYoM55Mxq7l77mXEewNgKaPE
   WR9iNDhLg5g1ExbrzN7J2M7d9Y7/8A+/gdk41KM+ck2QmBY78pspJBYWp
   ePq71P+TgNZpjpvZwiYXxJpP2nBCKR2n6AfJybRbvS4y9OM1tCpHOjinN
   +YenCL8ixK+wDgjtXaXk4pMyQjlEJo9HKKkVy6DbK700VINnpfZRjJ15c
   g==;
X-CSE-ConnectionGUID: u/TWf0n1Q+ifF5lN4sJc5A==
X-CSE-MsgGUID: vG5b+b0MTOKcB4EgWb4zbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393293"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393293"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: BRjQ5bMzTyWmDMVrcsboEw==
X-CSE-MsgGUID: pe0kjI/+RVuPz1umFYAQmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930795"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004vZ-0hYA;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:27:58 +0100
From: kernel test robot <lkp@intel.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bcain:hexagon 6/91]
 drivers/video/fbdev/mmp/panel/tpo_tj032md01bw.c:66:12: error: redefinition of
 'poweroff' as different kind of symbol
Message-ID: <20261204181849.Tk9z5fzb-lkp@intel.com>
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
head:   759b718a4cefd3c5659c620e673e1b19ebff9b12
commit: 3e4eb493e44d75e9801580e371381e0d921eb18a [6/91] hexagon: add H2 hypervisor interface support
config: hexagon-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204181849.Tk9z5fzb-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204181849.Tk9z5fzb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204181849.Tk9z5fzb-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/video/fbdev/mmp/panel/tpo_tj032md01bw.c:66:12: error: redefinition of 'poweroff' as different kind of symbol
      66 | static u16 poweroff[] = {
         |            ^
   arch/hexagon/include/asm/hexagon_vm.h:79:2: note: previous definition is here
      79 |         poweroff,
         |         ^
>> drivers/video/fbdev/mmp/panel/tpo_tj032md01bw.c:87:30: error: incompatible integer to pointer conversion passing 'int' to parameter of type 'const void *' [-Wint-conversion]
      87 |                 ret = spi_write(plat->spi, poweroff, sizeof(poweroff));
         |                                            ^~~~~~~~
   include/linux/spi/spi.h:1542:47: note: passing argument to parameter 'buf' here
    1542 | spi_write(struct spi_device *spi, const void *buf, size_t len)
         |                                               ^
   2 errors generated.


vim +/poweroff +66 drivers/video/fbdev/mmp/panel/tpo_tj032md01bw.c

3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  65  
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21 @66  static u16 poweroff[] = {
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  67  	0x07d9,
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  68  };
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  69  
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  70  struct tpohvga_plat_data {
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  71  	void (*plat_onoff)(int status);
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  72  	struct spi_device *spi;
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  73  };
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  74  
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  75  static void tpohvga_onoff(struct mmp_panel *panel, int status)
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  76  {
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  77  	struct tpohvga_plat_data *plat = panel->plat_data;
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  78  	int ret;
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  79  
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  80  	if (status) {
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  81  		plat->plat_onoff(1);
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  82  
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  83  		ret = spi_write(plat->spi, init, sizeof(init));
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  84  		if (ret < 0)
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  85  			dev_warn(panel->dev, "init cmd failed(%d)\n", ret);
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  86  	} else {
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21 @87  		ret = spi_write(plat->spi, poweroff, sizeof(poweroff));
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  88  		if (ret < 0)
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  89  			dev_warn(panel->dev, "poweroff cmd failed(%d)\n", ret);
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  90  
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  91  		plat->plat_onoff(0);
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  92  	}
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  93  }
3c76f15fd50274 drivers/video/mmp/panel/tpo_tj032md01bw.c Lisa Du 2013-02-21  94  

:::::: The code at line 66 was first introduced by commit
:::::: 3c76f15fd5027474bf738e0a145337370d9c7a8c video: mmp: add tpo hvga panel supported

:::::: TO: Lisa Du <cldu@marvell.com>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
