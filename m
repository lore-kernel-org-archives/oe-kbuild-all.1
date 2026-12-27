Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337562;
	b=3dMiYtrE/YQhISV5ET+Y9ng4vXA4bu2lk00l2TWQ3u/cFCBL5pPpgGGbCw/4O5PfhHLT
	 9bew6z2Ebh6AI84P6FLCI1vMw+WTZ+MzIGKUDQR1aa87bfZmnRrKj1+OF9RsFtfzzm3LO
	 /2AFfma7J61fl0VCRKkAzLO0ph3hS6CNuRF4NWOo20N7cWeyT1ynwTp2P8NPUSOACNg8G
	 OpKCO0+0Hm6YNf4CeP0IzLqWFeiZ/yXIKwHmFgdz3r42n0zHwN5xZCuNKscZP9oa9wHJf
	 JDg7KIPPXACUX9y/qk4AftNC9btRL7bQUQW0fwWgITTMmluRenE+ZOOLqUA22lNPkjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337562;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=MnlW5dKxUnzksnlY5eTria0BZJYJ3AgUHDZ1Rz8zTgQ=;
	b=OIw0yklnScXgn43G35yeLw9vyx60bUox0W0mXqeatWAzZ2pI8bt3XHlLO9afkyJnxtOh
	 5/1Q9r9BBPO3WsaQfz0LATOlOR/n+ADByiOUMEKv94YtOeswtLnuLdgkefKVvk7dFIC4W
	 GeT5r2IYXEuiaxTgyvYku96bvPW8ix7KNMBtqSz6R+xEfTvfc45nSrqVlxt4dl5xpsIAX
	 jPj5orR7hc6+sPETfzbwEat563iOnBzB9PclQjMSnuuyie9uWzV5QRqYKCJTdvywGA5ME
	 JxcfMphBAjbWP0tUKulu291MV/9GyYRkgvSyhv7nmTm0WVGfRVC7XFxaiUz0UVm/JeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mue4VCAO;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5910E606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sun, 27 Dec 2026 02:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5910E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mue4VCAO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798337563; x=1829873563;
  h=date:from:to:cc:subject:message-id;
  bh=tbfK0CdMkiXHFhKDtpet2etVotSsjIWj2FqnslnUphM=;
  b=Mue4VCAOl21zi0h4ua+j7knZ8/vkEYB8X8y7Jp3gdX8qQ7QjJNk2souT
   fxLwCQsyc7jPRZlt2Re42mhl2THJ/C4RyVnF56+r2tPmaU/FrEBh9yWSu
   JfzLBT3Y2e6vrn9p5SEuqLdamGbWuuucyFBfuMpbP2g2uV4XleVPQgf8K
   8r3aCTO9y0kRyYkinxEs5A/4gQKBLJpnCslYos90uyzFAZ4nWxfTpdnh7
   IEhGMTf8WARj6Sheg1Ma2aZgLKFIvoO4XSW78G/2GNNuSaikHvqMfplq3
   iWeJ5wKrc1k0UkqfzpGnfNRuzGE4xW/aWJQMc2CEzv6koubshR79EK06P
   w==;
X-CSE-ConnectionGUID: o/AkFGlkRLG1SL1v2NduCw==
X-CSE-MsgGUID: 8+oZcLpaTsWwSDZ9/8MOcg==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="298980"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="298980"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 18:12:42 -0800
X-CSE-ConnectionGUID: Y6bNN+ymQ4SY5T/4c/zgBw==
X-CSE-MsgGUID: lxN4biu8RbOWrF9ssi6v2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="19670200"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 26 Dec 2026 18:12:41 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhdkU-000000003D5-1Bcn;
	Sun, 27 Dec 2026 02:12:38 +0000
Date: Sun, 27 Dec 2026 03:12:28 +0100
From: kernel test robot <lkp@intel.com>
To: "Hans-Christian Noren Egtvedt" <egtvedt@samfundet.no>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [egtvedt-avr32:avr32-cleanup 1/2]
 drivers/net/ethernet/cadence/macb.h:785:15: error: 'MACB_MII_OFFSET'
 undeclared here (not in a function); did you mean 'MACB_RMII_OFFSET'?
