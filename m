Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209572;
	b=PrMvyIEB4UG3SY32VgD+OzfUjsNfeZxwvs+vAoDP6Fqrfr2h1oZcO9uOV2kLetg+kYGz
	 1w25MyqvqgJikeUjDlO3FzjvYQJAn6teGlerDixMkr0UNi/GwqobPw67RmOngJPPcUc/1
	 ufLPpVVdpExbm94ozu5NLynRkoS1N2G/vPrVMgR2NysDDqFBYjuULWUekub1oEl/1iJGt
	 MGTh98Eg1RkfZtb+KSyd8k4y7uqSgnkG9W5tcPpjosBdb/fjhG6/60xRQiDdSvNFtYXCl
	 XyaOSshGo+oggHcR5POynspYP3jcLiVv2bq2/YCVuPxFk5AlsoBhiTUOds5OrLggduw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209572;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Y754BTnV9w5yvM+hUIZNkSA1n7+JyqFW4CB9Ue84LHE=;
	b=A5BAPlroAQ7GOdluxyIvMZnM4ge6EH4l1TAdO6uAIa9Fwa0iR9d4xoDTWDau7/c4wNpG
	 F5CtYda56MOzQwyfCluuoqd9R8M7rhF21LZH6dAuYzzIa77BLZRZ96RgFf4vxqlS59TJV
	 4SUEjfsd33a6/z+EI/Uo5SLC+9mWuMfsSWk32RvyeGiFnShpdoPxOOS9p6wz4fkGuUKe3
	 +K3tzoPmojyZx+CJbfP9qX4evoDI2MB4N0Bt7aKFaanVobHV8yls2IIJUZIznBf6R5Z7H
	 ZDgcdi9u3Z39KWd3c0OAMSGkLhR1wIi11tKsqsRtpQiQUtjgPatdf9tGuD1o1mHHfjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ALm82o+m;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056BA606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 11:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 056BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ALm82o+m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796209571; x=1827745571;
  h=date:from:to:cc:subject:message-id;
  bh=Y754BTnV9w5yvM+hUIZNkSA1n7+JyqFW4CB9Ue84LHE=;
  b=ALm82o+mtBAFTiQCJQ2+nYPXTNRcgEq+Be4aHbykipqTli47B1P0MSAl
   MHL8uALP5oo65B/dmxuX5S0XadgRf5SSUugkhkeecPq+5irvirxRhDuV/
   poQe5C8qIjAW6Rlr1wu66EGqjkc0W2zFCB46bQ4a31bEeL+o9b021yRk3
   Pn+1Lp4gdukB+3OXMKi4Rilr+5OFqcl2g0JwmlXsnfXqAl6e/T7qyEP4M
   RiVJeoYbr7LJTMZO0vV2vtaH1PwWjOaS6t9ytYtW2bHwd0wfZt2bAVNzW
   Wh4wMa/UaHoWgnxx1rOxnf60UyElNv/q8wmtgtrQVfn8jUC9DT0Y+rApC
   Q==;
X-CSE-ConnectionGUID: ML2Ka/HpSueDTtmGhRA5aQ==
X-CSE-MsgGUID: kJYBLVBaSk228ZYF7bj/DQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5146773"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5146773"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:06:10 -0800
X-CSE-ConnectionGUID: OEIW+yCkQtGkJ0XVOLtuKQ==
X-CSE-MsgGUID: IcL5DszSQvSgCqG5Ny6Y4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13499342"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 02 Dec 2026 03:06:07 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYi9z-000000002wI-0Zar;
	Wed, 02 Dec 2026 11:06:03 +0000
Date: Wed, 02 Dec 2026 12:05:15 +0100
From: kernel test robot <lkp@intel.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-doc@vger.kernel.org
Subject: [bcain:hexagon 92/102] htmldocs:
 Documentation/arch/hexagon/memory.rst:4: WARNING: Title underline too short.
Message-ID: <20261202120503.g5tR5FMO-lkp@intel.com>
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
commit: 71dd42a21b224234563369c08d5f2a30999fe7eb [92/102] docs: hexagon: document tracing, memory protection and preemption
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
docutils: docutils (Docutils 0.23, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261202/20261202120503.g5tR5FMO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202120503.g5tR5FMO-lkp@intel.com/

All warnings (new ones prefixed by >>):

   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:373; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:243
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
   Documentation/ABI/testing/sysfs-class-power-rt9467:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/ABI/testing/sysfs-class-power-rt9471:1: WARNING: Inline emphasis start-string without end-string. [docutils]
>> Documentation/arch/hexagon/memory.rst:4: WARNING: Title underline too short.


vim +4 Documentation/arch/hexagon/memory.rst

     2	
     3	Kernel protection and preemption on Hexagon
   > 4	=========================================
     5	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
