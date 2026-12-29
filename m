Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574289;
	b=ELs8gU2aRgmoam5Nwnhztp5eNYh0dD3PgQnebbX+GkSmPbi97NmmvGT7ojQQsw3e5GWm
	 4Ohh3rPfUakTZDRRlhTYXNyUxQ8SzbeD++warLJET/l8gC1XyyDBQ7IbubjSTPPBptWHB
	 zYuv9LhQviYd3+tqSdthBWOpT3ipPUzTKRCddbSs3ca7MBEYwlVlnYqA4KqEF2li3F2S1
	 gtg9v2k5+CTUPz+7YfkozbF4oVyO2gEPr6Dd/t2gEUFPZ7YotuTSsKqlaZdGVpkiWiLaH
	 teD/xJNmmWCakQfEj1EKdCQxUH5k5XgPfCk9GuYde+LAroy1SXBA20YXp9gXciekDVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574289;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0EHvpvYm3v9zJibX93hU34G9CkTDfUfLVQ0tWMxGCaU=;
	b=5lJfVQfR+h+KIN9U2NpgGpoT1Pwf+yVXJqCX2PbZZnWDQCYwfv4yCdnWyDBXNVyy2JAF
	 t8mQuhbKr6UNbEPxZlqlnYvRjwYtg3agC5j0+Lh1gfVbuoxPZWmP5PG350P0oreyYnyIx
	 kBW5TJKC91DyVNiXJ3ba6lo0LwVE7POzd1Aftji2Qaef7qsKdQaWFQROhgLlPUmT04Zkc
	 3wPI8copIiRNoetxMnsM/xCadDcPEZ507sMB3Vx8keBdhck/v3XDseUdDRlunq0UgnPal
	 f3GuiyKby6lcr43S3rRH92MPMEyAczhD4tXvsYyD+h7DQFQCjE7eilQLeALiVruOK9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mOHeeaq4;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A82606A682
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 19:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A82606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mOHeeaq4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798574289; x=1830110289;
  h=date:from:to:cc:subject:message-id;
  bh=3/v2bSJoWz3Zr6wHFYX3t8Bk7nR+qj2Rf4dl9pYK5y4=;
  b=mOHeeaq4o8SU69yL+vK3UQ2NcBOz2wT8NvZKtLzIrSxyTq6mDGa5lqOu
   FeU0uqZVXfofCwJnRPwNaNt6ItihB6oufPstiFd5+GmMoCLJDb/oBFUzT
   0W6d7h5DrEIyRK/JQljZklEnffdeTEUWVmugCzAaIs4GuATW1OHEYGqLe
   QvhB/L5KTeLghTbtdZNZ0ViQuOmmXZYHIN34v7t9fk50K+MhUd9cHjyS7
   yNHqXy2fqdc+Gdas5+iMh3xLZkuhgpw3Ssg61GgbLXHJkIJAqpGQYe4h6
   Ek/C65Xn6I7UbDMy8VnjgbASKLrSmF08A3SALKpb0JZ8Z0xG81Br2zUg4
   A==;
X-CSE-ConnectionGUID: fIaWdL5JR+OzTX42Eor4oQ==
X-CSE-MsgGUID: iAU9X0HOSZGYboG1lim1LQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="397831"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="397831"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:58:08 -0800
X-CSE-ConnectionGUID: IJ45dQ+JT9yJ7QbwO5s67g==
X-CSE-MsgGUID: iOBHFo39TRShs/Gq1hSG/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="17336844"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 29 Dec 2026 11:58:07 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xidKd-000000004KT-3PFx;
	Tue, 29 Dec 2026 19:58:03 +0000
Date: Tue, 29 Dec 2026 20:58:00 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-main 194/204]
 drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:631:7:
 sparse: sparse: symbol '_osal_fifo_init' was not declared. Should it be
 static?
Message-ID: <20261229205132.3g6D9ftR-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Frank,

