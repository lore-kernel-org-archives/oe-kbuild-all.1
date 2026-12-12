Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076071;
	b=zyJrb5PkN8a4SKejJzSqA96tPWXvIY+AZsyuks7WdBde9ISxsqz+0xk+aNOzVDzc4zYK
	 vqSWLwz68HuCY8TtQEx+u0ymT7QGORTUficms38xb79g/O7wj6uQVwmLI7PPhovvUcDg0
	 1thq0XyuzWHVok/AwA+7kTfgIzw7ydgmElD/pTZqw4sJus05croqfvILrOmgbya0c0p9A
	 CR9eJedxPddolFLppoZsnV/7OU9/39AV/UcVgT4zjJ4mLXUbZmayIwjrm6XnVGj558G9J
	 uSeFlHhrMZVojW2wgwD+zb6kjFB35gtuPtvDIaLCkNn7kKtkjC9/XqS0nO0nFZKMzOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076071;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8Lzqt5RAVPjMdE45pCE4qLSW2raO+vhhAzQAEf+RxoE=;
	b=zX3QViR4LEQjuUbAlnXFNnhU7g1xEbPO5LDT6xJXMVZdxPApcp1eP4zhAIwia1Uh8jY5
	 hUsY55UOqzTRIny9cz4+5KwtzG75okitRjTciZwTvWM3JGUGufI11rMhTIUl+jOKxIDUs
	 y8WJHAACFYiYXieM6yUlhlNqW7G4SVhN9tmXdLUNK6T1Os8k1xWJjZl5c+odMVgGHHSLX
	 p8KgojyH+fOUK+yDwU8t6yR10i7WpWqOfRJgECBN/RtT6JhkYfNQEP8msdffIZXdvWw+0
	 QKPr4tcVB+vAXDmJyt84wnmgyLrdSSF0TW04qlLzEqQC4AaRe156LBOln5tOdbAwMwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R4ki8e7j;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2BD606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 11:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B2BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R4ki8e7j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797076071; x=1828612071;
  h=date:from:to:cc:subject:message-id;
  bh=8Lzqt5RAVPjMdE45pCE4qLSW2raO+vhhAzQAEf+RxoE=;
  b=R4ki8e7jhjo6Tg5KFhpgmfVEMw8JHuSFSBjTm1MlKCWByCgbG9bZrDvz
   qtOcTXA0juTK4+IoKJqVFBhtdww9SVv7xpAEotSqQMwNwe/IeoEG74YAO
   YPthNt7mmTaUSNfOPYoMc59DDQ8RHPm7TXkVOiUGNWwBzSA+57snAuq4p
   KaAQ97Ho2dzKRDZyO3tNnFjiJz9XZTVM2iU9dXLlk4H2oXQ7QygNJUmpg
   0Pl8tGVYXSGYm9FmGeDquFZPYvZ2aPLj8UOkox4k/oYF4r640VIgXk16W
   g8JtMhPZSvk+CWzMmZokA+KLI6b6PEWeXlZZszd1ig76fXdqsBSm33WHP
   Q==;
X-CSE-ConnectionGUID: W1F6Ms5fTJqA0AOurxl7kg==
X-CSE-MsgGUID: GvpnqnitR8aYlMuYny/xWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6080746"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6080746"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 03:47:50 -0800
X-CSE-ConnectionGUID: w1h5ZikRRdW3PXw0sUjmbg==
X-CSE-MsgGUID: ojzHMO6bTMmbHWLi47AZyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="7609144"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 12 Dec 2026 03:47:49 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcLZq-0000000029z-0cet;
	Sat, 12 Dec 2026 11:47:46 +0000
Date: Sat, 12 Dec 2026 12:46:55 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android-mainline 117/117] Diff in
 rust/kernel/miscdevice.rs:9:
Message-ID: <20261212123937.xFRkSnUw-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android-mainline
head:   7167ec4a7600c2750898088d4220c62bf453cbba
commit: 343384e877532321aea5c2d4b9317d87873b60d9 [117/117] BACKPORT: rust: miscdevice: add registration data to MiscDevice
config: x86_64-rhel-9.4-rust (https://download.01.org/0day-ci/archive/20261212/20261212123937.xFRkSnUw-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212123937.xFRkSnUw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212123937.xFRkSnUw-lkp@intel.com/

All errors (new ones prefixed by >>):

   PATH=/opt/cross/clang-23/bin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
   INFO PATH=/opt/cross/rustc-1.96.0-bindgen-0.72.1/cargo/bin:/opt/cross/clang-23/bin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
   /usr/bin/timeout -k 100 12h /usr/bin/make KCFLAGS=\ -fno-crash-diagnostics\ -Wno-error=return-type\ -Wreturn-type\ -funsigned-char\ -Wundef\ -falign-functions=64 W=1 --keep-going LLVM=1 -j32 -C source O=/kbuild/obj/consumer/x86_64-rhel-9.4-rust ARCH=x86_64 SHELL=/bin/bash rustfmtcheck 
   make: Entering directory '/kbuild/src'
   make[1]: Entering directory '/kbuild/obj/consumer/x86_64-rhel-9.4-rust'
>> Diff in rust/kernel/miscdevice.rs:9:
    //! Reference: <https://www.kernel.org/doc/html/latest/driver-api/misc_devices.html>
    
    use crate::{
   -    bindings, container_of,
   +    bindings,
   +    container_of,
        device::Device,
        error::to_result,
        fs::{
>> Diff in rust/kernel/miscdevice.rs:9:
    //! Reference: <https://www.kernel.org/doc/html/latest/driver-api/misc_devices.html>
    
    use crate::{
   -    bindings, container_of,
   +    bindings,
   +    container_of,
        device::Device,
        error::to_result,
        fs::{
   make[2]: *** [Makefile:2096: rustfmt] Error 123
   make[1]: Leaving directory '/kbuild/obj/consumer/x86_64-rhel-9.4-rust'
   make[1]: *** [Makefile:261: __sub-make] Error 2
   make[2]: Target 'rustfmtcheck' not remade because of errors.
   make[1]: Target 'rustfmtcheck' not remade because of errors.
   make: *** [Makefile:261: __sub-make] Error 2
   make: Target 'rustfmtcheck' not remade because of errors.
   make: Leaving directory '/kbuild/src'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
