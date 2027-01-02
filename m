Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855863;
	b=wufe2T8L3NVEzXpryNt8kMNCJDh4fNqkfL6OrhB2YHNkRDqka9hvzhVPkDqc2tIFV5/Y
	 uEcWkTJ0e1Y89NbCva7zfCtTNPc9InfV97fwqExiQPs2+CMix8dFXPh9+jb/aUA6y+MEt
	 m1syUQkRUTlL2eQVXcVI6LtKA1DPj++NCwjlcDYcVDoOWAltpIdQbP7DfnxYeQ/8zwV6B
	 5f0BBqCGElHcSPLfHo1VWfy6sEW15YS/xM8etV4bQnBiv5b4MjnF3tyvLL7kuN8Rjbmm/
	 CzSA7Gq81tFV5P7vKbs3IEN7fR4CGefL2Svxgg74VVAUGYt2dRhMwfDzz44yctSzRng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855863;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gKrGtpFIJtXRLVq5o2JRb3NSBOOhDlpwr7K79b5e4iw=;
	b=ie4yZ8DO8r8F7/8Yd6pWKMnqvm/Lk4Y8op4WN5sWmecUbbuXZ7AWawifUToP6AAc4FGn
	 LqNg1NQVNvS2q3tt5d2YBPqGMp9qnVaydVqarOLs79MVQtsJpMIgRlKUeyf1/V3hvRjzw
	 VXHu35FCSs6t6xP2TIwwtwh+jc+4xMSKTuOPsNJUVFiDGR4Qe9lsmB55Q5nBHRGrVk0Pb
	 u334X6vY9nbs02L6qr967IfhEQdRBS2bHRCXWjgAPOfaidxtACni322LmKWXxTmJ0X30b
	 cD/sZkBd3qlPtE5PGQ+hWEswCafq86zLz1AD8Rr7N1IBq/xTotPXPtuRt0FpT0tmidw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=grFsKG8Y;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD4D606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 02:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=grFsKG8Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798855862; x=1830391862;
  h=date:from:to:cc:subject:message-id;
  bh=gKrGtpFIJtXRLVq5o2JRb3NSBOOhDlpwr7K79b5e4iw=;
  b=grFsKG8YKtNxwk1VZwYzQ02psuByHBRUeR/NVSTI61pJw8agBVg6RnpB
   AYzwRUuHAlS5nx4ZpUK4UjQ1YGPFEdu/KYRmgJKQPS2Jifme20fUjNTCN
   fCHsMm7qnCbkYDRz1hWNunVC1hOvGTaCSN5jbA3EPNeuoFrtGA6cZWW0b
   bXhaXCWhYW7xmKO3xyAYNVfMkDGCXTeJYKpVWBfW0ViyEnIDwBDfcKafd
   9PlYv9DWcqNC7U9EIjHvaDsak3OUfn66sFKapuWsyOUxeKwj1g4t7t+bP
   dfkPHvSOKI2E813jY+8ckDBWJaXheHCCiU+ZOmoRIGmuq8DOr3s7VIy9s
   g==;
X-CSE-ConnectionGUID: O9DudkxmQKugdSjmaJ00vg==
X-CSE-MsgGUID: x9FdhokWTQORcO545Xtstg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7737117"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7737117"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 18:11:01 -0800
X-CSE-ConnectionGUID: yXzulCNiQW6p2Gb+rsYkJw==
X-CSE-MsgGUID: TnQmzNMnQrK4Yjkg981gpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21649232"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 01 Jan 2027 18:11:00 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjoa9-0000000016Z-1p7c;
	Sat, 02 Jan 2027 02:10:57 +0000
Date: Sat, 02 Jan 2027 03:10:45 +0100
From: kernel test robot <lkp@intel.com>
To: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: drivers/iio/temperature/max30210.c:166:1-20:
 max30210_autoconv_get() asserts &st->lock is held but lacks
 __must_hold(&st->lock) or __must_hold_shared(&st->lock)
Message-ID: <20270102030028.BYdtvKyO-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 748813403868b568b21f92591a47f24e704f1656 iio: temperature: add support for Analog Devices MAX30210
date:   4 weeks ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102030028.BYdtvKyO-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 748813403868 ("iio: temperature: add support for Analog Devices MAX30210")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102030028.BYdtvKyO-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/iio/temperature/max30210.c:166:1-20: max30210_autoconv_get() asserts &st->lock is held but lacks __must_hold(&st->lock) or __must_hold_shared(&st->lock)
>> drivers/iio/temperature/max30210.c:184:1-20: max30210_autoconv_put() asserts &st->lock is held but lacks __must_hold(&st->lock) or __must_hold_shared(&st->lock)

vim +166 drivers/iio/temperature/max30210.c

   160	
   161	/* Keeps the device sampling autonomously while buffer and/or events need it. */
   162	static int max30210_autoconv_get(struct max30210_state *st)
   163	{
   164		int ret;
   165	
 > 166		lockdep_assert_held(&st->lock);
   167	
   168		if (st->autoconv_users == 0) {
   169			ret = regmap_write(st->regmap, MAX30210_TEMP_CONV_REG,
   170					   MAX30210_TEMPCONV_AUTO | MAX30210_TEMPCONV_CONV_T);
   171			if (ret)
   172				return ret;
   173		}
   174	
   175		st->autoconv_users++;
   176	
   177		return 0;
   178	}
   179	
   180	static int max30210_autoconv_put(struct max30210_state *st)
   181	{
   182		int ret = 0;
   183	
 > 184		lockdep_assert_held(&st->lock);
   185	
   186		/*
   187		 * Drop the reference even if the write fails;
   188		 * a later direct read clears AUTO anyway.
   189		 */
   190		if (st->autoconv_users == 1)
   191			ret = regmap_write(st->regmap, MAX30210_TEMP_CONV_REG, 0);
   192		if (st->autoconv_users)
   193			st->autoconv_users--;
   194	
   195		return ret;
   196	}
   197	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
