Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826275;
	b=5maLaa0gASogKiuEvYN5JnnAMoHs8lizWOi5IzlKv9eDyleQ+bx+vNPDFszXWjsSNbz8
	 a66qeVn545hT0CCXaoYvdudGLyr5aF0mGUP7yE/GBrKMkYfLewGTY04l4jU6w+8+oulU9
	 JtljSntnKxN3FzeFpOMJ8hkO+iBXsVMQIbO90OL/0GwCYBuv8rxbHj8E5/Dfu8l7Ncn5R
	 GxPNcidwbgqNJwSSW9ZrhJMH+W+If2FxQmoF03PPcFLCOr2K2GX9pWvADiVfbt5WLmZQF
	 PGuwywSY5iuVwimz6x8/mhh8Gi4stVX11xvQ+0Lv8UnyFGqdGabyOKDWl218IUds2Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826275;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=4H4Q+sEHLCce+D2qo93XzCJiuKYkXmglrIrHzSA1kCA=;
	b=cyhS2Hf3TdtMhmOp1E5Tvfj3VQz9DM962X5q4PxrYJpjRP1qq8mSbZMQFieXS2KBorjh
	 LFOTT2lLFiJesT1m/jJUAcc5pXqUf5WP2KSGZmDrcTcVgIsPsO7vhCx6J5B8r6LlxPwoc
	 MLyzdubEDFK+tTbZ53jZXROgaGnL/0iVE1C61K2xXP3wTVfREc+e2wYJqBh9VCxhZbseu
	 KKSz67Nlh8odUb6GBZNzOBxIctYbDHNy4TqF5Fp/B5urmxSOKZdtGhpkLMyK48ueyx4BZ
	 qCJgZo/iiH8HZJQ6BxH1nUWqhswcR6tU3joDEyRpH9gH0OetwGzZ+uWiJL5++mqQ/Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gupSG+5h;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B517606A683
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 17:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B517606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gupSG+5h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798826273; x=1830362273;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=4H4Q+sEHLCce+D2qo93XzCJiuKYkXmglrIrHzSA1kCA=;
  b=gupSG+5h8DE/Mij3+zM7qfDVq+fyoNuCDnWMsK2x/Mwg82bHSQ2Yz9Zu
   W8uamee14mJKicDStDYu6Wrw470Cz5ZsnyzdfkWJ6a+L9PrKhVE3WKUW/
   ZNKNbcm347qCL+8aolKEtT4gnto9mOd3CymUznwHdf2Spnse+8vWtBFvc
   Kg4Vib4wTd04kOYhmwdFE+zW0ckm2Y9cAwupmar6vvvJ3sCuUn4BillCS
   YXIDcJljOKgqtJB7BlC1hzjAVbqHadD8JvedwPfVFrWwafo/bk//a17iu
   ox2ER7Ex53DlVqbHkIP/MBKzPV5L3nPB2FP4+/lDavlj49hrSIDKrSH0p
   w==;
X-CSE-ConnectionGUID: V5yW0rHeT2+qr37nQv/lMA==
X-CSE-MsgGUID: AdUA3vNeRJmVzvyo1JRatA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7617255"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7617255"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 09:57:52 -0800
X-CSE-ConnectionGUID: PJV+2kADQJOzVyPKiAM9IA==
X-CSE-MsgGUID: uMY3Vz5BQbWuNxcWaBX/EA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21269838"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 01 Jan 2027 09:57:51 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjgsv-000000000zX-0UIg;
	Fri, 01 Jan 2027 17:57:49 +0000
Date: Fri, 01 Jan 2027 18:57:13 +0100
From: kernel test robot <lkp@intel.com>
To: Oleg Keri <okerixx@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Ilpo =?utf-8?Q?J=C3=A4rvinen"?= <ilpo.jarvinen@linux.intel.com>
Subject: 
 drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c:74:1-20:
 slim7x11_ec_command() asserts &ec->lock is held but lacks
 __must_hold(&ec->lock) or __must_hold_shared(&ec->lock)
Message-ID: <20270101185319.GfuKWCTQ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: f6f1e70a9d241d523a8f1f95b0869a25338c9aca platform/arm64: add Lenovo Yoga Slim 7x Gen 11 EC driver
date:   3 months ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101185319.GfuKWCTQ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: f6f1e70a9d24 ("platform/arm64: add Lenovo Yoga Slim 7x Gen 11 EC driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101185319.GfuKWCTQ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c:74:1-20: slim7x11_ec_command() asserts &ec->lock is held but lacks __must_hold(&ec->lock) or __must_hold_shared(&ec->lock)

vim +74 drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c

    67	
    68	static int slim7x11_ec_command(struct slim7x11_ec *ec, u8 cmd, u8 arg0, u8 arg1,
    69				       u8 resp[SLIM7X11_EC_RESP_LEN])
    70	{
    71		u8 req[SLIM7X11_EC_REQ_LEN] = { cmd, arg0, arg1 };
    72		int ret;
    73	
  > 74		lockdep_assert_held(&ec->lock);
    75	
    76		ret = i2c_smbus_write_i2c_block_data(ec->client, SLIM7X11_EC_BLOCK_WRITE, sizeof(req), req);
    77		if (ret < 0)
    78			return ret;
    79	
    80		usleep_range(2000, 3000);
    81	
    82		ret = i2c_smbus_read_i2c_block_data(ec->client, SLIM7X11_EC_BLOCK_READ,
    83						    SLIM7X11_EC_RESP_LEN, resp);
    84		if (ret < 0)
    85			return ret;
    86		if (ret != SLIM7X11_EC_RESP_LEN)
    87			return -EIO;
    88	
    89		return 0;
    90	}
    91	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
