Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696377;
	b=FbvGcpRy6ZsvBgaSISqIUDibprpVHpMVFR+vh2rrnckbFEKqdtBC0ZncHSlmWHXQp7Xc
	 ushUYKkCPDDELuztoBvnGvbHkdGCGjOwSPRFfvfyV7O0D5MC4c0rG1+vn2V7BA6KYDOA6
	 iM4M5dvFabUMHKEcAzBY6OEG8pvR629tRDAsoarwb4SrwVUHvPMj433LmI/9gvEA6yusm
	 /cyjveP+WDLwbARVRyyQgL4Ld38O98gPWSWwx+nYwJOEP1kQL4EczZx4fSJwcOnpW+d+R
	 o9SlPrxASr8f4l8RZO460+8f7iRh7KvosnHQdBqipQiALFvcTp1bh8SJPyMdke9uCWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696377;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HCJ6Z7qZZXOPTxKDFVVlnktfBq6fumNL10+4jMXW3EA=;
	b=tLG1Px9AQuEzZ1Fmo8cOf04ITLfsi6x0bt136hdlTrjLZjpt98DSMmu+AhKdDfs9l5Ol
	 SoQbOOEP2A3YmF5JjLdjhQbfHMqCKfBt7Le3Eo/Ia0k8h7RkXwbtrCgtKj0f8N9n07pZF
	 DKG+qL+0WxDOIApS5htecejoRb4fPLv5Bt3tf1Ib3Reaz1cdA45HETcl1nhf1dXDk9bwd
	 UOeQDeopQ860NDH6ste3oBALjDlcF5AUt8X0X5LwVsfaF33URzoiHgpMKgV78n/gJE7xf
	 iDey7gUPpOPw8CsHO3+FRR0+cOg5QrrMbN3ZQw41l4AKUqZES/ON+Tgob/77PuUzJiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XCk3nBnh;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B309606A683
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 05:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B309606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XCk3nBnh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798696375; x=1830232375;
  h=date:from:to:cc:subject:message-id;
  bh=HCJ6Z7qZZXOPTxKDFVVlnktfBq6fumNL10+4jMXW3EA=;
  b=XCk3nBnhN2AP8y112yEQ1BNj13QbqzodFgy2h7Xd9AAVFEpOBUEuM2sU
   MaODjyMgvCxR9P2AAkGZ1Zag1I8Op8YrcrSV/rJ112PgXEdcUs9UjAO65
   kX28dgtBEZInMVBTz0WINNkzMBpTwt8X+l8xysL/SWBa/9GQBeh8OnU/I
   I6Ip5C5EQDOf5HavzlhirBMkx62rbIi/1pdMufdwv+0jKUFszk6DuoxGL
   2+A/c+LtowpZ8ntf9tNHjFtsipG3+fdARt/kbJhSNmv0xvt4ubv5zcrlr
   8BPmEF9N9lrcijtV2gPGFauCDofJnZzzCfXurHv/Qrvoxb6AKWybpPmjq
   w==;
X-CSE-ConnectionGUID: jL/7SD/HQWqqlfz5AFlCLA==
X-CSE-MsgGUID: ex3aJLJgQi6GZKfryDWDJA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7746741"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7746741"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 21:52:54 -0800
X-CSE-ConnectionGUID: cd43nFvvQMWbATwIzIR4+g==
X-CSE-MsgGUID: sv05YVgxTXS+OMnjHyIKQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22479162"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 30 Dec 2026 21:52:53 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj95n-000000000IV-07MN;
	Thu, 31 Dec 2026 05:52:51 +0000
Date: Thu, 31 Dec 2026 06:51:53 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-6.1] htmldocs: Warning:
 include/uapi/linux/dm-user.h references a file that doesn't exist:
 Documentation/block/dm-user.rst
