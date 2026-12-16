Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458724;
	b=lyvmduvnTmR0U1znUwyUSDaXfDhGCQOb5R4K33arKyO3P7dvbV05peaCevdKQkhXtklA
	 dLOCPWLxVVlBNbGxGmNuPMD5X+A6ZL0ARhG9MIJq6ixc/Yo4h5uXLFAJ+GIR/8nZxrPNC
	 xfEnw94To9YKYz7RsKqCHdS/+G5N0XmqKhPgppiQSQRkggCSecJO4XzR6HksGZuGFCBrH
	 ND8L0yTNf7mePiMZrQyvKnULI7NGl3sYLQWERnIoKRs9OgDC3RQRptD3qFGr6M/+XQnCh
	 2aD8q8kku1WPJN8hQ+MYQpgjsuW6b9yjHdSwOIXO2B4nOzWkgMcffAdw+up5dlLtgBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458724;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TlYdrOTbY5H5NEz0Atwq1WAEsCuSVNLag9Xgzw9ov4g=;
	b=YVKZXnGTN3pmSh9MV39ymaTlUonoZM4CAWJ4kc5MHvj6M69P/9nDDal5rvYWlBH/yCtx
	 C0F7bzyE3b9kZuTJo7YP7g8Kq7s/XvlzZI4zLdVZ1ofDwFHRqh6Hc6hITTWLOB0EB44lB
	 HcPMlOsjYI9T/LiqLq9FtVGfEr2XGgNxpNxLZyJtAVak9i25wjpOaFEyHU6s69Dkdbfjp
	 h5Gpb+EZaQkYv2q2+0GQmr3uO9Ss8/eBL5bcvpfOP9sfrymwPMB1pEIuMUvDtZcfNFbVz
	 WLJ9ocNAiWYbnMD8OBtjtS4tO9EyVufhFsdfM2X3l1Yr1GWq63ytA4vpgW7UKiv9m0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kSi9oLPn;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25CB606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 22:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B25CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kSi9oLPn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458724; x=1828994724;
  h=date:from:to:cc:subject:message-id;
  bh=TlYdrOTbY5H5NEz0Atwq1WAEsCuSVNLag9Xgzw9ov4g=;
  b=kSi9oLPnMZJ3OtGATSTfQfArs0gh7K2gDkagcm2C2JMZ3uNAMYdw1mmK
   zOJfrBdAWTFqwvAJ72Vh93SMlC7goT+IKMj4W76yOjRv6eRkW86wnv0Ne
   hBZyrU/Di3E7Hhj5F9Brb70wBWwvYHrYvzDJ9KGCMWCMnMDwAFEl6RFPb
   bPJmQi5b5o/JXNzuWqBnzmNXFflGxf4Yukkps16yUVmk+GZ5ca9c9dXVH
   0oBE4jx7dNx5LR5gT2923tx/K1ju0Y+LbXl9qy8J9jjHeZLWJHCfXOdDR
   m5Y4J4m4iejxyWLgz3By4BucS9vHEFsl6pkprmvOp+nGLHSSucX2GVX/H
   Q==;
X-CSE-ConnectionGUID: 0zC4CbHOTvSfbArnNnqyvA==
X-CSE-MsgGUID: gA2XedT2SyCWv4TCfUfJXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6482937"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6482937"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:05:24 -0800
X-CSE-ConnectionGUID: B/N5m4saR+enySxw4AboPQ==
X-CSE-MsgGUID: EnWL48QrSy+FcUciYYEy/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17533319"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 16 Dec 2026 14:05:21 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdx7f-000000003tV-0POY;
	Wed, 16 Dec 2026 22:05:19 +0000
Date: Wed, 16 Dec 2026 23:04:55 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-16-2 261/288]
 sound/soc/soc-card.c:1505:3: error: cannot jump from this goto statement to
 its label
Message-ID: <20261216225526.3QuQEiii-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/morimoto/linux sound-cleanup-2026-12-16-2
head:   c97cbcd0278895db76de46684cfd2dffd15ec506
commit: 0b47284de41d85be11cd3f82048365f1e7127b3c [261/288] ASoC: soc-card: use missing soc_card_ret()
config: x86_64-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216225526.3QuQEiii-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216225526.3QuQEiii-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216225526.3QuQEiii-lkp@intel.com/

