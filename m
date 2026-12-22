Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902461;
	b=hbdTXGlqLxjGHgEtPsawSrAvoXLk/fZ+A38uh0FtqsJ27EowNpSOTpLMAkFTfCoWba7K
	 y503S8wbbhDSIMm6iMxG6/qR/dxiS9tz0GJIpDLGBJ3Njxka5RnxFPRRh8tG1EoSLP4wT
	 GU1NBy2SIvhlqYRrjwON3V1/PM5V86jEZgyIIZBjdQQXELURKm+xbmO0R3RMBtzzmio+q
	 RtxGOAh188l47YjCutS+/uDj5c8g/0cxi25h2hlVD841GlUwhbrtLjM9QFE7Fe/gL/SSU
	 YWBk3D5XOnxQOg+iX8U1RAHzWgRk+AZ4s4D1itWSuiVT3ValQSDUVJBAhigtL23ejcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902461;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=y4NxwmrFSdLTxNj8RWW7YTyXCb9S8ZEgYqWl5ilzXxY=;
	b=drMaYZ186qtqd7Sq3feBK6EM5FdrE+rzk1x9qZ138Te9YmcCsQOowCr6C/OyYogQxhQl
	 aGbLWYmngXuW7uahZNOTdteHC4b+2rDzJgVMOHS6r/+sHIEQyKURrNMqtDZ69I7g7PLjI
	 99edAsOZ5rrx7RVtCg5G+bGzvuW0sKO+dImG5YB53fUlqLm04CyCfVtNjfrLOYnf3gIzc
	 YVh1JFW8LMZIcFfMWmee+tIZ56wP6McpIHvg2qlfQJpdsDPPAhoyhwCT2yKspvrEdOgvp
	 Ddfm1O1Hg/J56fzXM0Kq7YToxbFgCMMS1AWeD5zdAR3edbE0SZMnbFfx8PGL009K7eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bKWCw3Pu;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE198606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 01:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE198606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bKWCw3Pu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797902460; x=1829438460;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=y4NxwmrFSdLTxNj8RWW7YTyXCb9S8ZEgYqWl5ilzXxY=;
  b=bKWCw3PulBvk5AzhHsB6wt0y/Dl2NMXc8VethKNOaLTKOBbao/0e78i3
   6rzdvRxlmMLfVJESPSKfBrD4WCywhCoW72lyUOzhucYw+jV/6LnCUuqIQ
   Zllgd0ArNgdelzsAdiYiWZRzNecRYLB1TmqK5PeU8BLS1tcn1fw3dkjzZ
   FDq51YHSSV/JJTSmIi30Ht351q0/0RO/5AsNSM2DFFoFlksHW+RI/6PlW
   uRA1ZGCtpkn+y85riywCQKku7Y53i66M23vUR0S2ijJVzu0y/b0FhcASD
   I6YXVBV2HsYiON4pqikuOc9OQN2vXKmkOoEoJ0BLXriJlF7sXyT1Xn+yS
   w==;
X-CSE-ConnectionGUID: OwF8IES8SWqeqOAAUqd1Ng==
X-CSE-MsgGUID: l2kzpoXCQN6MnUwxuskjLA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6935431"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6935431"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 17:20:59 -0800
X-CSE-ConnectionGUID: fs0NyZ79Qrq5JSoAGwLXPg==
X-CSE-MsgGUID: 2dcWRFAYRHyCLsLv+2sWZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="10466412"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 21 Dec 2026 17:20:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfoYh-000000000bd-0VpG;
	Tue, 22 Dec 2026 01:20:55 +0000
Date: Tue, 22 Dec 2026 02:20:48 +0100
From: kernel test robot <lkp@intel.com>
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Waiman Long <longman@redhat.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: Re: [PATCH] locking/mutex: remove unused 'pos' parameter in
 __mutex_add_waiter
Message-ID: <20261222021623.TFb33AlB-lkp@intel.com>
References: <SN1PR12MB2528A7B7804A845EE763183CA5592@SN1PR12MB2528.namprd12.prod.outlook.com>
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
In-Reply-To: <SN1PR12MB2528A7B7804A845EE763183CA5592@SN1PR12MB2528.namprd12.prod.outlook.com>

Hi Victor,

kernel test robot noticed the following build errors:

[auto build test ERROR on tip/locking/core]
[also build test ERROR on tip/master arm-perf/for-next/perf linus/master v7.4 next-20261221]
[cannot apply to tip/auto-latest]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Victor-Chernyakin/locking-mutex-remove-unused-pos-parameter-in-__mutex_add_waiter/20261221-122518
base:   tip/locking/core
patch link:    https://lore.kernel.org/r/SN1PR12MB2528A7B7804A845EE763183CA5592%40SN1PR12MB2528.namprd12.prod.outlook.com
patch subject: [PATCH] locking/mutex: remove unused 'pos' parameter in __mutex_add_waiter
config: m68k-m5475evb_defconfig (https://download.01.org/0day-ci/archive/20261222/20261222021623.TFb33AlB-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222021623.TFb33AlB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222021623.TFb33AlB-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/locking/mutex.c:307:
   kernel/locking/ww_mutex.h: In function '__ww_waiter_add':
>> kernel/locking/ww_mutex.h:83:9: error: too many arguments to function '__mutex_add_waiter'; expected 2, have 3
      83 |         __mutex_add_waiter(lock, waiter, pos);
         |         ^~~~~~~~~~~~~~~~~~               ~~~
   kernel/locking/mutex.c:205:1: note: declared here
     205 | __mutex_add_waiter(struct mutex *lock, struct mutex_waiter *waiter)
         | ^~~~~~~~~~~~~~~~~~


vim +/__mutex_add_waiter +83 kernel/locking/ww_mutex.h

23d599eb237740 Peter Zijlstra          2021-08-15  78  
843dac28f90ef8 Peter Zijlstra          2021-08-15  79  static inline void
843dac28f90ef8 Peter Zijlstra          2021-08-15  80  __ww_waiter_add(struct mutex *lock, struct mutex_waiter *waiter, struct mutex_waiter *pos)
5c4326231cde36 Peter Zijlstra          2026-01-20  81  	__must_hold(&lock->wait_lock)
843dac28f90ef8 Peter Zijlstra          2021-08-15  82  {
25500ba7e77ce9 Matthew Wilcox (Oracle  2026-03-05 @83) 	__mutex_add_waiter(lock, waiter, pos);
843dac28f90ef8 Peter Zijlstra          2021-08-15  84  }
843dac28f90ef8 Peter Zijlstra          2021-08-15  85  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
