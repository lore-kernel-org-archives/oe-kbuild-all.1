Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556478;
	b=lL9CsiOup48a5tRiRMaIas6SvnpioLgfx15sp9JELf4Z1P0Hy8AWdR+sgazk2PFe8sGr
	 oDZ+7cekmBeT6lo0+Z4PCNz5F/hKUfbaPtQeehw5/rFU5fyduR5E15I7Us95Q23zZWMr5
	 J9fe3UFw5M7/vtlg0LA0G5wl9tFCWag39xZcYw9uk2Cw50M6LXcFuZRpuzMY0O1MSYlAE
	 mUPTgOXN8H8bYu+veGpvvcJf183ZVnsbLbRC1cJVay47e60b0ADDtA8zb1btgNsR21B/e
	 WSkLYfRn4xYKzSCYL304VXpbJdcmEpJ34MMmwjDdsFFtGQjtrii0UA6OsUMf/Zi2UsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556478;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UFyGJSwLzjMyM4T/XgHHLPSQNmn2UEgLpM4oh37/3OE=;
	b=3Q0BCoS6Az8iVlJuRlThn8/6TCzAH6w+Qh6QhjFvmQtuOk6yO6sBZT4YfRUpTMF0LefD
	 YfnSvjqADtUDkhZtqE2hYa8abeCd6XaozIWLrKjoYi9fhbEN91L6YOUHjqxvKHv6eAbqE
	 jpNaENtfO/EDFd4POmIEYs2Nt+CWAyPrRiOhWemHv5rE8dIfNbCttPTJ5ovXMF3ZxBiRj
	 NQGL5JXyNl9R1djkC6rvUD5ABKfd92SLkb/gdIDko09hMls6q+lr+Pe/pqTYl9duXMwi1
	 iJftImA/EPzLbfzuwrWCekyCVYe+D+ltbOVPkKFvNikQt4zHSolYqpSeKK9i8mxUxwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lHP8rJ5D;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3DC5606A685
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3DC5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lHP8rJ5D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556478; x=1828092478;
  h=date:from:to:cc:subject:message-id;
  bh=UFyGJSwLzjMyM4T/XgHHLPSQNmn2UEgLpM4oh37/3OE=;
  b=lHP8rJ5D7ydwFinBEB3HijGIjIO8MYE2zTjwAaURE5cAu9HC0gx4f0vu
   xCY8c4VkOFDBXvOBChe/UTu0dn6lx2HuTEvbf/OfVzY1q01iavvgt2SEq
   J5WkVadY7qUqgDnj/gwZQx3QN4RonOQ1TfMFoyC64hFRDP8VrngUBdWma
   uGsd9Wbps7D0OQqiBFsls6bQoiagPXJooAOzWn/pWiddZZBqaMbS4Cptm
   /MxFjLPU00I7m+sfyx7woKSFH/JefDUih+bX3wVaVCyoqNAX/K8KFvmNB
   mkyDBjTuYsK2pp1HS2Ge4Uh4kiBzLObkCbOUp43jQCgQXfdH9QQmw1lJY
   g==;
X-CSE-ConnectionGUID: 0IoUeSdJQniHjyRRkhXsFA==
X-CSE-MsgGUID: zpoM8zafQESZuUi4qCdEZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498646"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498646"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: iBIx2qX5TbO4cv3wcdSdKA==
X-CSE-MsgGUID: yqdp6ZR8T7SnkHmxVMfSxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804008"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPH-000000004uA-1l9p;
	Sun, 06 Dec 2026 11:27:51 +0000
Date: Sun, 06 Dec 2026 12:27:07 +0100
From: kernel test robot <lkp@intel.com>
To: Yury Norov <ynorov@nvidia.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Subject: include/linux/bitfield-fix-width.h:74:20: sparse: sparse:
 cast truncates bits from constant value (ffff7fff becomes 7fff)
Message-ID: <20261204073439.77saRYK1-lkp@intel.com>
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
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 1c88ceb09d5e5506456a625043bc9b35ce86fc41 bitfield: get rid of __MAKE_OP machinery
date:   2 months ago
config: powerpc-randconfig-r2304-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204073439.77saRYK1-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 3fe59a78409f353df4e03a79095b0cd4f155135b)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204073439.77saRYK1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1c88ceb09d5e ("bitfield: get rid of __MAKE_OP machinery")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204073439.77saRYK1-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/net/wireless/realtek/rtw89/fw.c:1142:15: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/realtek/rtw89/fw.c:1142:15: sparse:   also defined here
   drivers/net/wireless/realtek/rtw89/fw.c:1147:16: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/realtek/rtw89/fw.c:1147:16: sparse:   also defined here
   drivers/net/wireless/realtek/rtw89/fw.c:1191:36: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/realtek/rtw89/fw.c:1191:36: sparse:   also defined here
   drivers/net/wireless/realtek/rtw89/fw.c:1256:31: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/realtek/rtw89/fw.c:1256:31: sparse:   also defined here
   drivers/net/wireless/realtek/rtw89/fw.c:1305:33: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/realtek/rtw89/fw.c:1305:33: sparse:   also defined here
   drivers/net/wireless/realtek/rtw89/fw.c:2177:21: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/realtek/rtw89/fw.c:2177:21: sparse:   also defined here
   drivers/net/wireless/realtek/rtw89/fw.c:3035:16: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/realtek/rtw89/fw.c:3035:16: sparse:   also defined here
   drivers/net/wireless/realtek/rtw89/fw.c: note: in included file (through include/linux/bitfield.h, drivers/net/wireless/realtek/rtw89/core.h, drivers/net/wireless/realtek/rtw89/cam.h):
>> include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff7fff becomes 7fff)
   include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff0000 becomes 0)
   include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff0000 becomes 0)
   include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff0000 becomes 0)
   include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff0000 becomes 0)
>> include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff7fff becomes 7fff)
   include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff0000 becomes 0)
   include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff0000 becomes 0)
   include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff0000 becomes 0)
   include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff0000 becomes 0)
>> include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff7fff becomes 7fff)
   drivers/net/wireless/realtek/rtw89/fw.c:9397:24: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/realtek/rtw89/fw.c:9397:24: sparse:   also defined here
   drivers/net/wireless/realtek/rtw89/fw.c:9551:24: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/realtek/rtw89/fw.c:9551:24: sparse:   also defined here
   drivers/net/wireless/realtek/rtw89/fw.c:9847:27: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/realtek/rtw89/fw.c:9847:27: sparse:   also defined here
   drivers/net/wireless/realtek/rtw89/fw.c:9887:15: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/realtek/rtw89/fw.c:9887:15: sparse:   also defined here
   drivers/net/wireless/realtek/rtw89/fw.c:9933:27: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/realtek/rtw89/fw.c:9933:27: sparse:   also defined here
   drivers/net/wireless/realtek/rtw89/fw.c:10065:27: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/realtek/rtw89/fw.c:10065:27: sparse:   also defined here
   drivers/net/wireless/realtek/rtw89/fw.c:10127:27: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/realtek/rtw89/fw.c:10127:27: sparse:   also defined here

vim +74 include/linux/bitfield-fix-width.h

    70	
    71	static __always_inline
    72	void le16p_replace_bits(__le16 *p, u16 val, u16 field)
    73	{
  > 74		*p = (*p & ~cpu_to_le16(field)) | le16_encode_bits(val, field);
    75	}
    76	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
