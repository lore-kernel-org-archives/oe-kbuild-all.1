Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797677848;
	b=JTNNkm1QDAoPM9RuJ4RfCuwuOIjq9zWODoNIbU4e+AhGGAOP/2MI1+R/Kop4F5/1fzSL
	 xVFu9hE6+H/inTSgp8NFqxLvUacOv8x6Z4+1RyQv8l5I9n5X6x+RS+AKosh5N1b9J49Lj
	 NQZUqZoym1NSFDHBYisIUvW27A2502CYzruz5nMK0+XSZzYtehMAKy8B6Diu896wv9NU+
	 eL2Z++2LX/VGfnvHl705RWKQtWkqwZi9k30vHb2Z3y6mjRlGaqlbRaYgEOs5qjijIqs8n
	 3gIg4P4eD25XfnkUds0SYjfV8KKYQ8zfLVHCtNaWoS0rK4XQb3KjWaGx3ppuBpXKG4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677848;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=5VK+Lk3vBztJKSy3s0Dgx8GmqGU63YGKhLSueTFmky4=;
	b=eOxcbTGdNfZwg83rfmlaXiu6If/banzNeoKrRUD2yEMos8It5viAlkIT5h/AAbx+s3Se
	 /g9Q1hQe8iwIx4hpfyovAP/VwUPBhqHwK6NXGWWwA4RVIkmINm0kal1oOHl4umljJF5TT
	 aChnlvxyRiYRdswPL4K/JuscslXOl5QVIcLDSz06fFU3ns6pYCgmfL5wqah/dLj+UQNLW
	 9h/6EVDn1kqai6cnuO0hdVk2G8W7oNbzBfB4QffXz1xb23vjdSeBK0FcCvA6y+7BvVFYK
	 /c/2qEs8VZCF+0m5tIiLGDbhmbF95y87xaM5ItOl4zCabmDjmcoicoEXTMDT5poc9MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kA9WNgK6;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E74606A32F
	for <oe-kbuild-all@lists.linux.dev>; Sat, 19 Dec 2026 10:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E74606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kA9WNgK6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797677847; x=1829213847;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=A9cFn9Ptjol8j88mVWjnpbOsvazshHGjels5oTRppBE=;
  b=kA9WNgK62X6J+WurYnH74euzuMPGah6e7u+R7AViaKibR3ccoUGR20hr
   PYmo/kjk6/uzJo/yYORj8++cJfrvanutHRAPydDpLTsoAwLy8zf2VOYFq
   qf9o/fOYq8TM09lZw2a5AZALkvNgRwx043gCS9IAkrarWQSPQ5OHkpcjt
   Hdkbh1m2ZAlVLiOEVT1DT97Hh58n3w1mUBMrP/9Cx+fvtlsflQ4XDD8oV
   ljkCa7iIkqYzHDFSr/UlJYDuIFGF17DjB7vmPMNwYojZrKr0mrFy7wEk3
   wb7gtBv4Cc3KSVDBbgVTFLP91nbI3CaRCbLdIfH/rzE3u36PWF+1AjAAl
   Q==;
X-CSE-ConnectionGUID: vjJH+MXETa2COPL6oBlXqA==
X-CSE-MsgGUID: gUbb+7fjRTeIRF+Wvc8mQA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="892416"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="892416"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 02:57:26 -0800
X-CSE-ConnectionGUID: BK9M3TxiRpSpw9entJRSnw==
X-CSE-MsgGUID: yE6qirLNRXqfJBtv3X/q0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18378515"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 19 Dec 2026 02:57:24 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xes7t-000000004wT-2dq0;
	Sat, 19 Dec 2026 10:57:21 +0000
Date: Sat, 19 Dec 2026 11:57:12 +0100
From: kernel test robot <lkp@intel.com>
To: Haoli Zhang <26031212468@stu.xidian.edu.cn>, yukuai@fygo.io,
	axboe@kernel.dk
Cc: oe-kbuild-all@lists.linux.dev, linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+1aa50774379f0420d8f9@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn, byu@xidian.edu.cn
Subject: Re: [PATCH v2] block, bfq: hold queue refs while updating insert
 stats
Message-ID: <20261219114657.uwKs5hLj-lkp@intel.com>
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
[also build test ERROR on linus/master v7.4-rc7 next-20261218]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Haoli-Zhang/block-bfq-hold-queue-refs-while-updating-insert-stats/20261218-014955
base:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git for-next
patch link:    https://lore.kernel.org/r/20261217174955.580554-1-26031212468%40stu.xidian.edu.cn
patch subject: [PATCH v2] block, bfq: hold queue refs while updating insert stats
config: powerpc64-randconfig-r2109-20261218 (https://download.01.org/0day-ci/archive/20261219/20261219114657.uwKs5hLj-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219114657.uwKs5hLj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219114657.uwKs5hLj-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: block/bfq.ko: symbol '.blk_queue_exit' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
