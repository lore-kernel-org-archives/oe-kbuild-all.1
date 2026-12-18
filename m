Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603785;
	b=GrqIbQ0ogYinPFqx3mnblj/qlqUyah1be3Y/8Yp09WM3Cym0sSjDjUQBjBICvRkFE50i
	 JBeR6ktt6oeTVYc39tFalESuCSxMleglytGL1zOVKxzQEwKG3SRCe3whfEunreu6QRt0o
	 Ep/gtFAQuNQYg3/ZoqlL1+yxqXoQJiAT5RZXJc8YQ7clWXUWZWqq1PgAKMuLiL0lOCVCe
	 00q+5bJlkVlQxtntYC7TBcx6ARJB4YowBXGBoqepIOsqwM7clbf/Z1l1GNeRHUKFEQBxd
	 4lOHVasrHerhhYMu1bysj3X02d1+AYC4IyWeI+BGhUkLLwjam18d0OyCsPbOZZUSKog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603785;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nYXmO2SkFJaVF4s6eQpmMKIy2235jwjxVavf4Kjsq6w=;
	b=l+DRLzgp4j6JCVGd7sDRu8mcyc5FX73VdZIC5O3fTLmqiQgqOarqupNzaUZnVlDYdFGQ
	 0bOAQEJtxwXGUdn8dx4ZS/nFDj85nNEbm38bh2rB/SZauolAscVfKzioqOWpV2kBBXQUB
	 Ez2TJxI52vSf+CnWXZP5ITREy/wUFwpN7Dxh6yHn3PEsLZaRBccFGnSW7svMswMSwdN3z
	 WoFrkeam3ITOOK9l7N7oqkE8vLvzWc3uB1F51cxkKOFtslI8f/K/ITAN4qkER1Tq1rnkM
	 3G6U2+Q49opumIMvEoEwFmcMFL2yYVWD7cX3K4xArKgzk/W8dC/0Ro6dGQTNmr1ju7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VrXkyZrW;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AF7606A333
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 14:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28AF7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VrXkyZrW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797603785; x=1829139785;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nYXmO2SkFJaVF4s6eQpmMKIy2235jwjxVavf4Kjsq6w=;
  b=VrXkyZrWN0E67RfCMAm6viaPBwk/K31i5WQTdMlneML/47GWhXjDmRws
   4mPtte6+NUUR5GVA8UiP7SO2SMzdoC/lIher7R2+F6g5xBMF1Xu6Mq64T
   PfLHM9gz5XYdLY9IehJ8csMX9J1Pikg7cNi7e9NxQ5LDcDI8AQS8wyZiw
   CGyaqS88leuoa79l6ynpMYnCZfjjNY8VzY0daF0f+Y0E6KbLGwQ5fzVJT
   0hf29bdun8+qJk0V0veZhnrPy3gyH61Or691yr3hDrtv9gtbDbe7YCKd+
   CxZlHg8cc2OoYGLehOCbEFOreWGJw6eNPvUYYRLOERUwc+T3YFxje8+87
   w==;
X-CSE-ConnectionGUID: dWgXnNPbSUOt2/wGCaL+9g==
X-CSE-MsgGUID: gJy7YVH+Q42D8FsqBjEKTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6769521"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6769521"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:23:04 -0800
X-CSE-ConnectionGUID: Md8CyL22QUOocwZBfqVl2w==
X-CSE-MsgGUID: Z2fyHun8S8aCatjPTgr+Eg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17930844"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 06:23:01 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeYrK-000000004cv-3coo;
	Fri, 18 Dec 2026 14:22:58 +0000
Date: Fri, 18 Dec 2026 15:22:45 +0100
From: kernel test robot <lkp@intel.com>
To: Haoli Zhang <26031212468@stu.xidian.edu.cn>, yukuai@fygo.io,
	axboe@kernel.dk
Cc: oe-kbuild-all@lists.linux.dev, linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+1aa50774379f0420d8f9@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn, byu@xidian.edu.cn
Subject: Re: [PATCH v2] block, bfq: hold queue refs while updating insert
 stats
Message-ID: <20261218151241.tn7FFtYK-lkp@intel.com>
References: <20261217174955.580554-1-26031212468@stu.xidian.edu.cn>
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
In-Reply-To: <20261217174955.580554-1-26031212468@stu.xidian.edu.cn>

Hi Haoli,

kernel test robot noticed the following build errors:

[auto build test ERROR on axboe/for-next]
[also build test ERROR on linus/master v7.4-rc7 next-20261217]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Haoli-Zhang/block-bfq-hold-queue-refs-while-updating-insert-stats/20261218-014955
base:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git for-next
patch link:    https://lore.kernel.org/r/20261217174955.580554-1-26031212468%40stu.xidian.edu.cn
patch subject: [PATCH v2] block, bfq: hold queue refs while updating insert stats
config: sparc-randconfig-2001-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218151241.tn7FFtYK-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218151241.tn7FFtYK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218151241.tn7FFtYK-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: block/bfq.ko: symbol 'blk_queue_exit' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
