Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327466;
	b=TZN81aCRWdoHvALbPOTwTPFBWv4AgDq8Uf6yPtycFUc5TyGwYCYELyikUTuEdDxTj9ui
	 FrLlO5v2kW+8cS4LLu8CPsF/SxzegSk99NIE9k5czDSSIaAjC7Axxj9hFVFczuQsgdMsO
	 IU9D/ZOc70RlASQeKSm3HPIMYtJ1DoBK3DH7EWGOAO2n+fErZn0B0JnZCFemd+u/w3u1A
	 GqDni9TofPLeSQQRqsHkCDJ1I1kTlzP3qfXWOFWEMkNrYADhm7k5U1BEOYhw2dSIoRWCp
	 u/NUuIilS9qREocc+TJQvGiXYkHzpqpC9iMwjMSVTzflLVq1aAs5so1Hd5/eoeM8r3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327466;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=LJMUykDmpDQhJz+Qs6xuHypTh2j7JeGTi+zT7xUqKxU=;
	b=aD9kSnTi+OEosx3RKMtcFOPCnWCQqvsmtKBw6uT6tnzwd7qeecc3hzMXXbSsTesoZXqb
	 XROG6XT7wdm7QB24DrmYa8RlUG6QnqfxTLNIYgpc8L0cEDQKgxoWcqNzSEYf3fyTp88dD
	 425Y5pKgXjEWgUUWH4PHs/TU0qwU3KsH1/wayAbTK/ap+0xPmzVSO0koVss6mIgGBSbyf
	 gIQOtvMNfhwsoBIg7RPnKzCqkbgqv22YVhfE6HCBWDi46e9BEqHGAmJWgKFtmYo6Cn7ZV
	 6uhGe5KkuFLCe2NyL0a2LhfQ7XZ7J80CgQDMSnXAxj3Hkou9bdnpsAgyBD/bs0n5LXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k9m72c4Q;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEB6606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 09:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k9m72c4Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797327465; x=1828863465;
  h=date:from:to:cc:subject:message-id;
  bh=vEy8zB2nEmP/tFnPwBvH+mJ6BPhpsS4/otwgXt8+1Xs=;
  b=k9m72c4Qvm5R0UmaWla5Z6VzgiZ35uFgCoqia/9xw2cXQiiBn/NNjI7v
   F/dBkyDB5eQ90Riyk+lsKHgiAk4xpUguS2k1Tk7nuWpLCgCEtfKe/+/jN
   JUP+hRlT3ne3kosTl7dMcl+/rbnBBMsHPp75s8mhFNEr/s3EtQ3yrXgN1
   r15gZZVqcGl8/ASt6QkIRmM4eqHC7aSqNmjHOqwflBfg1C1avKhK1bMC6
   gnC/IGugIvTyUtnBS+dNAP0oMRhfCC+P6QXezyTXaBIrAXHO7Kv+I+tZe
   3yjpCWkxruwtkc+/6G2/MD+EEOmbFz8984gEkdT/D7HzWFMjvTOJ3rIxI
   Q==;
X-CSE-ConnectionGUID: F9VWhALyS0CY7zAGV9hAgg==
X-CSE-MsgGUID: 52kO1qs4S1iVbjYH16Iw2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="139122"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="139122"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 01:37:45 -0800
X-CSE-ConnectionGUID: ReKj8UyxQv+siagPsEnsWg==
X-CSE-MsgGUID: BFqKTRNxSheDSz9JALR0+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16990069"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 15 Dec 2026 01:37:43 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdOyb-000000003Eb-0sVE;
	Tue, 15 Dec 2026 09:37:41 +0000
Date: Tue, 15 Dec 2026 10:37:19 +0100
From: kernel test robot <lkp@intel.com>
To: Jacky Huang <jackyhuang@nvidia.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Andrew Jeffery <andrew@codeconstruct.com.au>
Subject: [linux-next:master 14998/20828]
 arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261215103124.6AsaIAaJ-lkp@intel.com>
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
head:   18bc3012f24ca15c0650f707cbaf55e49d3d64f8
commit: 5c1bd2210d9b1f1f736fe7a5aa3d0dc408a78883 [14998/20828] ARM: dts: aspeed: Add NVIDIA MGX Vera C2 BMC
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261215/20261215103124.6AsaIAaJ-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215103124.6AsaIAaJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215103124.6AsaIAaJ-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
