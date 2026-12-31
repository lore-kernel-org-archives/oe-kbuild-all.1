Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700097;
	b=CuiVlhx9sZZCk6sufO+zNjaD9mAASgb6mJ3pwj4tp21smoPVE6VEEWX1ULq/8HggN1qD
	 dYQWj9DvvTRSVjMc12CflKZBsH4IdJoRNPgl0KKMeQUquH7YD0OGL04AGFnPU1TSdYOzj
	 EYxTre3BG3drzTldkCUx3AhizECNltEHLlwUU6ErbVtZVhLbTh/2yENhmRxYwStrpALUu
	 oYBzk1L44pQMmmFCSV46FiLN1hhXOEdhcQDgH5BGrLL/DXojR8Je19EQ4LFftwv1tDKUu
	 +sPyw6zEFeGSk5DONBl+ZNgx8YSJzwVYbjudq8LWGEaaujH5UGYtDrCDRxy/9TtHAFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700097;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ePVnH6pl53HcJ1u2LvQdc5OJGqvksWdyUv4WWwMYhH8=;
	b=D9yXh0ElERLULSQVKwtyKJTqo4pXgFXpXD/e4PwS1w0qnYlyvbwq1oH+Wka6bb40yS2v
	 ABoh7ZZOfArjK/tOdDMSGOIjqlq0Q2vxMGtMHkPtPFi47SKYqlhHEnZZujhByUXOpPZkT
	 dT2Vgsem7CJPgDEEd5wKtqyrSqnFWyra2I7TZrAoFD/ucGUVZLbo6n9yxuVAJ/72PdaiF
	 RTSLG6XmNJC5H5WzZ03XN8pMHJn11VXyad+AgwjdQeuPD3+0UfEhdEMVPJty2qGuvu5Iy
	 Jd/UolYMx3/wF4eks0+Q6UV6rk/8ZY7no33x7DN9WWxg3xAVuOapZKKtlhT8IjsCzMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="jR7Xu/M6";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCDC606A68C
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 06:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CCDC606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jR7Xu/M6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798700098; x=1830236098;
  h=date:from:to:cc:subject:message-id;
  bh=ePVnH6pl53HcJ1u2LvQdc5OJGqvksWdyUv4WWwMYhH8=;
  b=jR7Xu/M6eLmId0ClstxyiIcue5NkLWNsgN7crTzyY2XRe1kkyEoU+l7I
   TpKZ4rtxDxht0Jw8FY21BnOKwdkAvL/U22Ge53ZYpkH1xTOP9gj78IRJv
   PiBvl3Axk6kcZFFWu19jtEiuNViu23rrdiRALbXYykfT3dD7r8/n6n8pf
   TPtBMKyxMZtzCI1NxzZkA1JNMX4syy9DFteh8BLEmonfIKVwm55IZBdJM
   evIuXEFnLc8sLtrCkE0fuA3FaxHnKHAXAcn0sUA3hR+63gDwOHVyDUpPs
   cuAVLU0FoP8VK7nKzRDqnq2Zq6VVnKlo++Sy4sDfVG5x9g0WMqeatfzxX
   Q==;
X-CSE-ConnectionGUID: k5kzqsiUTgCmrHpujETdEw==
X-CSE-MsgGUID: 627evefYS/OkPzRsjE3BHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7580629"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7580629"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 22:54:56 -0800
X-CSE-ConnectionGUID: IsezD758SFG5cdmwfBoYCQ==
X-CSE-MsgGUID: UTbEOCUtQ3Cmg/Js8Ki3Ig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22811035"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 30 Dec 2026 22:54:54 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjA3o-000000000Jv-0X92;
	Thu, 31 Dec 2026 06:54:52 +0000
Date: Thu, 31 Dec 2026 07:54:26 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-6.1] htmldocs: Warning:
 drivers/md/Kconfig references a file that doesn't exist:
 file:Documentation/block/dm-user.rst