Message-ID: <20261231064854.oH1tVpqc-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Palmer,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android14-6.1
head:   55c4cdd7af47e3f623de3de344a4600651348277
commit: cc254ce831c0d353a45b27f412153d0fb8a18b4a ANDROID: uapi: Add dm-user structure definition
date:   6 years ago
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261231/20261231064854.oH1tVpqc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231064854.oH1tVpqc-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: Documentation/arm/booting.rst references a file that doesn't exist: Documentation/devicetree/booting-without-of.rst
   Warning: Documentation/devicetree/bindings/regulator/rohm,bd9576-regulator.yaml references a file that doesn't exist: Documentation/devicetree/bindings/mfd/rohm,bd9576-pmic.yaml
   Warning: Documentation/translations/zh_CN/arm/Booting references a file that doesn't exist: Documentation/devicetree/booting-without-of.rst
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/pinctrl/toshiba,tmpv7700-pinctrl.yaml
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/misc/hisilicon-hikey-usb.yaml
>> Warning: include/uapi/linux/dm-user.h references a file that doesn't exist: Documentation/block/dm-user.rst
   Warning: net/netfilter/Kconfig references a file that doesn't exist: file:Documentation/kbuild/modules.txt
   Warning: /sys/bus/iio/devices/iio:deviceX/in_accel_x_calibbias is defined 2 times:  ./Documentation/ABI/testing/sysfs-bus-iio:394  ./Documentation/ABI/testing/sysfs-bus-iio-icm42600:0
   Warning: /sys/bus/iio/devices/iio:deviceX/in_accel_y_calibbias is defined 2 times:  ./Documentation/ABI/testing/sysfs-bus-iio:395  ./Documentation/ABI/testing/sysfs-bus-iio-icm42600:1
   Warning: /sys/bus/iio/devices/iio:deviceX/in_accel_z_calibbias is defined 2 times:  ./Documentation/ABI/testing/sysfs-bus-iio:396  ./Documentation/ABI/testing/sysfs-bus-iio-icm42600:2
   Warning: /sys/bus/iio/devices/iio:deviceX/in_anglvel_x_calibbias is defined 2 times:  ./Documentation/ABI/testing/sysfs-bus-iio:397  ./Documentation/ABI/testing/sysfs-bus-iio-icm42600:3
--
   Warning: Documentation/arm/booting.rst references a file that doesn't exist: Documentation/devicetree/booting-without-of.rst
   Warning: Documentation/devicetree/bindings/regulator/rohm,bd9576-regulator.yaml references a file that doesn't exist: Documentation/devicetree/bindings/mfd/rohm,bd9576-pmic.yaml
   Warning: Documentation/translations/zh_CN/arm/Booting references a file that doesn't exist: Documentation/devicetree/booting-without-of.rst
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/pinctrl/toshiba,tmpv7700-pinctrl.yaml
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/misc/hisilicon-hikey-usb.yaml
>> Warning: include/uapi/linux/dm-user.h references a file that doesn't exist: Documentation/block/dm-user.rst
   Warning: net/netfilter/Kconfig references a file that doesn't exist: file:Documentation/kbuild/modules.txt
   Warning: /sys/bus/iio/devices/iio:deviceX/in_accel_x_calibbias is defined 2 times:  ./Documentation/ABI/testing/sysfs-bus-iio:394  ./Documentation/ABI/testing/sysfs-bus-iio-icm42600:0
   Warning: /sys/bus/iio/devices/iio:deviceX/in_accel_y_calibbias is defined 2 times:  ./Documentation/ABI/testing/sysfs-bus-iio:395  ./Documentation/ABI/testing/sysfs-bus-iio-icm42600:1
   Warning: /sys/bus/iio/devices/iio:deviceX/in_accel_z_calibbias is defined 2 times:  ./Documentation/ABI/testing/sysfs-bus-iio:396  ./Documentation/ABI/testing/sysfs-bus-iio-icm42600:2
   Warning: /sys/bus/iio/devices/iio:deviceX/in_anglvel_x_calibbias is defined 2 times:  ./Documentation/ABI/testing/sysfs-bus-iio:397  ./Documentation/ABI/testing/sysfs-bus-iio-icm42600:3

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
