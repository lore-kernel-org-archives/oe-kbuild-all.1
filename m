Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540984;
	b=i03aejZt0KyR0Al1bDrb/j+q3sps60Hdnf7vWZ1uJwTTJOTmmcmtUY5+1/wnwG5C5xgc
	 9bW0oZaV8LyVh8gFEfOIBCXB6nRDa007CoifH+BiNDQUSMmlOJcKQPlj4IPYdEEM7del8
	 jHFRF7N412ai2ML3TxmPiMjIDxBK5pY6dYUZr4s2dFrefMQL4Ykjo8I7+I1VN6ZmWiiFE
	 4f7zGFQfKhMiauvhCYT0jQg3duxbONtUNz/DgmVJ9j1lvQeOPYPLIPy1QZjAHpaETJnpQ
	 bsHQq68MKciWU+MBKnU1FRaSgpMcAllpH/jjWJuhzsLrEV2dmIhdR1KeHOsyKXFyuwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540984;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=6/v4pe41wWZfZ1squQZidsXl9QxkNsliBREMC50E6Z8=;
	b=qft+pfbQ3qNd2Dyd1Z+wYP+VmEirGGxVgIbRteTkfuonqoRLGSGSysAVRg2XsPrJXqFF
	 4o63RORkueWc4lPPpYjRec8+GjMtEx2chKQYCG9QOkqf9qzvIi3Ky2De/Gv9CF8ekGKMS
	 9aqWXQHi9U82W9aUvnQZvormSlWT+Wjew2U//7K58NVTlr+A4JFim5WKl3UD43wjVGzQq
	 m7FgbkGdcTfcn//kckwxp6WYnJrCOjeKtGe9ls4in87L5o8FQxdaTGS7UVF1EUPHhOLcE
	 fRR7oPW6db6G6MBzma5+CLYN45pjYuwjEqDlR2Haq4qCWleJJveub+yRQ9jbYWVEVvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=etEErcYR;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B820606A693
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 10:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B820606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=etEErcYR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=6/v4pe41wWZfZ1squQZidsXl9QxkNsliBREMC50E6Z8=;
  b=etEErcYRerVe2pUTF3Gsb+NUk5D+tQtUNf4x2UfD1mvBMuQwgBNAaBhC
   FDe01geXrIo6ulNKvUetm7oec8zrO6ueXTxQd+s3hkgtpDQTPo6gAVETx
   56rokTswDIEdhFeIOU4Vo3D2PugKGGOLQ9oJ0JkxStHeoEUmPEiCKxTIN
   0=;
X-CSE-ConnectionGUID: Iwp+splHTLWBA6KNMFdLDA==
X-CSE-MsgGUID: Gu5SkfY5TpWBUPRUkXmTkw==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="312166039"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:43:01 +0100
Date: Tue, 29 Dec 2026 11:43:01 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: K Prateek Nayak <kprateek.nayak@amd.com>
cc: "Mario Limonciello (AMD)" <superm1@kernel.org>, 
    linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/cpufreq/amd-pstate.c:1710:1-20: amd_pstate_change_driver_mode()
 asserts &amd_pstate_driver_lock is held but lacks __must_hold(&amd_pstate_driver_lock)
 or __must_hold_shared(&amd_pstate_driver_lock) (fwd)
Message-ID: <d6aabb3a-8d49-64bf-90de-2a16913637c@inria.fr>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold lets clang check callsites.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 10:46:47 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/cpufreq/amd-pstate.c:1710:1-20: amd_pstate_change_driver_mode()
     asserts &amd_pstate_driver_lock is held but lacks
    __must_hold(&amd_pstate_driver_lock) or
    __must_hold_shared(&amd_pstate_driver_lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: K Prateek Nayak <kprateek.nayak@amd.com>
CC: "Mario Limonciello (AMD)" <superm1@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 9228169d2ae055ed09a163887fc59a710a5eb73b cpufreq/amd-pstate: Grab "amd_pstate_driver_lock" when toggling dynamic_epp
date:   8 months ago
:::::: branch date: 16 hours ago
:::::: commit date: 8 months ago
config: i386-randconfig-2104-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229104207.4a40HmCI-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9228169d2ae0 ("cpufreq/amd-pstate: Grab "amd_pstate_driver_lock" when toggling dynamic_epp")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229104207.4a40HmCI-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/cpufreq/amd-pstate.c:1710:1-20: amd_pstate_change_driver_mode() asserts &amd_pstate_driver_lock is held but lacks __must_hold(&amd_pstate_driver_lock) or __must_hold_shared(&amd_pstate_driver_lock)

vim +1710 drivers/cpufreq/amd-pstate.c

abd61c08ef349a Perry Yuan      2023-01-31  1705
3ca7bc818d8ccf Wyes Karny      2023-03-07  1706  static int amd_pstate_change_driver_mode(int mode)
3ca7bc818d8ccf Wyes Karny      2023-03-07  1707  {
3ca7bc818d8ccf Wyes Karny      2023-03-07  1708  	int ret;
3ca7bc818d8ccf Wyes Karny      2023-03-07  1709
9228169d2ae055 K Prateek Nayak 2026-05-08 @1710  	lockdep_assert_held(&amd_pstate_driver_lock);
9228169d2ae055 K Prateek Nayak 2026-05-08  1711
3ca7bc818d8ccf Wyes Karny      2023-03-07  1712  	ret = amd_pstate_unregister_driver(0);
3ca7bc818d8ccf Wyes Karny      2023-03-07  1713  	if (ret)
abd61c08ef349a Perry Yuan      2023-01-31  1714  		return ret;
3ca7bc818d8ccf Wyes Karny      2023-03-07  1715
3ca7bc818d8ccf Wyes Karny      2023-03-07  1716  	ret = amd_pstate_register_driver(mode);
3ca7bc818d8ccf Wyes Karny      2023-03-07  1717  	if (ret)
3ca7bc818d8ccf Wyes Karny      2023-03-07  1718  		return ret;
3ca7bc818d8ccf Wyes Karny      2023-03-07  1719
3ca7bc818d8ccf Wyes Karny      2023-03-07  1720  	return 0;
3ca7bc818d8ccf Wyes Karny      2023-03-07  1721  }
3ca7bc818d8ccf Wyes Karny      2023-03-07  1722

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
