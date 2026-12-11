Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012582;
	b=cBNuxVDCt1cIiDBHTGMlLdt5XVbxGq19hK3TawobkFlGKj3HBIAiBZFFKywFzmmKSrvY
	 Z2QlodKXU4uNSD6/nCEsV4laCnB3ll7DeIgOxrZq56Y0+SLHj2mfXBmmzn4PGxnMkvsB8
	 2wMpE7sB+YFgd7pnNCVRaaXc0N5DfChRbBfXDLw9YSnHdBt8ginX2WEdAlWduV+yhNcO+
	 J8DEueIn/q0n8nSP3Aj6tWw1xvJKvzbEx/aew4cbdr8R3g06g3rObYXylzO9oE4PPLGJu
	 TcNbAqgkA3bPdSu3uk4WLQTT0pD3VAVt5cjfkTOo8qd7rGSsm2HcPjBR2Pfbi8k4B+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012582;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ECmjNs5+7wvwVYiz3CZ6er/qqgM+0YmRhYAyQcxrnz0=;
	b=XqwDEzs84LWgtZqSUCI0UHN35O7DMAyOLwcmu4aXCRyZ4J7kfw4q8wCrj3ef+DmlDelC
	 lQdpIl7K7h9or4xxPIC8WGAaTjCrrIgrJthntLyb/uaCS9jo3n5kscBkMDV/jik9Za5xS
	 M89N+jtjx77aCGzFVrBJH+3i6yTyIctpfk6al0TCOS9lcPW5/Lv7Ics7QDCBYOTr0YuOZ
	 rX/Uchf8mR19B7yrxhcVTsUBmVzRQDWaAlYcnaT608l/cwUobnRSWPK6dPl+twCAoSINc
	 b+UTgTMVed4JFIzgk0Mt11FXAAUm3598TJ3bBcnL4awJ0UXzOXxfbXXR7OOrzWmvY8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NogX8VNA;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D02606A325
	for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 18:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D02606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NogX8VNA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797012581; x=1828548581;
  h=date:from:to:cc:subject:message-id;
  bh=ECmjNs5+7wvwVYiz3CZ6er/qqgM+0YmRhYAyQcxrnz0=;
  b=NogX8VNAROMWC4if02dCpjbXDdk9+T8rpzJCTx9nriD5fp6k1kuAUa7a
   InHbbzaZE3qvbtQnyxN+evXiEwbUv5wgdio4Pz4nCCzRRWu111Gf6oTqT
   S+j2yVgxYw/dvuNRCyIXt3p5z2xf5MsNM3W4s+K5uFNaYEmXzgZhrT5dm
   txDLe5tYUyo2pngsYTm3Nq1PVfM0BNE8RThD6pXz6ig7jEPSQm/0H5F1o
   sA2eXvjm5CF2Y8d9RXYPzTtaYzAFKtLH7/2eUrdTuHTsVNZCH5YxPwW6U
   rzctGNpGkw085uJX4lvZsFyd/49HvWO8wtmLsqXDtL5bqbXm+7RJi6ld0
   w==;
X-CSE-ConnectionGUID: 8epcEZepSN+OQgOzOhdbmQ==
X-CSE-MsgGUID: UArWHrhvSay3bWKMWF++xw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6022005"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6022005"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 10:09:40 -0800
X-CSE-ConnectionGUID: vgnEtzbyReuUTTd/n+tvQg==
X-CSE-MsgGUID: 3jgng1qbSpKzG7FX3+Owhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16485964"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 11 Dec 2026 10:09:39 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc53o-00000000AgW-2kwq;
	Fri, 11 Dec 2026 18:09:36 +0000
Date: Sat, 12 Dec 2026 02:08:46 +0800
From: kernel test robot <lkp@intel.com>
To: Ruoyu Wang <ruoyuw560@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Hans Verkuil <hverkuil@kernel.org>
Subject: vmlinux.o: warning: objtool:
 cec_receive_notify.isra.0+0x331: ignoring unreachables due to jump table
 quirk
Message-ID: <20261212015533.EpJViXs4-lkp@intel.com>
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
head:   b3b75d4f18c4fe2f2be3cb718095483d46330808
commit: 1924d0788caa6c66fd320dd4704fae99487fd2c7 media: cec: Serialize exclusive follower delivery
date:   5 months ago
config: x86_64-buildonly-randconfig-1004-20261210 (https://download.01.org/0day-ci/archive/20261212/20261212015533.EpJViXs4-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212015533.EpJViXs4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1924d0788caa ("media: cec: Serialize exclusive follower delivery")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212015533.EpJViXs4-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> vmlinux.o: warning: objtool: cec_receive_notify.isra.0+0x331: ignoring unreachables due to jump table quirk

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
