Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661258;
	b=2WLOTtIulr5JTVngUAiFfJMijKqdYe7rE1pB6vnj+BlTvkCVl8kd5rdDXzknE4Y9VYH8
	 rKlMcASFDlKOwv0rd8NTE7uxij2/R7x3t6u27u5V/J+qVuFjXYtg7K5TnLbdA8WedfbmD
	 lGGN0epDQ/T9CRJbNZdczY2Tc9fNXASwkDCroi8TgOzcIg3u/N4Pc1LwFlCaOvZcy0CSv
	 AzmVFOi2i3GyXusIB9wvrvMFGHgxDlulxfN75FdNFcvpIQSM8ptIuVm9lj27WBqtm+afP
	 LeODkR0PeUgtYsvc9pQ+V42Dbl7j7YPDZ+MIVbP5brPbBISclvyCWpdkzNLxJFe0yNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661258;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=d/161XTqwKfWYpZCor/S+8syE+Dr5X+VIflKoQuf7ug=;
	b=wGY3D4IFWm8dj+YiMQyVGVar963Uk632QbDaRBqWvJCn8lbSygVpNJZnBI3ude1W/c52
	 pDE+bhnBtcK73ujjqc64pzP2KRN+Jsa5I9Na+VJDw0uUJglB4+TqTjwY63HkeGeD0qn6S
	 F36CcJKRd/75ulIBk8AlfUJBTzZMInqliNHUFVMtlwhzbP9zj082vbIUa6shr9qOZuuN8
	 L2L9NtbNRzXb8y3IZERbRMtUogq2NaBtF+t3MJgzplJlsu9tbVIYgSlpHNUFfQlBWGHTW
	 seKRFLl7FDVBlZH88xNRVypvbSdQS+K5IpNsFF8lXGmxIo7XA0WP65Rq/6SzB09J7Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LiqRWCfA;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CDD606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 20:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64CDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LiqRWCfA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798661258; x=1830197258;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=d/161XTqwKfWYpZCor/S+8syE+Dr5X+VIflKoQuf7ug=;
  b=LiqRWCfAQz9CL7DdZcePj0yDmNAHOF0LnLl3aMT/6ZsQr2ONlXIQ2QD6
   UaUukXmR6/2H7NJKhsga8DYGKO5MRrovwwAGuvYIylzHwFyg6hP6Grzsf
   hLy6/CgxX1Mhc9340FUODysGSleW+J+1RnSuP2lYTcwwadSv09AewlyN5
   tT/vUU1kka2uOOJi0U+TBhJwM1kX/lbesH2vL9RUME8Rp8gMp2sWbBGw2
   tMhqbk+q2/yDfyyWru8EscYu3oP/3OpkiII34BPeJJEliPGVhBokGnmLY
   KioqZNFt0we7WYeh/nnhNni+ZYp+rgyPNz/vOvdeIZuzq/I2dK3LVK9MV
   w==;
X-CSE-ConnectionGUID: 1GlKJuJ2QkSJ+JfxQ4KqbA==
X-CSE-MsgGUID: NnPwm6k5QXa7uHV6QWfZ+w==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7587321"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7587321"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 12:02:32 -0800
X-CSE-ConnectionGUID: YUEygLXeT5K4JxyVyFJyGA==
X-CSE-MsgGUID: xp5cIcOlQPaAFW29WioRSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21053542"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 30 Dec 2026 12:02:30 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xizsR-0000000002V-1dfb;
	Wed, 30 Dec 2026 20:02:27 +0000
Date: Wed, 30 Dec 2026 21:02:19 +0100
From: kernel test robot <lkp@intel.com>
To: Hui Zhu <hui.zhu@linux.dev>, David Hildenbrand <david@kernel.org>,
	Xu Xin <xu.xin@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Stefan Roesch <shr@devkernel.io>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Hui Zhu <zhuhui@kylinos.cn>
Subject: Re: [PATCH] mm/ksm: use u64 for CPU time accounting in
 scan_time_advisor()
Message-ID: <20261230205359.Ezu1ZvFA-lkp@intel.com>
References: <20261230085430.101682-1-hui.zhu@linux.dev>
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
Content-Disposition: inline
In-Reply-To: <20261230085430.101682-1-hui.zhu@linux.dev>

Hi Hui,

kernel test robot noticed the following build errors:

[auto build test ERROR on akpm-mm/mm-everything]

url:    https://github.com/intel-lab-lkp/linux/commits/Hui-Zhu/mm-ksm-use-u64-for-CPU-time-accounting-in-scan_time_advisor/20261230-165430
base:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-everything
patch link:    https://lore.kernel.org/r/20261230085430.101682-1-hui.zhu%40linux.dev
patch subject: [PATCH] mm/ksm: use u64 for CPU time accounting in scan_time_advisor()
config: i386-randconfig-2105-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230205359.Ezu1ZvFA-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230205359.Ezu1ZvFA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230205359.Ezu1ZvFA-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: mm/ksm.o: in function `scan_time_advisor':
   mm/ksm.c:430:(.text+0x2a90): undefined reference to `__udivdi3'
>> ld: mm/ksm.c:432:(.text+0x2ac2): undefined reference to `__udivdi3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
