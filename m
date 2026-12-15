Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351418;
	b=PKy329Z547AowLUsJ5nUsXTqUjaj12ySoXX4atkTI2hdaQAROqWUIDFvChTXPhEwE66m
	 IbpZMPA6Wum9/W08Bwf7B9IVb+WcrNMJO6rpAT0K6IpcqU74RrSylxGubEQXEcG70RJ/f
	 Bw4r/KqdxPNgXJ0BXob/SMeUeD1ELVJhJn35IZPUXh4rEBusBfvNQVKeDqEfG1Lk9Fl4w
	 ci46Qeu0tnyCXxVafhpLj8paAawhg0cwXI+iAYhX5JYBqA7tFKNfS4F4Q3HXOSNsazcQt
	 m3vYQyCPxfI2phGxX1HH2K0w495xniVWQ/E9i9K5BNGEAS54y9ip+PGtQCiFeEsDqtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351418;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=dNCQr5oIKc+pu37FwzGJsKAq3BfoS3rIyJUlr8f+2vU=;
	b=kt3l4egAJIEsJnoNpw41NJGRHKlzw1oOeOuOR1wl9ilKP45f2yAtYK3JraG8+lcyk35x
	 adLCMyjgNdGTERSQfuFrkynK/Sb6dAn2RwO6BvFiVSrmeq+sR0SicuPlV60ASLDcqGd6n
	 xMA2FtB3YwoBvtemB5vW4OTHradYOmETcHyHRq5QLOoBaLhkAh3M4k4Pcw8HmZpMnQUNn
	 tgezaxm3bFCcbTPjC2AzOUTznWnlY7Ulj0aLECvpRKJtvZyGYEB6r/0IMuIMaF+9fw72T
	 Ed3cOIqUrXGRi/hUQhChHHJFEj/+M6/oc4/gkWpnt1zOUqcpJkHUXOSloR+zeV7kN6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oh7GuRQk;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640C1606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 16:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oh7GuRQk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797351418; x=1828887418;
  h=date:from:to:cc:subject:message-id;
  bh=dNCQr5oIKc+pu37FwzGJsKAq3BfoS3rIyJUlr8f+2vU=;
  b=Oh7GuRQkp+vPwlGn9xAd8q3dAdwe0Vs1ldFfB5hpA7e9i04m3ny6ltjx
   7NismP1/0mFQVpZgHqbJ4VNiD8znmL+HhxNb/pUMad/N/OtZkb9Q/VqfI
   HsneRFzmHcvO2oMUUfrrEJU7SRpuAaV2+busz6Lfi9eDxcvfYuxpFLeL6
   p1ySZeMTZ/+5mXVykzHnuFqfCn9HMJgrU3xRkv6AEZVo2WG2QVV2UTM1F
   IpmUjqgDnRpfx7ltOSq7OajPcFVCEwoshIQJi/31Xst8aIgxBcWwbVH/h
   BwZjcOWxiuJT9ySectdOPYNvxV2Nx94o42HHxMur/uTDdHj7pzHGRJ2o/
   Q==;
X-CSE-ConnectionGUID: wzAm6P57SvWzW+7AoURTNw==
X-CSE-MsgGUID: RrY9d0TFQzaMY4kHbMCnuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6412311"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6412311"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 08:16:57 -0800
X-CSE-ConnectionGUID: lUXCk9eAT5Cw73zo+vv0MA==
X-CSE-MsgGUID: 39ljvrZMQOuErkPGaEalOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17220162"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 15 Dec 2026 08:16:56 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdVCv-000000003LF-0sF3;
	Tue, 15 Dec 2026 16:16:53 +0000
Date: Tue, 15 Dec 2026 17:16:42 +0100
From: kernel test robot <lkp@intel.com>
To: Shao Mingyin <shao.mingyin@zte.com.cn>
Cc: oe-kbuild-all@lists.linux.dev,
 "Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [linux-next:master 14583/21353]
 drivers/target/target_core_fabric_configfs.c:483:9-16: WARNING: ERR_CAST can
 be used with se_tpg_np
Message-ID: <20261215171353.i7gDvy4l-lkp@intel.com>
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
head:   25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
commit: 219eb1b6e204db28796b4e266b51362e3c0a82c4 [14583/21353] scsi: target: configfs: Preserve the error from fabric_make_np()
config: m68k-randconfig-r2110-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215171353.i7gDvy4l-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 12.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215171353.i7gDvy4l-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/target/target_core_fabric_configfs.c:483:9-16: WARNING: ERR_CAST can be used with se_tpg_np

vim +483 drivers/target/target_core_fabric_configfs.c

   466	
   467	static struct config_group *target_fabric_make_np(
   468		struct config_group *group,
   469		const char *name)
   470	{
   471		struct se_portal_group *se_tpg = container_of(group,
   472					struct se_portal_group, tpg_np_group);
   473		struct target_fabric_configfs *tf = se_tpg->se_tpg_wwn->wwn_tf;
   474		struct se_tpg_np *se_tpg_np;
   475	
   476		if (!tf->tf_ops->fabric_make_np) {
   477			pr_err("tf->tf_ops.fabric_make_np is NULL\n");
   478			return ERR_PTR(-ENOSYS);
   479		}
   480	
   481		se_tpg_np = tf->tf_ops->fabric_make_np(se_tpg, group, name);
   482		if (IS_ERR(se_tpg_np))
 > 483			return ERR_PTR(PTR_ERR(se_tpg_np));
   484		if (!se_tpg_np)
   485			return ERR_PTR(-EINVAL);
   486	
   487		se_tpg_np->tpg_np_parent = se_tpg;
   488		config_group_init_type_name(&se_tpg_np->tpg_np_group, name,
   489				&tf->tf_tpg_np_base_cit);
   490	
   491		return &se_tpg_np->tpg_np_group;
   492	}
   493	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
