Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390270;
	b=dEtZHKFv0XJKVkXJwK7UoUjBz9tVnS9HTwHaPgxgjsQrduUJFomwAm0X0Vr985GKmi/J
	 8rY7MW/wltoPId0+Ew6md4Ug4R7I7r3m3dyqo2S0zGhze4sS+s6otxvdGrdcROY5E5I3p
	 0GC/CtVBjLxAitVGVfn2zmJ2pIKFPZjJ4WIKex7cegL8MiwapN5WwlvnxcxiXvi838lRd
	 m0nwN3rF6VfeclIHPEV/Z+VKM70lt+zXiRQTdlxHjdKhEiYz3wxohQZ1V58TH9sMYuO3O
	 YdVbgASst3/FerIdQbqjl9IaJpbhnRNK5UihLMmQ+vejNVzBz4GSobGCR1dlUHZVTMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390270;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=avbJmZ4orn2SrQSinrxspdKTaXY8Gk7pvMcnMZCNthI=;
	b=oWaH7BxMpJymBW5m8kJ+e79YD/9r434M+Rf9bJr3RKOeodvsBrW2/xn5e+e4uYL7CQ9G
	 mJezQiX1EJFt1O9tWyhKJ6wwFB2NM7QO4Ksbz/CND77k4WkrRAv91TeEhxg4sFODlp9kF
	 Y7C5GnDHXYxMg6739AM+2nFRqd5ol5frjUnlp/mpYbt0bMudjcbLPmUJxLDwsusPcy8DX
	 88OrYYUQ2aEV4rRaEEIN4eahKreCaVvfsZTxDvvi5NMIq66+LIweop6wa3wspcLPjVaxo
	 gT/uElvr5mvXfsf9mphztFB/SaRAJ4VksDv390NCDLrjfRGGhlA8l0gr15o1JYso7xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="RlN+X/eQ";
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B054606A326
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 03:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B054606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RlN+X/eQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797390269; x=1828926269;
  h=date:from:to:cc:subject:message-id;
  bh=avbJmZ4orn2SrQSinrxspdKTaXY8Gk7pvMcnMZCNthI=;
  b=RlN+X/eQmOD7wH/KfsyEyXN8eW//JgKqU4OxVuejSxS0DIAGXN8YJZZ+
   LG7Jb44MV/h7+qqbNFZHOjF8pT0TX1F5OcbNgcCUHxtDB1REE15wzB8vD
   Z2HI16zFVdqxl/f70dHN8gA8lRog3nLfaImnl+/Ru+CZLIC69cuRwbfwA
   RvZTIM09r+l44XrysgtpNXH+oUgoRVQA35Cuoen7fMo23eUcq90rqZQ5w
   AOQ8kIed7I+WjskmSeSRq97MWfB670paZGE03IXC3cxk3K8pTJJ+WqabY
   mKbr9C0KrQVlSKvephNW6gBOx1NssZyyyhYHCn8iJ7eTEe6KokKBtC6z1
   A==;
X-CSE-ConnectionGUID: BgHK8ZEyQEyRp6vJegA0xA==
X-CSE-MsgGUID: ZUc7dNYeQw6qBoF/H5/rRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6327635"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6327635"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 19:04:28 -0800
X-CSE-ConnectionGUID: rLS4EgM6TQC2LwR8smRoSQ==
X-CSE-MsgGUID: kJVypRiqQYmMyE/ptu06Iw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17683712"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 15 Dec 2026 19:04:27 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdfJZ-000000003VZ-22IF;
	Wed, 16 Dec 2026 03:04:25 +0000
Date: Wed, 16 Dec 2026 04:03:53 +0100
From: kernel test robot <lkp@intel.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [linux-next:master 4074/21353]
 arch/arm/mach-pxa/pxa25x.c:181:5-8: Unneeded variable: "ret". Return "0" on
 line 193
Message-ID: <20261216035949.ozkTGHDQ-lkp@intel.com>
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
commit: 71a0ba7b39ad4882141bd01d8e526ffbc6995610 [4074/21353] ARM: remove legacy pxa board files
config: arm-randconfig-r2110-20261215 (https://download.01.org/0day-ci/archive/20261216/20261216035949.ozkTGHDQ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216035949.ozkTGHDQ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/arm/mach-pxa/pxa25x.c:181:5-8: Unneeded variable: "ret". Return "0" on line 193

vim +181 arch/arm/mach-pxa/pxa25x.c

851982c1b6ca18c Marek Vasut       2010-10-11  178  
e176bb05fec4c00 Russell King      2007-05-15  179  static int __init pxa25x_init(void)
e176bb05fec4c00 Russell King      2007-05-15  180  {
2eaa03b5bebd1e8 Rafael J. Wysocki 2011-04-22 @181  	int ret = 0;
f53f066c2503621 Eric Miao         2007-06-22  182  
0ffcbfd54ea81ca Eric Miao         2008-09-11  183  	if (cpu_is_pxa25x()) {
04fef228fb00dd7 Eric Miao         2008-07-29  184  
e86bd43bcfc579c Arnd Bergmann     2019-09-08  185  		pxa_register_wdt(RCSR);
04fef228fb00dd7 Eric Miao         2008-07-29  186  
711be5ccfe9a02b Eric Miao         2007-07-18  187  		pxa25x_init_pm();
f79299ca85f6f8c eric miao         2008-01-02  188  
a97fbc3ee3e2a53 Thierry Reding    2025-10-29  189  		register_syscore(&pxa_irq_syscore);
a97fbc3ee3e2a53 Thierry Reding    2025-10-29  190  		register_syscore(&pxa2xx_mfp_syscore);
e176bb05fec4c00 Russell King      2007-05-15  191  	}
c016550490687c6 eric miao         2008-01-28  192  
34f3231f435dfb8 Russell King      2007-05-15 @193  	return ret;
e176bb05fec4c00 Russell King      2007-05-15  194  }
e176bb05fec4c00 Russell King      2007-05-15  195  

:::::: The code at line 181 was first introduced by commit
:::::: 2eaa03b5bebd1e80014f780d7bf27c3e66daefd6 ARM / PXA: Use struct syscore_ops for "core" power management

:::::: TO: Rafael J. Wysocki <rjw@sisk.pl>
:::::: CC: Rafael J. Wysocki <rjw@sisk.pl>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
