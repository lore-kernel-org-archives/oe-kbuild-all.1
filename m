Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335702;
	b=fNHzoVcJy/pqP3CdgXujXsBTyEmUKsKqsFHX11O9YVaMcCy6MdHlUG5ErPBUn/joAz1b
	 OGH8s5hDoLChnjRWXIfbLgmGhfAS8tLKy5/qFWXkvJQu+TNaejrizMt/V7eboa4wqyBGs
	 UV3K4ZB37Ikb5ELrjI+7jVKJoJq8WiMfAhW8fWxzRfMj8JEVXpQXdFC+iuVf0aW2fNhDM
	 qE/lcFNyDm8WBp3DC7YnX8FIWXJDb2gpL7tVu+64b6iPfjE1OZn9kdFc0R9IbPDewKrAS
	 yc/nF/xYGyN+YWjoxc/TuYLgz7mTRR/9VGxHa5BmrXWPeWMwuCZv3EabVKBnoIeyvTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335702;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HZAMp6v/iApaEN9uIjwJySLqeMPhrOtHOe/sNQMvMF8=;
	b=wtQqt3HFh9zq3GeL/si3GuutkVMhLSzVllogw+UOzMoyF+eDmH8kipV5tiKws948dCYh
	 vbOrKjryvg46j4Gji/hzHXq3wD1chDHuLUWO3S2SO2sIpGSEuiQ8umAXG/I3Cr6MsC6C5
	 Qb3KMl6pTSlw0fomeSG2ug7YEBj1mMoV6DugG33DF6a5LtKCRzWTZWZlkNKyimfzom26q
	 q2oGZyLiFWTi2iijQHCTrINdQ5kel7o6IFp7Du288EBJhxYBt08sEj3aJiPO2DK6qK0l+
	 iCPfRqXyC8JjIBtKTHt6b27Nlht0Ne9QnhknkEXagvOn/nKk7WnmoNcxnDHxhe9bSDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fx69HDuO;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD470606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sun, 27 Dec 2026 01:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD470606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fx69HDuO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798335702; x=1829871702;
  h=date:from:to:cc:subject:message-id;
  bh=HZAMp6v/iApaEN9uIjwJySLqeMPhrOtHOe/sNQMvMF8=;
  b=fx69HDuOe7Sg9bm6YU23GTMqb7knE/24pE//pe0zRfzvR/3I0EcAHUJF
   KkhS3o7kjnCjZWR5/1TNrbWHWVCTar3nnU0dsvEOPIoXDxnjpG49gSA3j
   r7orKWHqicCuFYSk2Vm8HgSc1GwnUUdTOliv21sO7XWp6fwTQX6m4WUkC
   me+cD5sxCLqgTVH5d62HOi8CmcoNsX//LePFFmKjur5G3+cv4ctnOvHbE
   lczh4buWWkbTRb02CGA1ytwIaNVtFiygEGuLIpU18bymFChVDon8luFw7
   WF7iCbmgmZMEKFzomFj1EgiJurJf3/JgCC2NnIFAVzo4y1LZA8ftWNPNQ
   Q==;
X-CSE-ConnectionGUID: j9Ny4xXVRz+s+k6SYQerQA==
X-CSE-MsgGUID: Qq9U1EL5Rl6uoS7dn6c6Ig==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7330251"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="7330251"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 17:41:41 -0800
X-CSE-ConnectionGUID: 9rnU40SaQz6P2trkfBSYgg==
X-CSE-MsgGUID: NZ4VYlK4TPqvCyB+sncovA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="21883652"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 26 Dec 2026 17:41:40 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhdGT-000000003CL-2yI6;
	Sun, 27 Dec 2026 01:41:37 +0000
Date: Sun, 27 Dec 2026 02:41:16 +0100
From: kernel test robot <lkp@intel.com>
To: "Hans-Christian Noren Egtvedt" <egtvedt@samfundet.no>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [egtvedt-avr32:avr32-cleanup 1/2]
 drivers/net/ethernet/cadence/macb_main.c:5386:9: error: use of undeclared
 identifier 'MACB_MII_OFFSET'
Message-ID: <20261227023219.o0sDoktb-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/egtvedt/linux-avr32.git avr32-cleanup
head:   834b02fbd82ebe9c2e65d69f2923ae240677bd2a
commit: 8962ae0431f3d0afe06bc1d821b547019d940707 [1/2] net:cadence: remove bitfields only used by AVR32
config: mips-randconfig-2200-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227023219.o0sDoktb-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261227/20261227023219.o0sDoktb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261227023219.o0sDoktb-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/net/ethernet/cadence/macb_main.c:5386:9: error: use of undeclared identifier 'MACB_MII_OFFSET'
    5386 |         .mii = MACB_BIT(MII),
         |                ^~~~~~~~~~~~~
   drivers/net/ethernet/cadence/macb.h:785:8: note: expanded from macro 'MACB_BIT'
     785 |         (1 << MACB_##name##_OFFSET)
         |               ^~~~~~~~~~~~~~~~~~~~
   <scratch space>:206:1: note: expanded from here
     206 | MACB_MII_OFFSET
         | ^~~~~~~~~~~~~~~
   1 error generated.


vim +/MACB_MII_OFFSET +5386 drivers/net/ethernet/cadence/macb_main.c

9179711ee2f70f3 Kevin Hao    2026-03-10  5384  
cee10a01e286e88 Conor Dooley 2026-03-31  5385  static const struct macb_usrio_config at91_default_usrio = {
cee10a01e286e88 Conor Dooley 2026-03-31 @5386  	.mii = MACB_BIT(MII),
cee10a01e286e88 Conor Dooley 2026-03-31  5387  	.rmii = MACB_BIT(RMII),
cee10a01e286e88 Conor Dooley 2026-03-31  5388  	.rgmii = GEM_BIT(RGMII),
cee10a01e286e88 Conor Dooley 2026-03-31  5389  	.clken = MACB_BIT(CLKEN),
cee10a01e286e88 Conor Dooley 2026-03-31  5390  };
cee10a01e286e88 Conor Dooley 2026-03-31  5391  

:::::: The code at line 5386 was first introduced by commit
:::::: cee10a01e286e88e0949979e91231270ca9fdb8e net: macb: fix use of at91_default_usrio without CONFIG_OF

:::::: TO: Conor Dooley <conor.dooley@microchip.com>
:::::: CC: Jakub Kicinski <kuba@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
