Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797044680;
	b=sUgkWUgtXsKjKrVYkLC00Zhq/s5vnlHydf/WTNj6hqJwhhzsEp/t1CVr7LxPvhhhRCDo
	 Q+FtAnaYR9nVm0QzA676hmG2jWDEut1i8MNQuB1yZ6/BNGhVUZPPkNS0tF2BDSItY5j6A
	 y5VdRXSXKSSYqcWfD0W1ZLMDuVv0ql21lgP3/gTqi8oEdtunBdWtSUrhCRMLpAqER/bW/
	 t2xSRx7BRVKvX77XoBSfIDnj2tJmIng0u9NcIO+GD7eMI/d+RlfFtR+ihKvrR1Muh9wF4
	 4J36/MpxcKIjxaJVWQahz3bWHq/ODAul2VSD84oVvEv3VjbJ5m8sLvFeFmMV8aeW5vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797044680;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PtnJJNBf3BReV1cA7hxRM6wcfbGoRwZ4j8kdyAFyf4M=;
	b=QB+2s9McwTCh29dYJh5m/8SeubkDizUBf+UR1TCi8RUPT8xbRTKH0hAgmNj2NKqInJMG
	 Dk40TmBXymqtAjBLY971LZFtUimIXZJQuHQAtFxAwn3LAPSSKcLNIxzBov6X97ukAo5qY
	 DPsQMR6GU8UzS6z0j9wXvZ+n8/kFQhqCh40PbtqnWz7CPKRU/cdd/k2e/ogcdKvYBmc/V
	 orDflv9P2AYH09S9HXU0DZy7XQPU4roGP1KGWgdXpGH2/ic8Qmdd2VmVBsCwebWpR9VC3
	 n8gOCzPwmvo149XyiDBSUicx28Pqz6wG98HH5GGpqcO3mqGJ0rXMC9rJx4eqjxac1LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="OCe9Kw7/";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0AB606A330
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 03:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0AB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OCe9Kw7/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797044679; x=1828580679;
  h=date:from:to:cc:subject:message-id;
  bh=PtnJJNBf3BReV1cA7hxRM6wcfbGoRwZ4j8kdyAFyf4M=;
  b=OCe9Kw7/Nm7NzEJq5vxscw4mA0lk09MSEhDjnTm2fsB30cEg2KjNgFSS
   IkUpLAAuyBiXRjfIcmvzNdnRV25Hj3sOXTsOuztSKi9uQ4DlyzuxJKLsM
   9MJXJfn+X4M7pP5ekK20kq1SL6DqkZYi7D1SL91ldmnXxq8lkjC73fg9u
   U9KVIcM9CF+fZrZG28TcWzCrrt7oBpqeZ6tsf8DFQV+jvA5FY8lNsfSyM
   SL5pu8gZt+knES9XoPRcuqt8fV8fv6ANNhvg7wOG5CJ9EmPe+kA53G5Fr
   H5P32ZroXQXA7CHquVyyuXDDQ0JptJAWl0LwMyzoQKbTWbC+QyvQZ7v/t
   A==;
X-CSE-ConnectionGUID: GsKIxO1xQ9eVL8eQydMvVA==
X-CSE-MsgGUID: VaOYWFzWQ3uw8qivQ/jWdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5945148"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="5945148"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 19:04:38 -0800
X-CSE-ConnectionGUID: TO3ancKvQsWtFHGeUQkmUA==
X-CSE-MsgGUID: tZEg8RoYQ3+J4LPuWKYkmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16579919"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 11 Dec 2026 19:04:37 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcDPW-0000000025n-3m9x;
	Sat, 12 Dec 2026 03:04:34 +0000
Date: Sat, 12 Dec 2026 04:04:15 +0100
From: kernel test robot <lkp@intel.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Andrew Lunn <andrew@lunn.ch>
Subject: [linux-next:master 15689/20321]
 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261212040010.oqlqSMUk-lkp@intel.com>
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
head:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
commit: ce5f31b375c1471070a046b8c90ed702da6aa2e0 [15689/20321] ARM: dts: aspeed: Add Intel JNCRP BMC
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261212/20261212040010.oqlqSMUk-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212040010.oqlqSMUk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212040010.oqlqSMUk-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
