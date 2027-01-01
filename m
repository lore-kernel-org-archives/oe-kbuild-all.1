Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798774656;
	b=Y4mkiOJ511/mgJyfCrNUyD21/1zlR8NfneNPoFRrY+2KIFa7CKtiNCcR254FIIwi9gTp
	 OHrXe5e/doJzBW8hNjwD9t/TH5A9AucUEHZuHaU5McfEEcXMdN47gMKAuJbrMdmYDvyHb
	 JqXXRttaO6WbqM2r48e0J0Km6cWZqd4QP2qwQieJDfz1uNf3xWv+YvGYI/biyqB6fuhnU
	 obz9/PaEYNDyN7Rp76gIumRmysTDRb7hRuJdJr7YZYFUCFpS52TI3dFik0fAkr0HKwxmO
	 /sUWJhMLTQKjjSnL5dvVbXkQ3DvzhypSVzxb66ow7uAyW24o7l2kkgBdq2CnZIRzGWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798774656;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wjvYdlJPktPOEtYPmuO9ZQsbVO3EkE2y2Ggi2VBphvM=;
	b=r+wtcDorjUCAyyf6txBwhzdSR4YHZTk5rmybaAqYbqKoXe8yu1yaeaGoaDn0IwIAFe0S
	 aUkctdKvFLdhNOiseYB6uvyfz/11Nd6Ib02tRI166uzzU9SUtr+yX8htW9JHjcRX8BNBU
	 FSwKhyCqWLls67dpDJXFz9il0+apHRCuaNMNdRu1ikrDg/EfVB1P+dbd3+ndVWL5u12i1
	 MrOP5JX8/kRT8e6e/q0CCrJ5V+oI43GOgR7Vefntwk5Fo1ydE+CS9hJ3+L0IkRFtYREXb
	 c5n9/bUwSAqZDZDyJuGMmDIP4U/AJYhTQ46tGs1HawhBJvTi6YsIuVLjawsEvWbm6Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JNVMy3DA;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B325606A686
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 03:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B325606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JNVMy3DA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798774656; x=1830310656;
  h=date:from:to:cc:subject:message-id;
  bh=wjvYdlJPktPOEtYPmuO9ZQsbVO3EkE2y2Ggi2VBphvM=;
  b=JNVMy3DA3ZzjQkpqBs+gp5kebBpYwZjiCl6fPYZRsJmBFvhzSR0laeB+
   5RDag6DCBeNDpGM7HUKemYj/PDsqnxOghYkyqeMiuvGRBXmidgNBvpbVA
   7rdsb0Pkl/XBPA8kqV1IGcirjgKBAsIYPniSZTOBhEQfS2BkEYjJfjeJ/
   UE/7ttGucXVxiaN+kR5C4FE9pyfUpEM4SKe+Qw84iJoeV1KYPNwfeUFS2
   WPVl9AiXtzhukRZWe3I7+vh4/cWwZ2U1nTbw473Ssak4YP5rfIMfqjOsm
   tsCtiDGkRMZ+sBIrGzFhD2HWdotpa6ikMULHRtSVLLQu0OwEKzrnBKs0u
   g==;
X-CSE-ConnectionGUID: YrGknM2UStS8SLbSEXVrBw==
X-CSE-MsgGUID: LKPFdn87QmusvX4vgDeFkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7685922"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7685922"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 19:37:34 -0800
X-CSE-ConnectionGUID: C7Wo7DF7RyeuibGke6ueVQ==
X-CSE-MsgGUID: gU7+7EUfS8+x3joykDjlVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21052940"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 19:37:33 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjTSN-000000000mz-1qwk;
	Fri, 01 Jan 2027 03:37:31 +0000
Date: Fri, 01 Jan 2027 04:37:17 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-p3s] htmldocs:
 ./include/linux/i3c/master.h:317: warning: Enum value
 'I3C_ADDR_SLOT_EXT_STATUS_MASK' not described in enum 'i3c_addr_slot_status'
Message-ID: <20270101042655.N9BMQ6Te-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Jonathan,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android16-6.12-p3s
head:   3eabdc1ede08313687006ee04e29aa043b1c4bfa
commit: 0e0bdcea1054037a4513415997c14be56513ef4b docs: kdoc: handle the obsolescensce of docutils.ErrorString()
date:   1 year, 2 months ago
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20270101/20270101042655.N9BMQ6Te-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101042655.N9BMQ6Te-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: Documentation/devicetree/bindings/regulator/siliconmitus,sm5703-regulator.yaml references a file that doesn't exist: Documentation/devicetree/bindings/mfd/siliconmitus,sm5703.yaml
   Warning: Documentation/hwmon/g762.rst references a file that doesn't exist: Documentation/devicetree/bindings/hwmon/g762.txt
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/misc/fsl,qoriq-mc.txt
   Using alabaster theme