First bad commit (maybe != root cause):

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-main
head:   cf4fe46caf95da51aeb8c665d9a845450e0e457c
commit: 8f36cc56dbc5eb3b56c80ef4a65b408c180f2924 [194/204] mt6625l: fixes for 7.4
config: arm-randconfig-r2307-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229205132.3g6D9ftR-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229205132.3g6D9ftR-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229205132.3g6D9ftR-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:631:7: sparse: sparse: symbol '_osal_fifo_init' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:664:7: sparse: sparse: symbol '_osal_fifo_deinit' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:681:7: sparse: sparse: symbol '_osal_fifo_size' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:700:7: sparse: sparse: symbol '_osal_fifo_avail_size' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:719:7: sparse: sparse: symbol '_osal_fifo_len' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:737:7: sparse: sparse: symbol '_osal_fifo_is_empty' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:755:7: sparse: sparse: symbol '_osal_fifo_is_full' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:773:7: sparse: sparse: symbol '_osal_fifo_data_in' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:797:7: sparse: sparse: symbol '_osal_fifo_data_out' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:821:7: sparse: sparse: symbol '_osal_fifo_reset' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:482:20: sparse: sparse: symbol 'osal_wait_for_event_bit_set' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:495:20: sparse: sparse: symbol 'osal_wait_for_event_bit_clr' was not declared. Should it be static?

vim +/_osal_fifo_init +631 drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c

