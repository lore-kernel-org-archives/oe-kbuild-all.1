Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050039;
	b=zPClynoDXBnJdtAfiH2j7qexd/3kbxrAn3XCX8w1zdEZbL6V6ybLVXqEUdWtnanQW9MF
	 lZrKLDtsv5euNGyAfMESlR1I919s/dqfBLPssy/4W0Xjla4+geWPpIuixP9dLRmytfrwe
	 7HqdFUwsuIPnmQCyIxxwuJsb07vnPnIf36iMbUvTScolxLl1AmqTrqw8+1PZz3QALk7MC
	 WyLbc7sw/UPtZfo9uY53WtzRFAdZhqRY29qJ4wRpArsR3cJicWJRBWFdAY9nz9fo2JbDd
	 B4+tM65g55BFwsx0rBEaBfPflxNuj3PBcowiNCF4FPhQW/fNjdxvIBXGjiGmCb0W3PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050039;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=VAEfJDeV/EcdpXkYOQcFJSQKVy9zOYApLk44tSRqvR8=;
	b=VfQGgqQEM7k6gC5IDqqhHmbOvx07M4+TMEbrSoChnLD6Zzv6ZmOks8MuCGr8MlY5OTVv
	 SI1IMS2qH6lZM05DTGG5hYsYi8anqJ/KH9cKDBPNVTccbbexCnd3qH6LzHpvIo+KRyhVf
	 9ThVM57D3ymV/w3sekI06Tpcb+dfEgAXX3m6sdIDubHmvG9wA6icRJjkhEPfd1tXVWWKY
	 h/uL41Bd6G2UgOufqWN+UqV9UfgkyUHWPRUDEfkC9m/MaRH5axZDKJOa+7llZ++rERaTU
	 NJY37X9x5ZgWTTeoQ02L4OXRuO4yMBF3Zk2R+SUmG/1hsWW7dK9b79ywFlL8vIgyHkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="gX+/nyKU";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2872606A333
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 18:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2872606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gX+/nyKU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798050039; x=1829586039;
  h=date:from:to:cc:subject:message-id;
  bh=VAEfJDeV/EcdpXkYOQcFJSQKVy9zOYApLk44tSRqvR8=;
  b=gX+/nyKURTObvqegeM0HJnxvJmkMn/ed87BisOokz+AH+EbWmXxwK+pY
   TkQ/GA9lr+ujB4CKEd4ehHv3wO/7am3YVF0vUOilGgorgXXzfVU52mPdB
   pCR4QRyQywQaICVgCH9wzX1fUQ5X+JK/KGMZUs1AtZnJatKbZ2w+haqOC
   rrhZOvd0NKnNQJ438r9rfRwHhdJJ19unAxx6pl8+1c0Z60hBHFm5OybEy
   T7H0ZznImaN1WSzj4OscX/ivW9uAVeLkXOQintksGvxByzbgFFJPw6Y7R
   MLeuvTracdlKND5FSoZ9dja4jSKqwB8d6ITAeK8TNazYp5df46wQ4UgOI
   w==;
X-CSE-ConnectionGUID: XKEauYCWSS+BQxjj0iBj1A==
X-CSE-MsgGUID: Qo9XyQdYStGddrbaqReHZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7079373"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7079373"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 10:20:38 -0800
X-CSE-ConnectionGUID: m1i8YHnSTxaLkdWCL5rRPg==
X-CSE-MsgGUID: bw2IHdmOSl2JlY1iICrGZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19250739"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 23 Dec 2026 10:20:36 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgQwz-000000001QJ-11Ul;
	Wed, 23 Dec 2026 18:20:33 +0000
Date: Wed, 23 Dec 2026 19:20:05 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 1/1] kismet: WARNING: unmet
 direct dependencies detected for I2C_K1 when selected by MFD_SPACEMIT_P1
Message-ID: <20261223191925.87SW8563-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   ed4eb7cd878201429937953707f7c1aa637a8fbc
commit: 6fc5d415c10e98ac1b31dd1d5653443e691cdcff [1/1] mfd: simple-mfd-i2c: Add SpacemiT P1 support
config: i386-kismet-CONFIG_I2C_K1-CONFIG_MFD_SPACEMIT_P1-0-0 (https://download.01.org/0day-ci/archive/20261223/20261223191925.87SW8563-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20261223/20261223191925.87SW8563-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6fc5d415c10e ("mfd: simple-mfd-i2c: Add SpacemiT P1 support")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223191925.87SW8563-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for I2C_K1 when selected by MFD_SPACEMIT_P1
   WARNING: unmet direct dependencies detected for I2C_K1
     Depends on [n]: I2C [=y] && HAS_IOMEM [=y] && (ARCH_SPACEMIT || COMPILE_TEST [=y]) && OF [=n]
     Selected by [y]:
     - MFD_SPACEMIT_P1 [=y] && HAS_IOMEM [=y] && (ARCH_SPACEMIT || COMPILE_TEST [=y]) && I2C [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