>> ./include/linux/i3c/master.h:317: warning: Enum value 'I3C_ADDR_SLOT_EXT_STATUS_MASK' not described in enum 'i3c_addr_slot_status'
   ./drivers/base/core.c:1994: warning: Excess function parameter 'con' description in '__fw_devlink_relax_cycles'
   ./fs/eventpoll.c:2061: warning: Function parameter or struct member 'ep' not described in 'ep_get_upwards_depth_proc'
   ./fs/eventpoll.c:2061: warning: Function parameter or struct member 'depth' not described in 'ep_get_upwards_depth_proc'
   ./include/drm/drm_drv.h:372: warning: Incorrect use of kernel-doc format:          * @fbdev_probe
   ./include/drm/drm_drv.h:435: warning: Function parameter or struct member 'fbdev_probe' not described in 'drm_driver'


vim +317 ./include/linux/i3c/master.h

aef79e189ba2b32 Carlos Song     2024-09-10  293  
3a379bbcea0af62 Boris Brezillon 2017-07-19  294  /**
3a379bbcea0af62 Boris Brezillon 2017-07-19  295   * enum i3c_addr_slot_status - I3C address slot status
3a379bbcea0af62 Boris Brezillon 2017-07-19  296   * @I3C_ADDR_SLOT_FREE: address is free
3a379bbcea0af62 Boris Brezillon 2017-07-19  297   * @I3C_ADDR_SLOT_RSVD: address is reserved
3a379bbcea0af62 Boris Brezillon 2017-07-19  298   * @I3C_ADDR_SLOT_I2C_DEV: address is assigned to an I2C device
3a379bbcea0af62 Boris Brezillon 2017-07-19  299   * @I3C_ADDR_SLOT_I3C_DEV: address is assigned to an I3C device
3a379bbcea0af62 Boris Brezillon 2017-07-19  300   * @I3C_ADDR_SLOT_STATUS_MASK: address slot mask
c3806cf64739ac1 Frank Li        2024-10-21  301   * @I3C_ADDR_SLOT_EXT_DESIRED: the bitmask represents addresses that are preferred by some devices,
c3806cf64739ac1 Frank Li        2024-10-21  302   *			       such as the "assigned-address" property in a device tree source.
3a379bbcea0af62 Boris Brezillon 2017-07-19  303   * On an I3C bus, addresses are assigned dynamically, and we need to know which
3a379bbcea0af62 Boris Brezillon 2017-07-19  304   * addresses are free to use and which ones are already assigned.
3a379bbcea0af62 Boris Brezillon 2017-07-19  305   *
3a379bbcea0af62 Boris Brezillon 2017-07-19  306   * Addresses marked as reserved are those reserved by the I3C protocol
3a379bbcea0af62 Boris Brezillon 2017-07-19  307   * (broadcast address, ...).
3a379bbcea0af62 Boris Brezillon 2017-07-19  308   */
3a379bbcea0af62 Boris Brezillon 2017-07-19  309  enum i3c_addr_slot_status {
3a379bbcea0af62 Boris Brezillon 2017-07-19  310  	I3C_ADDR_SLOT_FREE,
3a379bbcea0af62 Boris Brezillon 2017-07-19  311  	I3C_ADDR_SLOT_RSVD,
3a379bbcea0af62 Boris Brezillon 2017-07-19  312  	I3C_ADDR_SLOT_I2C_DEV,
3a379bbcea0af62 Boris Brezillon 2017-07-19  313  	I3C_ADDR_SLOT_I3C_DEV,
3a379bbcea0af62 Boris Brezillon 2017-07-19  314  	I3C_ADDR_SLOT_STATUS_MASK = 3,
c3806cf64739ac1 Frank Li        2024-10-21  315  	I3C_ADDR_SLOT_EXT_STATUS_MASK = 7,
c3806cf64739ac1 Frank Li        2024-10-21  316  	I3C_ADDR_SLOT_EXT_DESIRED = BIT(2),
3a379bbcea0af62 Boris Brezillon 2017-07-19 @317  };
3a379bbcea0af62 Boris Brezillon 2017-07-19  318  

:::::: The code at line 317 was first introduced by commit
:::::: 3a379bbcea0af6280e1ca0d1edfcf4e68cde6ee0 i3c: Add core I3C infrastructure

:::::: TO: Boris Brezillon <boris.brezillon@bootlin.com>
:::::: CC: Boris Brezillon <boris.brezillon@bootlin.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
