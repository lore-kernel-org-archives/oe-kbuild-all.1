Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038994;
	b=A6H+1KyVyapGcXjEDTwu3yS6eS8K4EXkGjvEYsuOJgG9+5t9yQ5AexmPfGd4wuiA0lVg
	 xG9bAEyZRe97MmPYi48V8Q4ugnMBAy48iiMMTgMvgLV87FqQfmiVre654sJS/jFCHYe8f
	 IHUZ6NisP3K3lKBQPr3qON65h0hwuAsC4kggWWtT+RUdLshVUfm1wxFPaJbImtR0ld8pw
	 DE5wPFRa9Wwhp7xnKL7p+8EebBXMmmWB0AJSI3BYfHpPlz4w2kHHf5ggeraMNGF+TaXbh
	 6cbdGyG6QlD8IyK6/mWfLNzC9CMPD8FZgGQ2+gQm+m1FpunWvmfR14NnrcFJMG0DjvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038994;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4L/mkDimFLYqF0Lvpf5AtoDuZO0sE8yno6urG08i+44=;
	b=3QAVHOEyUzPkpoEB5Ekzqo2afru5ehJm/T6+Ne+X2RwZpOTRxNy/38utWWR0OgEUYFiS
	 saApcFe3ftg0i4D7pZtvCuHE2DKHJteuV6heFWpt6ekIIwp0tIsuXFNKjq6hJSDjFXPku
	 DqtgiFl03jZsX8p6ufTgcdof+2P+T8Ahb23USYt/mKCtS4SJZbgK4k/pBrzE6a73gtYaZ
	 WjzEux9sRoipxFn22twKajx3G0/u8/3N91dD/grh/PtPMTzANNf5upUwx1QR8K/hNT4RR
	 A+u1+Nmg05uECT9ws/7PQlG82RXB4SvbpYbgzik+hyyPKrg11mGaV3ugGkv7nsNnpng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AWJPVz3Q;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517C5606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 15:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AWJPVz3Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798038993; x=1829574993;
  h=date:from:to:cc:subject:message-id;
  bh=4L/mkDimFLYqF0Lvpf5AtoDuZO0sE8yno6urG08i+44=;
  b=AWJPVz3QknkT1RkECKKxUj77PXhilng8t2WRO6UhMrORcycuQGaN9dIC
   W90u+RUuZNg0GiKGO8rN7t6trHT2jmEhMw8Jcr6IbfmGElvptkuBWq4/a
   eBAOSBxJMPcj8tAhfasmYQNqQJhf3ewFA4YtupwvlSlxPo6lRcChPKt6C
   WBlittS/KIIKU307miT7qME6e+c2h5aXBEJ66IKD1z+sT2Nu6jFpuLtmk
   5OlQ8OtiQrK7Bj7y8RDa0x3naSJx76SVnlGeVf5VQ0bKCU9IMyVeapuGA
   LJFR7lamKU7iP41tokXQXnKmzg+kohnY5wVK4pbw4n5OrA3qGqtRMAq0+
   g==;
X-CSE-ConnectionGUID: ANr/KQpRTeCDlecjbZ3KPQ==
X-CSE-MsgGUID: PY44dkQmSc2o5Cl9nxIwwA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7130027"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7130027"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 07:16:32 -0800
X-CSE-ConnectionGUID: 7SGaAjMwRqGcRkuOYrfx1g==
X-CSE-MsgGUID: JLkrDRZ/S0OUhjKuwVxSbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19616909"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 23 Dec 2026 07:16:32 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgO4r-000000001Mf-21Nl;
	Wed, 23 Dec 2026 15:16:29 +0000
Date: Wed, 23 Dec 2026 16:16:02 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android18-7.3 1/1] Warning:
 fs/iomap/iter.c:64 function parameter 'ret' not described in
 'iomap_iter_continue'
Message-ID: <20261223161405.cZrlAr2g-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Joanne,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://android.googlesource.com/kernel/common android18-7.3
head:   0728f378db9f55091010ca4d7960ee8040752a65
commit: 19eb9f6ab5ce1d15c7f5e48ca16804a6d7740084 [1/1] iomap: split iomap_iter() logic into iomap_iter_next()
config: i386-randconfig-r2100-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223161405.cZrlAr2g-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223161405.cZrlAr2g-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 19eb9f6ab5ce ("iomap: split iomap_iter() logic into iomap_iter_next()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223161405.cZrlAr2g-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: fs/iomap/iter.c:64 function parameter 'ret' not described in 'iomap_iter_continue'
>> Warning: fs/iomap/iter.c:64 function parameter 'ret' not described in 'iomap_iter_continue'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