Message-ID: <20261231074544.DOBld2Es-lkp@intel.com>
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
commit: 83bf345abc0bc06b98e906bfbb120a52446e1c43 ANDROID: dm: dm-user: New target that proxies BIOs to userspace
date:   6 years ago
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261231/20261231074544.DOBld2Es-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231074544.DOBld2Es-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: Documentation/arm/booting.rst references a file that doesn't exist: Documentation/devicetree/booting-without-of.rst
   Warning: Documentation/devicetree/bindings/regulator/rohm,bd9576-regulator.yaml references a file that doesn't exist: Documentation/devicetree/bindings/mfd/rohm,bd9576-pmic.yaml
   Warning: Documentation/translations/zh_CN/arm/Booting references a file that doesn't exist: Documentation/devicetree/booting-without-of.rst
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/pinctrl/toshiba,tmpv7700-pinctrl.yaml
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/misc/hisilicon-hikey-usb.yaml
>> Warning: drivers/md/Kconfig references a file that doesn't exist: file:Documentation/block/dm-user.rst
   Warning: include/uapi/linux/dm-user.h references a file that doesn't exist: Documentation/block/dm-user.rst
   Warning: net/netfilter/Kconfig references a file that doesn't exist: file:Documentation/kbuild/modules.txt
   Warning: /sys/bus/iio/devices/iio:deviceX/in_accel_x_calibbias is defined 2 times:  ./Documentation/ABI/testing/sysfs-bus-iio:394  ./Documentation/ABI/testing/sysfs-bus-iio-icm42600:0
   Warning: /sys/bus/iio/devices/iio:deviceX/in_accel_y_calibbias is defined 2 times:  ./Documentation/ABI/testing/sysfs-bus-iio:395  ./Documentation/ABI/testing/sysfs-bus-iio-icm42600:1
   Warning: /sys/bus/iio/devices/iio:deviceX/in_accel_z_calibbias is defined 2 times:  ./Documentation/ABI/testing/sysfs-bus-iio:396  ./Documentation/ABI/testing/sysfs-bus-iio-icm42600:2
--
   Warning: Documentation/arm/booting.rst references a file that doesn't exist: Documentation/devicetree/booting-without-of.rst
   Warning: Documentation/devicetree/bindings/regulator/rohm,bd9576-regulator.yaml references a file that doesn't exist: Documentation/devicetree/bindings/mfd/rohm,bd9576-pmic.yaml
   Warning: Documentation/translations/zh_CN/arm/Booting references a file that doesn't exist: Documentation/devicetree/booting-without-of.rst
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/pinctrl/toshiba,tmpv7700-pinctrl.yaml
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/misc/hisilicon-hikey-usb.yaml
>> Warning: drivers/md/Kconfig references a file that doesn't exist: file:Documentation/block/dm-user.rst
   Warning: include/uapi/linux/dm-user.h references a file that doesn't exist: Documentation/block/dm-user.rst
   Warning: net/netfilter/Kconfig references a file that doesn't exist: file:Documentation/kbuild/modules.txt
   Warning: /sys/bus/iio/devices/iio:deviceX/in_accel_x_calibbias is defined 2 times:  ./Documentation/ABI/testing/sysfs-bus-iio:394  ./Documentation/ABI/testing/sysfs-bus-iio-icm42600:0
   Warning: /sys/bus/iio/devices/iio:deviceX/in_accel_y_calibbias is defined 2 times:  ./Documentation/ABI/testing/sysfs-bus-iio:395  ./Documentation/ABI/testing/sysfs-bus-iio-icm42600:1
   Warning: /sys/bus/iio/devices/iio:deviceX/in_accel_z_calibbias is defined 2 times:  ./Documentation/ABI/testing/sysfs-bus-iio:396  ./Documentation/ABI/testing/sysfs-bus-iio-icm42600:2

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
