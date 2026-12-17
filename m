Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547343;
	b=ie5mwGCyQwoyhBVfqQL+xLkIEAKmp4WbP3a7DAYEanM85+EmNekjH0PPN8PjlKu3bLIY
	 EDlRVvQuRVFmDWAhnM/bui23ruZyn8TvS4vXIR2xBmNusno5fiL9RAIIU+VXE2TBLyqPT
	 u5EUl9kPrlQie4EjMGM6b0uHrZfyZ7y/arbpY4kcYnXSXitKu6WPq6NigKK2MaeDlzaDC
	 BPb1ba8lhRBYh4JgvB+8le/ygKWzeU//SLD5QRuJqW9KmvZTiSviM8mPIHc+IBtqvlafp
	 N7jzyxhDSxmA5Llw056aKN0nEKRQbnzp5Z/VaMoZ610Hir/6cT91Ttv2Wj3V9J9WWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547343;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zbuKqx8Ia3TMJbZrUuKik8Xux1KaqTd5S9EgwT7g5x0=;
	b=cgJ60aORBUrK4JrYkF6V9wr24TvAG7qONJE65y0cN6Omldb+74ioq6odYdDWDNLotyuZ
	 oSPis5xLs2g4FEP37V2Aj1fpoSxWoU+74hxZX0N4/zkql5cJeNM0iVSY2b12rseLdY48y
	 ntpaHTO1grrWOXIPzE0vF5gk6jseDw/cyK/AexrCsqKJ0UQuteeWOZtev9FMrE491n7Vo
	 v+P/6bFOtCY/Bbeq2RM0GRXenJbyBw1uuQuJfSEm0wZBzNKtnZoxocx22tUlwPEpu916r
	 xNGnZvRbPhI/lOMuHMEzsz0NGMJMR4nLAOapBBxCsRrbvXHJDP8LAK2/7LWWJtTbAUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="VUF+N/jJ";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D76606A31D
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 22:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VUF+N/jJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797547342; x=1829083342;
  h=date:from:to:cc:subject:message-id;
  bh=zbuKqx8Ia3TMJbZrUuKik8Xux1KaqTd5S9EgwT7g5x0=;
  b=VUF+N/jJQCec27w1lJvkyeNR18lKgZwV59n7OV10A/ugiXXUfMB87hab
   sUlr/kdeZw8uQK7TtaEaXDn+aYHkdXuW+m9SkRw2r9x8jIAxhEkVviQiV
   +nPGSfEGikF2EyQ0r11jD5kQOusgOgkWk9HuFJUfTxvVyDsBmIT+UIL+V
   Mmw6lTHYkahdG5lQL09CUBu1lVPddtcg1ayPNMpRKaMmQ/lXBxJho28xD
   EqRS99aT/goC2QsPzn0+mQCWJ+tLepffRaU5JEJMcUbvJpuKCKdLneYHn
   cN4C1qLqcL0+cxoQw7DWUiiJQs1KnPXmDvLuwdOE4djp4XwwVH6+uZsBF
   Q==;
X-CSE-ConnectionGUID: ZoUk89S4S6KQJ4oK8w0Vmw==
X-CSE-MsgGUID: O5LfD+NuR+2JvsTyaCzv8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6719552"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6719552"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:42:20 -0800
X-CSE-ConnectionGUID: yg5whSJJRbSNwlmgSOcoJg==
X-CSE-MsgGUID: q+RkeauDSBm7T06XT9r/gg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17969990"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 17 Dec 2026 14:42:19 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeKAy-00000000Oef-2aDq;
	Thu, 17 Dec 2026 22:42:16 +0000
Date: Fri, 18 Dec 2026 06:42:11 +0800
From: kernel test robot <lkp@intel.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: oe-kbuild-all@lists.linux.dev, David Woodhouse <dwmw2@infradead.org>
Subject: [dwmw2:xrx200 9/43] drivers/irqchip/irq-lantiq-icu.c:20:10:
 fatal error: asm/time.h: No such file or directory
Message-ID: <20261218063110.ESxgPBn9-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   git://git.infradead.org/users/dwmw2/linux xrx200
head:   7251433f4b38cc75ed4492309f4ccfbd7b582afe
commit: 835ea19349deb8aa470d529262ddbc70e0254f75 [9/43] irqchip: Add a driver for the Lantiq ICU interrupt-controller - WiP
config: nios2-allmodconfig (https://download.01.org/0day-ci/archive/20261218/20261218063110.ESxgPBn9-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218063110.ESxgPBn9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218063110.ESxgPBn9-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/irqchip/irq-lantiq-icu.c:20:10: fatal error: asm/time.h: No such file or directory
      20 | #include <asm/time.h>
         |          ^~~~~~~~~~~~
   compilation terminated.


vim +20 drivers/irqchip/irq-lantiq-icu.c

    19	
  > 20	#include <asm/time.h>
    21	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
