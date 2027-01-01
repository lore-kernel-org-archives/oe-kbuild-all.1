Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765294;
	b=r4xbAWTQ5HyYXFxwP9AxMlQO24pnSP0cGLMm+naehEPTWocV6YQ8qqbm7tcLJ1jAwr7V
	 ck9pcggC4hd9TOJiPIKgFrYM14yQd7b3aTYJYXIQFaNSdIBLuv2iu9cyTQrgY+3B2e7bk
	 keeM1/JpEYA7AHnx2DPL/LFEKFfFOVRaO+csyHMMk2k66+tqsf2N02oxNiz/5msczHRfY
	 sRUSjPu8OK1rQUjvuDKHhXP2D8t5/x79lIdJAiyUaEgBjdIKBN7K0EGQvhqp3vxw90VZw
	 d5zXKapYxvVO1Fu6MY4jFWDDPOF0eO1E8AfuVDTSEhO/JwKaWnr/rRaPtkzu6neS24Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765294;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=z28PiE2y7x4UF2EssFYNpB8nS580vYUGVhBBCw9sLCM=;
	b=fY226y94xAvCrwQHStoV3ysVStSxn9kOJzn3X6Rs7LvC4QfdlY/C2BCFckCxo2lZMn/g
	 d45WIQAdnLdXAb6uLIk9g3J49v6nFcOhuUDMHB0AlV6+vDACu+DipJImHkiTc0qGWn/Un
	 ZLRtVghao4dlUkhZCVTW5KEWO4ovTezJHuqzULy+GidTr/BXx6oSDZZGG7y8bT84ql9Cz
	 K9DEz3PM7310i1LG7cW1GcFVTWUOn4s+M5257DEzV3pgvLbTuqtTrL2Ly/wQmkn++rjsU
	 yNsKNEQaxBcd0mkMPbKdrK3T/zu/MQiOZhdC5evpDAGdiaZD2mz9ShdV7QUz2gBWU6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NfLzpa0t;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E070606A686
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 01:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E070606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NfLzpa0t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798765294; x=1830301294;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=z28PiE2y7x4UF2EssFYNpB8nS580vYUGVhBBCw9sLCM=;
  b=NfLzpa0t1tS9yoX2mmMjRz4tnhH5VqUVEoX0QigJef9iudzc5nNwtXOR
   p1Usn12E+3xpDil/sQmQ2oxbbg8B5goYLL5lfCu4MfgLhOy3UGxQwwt+b
   OHw5VxxhrEXab0Gs2C73TmFMEjOKXYCY+F2azZGxJAY+Z09ku/B+vbiYP
   4b3qUwGwOzUv1R9DBMS+jthYxj36Fa3FLUKIWNgyGJGgoQGsCY3xZCqmv
   VfTq5eNx7Voi6TsnWv96EKeZcuYRr2Uas1zEwh6+k7/fHkOP87yFE7vJr
   cyUxWwgv7u8KI7EL9kJd6YksgzKNelKLFklgvztGbpvTGkENSmHQq82bR
   Q==;
X-CSE-ConnectionGUID: ErRqQqsNR1eZ14SSUMKzjg==
X-CSE-MsgGUID: T2ZewRK8RquasNsK6AaHzg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7574340"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7574340"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 17:01:32 -0800
X-CSE-ConnectionGUID: Fa7siY5aQhyxvEDm80utpw==
X-CSE-MsgGUID: WSij0nj8R/Omy67ebcfTbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="17773550"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 31 Dec 2026 17:01:30 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjR1M-000000000jj-1Mc9;
	Fri, 01 Jan 2027 01:01:28 +0000
Date: Fri, 1 Jan 2027 02:01:12 +0100
From: kernel test robot <lkp@intel.com>
To: Cao Kai <ck@hitmux.com>, Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: oe-kbuild-all@lists.linux.dev, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, Cao Kai <ck@hitmux.com>
Subject: Re: [PATCH] nvme: use XArray for namespace lookup in
 nvme_find_get_ns()
Message-ID: <20270101015406.FYQ1mvDR-lkp@intel.com>
References: <20261231093555.468837-1-ck@hitmux.com>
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
In-Reply-To: <20261231093555.468837-1-ck@hitmux.com>

Hi Cao,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

url:    https://github.com/intel-lab-lkp/linux/commits/Cao-Kai/nvme-use-XArray-for-namespace-lookup-in-nvme_find_get_ns/20261231-173554
base:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
patch link:    https://lore.kernel.org/r/20261231093555.468837-1-ck%40hitmux.com
patch subject: [PATCH] nvme: use XArray for namespace lookup in nvme_find_get_ns()
config: x86_64-randconfig-2103-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101015406.FYQ1mvDR-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101015406.FYQ1mvDR-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/nvme/host/core.c:4349:1-20: nvme_ns_add_to_ctrl_list() asserts &ns->ctrl->namespaces_lock is held but lacks __must_hold(&ns->ctrl->namespaces_lock) or __must_hold_shared(&ns->ctrl->namespaces_lock)
>> drivers/nvme/host/core.c:4368:1-20: nvme_ns_del_from_ctrl_list() asserts &ns->ctrl->namespaces_lock is held but lacks __must_hold(&ns->ctrl->namespaces_lock) or __must_hold_shared(&ns->ctrl->namespaces_lock)

vim +4349 drivers/nvme/host/core.c

  4340	
  4341	/*
  4342	 * Add the namespace to the controller XArray and ordered list.
  4343	 */
  4344	static int nvme_ns_add_to_ctrl_list(struct nvme_ns *ns)
  4345	{
  4346		struct nvme_ns *tmp;
  4347		int ret;
  4348	
> 4349		lockdep_assert_held(&ns->ctrl->namespaces_lock);
  4350	
  4351		ret = xa_insert(&ns->ctrl->namespaces_xa, ns->head->ns_id, ns,
  4352				GFP_KERNEL);
  4353		if (ret)
  4354			return ret;
  4355	
  4356		list_for_each_entry_reverse(tmp, &ns->ctrl->namespaces, list) {
  4357			if (tmp->head->ns_id < ns->head->ns_id) {
  4358				list_add_rcu(&ns->list, &tmp->list);
  4359				return 0;
  4360			}
  4361		}
  4362		list_add_rcu(&ns->list, &ns->ctrl->namespaces);
  4363		return 0;
  4364	}
  4365	
  4366	static void nvme_ns_del_from_ctrl_list(struct nvme_ns *ns)
  4367	{
> 4368		lockdep_assert_held(&ns->ctrl->namespaces_lock);
  4369	
  4370		/*
  4371		 * Use pointer-matched xa_cmpxchg() with gfp=0: storing NULL never
  4372		 * allocates, and double removal from nvme_ns_remove() after
  4373		 * nvme_remove_nsid_range() / nvme_remove_namespaces() is a safe no-op
  4374		 * that cannot erase a newer ns reusing the same nsid.
  4375		 */
  4376		xa_cmpxchg(&ns->ctrl->namespaces_xa, ns->head->ns_id, ns, NULL, 0);
  4377		list_del_rcu(&ns->list);
  4378	}
  4379	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
