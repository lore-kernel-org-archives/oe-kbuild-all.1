Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331849;
	b=ouUQMtXc0xh12KnoRaKD9AvOfbNDskT9J0HNuJ3GLA1qmFZCDtc8B54xk26EG3v3x6fa
	 5UovE6vUUXqJzbXnPePi25h0QkksZfBPrYOPyDDZchLK2gF1g9lEJk+7m7rY5Om4WKohN
	 mlXDlMfU5CPCoOv/pdqiAQ+EAWROkXIRBHCrQ6SefasgWkdhrDYxj9+6Kma6g2IeJhaiY
	 x8H6t4/X7ynzZivcGU4K5EqXqK7OsOYluLPAuRnLo98286pJ1cMLxnF6D2L3rAacKQvum
	 UI8lGq2gYXJWJLBx5PI1FP/tpsfIMYF9s4YjC46OzKrTwN63uKj0yYuHIFyWKArnOrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331849;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wFeDpuIuMozsNOiMzIjIm+Ckutvx3CaQf+gSpYTy3Vo=;
	b=aOUbGGHG92ifAzVVXeXUZMntFwD16UrfqxJH/VmWsOC+uBMiDkHhAl44JfzWFp1zkIwX
	 SX7hwSPC3XigYlOb5F1mKttPNA74M5ui868s/ojpZ7YKNQ9HhqIRnuheIzK/BQK8tqc5o
	 tJJE1ppvbjtYL+RrdvzLJILN2WyIRuA2FWCcazEM9uO1rIyr06eIjnnf9Ce5NzxivD9Ay
	 5QhSo2xjda4QqVeHwxoUEJxqUbq6zFWnhAMe2rEoIRJzRBEnudCOxyTh7xwuHOfwzn7aD
	 lIs3XpnoonJfb2NYFjPzkS/ARcI/7J48sZHEpBMRxrsXtTGDT2tXZ5fF87WEPvgC8zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YImXGNlt;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CACB606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 10:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CACB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YImXGNlt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797331850; x=1828867850;
  h=date:from:to:cc:subject:message-id;
  bh=UJH7NlKj6zLIkh6cKE/iGhd9ZZkAnrrvFrxh82dXPe8=;
  b=YImXGNltFW1NC+hikceN4uH8PG4GM8Pqf168ICcQoxBeCwbLxEmBKvvy
   WZHPFJlevbeN5kBGnGs6e9vYAqFBMASmoW15seirS2jIBNoGIj897glEc
   kx325UqIxoz/VPM8KM4IpdA/3hDDPZBIIHKbnljmzUxLA7s4y9E8J3WhR
   O7n7CbU8v2qe9IwJM8oyeD5tHsYTwJYPNeha/e52/vui75wPUiC0TXJkc
   oyiYc6ItGwpJUUKDJdG2qBmfb1iGt5dOPMvrdYBBWxNEejqrE9X/UBGYB
   Xl3PWx7Qjqz/9haTMWXy0tpM70ycRZT9w1ffHEIxqyFWpfE5/45eyznDP
   A==;
X-CSE-ConnectionGUID: 6jD9qSlRQdmp6BXhVoNShA==
X-CSE-MsgGUID: BKAGXcvLTiWCueeklN/XUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1142209"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="1142209"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:50:49 -0800
X-CSE-ConnectionGUID: k7lbfZuPTEGE1/yAWMpcrQ==
X-CSE-MsgGUID: NoVcRdaPRqaob4Wuc0b/qQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="18710406"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 15 Dec 2026 02:50:47 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdQ7I-000000003FB-3ltr;
	Tue, 15 Dec 2026 10:50:44 +0000
Date: Tue, 15 Dec 2026 11:49:53 +0100
From: kernel test robot <lkp@intel.com>
To: Finn Thain <fthain@linux-m68k.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>
Subject: drivers/block/swim.c:287:9: sparse: sparse: cast truncates
 bits from constant value (1f9 becomes f9)
Message-ID: <20261215114333.vpWUOi0k-lkp@intel.com>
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
head:   741be8d29b7ed4f9410ff8e70589e93b816f150a
commit: adcc410bfb41715fef198a0975db4ed594a49bb7 swim: Assert strobe with stable outputs
date:   3 months ago
config: m68k-randconfig-r2310-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215114333.vpWUOi0k-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215114333.vpWUOi0k-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: adcc410bfb41 ("swim: Assert strobe with stable outputs")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215114333.vpWUOi0k-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/block/swim.c:287:9: sparse: sparse: cast truncates bits from constant value (1f9 becomes f9)
>> drivers/block/swim.c:289:9: sparse: sparse: cast truncates bits from constant value (1f1 becomes f1)

vim +287 drivers/block/swim.c

   278	
   279	static inline void swim_action(struct swim __iomem *base, int action)
   280	{
   281		unsigned long flags;
   282	
   283		local_irq_save(flags);
   284	
   285		swim_select(base, action);
   286		udelay(1);
 > 287		swim_write(base, phase, LSTRB | action | PHASE_PIN_DIR);
   288		udelay(1);
 > 289		swim_write(base, phase, action | PHASE_PIN_DIR);
   290		udelay(1);
   291	
   292		local_irq_restore(flags);
   293	}
   294	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
