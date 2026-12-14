Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249426;
	b=j7Et/dDpw4nh46RtdFF8w+YKYajUHoFx574HD2nu2D6OFn5gM4yUbTaB8+2n9SmSsTSh
	 VtAl4LO+pPDtf5Hng/4GSdkBy1i91ezhWW6xpn+QSaJZGys9iuia/Qlc9mMC21XNe6Khz
	 9bI4+38dV1p1t8AOPa/05/xKDAZ+3RPZaBye8vcDA4Llf84iBZOUHJOPOqi9alGCr88rr
	 DrisP6lEpG1LXljj3BhJd4Bs/vO/Cu45fhSo5XbQ9uusdvNvb6j3l2Q4q1SyoOXULfSXD
	 1ctMzq7niP90jat7X1fdOANh8X31n1Bi5siMUiEGdofO8BPQypkTvhUFt/BHAuwJXLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249426;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cZGocxdVdXX0oPivY8jx1ZMDPbkDGy09oS0KRv4NRDU=;
	b=u4hw/njpzFq9YGfD5wiuTdhdh6nPjPNzhqOSfsOyxyxPuaJGVIdMOK2R5UqFM5uP68cm
	 Ifwu8DG7pcYUuyANlON35UD+AR+B43cv/KRF10UOPTWEt6YYl1JF6yNp0r7irux0Tk1wY
	 Qn/Ahp9902fykUTYLE7oyIPF2nMks9d83TEjmDkP8W2dgSbXg/l1BUwwSvDm0tBWe5tXt
	 3I01ORY0KRsFBNls7Iigt+1+9pi4nu247sYeZgbgEFi9e1T1CYbdgRYqThP2JWFKx/VwE
	 il0z4SOlofcDdCC3qRDVGKqZwnU0MzURDIqQawIuo81Ha6XBQr5foPDPG2KmQkSkVzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ATeJMxCQ;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5CB606A329
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 11:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC5CB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ATeJMxCQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797249426; x=1828785426;
  h=date:from:to:cc:subject:message-id;
  bh=cZGocxdVdXX0oPivY8jx1ZMDPbkDGy09oS0KRv4NRDU=;
  b=ATeJMxCQ3mMxsEVuttSDycnjuA8b1DczKB3GpDTeaLsldavuiSxUFIbB
   jwwwDIeCWzDR+o44pAOvU4aSt2WBbvTcvR9eMTwhRIsrXaPYNtXgFk/xV
   bkGdsTwnVkyYdXcFPTKqaeErYoRii8ZQQMyJ6zaBfLM+BoJOjnTSw0g28
   WX2Y38t8MGijpVZY9WEYWcggZTXW4fojSAlvJ/Krilodw2cCgNbpbroSJ
   LNwn2HJmRpuHS53sACSPWUUiUDJt5QZVtgz0NXvvAKHV0D9sZJTrhYfhY
   DIIDeT2cVwBnv2KBMvMuWneJzJoG3vGo/28Dm7znDj3yCjSzZQkRaW2/l
   g==;
X-CSE-ConnectionGUID: QlpExVugRYmgKKaLV6Jv7g==
X-CSE-MsgGUID: +JHde+i9Tk+TALVf2Goqwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6147516"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6147516"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:57:05 -0800
X-CSE-ConnectionGUID: 5JkqrTSkTVOVctTUQfMrRA==
X-CSE-MsgGUID: GlOeEcngSmeQ+NJZ79FQkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18270347"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 14 Dec 2026 03:57:04 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd4fu-000000002rt-0zPE;
	Mon, 14 Dec 2026 11:57:02 +0000
Date: Mon, 14 Dec 2026 12:56:12 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 12/30]
 Warning: kernel/cpu.c:106 struct member 'local' not described in
 'cpuhp_cpu_state'
Message-ID: <20261214125542.4o4PpodI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/srivatsabhat/linux.git prototype/cascaded-cpu-bring-up
head:   ddf7af18ae4cda41c156df50f07dc6de202823cf
commit: 883d6f7d08641dc76c9eaad060f5c9d319e4bcdb [12/30] cpu/hotplug: pipeline private x86 startup before ordered grants
config: arc-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214125542.4o4PpodI-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214125542.4o4PpodI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214125542.4o4PpodI-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: kernel/cpu.c:106 struct member 'boot_assets' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:106 struct member 'local' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:106 struct member 'boot_assets' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:106 struct member 'local' not described in 'cpuhp_cpu_state'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
