Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448998;
	b=hARu3Sg5X3PlYI+cx4HTs2nxbW7igVQTMEfvxHfM8zRhcNqWfZjKXAixzeoSxbhLrhZg
	 lwricVXBi58XvZK/+iSQE69m6b4dMS8hf+7AqPz1rZQOIsD+pxwTnFV6sRiRN1lhOC/UU
	 wYvUeHAu5lfPrUcIJwe9gyFEwghO/B6THwVwknGmpANUGhQsbQS068QS83K/YRKG9Si/N
	 v8+0m6MVA5Xcx2kXgYLeiStf9z2xsCynm0CdrQX/M8+7LL5VYaiqzcaVzzg6+Nk1sZLpW
	 yggqki9agqbdaGTFC5Cihfz0MzhmBU4+Njb612t4evN8tryl4zZtVy2DupMFTH2QMzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448998;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pbU02EbfGX/fPjeamYIx5HMG8SYmvRcNZq99cl60bhA=;
	b=KWfX6VQPP9DQKCNCbDgpn2HDnLtGhXQv1/vt42y1ERkEoRy/K9Tya9a0wZBYHU1Qna5f
	 SFO5TCZ1KuaHXplx9bpAnJ/h4jRpNQE7ENyWGZb/Y6OnyUHYyVe3xald6QZY//C0iaxnC
	 7PgT1oPFigNG6lyyo2neyKtL67QDX7nNhJmLD5TNHWkTEPX9Ugx41b6nwvno21qcEnRnt
	 DqbkIiXq1hbLHCxPF3MD0epvge1sTV5rI1UEVCB8eJEosy0rO7xZEguz1gCIrAl2mdICd
	 w7sFdA3KRVYxfku9xOSFrU0hb8dWlxN6ymOUb/QZqYJKA0n0nJU4pFkVNaK8H8DeMEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eZxh+TQU;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD32606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 19:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eZxh+TQU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797448997; x=1828984997;
  h=date:from:to:cc:subject:message-id;
  bh=pbU02EbfGX/fPjeamYIx5HMG8SYmvRcNZq99cl60bhA=;
  b=eZxh+TQUZ05ebHrQEQnX5AxgN/2e28v6d55p55RG87pgBSzlI4u0j5HC
   7+l7WqUNMJqTvOINyhH5izaGTPA/C6gWcJbxtJXnHlbDLnVTZGbJHV+Nr
   2YPR8K4p2PVIsfmU8sr/eZ2JtTNBzqBBeAHhHlqaR+LgRZhPuJCMdvKr4
   3dD+Rq5nBgzDXqvBhXcDhf4nd73gZgYJwDp0Vu5YD+KMvbmfSPNPfaZoL
   XaZMNFAKCJshyxs6S5N54l13Nqr4CfFmzhj/jLyj8j0BxqvUSKnEmOk6C
   onWgReCl/+XGknGoPOrzC/kT4jqvAOULSXte+IN2RbYX7uSx5Qdp8IlVH
   w==;
X-CSE-ConnectionGUID: YE9bk1xwSKO45Q3EJTWObw==
X-CSE-MsgGUID: dUM1YogpQTWl3xoI/5WeFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6576387"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6576387"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 11:23:16 -0800
X-CSE-ConnectionGUID: 9Co58fNeT7+slHyzDp/XDA==
X-CSE-MsgGUID: +SbBZvGjQOmtTF36Kc8GOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17501256"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 16 Dec 2026 11:23:14 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdual-000000003rd-2Qb0;
	Wed, 16 Dec 2026 19:23:11 +0000
Date: Wed, 16 Dec 2026 20:22:31 +0100
From: kernel test robot <lkp@intel.com>
To: Imre Kaloz <kaloz@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Subject: [linux-next:master 18346/22156]
 arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in
 argument 1 (different address spaces)
Message-ID: <20261216201843.lq5977kL-lkp@intel.com>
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
head:   7689e5ba871e9f586cf016f475187f3a31f645bd
commit: c9878509d8d2f25275178e2fbaf5e29bd868d231 [18346/22156] MIPS: PCI: xtalk-bridge: recognize the PIC widget's 64-bit-only registers
config: mips-randconfig-r2311-20261215 (https://download.01.org/0day-ci/archive/20261216/20261216201843.lq5977kL-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216201843.lq5977kL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216201843.lq5977kL-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   arch/mips/pci/pci-xtalk-bridge.c:444:17: sparse: sparse: symbol 'bridge_irq_chip' was not declared. Should it be static?
   arch/mips/pci/pci-xtalk-bridge.c:1038:44: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void * @@
   arch/mips/pci/pci-xtalk-bridge.c:1038:44: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1038:44: sparse:     got void *
   arch/mips/pci/pci-xtalk-bridge.c: note: in included file:
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:871:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:871:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:878:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:878:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:880:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:880:27: sparse:     got void *[assigned] dw
>> arch/mips/include/asm/pci/bridge.h:855:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:855:36: sparse:     got unsigned int volatile [usertype] *reg
>> arch/mips/include/asm/pci/bridge.h:860:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:860:28: sparse:     got void *[assigned] dw

vim +855 arch/mips/include/asm/pci/bridge.h

   837	
   838	#define BRIDGE_CONTROLLER(bus) \
   839		((struct bridge_controller *)((bus)->sysdata))
   840	
   841	/*
   842	 * PIC does not accept a 32-bit write to half of a 64-bit register, so
   843	 * widen each access to the 8-byte-aligned double word and extract or
   844	 * insert the 32-bit value at its byte position. A write stores the other
   845	 * half back as read, so it must not target a register whose other half
   846	 * holds write-1-to-clear bits. The pointer is volatile-qualified because
   847	 * widget_cfg_t is, and b_widget sits in every bridge_regs.
   848	 */
   849	static inline u32 bridge_readl(struct bridge_controller *bc, volatile u32 *reg)
   850	{
   851		void *dw;
   852		unsigned int shift;
   853	
   854		if (likely(!bc->is_pic))
 > 855			return __raw_readl(reg);
   856	
   857		dw = (void *)((unsigned long)reg & ~7UL);
   858		shift = ((unsigned long)reg & 4) ? 0 : 32;
   859	
 > 860		return __raw_readq(dw) >> shift;
   861	}
   862	
   863	static inline void bridge_writel(struct bridge_controller *bc,
   864					 volatile u32 *reg, u32 val)
   865	{
   866		void *dw;
   867		unsigned int shift;
   868		u64 tmp;
   869	
   870		if (likely(!bc->is_pic)) {
 > 871			__raw_writel(val, reg);
   872			return;
   873		}
   874	
   875		dw = (void *)((unsigned long)reg & ~7UL);
   876		shift = ((unsigned long)reg & 4) ? 0 : 32;
   877	
   878		tmp = __raw_readq(dw);
   879		tmp = (tmp & ~(0xffffffffULL << shift)) | ((u64)val << shift);
 > 880		__raw_writeq(tmp, dw);
   881	}
   882	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
