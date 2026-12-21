Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864468;
	b=bNJPqsSp585+CFKZwuJCVn5fCZfXfFp0/Yc0LKzyw352NdZGbkdP03RitNQf0IA+WOzt
	 L12qaXnRzILPhtJuCTRsHZE40gxFybxuC/ErwmZZ3rcuP8YXFcmQv3E5gYcmayYcewoGA
	 6+mqIc+GQ8GPT0IR60Kb0BZdU/I+GwIf+fmmvaX5/LJIn3k1ReREx+rHWSLbHAHLdnL15
	 fPPF68Dz6UcVvV1q8By04Tdtmg3CaLDKMd2ve1vAEBwjD9r/3sqwAR6gFhwovFzCj2Mz0
	 4jcbrHVOWGL6NL66gfWdo0wEC1/PRKk7K8uR0wpygnK8PjXE4zSL2pg7NQHS/jH+x3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864468;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=QmV3+sWAwvAlHm2SfvLvKbn9r8xk3fnIEnegbOG0ZD4=;
	b=h0oaW1kvCPTjVjznGpAPV9UbjBOQFoIrTdo+A890sVQzadKFIQYo3UFzJO3WYd9xARtB
	 RhddieXgnNdnrmbB+FOlshldsDWoyupwyeITSfhO48zF6w+hscrcB09XYf7NsTk+7LOYE
	 gSq59rnjdtS9AltfCABAvZn7B/Ge0rYCBmcMQ50njYv0LHgyDTOV0UPVMORXOyyXBJzLI
	 k9j6zecZz/tmrZib05nOuB1eSFOB6N1TScjbGcH6buI8wqrb3fx9LqtmnLqEhSAWwg7fw
	 HfcVLQEF4OJqRiDQ/W2H5Hg3QRNP4t9tOz09EKteJpcrsqxvyf20zAxth8q9w6Qbe5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YdJBziIf;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778E6606A31A
	for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 14:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 778E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YdJBziIf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797864467; x=1829400467;
  h=date:from:to:cc:subject:message-id;
  bh=QmV3+sWAwvAlHm2SfvLvKbn9r8xk3fnIEnegbOG0ZD4=;
  b=YdJBziIfecjv7RMJilDVW68J8gRa7/CVvrLR0xVyyYEzefLhG4MYlqCM
   DDPtXGn2jlaZY3tH1cmVVrlLbFWmTyl1t07SBJZeoGQLG8ukI1NZ7KQN1
   ImKjZuB4a2fqP7OUSoSifS2flPmtdeDH/Jpi4qQGE6Lz8o6ElMH8OvxER
   jR/yF7NJ3mWCxJk6JCt+3sNKYh7T0h1eKAhchAgVtL2FJd8dQpXXMTQWg
   QCVXiyRFW8twENo2vbjzyqwlACNqQM19O1lgUVstDEbiPyVtPRFKNKl/d
   4hohVx4QoBxmYFnDvqPRIKj1xswJTYhoFg26ORILvCMr69OKHlsy2T1ON
   Q==;
X-CSE-ConnectionGUID: WuVyukJ2RoShkoDJGlpJIg==
X-CSE-MsgGUID: e6EZ7g0FQe2KpQt6Alc/KQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6917724"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6917724"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:47:46 -0800
X-CSE-ConnectionGUID: EBLb8/HNSH+oQO13gSazJg==
X-CSE-MsgGUID: AcfWT6VrSUGt4K4s33DFxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18529536"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 21 Dec 2026 06:47:45 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfefu-000000000QF-3uFH;
	Mon, 21 Dec 2026 14:47:42 +0000
Date: Mon, 21 Dec 2026 15:47:08 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-5.15 1/1]
 drivers/block/drbd/drbd_main.c:1098:37: warning: left shift of negative value
Message-ID: <20261221153906.xUYlFBWC-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android14-5.15
head:   e685717503b81a558df76453bf20a225257df7ee
commit: dc88d019ea6936e6219d23f9d839ca4267510257 [1/1] Kbuild: move to -std=gnu11
config: arm-randconfig-2000-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221153906.xUYlFBWC-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 7.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221153906.xUYlFBWC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221153906.xUYlFBWC-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/block/drbd/drbd_main.c: In function 'dcbp_set_pad_bits':
>> drivers/block/drbd/drbd_main.c:1098:37: warning: left shift of negative value [-Wshift-negative-value]
     p->encoding = (p->encoding & (~0x7 << 4)) | (n << 4);
                                        ^~
--
   In file included from drivers/net/wireless/ath/ath9k/ar9003_phy.c:18:0:
   drivers/net/wireless/ath/ath9k/ar9003_phy.c: In function 'ar9003_hw_bb_watchdog_check':
>> drivers/net/wireless/ath/ath9k/hw.h:121:28: warning: left shift of negative value [-Wshift-negative-value]
    #define SM(_v, _f)  (((_v) << _f##_S) & _f)
                               ^
   drivers/net/wireless/ath/ath9k/ar9003_phy.c:2023:10: note: in expansion of macro 'SM'
      val |= SM(AR9300_DFS_FIRPWR, AR_PHY_RADAR_0_FIRPWR);
             ^~


vim +1098 drivers/block/drbd/drbd_main.c

b411b3637fa71fc Philipp Reisner     2009-09-25  1094  
a02d124091ac717 Andreas Gruenbacher 2011-03-22  1095  static void dcbp_set_pad_bits(struct p_compressed_bm *p, int n)
a02d124091ac717 Andreas Gruenbacher 2011-03-22  1096  {
a02d124091ac717 Andreas Gruenbacher 2011-03-22  1097  	BUG_ON(n & ~0x7);
a02d124091ac717 Andreas Gruenbacher 2011-03-22 @1098  	p->encoding = (p->encoding & (~0x7 << 4)) | (n << 4);
b411b3637fa71fc Philipp Reisner     2009-09-25  1099  }
b411b3637fa71fc Philipp Reisner     2009-09-25  1100  

:::::: The code at line 1098 was first introduced by commit
:::::: a02d124091ac7178c24a1318e5dcc4ae7fe6c8e1 drbd: Rename the DCBP_* functions to dcbp_* and move them to where they are used

:::::: TO: Andreas Gruenbacher <agruen@linbit.com>
:::::: CC: Philipp Reisner <philipp.reisner@linbit.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