77a8445e2c3cc93 Frank Wunderlich 2026-12-12  481  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12 @482  _osal_inline_ long osal_wait_for_event_bit_set(P_OSAL_EVENT pEvent, unsigned long *pState, UINT32 bitOffset)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  483  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  484  	UINT32 ms = pEvent->timeoutValue;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  485  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  486  	if (ms != 0) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  487  		return wait_event_interruptible_timeout(pEvent->waitQueue, test_bit(bitOffset, pState),
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  488  							msecs_to_jiffies(ms));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  489  	} else {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  490  		return wait_event_interruptible(pEvent->waitQueue, test_bit(bitOffset, pState));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  491  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  492  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  493  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  494  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12 @495  _osal_inline_ long osal_wait_for_event_bit_clr(P_OSAL_EVENT pEvent, unsigned long *pState, UINT32 bitOffset)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  496  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  497  	UINT32 ms = pEvent->timeoutValue;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  498  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  499  	if (ms != 0) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  500  		return wait_event_interruptible_timeout(pEvent->waitQueue, !test_bit(bitOffset, pState),
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  501  							msecs_to_jiffies(ms));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  502  	} else {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  503  		return wait_event_interruptible(pEvent->waitQueue, !test_bit(bitOffset, pState));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  504  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  505  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  506  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  507  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  508  /*
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  509    *bit test and set/clear operations APIs
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  510    *
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  511    *
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  512  */
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  513  #if    OS_BIT_OPS_SUPPORT
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  514  #define osal_bit_op_lock(x)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  515  #define osal_bit_op_unlock(x)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  516  #else
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  517  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  518  _osal_inline_ INT32 osal_bit_op_lock(P_OSAL_UNSLEEPABLE_LOCK pLock)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  519  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  520  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  521  	return 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  522  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  523  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  524  _osal_inline_ INT32 osal_bit_op_unlock(P_OSAL_UNSLEEPABLE_LOCK pLock)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  525  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  526  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  527  	return 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  528  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  529  #endif
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  530  _osal_inline_ INT32 osal_clear_bit(UINT32 bitOffset, P_OSAL_BIT_OP_VAR pData)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  531  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  532  	osal_bit_op_lock(&(pData->opLock));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  533  	clear_bit(bitOffset, &pData->data);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  534  	osal_bit_op_unlock(&(pData->opLock));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  535  	return 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  536  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  537  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  538  _osal_inline_ INT32 osal_set_bit(UINT32 bitOffset, P_OSAL_BIT_OP_VAR pData)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  539  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  540  	osal_bit_op_lock(&(pData->opLock));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  541  	set_bit(bitOffset, &pData->data);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  542  	osal_bit_op_unlock(&(pData->opLock));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  543  	return 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  544  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  545  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  546  _osal_inline_ INT32 osal_test_bit(UINT32 bitOffset, P_OSAL_BIT_OP_VAR pData)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  547  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  548  	UINT32 iRet = 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  549  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  550  	osal_bit_op_lock(&(pData->opLock));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  551  	iRet = test_bit(bitOffset, &pData->data);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  552  	osal_bit_op_unlock(&(pData->opLock));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  553  	return iRet;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  554  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  555  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  556  _osal_inline_ INT32 osal_test_and_clear_bit(UINT32 bitOffset, P_OSAL_BIT_OP_VAR pData)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  557  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  558  	UINT32 iRet = 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  559  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  560  	osal_bit_op_lock(&(pData->opLock));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  561  	iRet = test_and_clear_bit(bitOffset, &pData->data);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  562  	osal_bit_op_unlock(&(pData->opLock));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  563  	return iRet;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  564  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  565  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  566  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  567  _osal_inline_ INT32 osal_test_and_set_bit(UINT32 bitOffset, P_OSAL_BIT_OP_VAR pData)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  568  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  569  	UINT32 iRet = 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  570  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  571  	osal_bit_op_lock(&(pData->opLock));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  572  	iRet = test_and_set_bit(bitOffset, &pData->data);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  573  	osal_bit_op_unlock(&(pData->opLock));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  574  	return iRet;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  575  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  576  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  577  /*
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  578    *tiemr operations APIs
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  579    *create
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  580    *stop
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  581    * modify
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  582    *create
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  583    *delete
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  584    *
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  585  */
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  586  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  587  INT32 osal_timer_create(P_OSAL_TIMER pTimer)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  588  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  589  	struct timer_list *timer = &pTimer->timer;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  590  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  591  	/*init_timer(timer);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  592  	timer->function = pTimer->timeoutHandler;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  593  	timer->data = (unsigned long)pTimer->timeroutHandlerData;*/
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  594  	timer_setup(timer,pTimer->timeoutHandler,0);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  595  	return 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  596  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  597  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  598  INT32 osal_timer_start(P_OSAL_TIMER pTimer, UINT32 ms)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  599  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  600  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  601  	struct timer_list *timer = &pTimer->timer;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  602  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  603  	timer->expires = jiffies + (ms / (1000 / HZ));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  604  	add_timer(timer);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  605  	return 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  606  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  607  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  608  INT32 osal_timer_stop(P_OSAL_TIMER pTimer)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  609  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  610  	struct timer_list *timer = &pTimer->timer;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  611  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  612  	timer_delete(timer);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  613  	return 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  614  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  615  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  616  INT32 osal_timer_stop_sync(P_OSAL_TIMER pTimer)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  617  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  618  	struct timer_list *timer = &pTimer->timer;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  619  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  620  	timer_delete_sync(timer);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  621  	return 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  622  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  623  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  624  INT32 osal_timer_modify(P_OSAL_TIMER pTimer, UINT32 ms)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  625  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  626  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  627  	mod_timer(&pTimer->timer, jiffies + (ms) / (1000 / HZ));
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  628  	return 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  629  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  630  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12 @631  INT32 _osal_fifo_init(OSAL_FIFO *pFifo, UINT8 *buf, UINT32 size)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  632  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  633  	struct kfifo *fifo = NULL;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  634  	INT32 ret = -1;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  635  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  636  	if (!pFifo) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  637  		pr_err("pFifo must be !NULL\n");
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  638  		return -1;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  639  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  640  	if (pFifo->pFifoBody) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  641  		pr_err("pFifo->pFifoBody must be NULL\n");
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  642  		pr_err("pFifo(0x%p), pFifo->pFifoBody(0x%p)\n", pFifo, pFifo->pFifoBody);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  643  		return -1;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  644  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  645  	fifo = kzalloc(sizeof(struct kfifo), GFP_ATOMIC);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  646  	if (!buf) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  647  		/*fifo's buffer is not ready, we allocate automatically */
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  648  		ret = kfifo_alloc(fifo, size, /*GFP_KERNEL */ GFP_ATOMIC);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  649  	} else {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  650  		if (is_power_of_2(size)) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  651  			kfifo_init(fifo, buf, size);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  652  			ret = 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  653  		} else {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  654  			kfifo_free(fifo);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  655  			fifo = NULL;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  656  			ret = -1;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  657  		}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  658  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  659  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  660  	pFifo->pFifoBody = fifo;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  661  	return (ret < 0) ? (-1) : (0);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  662  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  663  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12 @664  INT32 _osal_fifo_deinit(OSAL_FIFO *pFifo)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  665  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  666  	struct kfifo *fifo = NULL;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  667  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  668  	if (!pFifo || !pFifo->pFifoBody) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  669  		pr_err("%s:pFifo = NULL or pFifo->pFifoBody = NULL, error\n", __func__);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  670  		return -1;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  671  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  672  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  673  	fifo = (struct kfifo *)pFifo->pFifoBody;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  674  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  675  	if (fifo)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  676  		kfifo_free(fifo);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  677  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  678  	return 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  679  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  680  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12 @681  INT32 _osal_fifo_size(OSAL_FIFO *pFifo)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  682  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  683  	struct kfifo *fifo = NULL;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  684  	INT32 ret = 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  685  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  686  	if (!pFifo || !pFifo->pFifoBody) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  687  		pr_err("%s:pFifo = NULL or pFifo->pFifoBody = NULL, error\n", __func__);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  688  		return -1;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  689  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  690  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  691  	fifo = (struct kfifo *)pFifo->pFifoBody;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  692  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  693  	if (fifo)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  694  		ret = kfifo_size(fifo);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  695  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  696  	return ret;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  697  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  698  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  699  /*returns unused bytes in fifo*/
77a8445e2c3cc93 Frank Wunderlich 2026-12-12 @700  INT32 _osal_fifo_avail_size(OSAL_FIFO *pFifo)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  701  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  702  	struct kfifo *fifo = NULL;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  703  	INT32 ret = 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  704  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  705  	if (!pFifo || !pFifo->pFifoBody) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  706  		pr_err("%s:pFifo = NULL or pFifo->pFifoBody = NULL, error\n", __func__);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  707  		return -1;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  708  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  709  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  710  	fifo = (struct kfifo *)pFifo->pFifoBody;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  711  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  712  	if (fifo)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  713  		ret = kfifo_avail(fifo);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  714  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  715  	return ret;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  716  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  717  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  718  /*returns used bytes in fifo*/
77a8445e2c3cc93 Frank Wunderlich 2026-12-12 @719  INT32 _osal_fifo_len(OSAL_FIFO *pFifo)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  720  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  721  	struct kfifo *fifo = NULL;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  722  	INT32 ret = 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  723  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  724  	if (!pFifo || !pFifo->pFifoBody) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  725  		pr_err("%s:pFifo = NULL or pFifo->pFifoBody = NULL, error\n", __func__);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  726  		return -1;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  727  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  728  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  729  	fifo = (struct kfifo *)pFifo->pFifoBody;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  730  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  731  	if (fifo)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  732  		ret = kfifo_len(fifo);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  733  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  734  	return ret;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  735  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  736  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12 @737  INT32 _osal_fifo_is_empty(OSAL_FIFO *pFifo)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  738  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  739  	struct kfifo *fifo = NULL;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  740  	INT32 ret = 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  741  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  742  	if (!pFifo || !pFifo->pFifoBody) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  743  		pr_err("%s:pFifo = NULL or pFifo->pFifoBody = NULL, error\n", __func__);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  744  		return -1;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  745  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  746  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  747  	fifo = (struct kfifo *)pFifo->pFifoBody;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  748  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  749  	if (fifo)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  750  		ret = kfifo_is_empty(fifo);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  751  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  752  	return ret;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  753  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  754  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12 @755  INT32 _osal_fifo_is_full(OSAL_FIFO *pFifo)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  756  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  757  	struct kfifo *fifo = NULL;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  758  	INT32 ret = 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  759  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  760  	if (!pFifo || !pFifo->pFifoBody) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  761  		pr_err("%s:pFifo = NULL or pFifo->pFifoBody = NULL, error\n", __func__);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  762  		return -1;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  763  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  764  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  765  	fifo = (struct kfifo *)pFifo->pFifoBody;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  766  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  767  	if (fifo)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  768  		ret = kfifo_is_full(fifo);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  769  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  770  	return ret;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  771  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  772  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12 @773  INT32 _osal_fifo_data_in(OSAL_FIFO *pFifo, const VOID *buf, UINT32 len)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  774  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  775  	struct kfifo *fifo = NULL;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  776  	INT32 ret = 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  777  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  778  	if (!pFifo || !pFifo->pFifoBody) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  779  		pr_err("%s:pFifo = NULL or pFifo->pFifoBody = NULL, error\n", __func__);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  780  		return -1;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  781  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  782  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  783  	fifo = (struct kfifo *)pFifo->pFifoBody;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  784  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  785  	if (fifo && buf && (len <= _osal_fifo_avail_size(pFifo))) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  786  		ret = kfifo_in(fifo, buf, len);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  787  	} else {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  788  		pr_err("%s: kfifo_in, error, len = %d, _osal_fifo_avail_size = %d, buf=%p\n",
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  789  		       __func__, len, _osal_fifo_avail_size(pFifo), buf);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  790  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  791  		ret = 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  792  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  793  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  794  	return ret;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  795  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  796  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12 @797  INT32 _osal_fifo_data_out(OSAL_FIFO *pFifo, void *buf, UINT32 len)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  798  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  799  	struct kfifo *fifo = NULL;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  800  	INT32 ret = 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  801  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  802  	if (!pFifo || !pFifo->pFifoBody) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  803  		pr_err("%s:pFifo = NULL or pFifo->pFifoBody = NULL, error\n", __func__);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  804  		return -1;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  805  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  806  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  807  	fifo = (struct kfifo *)pFifo->pFifoBody;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  808  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  809  	if (fifo && buf && (len <= _osal_fifo_len(pFifo))) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  810  		ret = kfifo_out(fifo, buf, len);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  811  	} else {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  812  		pr_err("%s: kfifo_out, error, len = %d, osal_fifo_len = %d, buf=%p\n",
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  813  		       __func__, len, _osal_fifo_len(pFifo), buf);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  814  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  815  		ret = 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  816  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  817  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  818  	return ret;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  819  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  820  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12 @821  INT32 _osal_fifo_reset(OSAL_FIFO *pFifo)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  822  {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  823  	struct kfifo *fifo = NULL;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  824  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  825  	if (!pFifo || !pFifo->pFifoBody) {
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  826  		pr_err("%s:pFifo = NULL or pFifo->pFifoBody = NULL, error\n", __func__);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  827  		return -1;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  828  	}
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  829  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  830  	fifo = (struct kfifo *)pFifo->pFifoBody;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  831  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  832  	if (fifo)
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  833  		kfifo_reset(fifo);
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  834  
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  835  	return 0;
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  836  }
77a8445e2c3cc93 Frank Wunderlich 2026-12-12  837  

:::::: The code at line 631 was first introduced by commit
:::::: 77a8445e2c3cc936f98ea17add14f8a97075d878 mt6625l: add ported consys driver

:::::: TO: Frank Wunderlich <frank-w@public-files.de>
:::::: CC: Frank Wunderlich <frank-w@public-files.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
