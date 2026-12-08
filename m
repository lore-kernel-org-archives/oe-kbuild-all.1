Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765889;
	b=erotaTxhXlKcH71WM+DoYCEM6c9fycTsqKSD4eLiX9AdVnTtmo4wmhL7Svl46a2yaUr2
	 bpB5pWAZpH38xEHtuDsfgz0SiFkeXLwr1UTkD9bhTFqYGhvtj1ovfFR1DGtx9UvN43L+5
	 q5uV7t0q7RL6WyU/mkn/YtyozljBfLjVURSbtMb8AJMyiNy6TGt8qlhEdiA2Tk6N2Xc1d
	 kwlHCyx95ZCcj4Vdzhjge6nx6rBAGjz2BkfObzLNjgSt2h19lhr1Qv3sFrRyJ4WOhMClb
	 6A5ncOxhfJqEOM7gHKQJoMwOZMMs0FOzHuzLkpcMa/FTfB+HGLcmceCY1bDY0trS/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765889;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IwD5guHOhPlkTwI5LmMCZm8r/+vJKov8360VIoLsphs=;
	b=l6oaMK/EAgxfFX73Z+HEM3GFTixDmPBTXcRhrzp5wgLIKE1bI8ikwg0LPZlxS09UBPJj
	 MyUvcLkOY9lyxTndQj8c2etNow3nLZ/ZnHsPoXFoyT5EVQbotorn68N/BYjqA4uFHeAAL
	 AWIMwBDwnUYYeRsVRI9Thzo5zYTABUVYhQpDm4xjsJArP1rsdF9Vz5HEK3/J+YizUG3pm
	 1C+YZFXSTZkb8Cnml1hCCwr4SAUOvHZl+f0SayhXqZ0G8alhXRZ5hrsv+sTBnrO4SL/7U
	 5CagD3O1i/WX3VEauAlx8a9KA7nYFtoF3uA4hUQoExRChXxY4P5nCGdtDDNZrTYX5ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CSOeUb9i;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0554606A32F
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 21:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0554606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CSOeUb9i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796765887; x=1828301887;
  h=date:from:to:cc:subject:message-id;
  bh=IwD5guHOhPlkTwI5LmMCZm8r/+vJKov8360VIoLsphs=;
  b=CSOeUb9ikOO/zbhbgLV6ifUfMwu5CJd8U+Gztem2C3OnITN+ISyZTUNL
   2jedn0LnIiGCKnT7f/k6ivnqwoEPmsQPkzdPqvR/WoMyapa0R028h1Dmy
   WuKLKSsP/f5DVashQt+b7LcbYLrKBkKEkOnXIJY/nAjto2BXPfkNRkwHh
   +E5c9ABCzvOKykwzWxF2eWBsbfM7OR1Oc0k3bx/A8fx58qgLM/vt9Hb2k
   CftlJNWZxR9E4m4ZacT2pFk079XOXviLPc9L3d+FAey7K9/rb+IV7BKi/
   hj9pI34v0W4XtXxQYut3vbHtuPHMKEwN3Lsr7UFxSkHcdoNakFx0aplb3
   A==;
X-CSE-ConnectionGUID: ivFtzUrcRYCvm9YjB5oM+g==
X-CSE-MsgGUID: x2kLifMPS1a6h4R+nJfBsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5637354"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5637354"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:38:07 -0800
X-CSE-ConnectionGUID: BXvZS33yS1iIWFio1YpStQ==
X-CSE-MsgGUID: t3lK8TAtTsuEShqq7klXtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15103043"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 08 Dec 2026 13:38:06 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb2ss-000000000lv-2Ele;
	Tue, 08 Dec 2026 21:38:02 +0000
Date: Tue, 08 Dec 2026 22:37:13 +0100
From: kernel test robot <lkp@intel.com>
To: "Darrick J. Wong" <djwong@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Christoph Hellwig <hch@lst.de>
Subject: hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x40308): cannot
 reach 00001d08_trace_event_buffer_reserve+0, recompile with
 -ffunction-sections
Message-ID: <20261208222818.NR42coXD-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Darrick,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a881f0a88e12fc971c84ea699875540ecc3681e0
commit: 5eb4cb18e445d09f64ef4b7c8fdc3b2296cb0702 xfs: convey metadata health events to the health monitor
date:   11 months ago
config: parisc-randconfig-r2103-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208222818.NR42coXD-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208222818.NR42coXD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5eb4cb18e445 ("xfs: convey metadata health events to the health monitor")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208222818.NR42coXD-lkp@intel.com/

All errors (new ones prefixed by >>):

>> hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x40308): cannot reach 00001d08_trace_event_buffer_reserve+0, recompile with -ffunction-sections
>> hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x40308): cannot handle R_PARISC_PCREL17F for trace_event_buffer_reserve
   hppa-linux-ld: final link failed: bad value

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