All errors (new ones prefixed by >>):

>> sound/soc/soc-card.c:1505:3: error: cannot jump from this goto statement to its label
    1505 |                 goto err;
         |                 ^
   sound/soc/soc-card.c:1523:2: note: jump bypasses initialization of variable with __attribute__((cleanup))
    1523 |         guard(mutex)(&client_mutex);
         |         ^
   include/linux/cleanup.h:418:2: note: expanded from macro 'guard'
     418 |         CLASS(_name, __UNIQUE_ID(guard))
         |         ^
   include/linux/cleanup.h:301:3: note: expanded from macro 'CLASS'
     301 |                 class_##_name##_constructor
         |                 ^
   <scratch space>:73:1: note: expanded from here
      73 | class_mutex_constructor
         | ^
   note: (skipping 3 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/linux/compiler_types.h:16:23: note: expanded from macro '__PASTE'
      16 | #define __PASTE(a, b) ___PASTE(a, b)
         |                       ^
   include/linux/compiler_types.h:15:24: note: expanded from macro '___PASTE'
      15 | #define ___PASTE(a, b) a##b
         |                        ^
   <scratch space>:79:1: note: expanded from here
      79 | __UNIQUE_ID_unlock_432
         | ^
   sound/soc/soc-card.c:1523:2: note: jump bypasses initialization of variable with __attribute__((cleanup))
   include/linux/cleanup.h:418:15: note: expanded from macro 'guard'
     418 |         CLASS(_name, __UNIQUE_ID(guard))
         |                      ^
   include/linux/compiler.h:165:2: note: expanded from macro '__UNIQUE_ID'
     165 |         __PASTE(__UNIQUE_ID_,                                   \
         |         ^
   include/linux/compiler_types.h:16:23: note: expanded from macro '__PASTE'
      16 | #define __PASTE(a, b) ___PASTE(a, b)
         |                       ^
   include/linux/compiler_types.h:15:24: note: expanded from macro '___PASTE'
      15 | #define ___PASTE(a, b) a##b
         |                        ^
   <scratch space>:67:1: note: expanded from here
      67 | __UNIQUE_ID_guard_431
         | ^
   1 error generated.


vim +1505 sound/soc/soc-card.c

  1488	
  1489	int snd_soc_card_register(struct snd_soc_card *card, struct snd_soc_card_driver *driver)
  1490	{
  1491		int ret;
  1492	
  1493		if (!card->name)
  1494			snd_soc_card_set_name(card, driver->default_name);
  1495		if (!card->long_name)
  1496			snd_soc_card_set_long_name(card, driver->default_long_name);
  1497		if (!card->components)
  1498			snd_soc_card_set_components(card, driver->default_components);
  1499	
  1500		card->driver		= driver;
  1501		card->instantiated	= 0;
  1502		card->dapm		= snd_soc_dapm_alloc(card->dev);
  1503		if (!card->dapm) {
  1504			ret = -ENOMEM;
> 1505			goto err;
  1506		}
  1507	
  1508		dev_set_drvdata(card->dev, card);
  1509	
  1510		INIT_LIST_HEAD(&card->widget_list_head);
  1511		INIT_LIST_HEAD(&card->path_list_head);
  1512		INIT_LIST_HEAD(&card->dapm_list_head);
  1513		INIT_LIST_HEAD(&card->dapm_dirty_list_head);
  1514		INIT_LIST_HEAD(&card->aux_list_head);
  1515		INIT_LIST_HEAD(&card->component_list_head);
  1516		INIT_LIST_HEAD(&card->unbound_list);
  1517		INIT_LIST_HEAD(&card->rtd_list_head);
  1518	
  1519		mutex_init(&card->mutex);
  1520		mutex_init(&card->dapm_mutex);
  1521		mutex_init(&card->pcm_mutex);
  1522	
  1523		guard(mutex)(&client_mutex);
  1524	
  1525		ret = snd_soc_card_bind_call(card);
  1526	err:
  1527		return soc_card_ret(card, ret);
  1528	}
  1529	EXPORT_SYMBOL_GPL(snd_soc_card_register);
  1530	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
