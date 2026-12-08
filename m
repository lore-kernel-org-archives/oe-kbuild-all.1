Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759091;
	b=4JXVq+XuuuAtWZH2g+ub0DaWCtIg2dE5jAFsENw6Vsq5wv3wHaoI4DOv+SnOJGVppW+N
	 TO+ZPQOdkKVzCiBjtnz0RmkZt9MFKlyMLnvwDsmgE6R7jviBYAKIAYdTWBbrJLeF6QnL5
	 hIxrWNcf3ryXUMdmNQoHto5YHtHLRmS9BXEw7d0p+OcftlAeoV3DPlxs7nAMEviYRUvAy
	 hA1kbzxuxBoD7IlaUsQhMuFaP7kCdow+qGJUY+wA+ittIbaD4eMMkpQadPSDayyQeUOPc
	 JDEdWsUHRYKSHMeDrp/o15Fjp6NloY3IOTiBo3qw5inZbjZPmTkKaACfWJpjJF1v9dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759091;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=MBkcRUamyl6lKLIRX/LzZziyPYw44BbtlaLOQz203mE=;
	b=apfOjb0osnQcUq3AnBp0H7Ye3UVND4mAvyZnltgPsLXbOntf41fHTtTh4Lj+Pl9z3pAy
	 TGZ2H1em8hKnpoW5GIdWOifN8kQRWGn+YzcnEjHrTRUOGSu71sCWyOzEfEfBAZ+xICn2w
	 hHW3ETRDwNFlyY1R2OFZT8c2tC+hogLNUohY1TR5G6H4B0VqF91clXipUrj+eA5sMbQO+
	 YZKP3HmLLmn4yA2fwv78+dRl+VBolkoLJLLH313ufDGKresk2N4BNxudiyZpdwAXzigwF
	 t7AoNTJHyqrScUKZhCmmqB3SoH9D7zni/BY4j1ngGKAV15NyCuoJHmOCNGAIPpamWSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jUBJcsYJ;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C1D606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 19:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jUBJcsYJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796759090; x=1828295090;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=MBkcRUamyl6lKLIRX/LzZziyPYw44BbtlaLOQz203mE=;
  b=jUBJcsYJUJ+AAsuqz3PwEL2jTOm2Rzu42JnhhPtx3oz5rvAtm9r73fO+
   CgUn4ZL01mSJmodiD7ruJjUEjMq20D5RQA+IPVUQMleNnJMs/IY7SCsB8
   bhI0RJ99fZEWHHYwgVBXaEV6HyiU14hA0yRhu0BaP10VVM4Fs1mIpjygv
   PTauDtG6pOwpmIdQ1KCC5I+B2uI7xZaFQHqn4703GHLD5utcKpZCaPRwr
   v2BVdBRuHmYoFXqL3KwWKaS9d3oDJR3/oeX7eWT+t3c11UvA2B70aypsm
   lAHZj2UJZPfZA7dir2WkargMcDnnMuTHfpUHpMKzCuYnEzdBjtyJSONjm
   w==;
X-CSE-ConnectionGUID: TTpUwG/mQwCNWG/qCFirhA==
X-CSE-MsgGUID: PkUnIEVBTRyoSaqLWZBv4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5593797"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5593797"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 11:44:49 -0800
X-CSE-ConnectionGUID: 20e0m0OrRke6dwWmjSurKg==
X-CSE-MsgGUID: hl67NDEnTli6pYRTYg+VZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15100744"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 08 Dec 2026 11:44:48 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb17F-000000000Y7-2FUZ;
	Tue, 08 Dec 2026 19:44:45 +0000
Date: Tue, 08 Dec 2026 20:44:21 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh?= (Schneider Electric)" <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 15/39] ld.lld:
 error: undefined symbol: tk_aux_capture_mono_conv
Message-ID: <20261208203438.R7UlaERZ-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/auxclock-nanosleep
head:   589895d109b49cfdbab51f7b43557859bb5ba0d0
commit: 933dd3b92d5ba040a0a1efbea9ce72ce8bb0453b [15/39] timekeeping: Add a test for auxiliary to monotonic clock conversions
config: sparc64-randconfig-r2101-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208203438.R7UlaERZ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project b9b8ea93d1f01285c8f56e5ea0f8cf9fe60df900)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208203438.R7UlaERZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208203438.R7UlaERZ-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: tk_aux_capture_mono_conv
   >>> referenced by aux_clock_test.c
   >>>               kernel/time/aux_clock_test.o:(mono_conv) in archive vmlinux.a
--
>> ld.lld: error: undefined symbol: ktime_mono_to_aux
   >>> referenced by aux_clock_test.c
   >>>               kernel/time/aux_clock_test.o:(mono_conv) in archive vmlinux.a
--
>> ld.lld: error: undefined symbol: ktime_aux_to_mono
   >>> referenced by aux_clock_test.c
   >>>               kernel/time/aux_clock_test.o:(mono_conv) in archive vmlinux.a

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
