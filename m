Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162343;
	b=xdNrsDqld0Du0eD/SzXpZrlEQJT6xKogabX4agAWAJRKC6S/n4MxqzryQ+uD7pU+skFE
	 dwU7Iv7Hso5rVuS6/YjPVETDU61FYMB5XjBzjTP2PzS6mx1T14WnQksZ0C9LpGCGJO15U
	 kj8s8c81D66REm9GieTMoOb5Z0P1jP+xxFdtI8ptWXVpo/SUyg4sbKT9eByeLKit5cRZU
	 BtADkSfEwwDzC08rQusA7YSN6ul+4mIF4FWKeuvqox+ubIi0Ev36+wCMEJefkFglXQK7k
	 Yau1+kHGryBQZ17eLMYvOlbCUE90VCYIFV/fosaw305+niMjmAFXK5kAYl0V3Z5YJYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162343;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JU7sO70IeYav1pOGswSLhNrpoiGrYs9z64Om0LhqLcE=;
	b=eXWlADoEQRbn8Ni1eaT016MXhS+lbQH0dhlAhp7DGA/D94R1tfanicwzw1bZR3VvjbI0
	 5F25IifCDrIdXUdEXHRuHthvyyyHLmMisO86y6le1v/XbN7+6DPQ5oSFbHVbQ+pULoZnT
	 nSChWGhcbl1KtcWH85lX/tw9qGblEcIIuh7DWfT1ch6/qa1wTsa5h9Wko9R+ZSFpEvjFf
	 j1IsTv2U+lEXb9kjwFlagi0qJZVzx5Gdtntjeehpz3HsmzeH74Sev9Gw8Vcia16/SdhES
	 9pgHh2221mqz9iOi+Mur1xlYZeO4aUEVjfFLzPIRZWpZKPb9/5s1FipYZpZB8+yby2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cXvCgWGi;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1969E606A320
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 01:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1969E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cXvCgWGi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798162343; x=1829698343;
  h=date:from:to:cc:subject:message-id;
  bh=JU7sO70IeYav1pOGswSLhNrpoiGrYs9z64Om0LhqLcE=;
  b=cXvCgWGi41bvXqETdbyc1kxD9PVgCQ+iQfH19l1r5j9ySD7m1zisjIR3
   AiOma8TZeqHx15z83lbZfw3zTxa1eNg1Urk+sja/uMd7MLPeoNZ32ikrK
   r4162dT2riB/HlKBEx78HbX1aGw6v3+hUbSuZm5/ZFppLjBWx/bGA7T9l
   I+av3OBAMTD5XQ3bJFvOQ2QXcGmpQlwtS78bdtZWoUr6cXOFjZ3advK4M
   kXXzAxpefQzStc6JZMB6BFDanob4VS3IysIy+3pZWrj7UB692aq4A3t/B
   roXhZa8svHY44iPdp3o64Wf1ED769tAQLllqvEi/pT4+v1ef0BWvCNt7E
   g==;
X-CSE-ConnectionGUID: 7kezPH9WRhGdL3obmlz7aQ==
X-CSE-MsgGUID: PlVhb9ZRRrekN2PAvSiA1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7255536"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7255536"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 17:32:21 -0800
X-CSE-ConnectionGUID: vb/DfxpKRZyDqM9t95vmGw==
X-CSE-MsgGUID: AmZJS6d5QVCOAe+Ljgu1+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19541522"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 24 Dec 2026 17:32:19 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xguAL-00000000271-1dfJ;
	Fri, 25 Dec 2026 01:32:17 +0000
Date: Fri, 25 Dec 2026 02:31:43 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 33/84]
 undefined reference to `spi_mem_compat_dummy_nbytes'
Message-ID: <20261225022158.g00ANrNy-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/miquelraynal/linux-0day.git macronix/upstreaming/spi-mem-cycles
head:   f3ae4ecf33642ae2cfbdf230fab1a66d39f74d44
commit: e9afd83c342cc120318521fb53f182df9b16e17e [33/84] spi: dw-core: Consume dummy cycles directly
config: parisc-randconfig-2000-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225022158.g00ANrNy-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225022158.g00ANrNy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225022158.g00ANrNy-lkp@intel.com/

All errors (new ones prefixed by >>):

   hppa-linux-ld: drivers/spi/spi-dw-core.o: in function `dw_spi_supports_mem_op':
>> (.text+0xc54): undefined reference to `spi_mem_compat_dummy_nbytes'
   hppa-linux-ld: drivers/spi/spi-dw-core.o: in function `dw_spi_supports_enh_mem_op':
>> (.text+0x1434): undefined reference to `spi_mem_op_is_dtr'
   hppa-linux-ld: drivers/spi/spi-dw-core.o: in function `dw_spi_exec_mem_op':
   (.text+0x2a7c): undefined reference to `spi_mem_compat_dummy_nbytes'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