Message-ID: <20261227030421.JQS64Za9-lkp@intel.com>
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
config: sparc-randconfig-2200-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227030421.JQS64Za9-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261227/20261227030421.JQS64Za9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261227030421.JQS64Za9-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/net/ethernet/cadence/macb_main.c: In function 'gem_get_ethtool_strings':
   drivers/net/ethernet/cadence/macb_main.c:3799:28: warning: variable 'queue' set but not used [-Wunused-but-set-variable=]
    3799 |         struct macb_queue *queue;
         |                            ^~~~~
   In file included from drivers/net/ethernet/cadence/macb_main.c:42:
   drivers/net/ethernet/cadence/macb_main.c: At top level:
>> drivers/net/ethernet/cadence/macb.h:785:15: error: 'MACB_MII_OFFSET' undeclared here (not in a function); did you mean 'MACB_RMII_OFFSET'?
     785 |         (1 << MACB_##name##_OFFSET)
         |               ^~~~~
   drivers/net/ethernet/cadence/macb_main.c:5386:16: note: in expansion of macro 'MACB_BIT'
    5386 |         .mii = MACB_BIT(MII),
         |                ^~~~~~~~


vim +785 drivers/net/ethernet/cadence/macb.h

1629dd4f763cc15 drivers/net/ethernet/cadence/macb.h Rafal Ozieblo      2016-11-16  782  
89e5785fc8a6b9e drivers/net/macb.h                  Haavard Skinnemoen 2006-11-09  783  /* Bit manipulation macros */
89e5785fc8a6b9e drivers/net/macb.h                  Haavard Skinnemoen 2006-11-09  784  #define MACB_BIT(name)					\
89e5785fc8a6b9e drivers/net/macb.h                  Haavard Skinnemoen 2006-11-09 @785  	(1 << MACB_##name##_OFFSET)
89e5785fc8a6b9e drivers/net/macb.h                  Haavard Skinnemoen 2006-11-09  786  #define MACB_BF(name,value)				\
89e5785fc8a6b9e drivers/net/macb.h                  Haavard Skinnemoen 2006-11-09  787  	(((value) & ((1 << MACB_##name##_SIZE) - 1))	\
89e5785fc8a6b9e drivers/net/macb.h                  Haavard Skinnemoen 2006-11-09  788  	 << MACB_##name##_OFFSET)
89e5785fc8a6b9e drivers/net/macb.h                  Haavard Skinnemoen 2006-11-09  789  #define MACB_BFEXT(name,value)\
89e5785fc8a6b9e drivers/net/macb.h                  Haavard Skinnemoen 2006-11-09  790  	(((value) >> MACB_##name##_OFFSET)		\
89e5785fc8a6b9e drivers/net/macb.h                  Haavard Skinnemoen 2006-11-09  791  	 & ((1 << MACB_##name##_SIZE) - 1))
89e5785fc8a6b9e drivers/net/macb.h                  Haavard Skinnemoen 2006-11-09  792  #define MACB_BFINS(name,value,old)			\
89e5785fc8a6b9e drivers/net/macb.h                  Haavard Skinnemoen 2006-11-09  793  	(((old) & ~(((1 << MACB_##name##_SIZE) - 1)	\
89e5785fc8a6b9e drivers/net/macb.h                  Haavard Skinnemoen 2006-11-09  794  		    << MACB_##name##_OFFSET))		\
89e5785fc8a6b9e drivers/net/macb.h                  Haavard Skinnemoen 2006-11-09  795  	 | MACB_BF(name,value))
89e5785fc8a6b9e drivers/net/macb.h                  Haavard Skinnemoen 2006-11-09  796  

:::::: The code at line 785 was first introduced by commit
:::::: 89e5785fc8a6b9eafd37f2318a9a76d479c796be [PATCH] Atmel MACB ethernet driver

:::::: TO: Haavard Skinnemoen <hskinnemoen@atmel.com>
:::::: CC: Jeff Garzik <jeff@garzik.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
