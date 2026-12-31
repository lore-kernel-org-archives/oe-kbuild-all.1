Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736598;
	b=wnSN2OfpUBTGKrMTA29BR7K/rdM7G6Ofy+iesObz0bItjJV+jhwo1J1i5aYZhIboD/r0
	 nbTG5Vyvz8+Y6OsUGEmT9kVHnUFI0IEUwaZvityF5lXgYoumgsP8GD3CS3Vn2QCEfpTb1
	 ytC1LoD0gTVcwm8/E00KwMRgpbdp6ilXtcdtQWWXi2mVn0PZAclGrYt85s06PwhZZWNil
	 LWiATPUpCoAkq32l6D6XVTLaHRZk5sieqnmh/ve/wiyHiF2JTqszu9pKJn2oAkfx0NDgf
	 vT8BIPCgnQQSxpCHCcDR8+IvBCxUiVbzqw0YSDgTw/SQpJbhwmnBNpX5uArhpy4pINA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=YVYictFc0bO48B7K5oWlIUsYNoJf2nkSAi/c78bsYW8=;
	b=GcfVIWKlnkLYwkw9usXPrlBZVhAisi7tQKoJn1Yjnpj3mSPfUZltppIMLH6G7PclXQHm
	 9vtMYGo4aDieSb1Vjn4sQwienXxADRJT0V2fpku974L21vQihO+dyFSwVEIma8TokOhCa
	 Xesq+8ATlDGMo95DnzF0lQWeqrGJVnD3k6SvR3j5wN8/wJ9i8IxffSQs3hiQ/4eQHAJ9J
	 hzHcnevGrHWfluhKOWI5BGzvtJX3V7PjUDLUzzTQch7I0BhmqTmiPR7isZtOKDYCCY3Hv
	 PFbOM1RotvOb8kQRxA6y6N7A7KyZW1dReDWIsww1rDaUVwecnSqCUYh+zy3eizGOe1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LItPjzHK;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADCB606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 17:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADCB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LItPjzHK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798736597; x=1830272597;
  h=date:from:to:cc:subject:message-id;
  bh=YVYictFc0bO48B7K5oWlIUsYNoJf2nkSAi/c78bsYW8=;
  b=LItPjzHKrruPpZg2WeCzJK+9hRn604xibSyeEk+HHUxEALjUhEoZ8fea
   Cti9aj9/a6DcM376FGOpoEiqk05xUk9qCU+JO/Id1CfRfnczj2NAtDNjx
   vvlOKX0GXaMEpbnnpwvvZ1THaME3GpRrfA6831Qde+ymaofQHAvc6vOq2
   Vot2DQtMRabi1zUWdecgNOA9P9x2ugi6EzcYCQskk0ggw5zMR65ORJZ4T
   P6RhrGvmLZ6qCZclwHwweBaA1s+SXAhzlcDWObFsQbZvO+whgvuXTrC/5
   +8qLrfv6SPM0Dqu8F3/w79Yfo/8ybds0NuYP5WZgkPY/sjaKgEDqHlXc8
   A==;
X-CSE-ConnectionGUID: ak1bOs2dS7m4GeJY0ljUSQ==
X-CSE-MsgGUID: cuCKnre8Ro2bW1kmvTlcdg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7497322"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7497322"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 09:03:16 -0800
X-CSE-ConnectionGUID: M0A+yya9QlC4J9ynQXqMew==
X-CSE-MsgGUID: 4loNe/Z3S4ytmZxt49jJnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="17726501"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 31 Dec 2026 09:03:14 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjJYW-000000000W7-2cTT;
	Thu, 31 Dec 2026 17:03:12 +0000
Date: Thu, 31 Dec 2026 18:02:50 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-p3s] htmldocs: Warning:
 include/uapi/linux/gunyah.h references a file that doesn't exist:
 Documentation/virt/gunyah/vm-manager.rst
Message-ID: <20261231175410.AnjphDp9-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Sreenad,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android16-6.12-p3s
head:   3eabdc1ede08313687006ee04e29aa043b1c4bfa
commit: c47ab53e5d6f4848cd52e1ba39e3bca4625e1548 ANDROID: virt: gunyah: Add gup based demand paging support
date:   1 year, 11 months ago
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261231/20261231175410.AnjphDp9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231175410.AnjphDp9-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: Documentation/devicetree/bindings/regulator/siliconmitus,sm5703-regulator.yaml references a file that doesn't exist: Documentation/devicetree/bindings/mfd/siliconmitus,sm5703.yaml
   Warning: Documentation/hwmon/g762.rst references a file that doesn't exist: Documentation/devicetree/bindings/hwmon/g762.txt
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/misc/fsl,qoriq-mc.txt
   Warning: drivers/md/Kconfig references a file that doesn't exist: file:Documentation/block/dm-user.rst
   Warning: include/uapi/linux/dm-user.h references a file that doesn't exist: Documentation/block/dm-user.rst
>> Warning: include/uapi/linux/gunyah.h references a file that doesn't exist: Documentation/virt/gunyah/vm-manager.rst
   Warning: mm/cleancache.c references a file that doesn't exist: Documentation/vm/cleancache.rst
   Warning: net/netfilter/Kconfig references a file that doesn't exist: file:Documentation/kbuild/modules.txt
   Using alabaster theme
--
   Warning: Documentation/devicetree/bindings/regulator/siliconmitus,sm5703-regulator.yaml references a file that doesn't exist: Documentation/devicetree/bindings/mfd/siliconmitus,sm5703.yaml
   Warning: Documentation/hwmon/g762.rst references a file that doesn't exist: Documentation/devicetree/bindings/hwmon/g762.txt
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/misc/fsl,qoriq-mc.txt
   Warning: drivers/md/Kconfig references a file that doesn't exist: file:Documentation/block/dm-user.rst
   Warning: include/uapi/linux/dm-user.h references a file that doesn't exist: Documentation/block/dm-user.rst
>> Warning: include/uapi/linux/gunyah.h references a file that doesn't exist: Documentation/virt/gunyah/vm-manager.rst
   Warning: mm/cleancache.c references a file that doesn't exist: Documentation/vm/cleancache.rst
   Warning: net/netfilter/Kconfig references a file that doesn't exist: file:Documentation/kbuild/modules.txt

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
