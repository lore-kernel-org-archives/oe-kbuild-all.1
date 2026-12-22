Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982762;
	b=GBeImo188em2GRABRmLAMzKJLgqkpc2mkELZVoYHVsdOM2ogv2A2rm8wpEgohLUnLQ3G
	 5Mm3Y3eWEUhIw4b2n0hPDU8Fx/Sz7oWm/tLQPHw+ee0Njv0O+KuGZI/7TsxbQlsqQ2Bul
	 td9/AGgIAXPcVjm/zGZbjTgot2tX++Mq/CLeGUsVw7yqlsvvFdxybXB7armWHwY3s4KZ/
	 /3oqM3tKhP8xDFMD8MSpEHtaPIMv/tSVHhH2mV6oeD6jempeBkGLPtTsJfYZSN0z1a3mp
	 0WKNu76pEexatTJid8/3FFlgjMPHsBFCoV0lVlq2oTKJ3jdzdqRD7XX0JOSyIhmJ3pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982762;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=E6IcCpE7ChcXqcnfrZzCdSkc0H520SP+vRF9aW9Pqrk=;
	b=Q1N1pcUM3Iw/Fy1AxUCBOkkP40iqYQwFCK/YBqA0swktBYdbgVtkrrFf6reZA7WTQALV
	 tAW7flapyifbRMxbOG94/bKKU5rg8TUb21YaHcTUFby4Q9N9KRmODrZz2hym02Rjei3S0
	 Z14Eg1Jq+TDHG2UXJ72QlvKgFbcUUJs24z3nqu0D45t572KJqPpE8p65BlGaX0/FvHUsz
	 WX9PbP5ZaEdGyWrfWRYKKId00MmZXWG35aTDcQtwRYrrKPgZ7tjF9aysmWbA+Y5LCGzaw
	 FQzUDo8d88RAj+7YbmxEw0YhpZkMkJ3hZ4QkfBS+JG7+kFcQ21RBgNZbKwljZbJNbGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EaVqwMq9;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13A3606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 23:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EaVqwMq9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797982762; x=1829518762;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=E6IcCpE7ChcXqcnfrZzCdSkc0H520SP+vRF9aW9Pqrk=;
  b=EaVqwMq9LTqpCIacNqgDkOJY4Abf8IhwTAxAQE94qeqcgUIgtpbD9PoE
   nTh1ypMZYYg4o+sc9HqhJznffWwUgWW1gH7D8RTh1DSWCb7ZH5MRFmasg
   XWxuepM3VucOihbw3yWpJzXc2kT0gqbLgZO4sQDF97P5uU7aWQEZGwaFM
   fRcc1jKwgWSGTMpuTawWVsxLLKsp54uke4kFJ82x44M6TkimqpuMnJkRc
   tOGwdvtuYCb9Jl9lvusa8ifqlreI9rFWlsL8BSVPIW4Dq4X25VUYRmcDg
   0Zu/CFzeFaUe2lkG9sz6mtKPoLURReMVrKXu6INvMLLbiV2g4doqVEPCg
   g==;
X-CSE-ConnectionGUID: dFjGx2BQQLezU0nCPZBacA==
X-CSE-MsgGUID: RQOsOk6QRduScgbgruoD/A==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6988631"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6988631"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 15:39:22 -0800
X-CSE-ConnectionGUID: 1D78pehcTVeAwo42t1BejQ==
X-CSE-MsgGUID: wN7Fk51+Tby1Mal3zgk01w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="18922407"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 22 Dec 2026 15:39:20 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xg9Ru-00000000179-27Sl;
	Tue, 22 Dec 2026 23:39:18 +0000
Date: Wed, 23 Dec 2026 00:38:47 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/timekeeping-tz-update 3/9] Warning:
 kernel/time/timekeeping.c:1724 function parameter 'tz' not described in
 'do_settimeofday64_tz'
Message-ID: <20261223003445.6CHVxii1-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/timekeeping-tz-update
head:   687969def56d0277d306f739251040bbd2ecc9e5
commit: c8bcb2096e44252462bc5f5d83ae18c2f4e000cb [3/9] settimeofday syscall
config: arm-randconfig-2200-20261222 (https://download.01.org/0day-ci/archive/20261223/20261223003445.6CHVxii1-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223003445.6CHVxii1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223003445.6CHVxii1-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: kernel/time/timekeeping.c:1724 function parameter 'tz' not described in 'do_settimeofday64_tz'
>> Warning: kernel/time/timekeeping.c:1724 expecting prototype for do_settimeofday64(). Prototype was for do_settimeofday64_tz() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
