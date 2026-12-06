Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556598;
	b=mMASrUMjTx3VVltIFH2h220jMlZXtxGc+ecFyYUJgOeCR1AIWifWy4zYFgRwnvm9cTzr
	 nhmpjXyIRNDQF8VflpJyhSlUWok3Uj2xOubIM2jXzAfYjTltvLcDMQy8ZXKNy/GZXa3y3
	 0/CcCSCRd+fKmL18m3y8IDGME6xsEdGGV6v1jvC5XWOY9S09VSWY5TEOlW5DgtJvob6BF
	 IyPJsxeg27pNbiIeXMHzpj3Lq8mkzYVaNf68m0cMGpOgyDlIYnrVJOWR795bxLtEY9SnO
	 ea2M3QgIFO9XFZSt7EnWxFGZV/SC7YTyuySl2HhRD5K3tU+1EclbFYcHi4By1XEQmtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=LyEZUhvtHbGSXIR8Yns/hlrWLMVRY5wgKpvaP2f8JhM=;
	b=sDsjBpGG7wlSVJR9kpcwMdlPs4/ZF0qRMlq2ra7n0bxgQVzS41Q5qbLsAibPvep8NSNf
	 Gj/ZU6WRzEarEb5RjSbSyzSaCcNmSngRhqb5Ajjs2rKHCLDJuofLgKIljWTuw3N+JCz/Z
	 iZG82BC/yOir+IKdQNqCQa17FyH3BNPnAkcUnFOXzOXMyyjvoIq9AiXjgz4iuV180zHAT
	 ZLdth4IGO3Km8Dg59MIU6dZXeZTmEBrG/uuD0lgTpK6SE0C00hX6iwYvhi0uLLZjL71qi
	 0jYWSEh2uus7z6Z5cfZcR0IeYKE7YXvXz/xZ/ahU4WEsqFINtbS+iq7LoEDsxNpb7iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YkgGkaqz;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBD6606A322
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDBD6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YkgGkaqz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556598; x=1828092598;
  h=date:from:to:cc:subject:message-id;
  bh=LyEZUhvtHbGSXIR8Yns/hlrWLMVRY5wgKpvaP2f8JhM=;
  b=YkgGkaqz22YX53TwdvR+aD2CnaP0VjfauI6FAoCE7IwLyugT5Vj/tq+2
   zjfoY6Og7UnX8Fip25Twd6m6FB0ufM+lw/dIh1DokzPpUTxOzB4anQVFp
   wGNR53fJZd3VUyQn5d0K50nsdEdMCQaflgS9OIja2C4OJJ6B4laktA4iK
   uQBmryTVlx6DcYlfyA/B0Wr+WHCSDPWmJPL5DdGdfrCp9wZSVbxXKdpdd
   ap0yHhbrNXvteZuVv31bbMENLud2bXnDpWACc8a7P7cbtRN40/fBq0/Sh
   8BWkuxjhs2kJiBG1fH+02BTrdVioX4VmSUSYD0r9In+R4hy0IGBxIXEbC
   A==;
X-CSE-ConnectionGUID: Bh+a6UCtQC6ucV9Jv8s6FQ==
X-CSE-MsgGUID: nsnlL66SRceJrTSKwKWBgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455576"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455576"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: 9i82pqpSQJWrvLP/D2FEtA==
X-CSE-MsgGUID: wx0iOkuHTme7CGEeTOQXtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693618"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARF-000000004y4-3C72;
	Sun, 06 Dec 2026 11:29:53 +0000
Date: Sun, 06 Dec 2026 12:28:54 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12 0/1]
 mm/vma_readahead_boundary.c:64: warning: expecting prototype for What().
 Prototype was for init_vma_readahead_boundary() instead
Message-ID: <20261205123544.joAvCcF0-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Frederick,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android16-6.12
head:   a1937e6fef34d96ccbd14616597e1909310c6bfa
commit: 5922ee2e751845b0716e158317a1dd492c6f7c39 [0/1] ANDROID: add /sys/kernel/mm/vma_readahead_boundary/enabled
config: i386-randconfig-2105-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205123544.joAvCcF0-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205123544.joAvCcF0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205123544.joAvCcF0-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> mm/vma_readahead_boundary.c:64: warning: expecting prototype for What(). Prototype was for init_vma_readahead_boundary() instead


vim +64 mm/vma_readahead_boundary.c

    52	
    53	/**
    54	 * What:          /sys/kernel/mm/vma_readahead_boundary/enabled
    55	 * Date:          April 2026
    56	 * KernelVersion: v6.12+ (GKI kernels)
    57	 * Contact:       Frederick Mayle <fmayle@google.com>
    58	 * Description:   /sys/kernel/mm/vma_readahead_boundary/enabled
    59	 *		  controls whether readahead triggered by mmap accesses will be
    60	 *		  limited to the bounds of the accessed VMA.
    61	 * Users:         n/a
    62	 */
    63	static int __init init_vma_readahead_boundary(void)
  > 64	{

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
