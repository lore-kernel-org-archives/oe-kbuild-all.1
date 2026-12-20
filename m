Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753783;
	b=PBwWvTyv6bOv08qrKnQWf4RXrAc4kDO4DFSBtscUZB6MSG2TZiQmu14VaUTH+ECjA6Du
	 +l3/9lketVxsGxru7djiDbwsXkGgD919c0/0grdvVwH88sPNxXFjtBEHnzOFAbT0L+s4j
	 MmihmvE2SQLbRtExTE9O2z8Ov+zjLIvYmRRjpQTJ0o26s2KuqzfbYKpIVw5AeyX1/3HG0
	 umsAQ/F7ddeKIxv6lCbzKDBjwKurQoWF1nqlcgiU20QhNQJtmViVIGpciEgRQxrlDgHqx
	 sDA0GLYhYBLVuU7X61BF0zEZIja0d64+7bU3G03xgOwSJoj2mjWJqUMEfF1vnK1AmCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753783;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=KrJZ2LCY4SAFyogcRVinB45VlXAr/n45xN48Y4VT8XY=;
	b=H0BlEhFPN9gGsp3FcqsZFdLHb0mjryHAA200vIW4nVibFImSxXf46UJU9PxWKOV7qoQj
	 yNZ0lqKYrD2qQqCodGMGP1XdJd/2O2FGExn+W4NNXp19yjt9VH9JGG7XblYjBl9vmbpv7
	 8ITOnGAQ5POtQswUQ6FHBU0mKEZdaSFiK57gKxxUvFVwqYNpSkpflIE4Ge8TrhKjhs3jU
	 EMUx5mT00pdYBVUd4Pq4erXcGOYbiKnK4WE8HBi67HHeBi1K+hwpXSs8kNfEcb8JlPwsB
	 isJfuKpeGKlQvBJMpvp9MBh5PiUA6lnMZekIdmHh3x7sthLnzEwlY1wrV1qOAu1/1ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FJVpMcOA;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A66606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sun, 20 Dec 2026 08:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FJVpMcOA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797753782; x=1829289782;
  h=date:from:to:cc:subject:message-id;
  bh=KrJZ2LCY4SAFyogcRVinB45VlXAr/n45xN48Y4VT8XY=;
  b=FJVpMcOAdZROa3GpzFd0e2Wf8wI/05llKWDgB33KH6Xz1KrVqtR9jSt6
   0mBvBB9Q3Hjf9WqrgI5Qkr0RAaz8DmeABoidcmkfNO42ixP1ZUzPfHM/Z
   /+Ctzslb+198dMIpzM6SzNDmSYL2GT4jY84iGXrrJDvDlQb0Wsuc1G65k
   ln6lMEJ85HzULfzb2vqJSRpbxvAqLrUJFLbTFSyNpgCSJzN9piBDySpjc
   yPSro2WXKgMs0XTKtUleILHT8HsNsP+1/7WYCa1VOWaP49ynHZPgXMAV3
   EZQIzg/dOKE6Yu+S/NFqCwdetEK8q6W6kKB6ME8WKLZYrUkYUk3UKDgI7
   w==;
X-CSE-ConnectionGUID: Ysrl7tgxSYWlw0AnF9lVcw==
X-CSE-MsgGUID: UlGE6QZ/QQ617ig0e/iZIg==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6784715"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6784715"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 00:02:56 -0800
X-CSE-ConnectionGUID: uM89Dh3GSji03Lv28s6khw==
X-CSE-MsgGUID: pIONGbXiT02oEWFZg1cpzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18326264"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 20 Dec 2026 00:02:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfBsZ-0000000002N-3RYr;
	Sun, 20 Dec 2026 08:02:51 +0000
Date: Sun, 20 Dec 2026 09:01:53 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12 3/3]
 arch/arm64/kvm/hyp/nvhe/clock.c:38:1: warning: 'patchable_function_entry'
 attribute directive ignored
Message-ID: <20261220085350.GITB8jjS-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Vincent,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android16-6.12
head:   f95350d9befd69a37e0482000cbd75b0aec99835
commit: e77aff67170b3289f944fb39f1e81b2ff8a5e40a [3/3] ANDROID: KVM: arm64: Nop padding for ftrace support in the pKVM hyp
config: arm64-randconfig-2004-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220085350.GITB8jjS-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 7.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220085350.GITB8jjS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261220085350.GITB8jjS-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/arm64/kvm/hyp/nvhe/clock.c:38:1: warning: 'patchable_function_entry' attribute directive ignored [-Wattributes]
    {
    ^


vim +/patchable_function_entry +38 arch/arm64/kvm/hyp/nvhe/clock.c

97c14dba6f9623 Vincent Donnefort 2024-09-11  35  
97c14dba6f9623 Vincent Donnefort 2024-09-11  36  /* Using host provided data. Do not use for anything else than debugging. */
e77aff67170b32 Vincent Donnefort 2024-10-01  37  u64 __attribute__((patchable_function_entry(0, 0))) trace_clock(void)
97c14dba6f9623 Vincent Donnefort 2024-09-11 @38  {

:::::: The code at line 38 was first introduced by commit
:::::: 97c14dba6f96234c7120802f9d727a4ccfd17367 FROMLIST: KVM: arm64: Add clock support in the nVHE hyp

:::::: TO: Vincent Donnefort <vdonnefort@google.com>
:::::: CC: Keir Fraser <keirf@google.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
