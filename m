Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798781557;
	b=Mo5RjfeRmkEXx5/54g7PIOh5qSqdfg7G854sdH9uB1pLipoFui1v0UOHgVVGD2dH6uAk
	 XdN9j40K8lnHaAsXUJS7v7uGZ0QWslrwPAHsiEOU3NEvHwuq6Z05FDhYb7PaDQHL906f7
	 TO9PVuJ4sKwo9ROFCkVaOxbWJ9lHD5v61N54WZKaIV+pWNshI+LKW2MOWo3X5KXxLFvkc
	 s0QPbqUx575KDEqOhLaVoNA58lYuh/XWX22fi+OBkxWHhhCBJrF7slmsYJvx1odQ4+lBC
	 gAGUSjHaqISDKT4ZjmUZvalSsXSoGMrk4V9hxOpGJltN+HgcQa4tmXdpwqo5yT1R6hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798781557;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Rmb2SVtkCe5nLgAnw14yUQkYtx9Z0l/6EPbM1ojL654=;
	b=V6dsy38XznCKHAutwTsbs/6R+MOQt/zf/besGTNSOH5QSCMoMibEv+Xt6PyVIzHmrPBd
	 E2QK4Va/LnC9d+Rxy9kqI/Yq29L8P/bdTLHmDcxYZNhNl+vGQDXKMe9YeU5ycokNvlRvw
	 k3T/ycCzimgJnHabPAYR71jMR/uMnpzQIU/b6ERlqLg4cm5cvy/kYSag/1DFmlbqm3Ka9
	 IxDYMQKMySUSjnZtu5kio/DI0naQOJBlM2bd/vsLQyb1YZl/GujucDWmTh3TVh43WiZHZ
	 OG3+ODUtKJh0IuPSjUJvXgKRKJSdg/fjJdotdMKn5MfZ0CMGjRuIBA2+j/xZKy0SGDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VolvDtjq;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28991606A683
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 05:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28991606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VolvDtjq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798781558; x=1830317558;
  h=date:from:to:cc:subject:message-id;
  bh=Rmb2SVtkCe5nLgAnw14yUQkYtx9Z0l/6EPbM1ojL654=;
  b=VolvDtjqcm+QievnTXLfYwiPeNuKrt4sgcCGbHwIRO4WRA67OmrKV1c0
   n55VLfrAOQDi9dbrjqli23+FaLesAs1jbsNfOZ0JsGsdVeToPYUZ7eeYe
   yHiIE7AshK4WYh8US+wNwce4knQ5PkhAMnBF85FsXg+O8CCN2puA2AH2i
   VzgUeAsCQQI6pOh8Q/luFYoMtCX1s0c4tJvKZQ/+lKSk7+RrpuAuxv9MA
   UXfsNJ9VLA6AUWAUj/ZmCSgsidv97jmYy6ndyYAlHwEksJeDmh9/moxtL
   H+Uuglq8m4+jNpAPfupYHW1d8wnTaf/fkW5TzRYuz511ddGTq8wdvkOca
   w==;
X-CSE-ConnectionGUID: b/6Ek5RiRHKIH5zYUUXE8g==
X-CSE-MsgGUID: dIoqo8UkQN+zkcF52hPWug==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7678670"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7678670"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 21:32:37 -0800
X-CSE-ConnectionGUID: BnEOh8uZSs2wx8lxVYhbLg==
X-CSE-MsgGUID: 3XOOGxX3QT2fpmS7GRGu+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21714739"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 31 Dec 2026 21:32:35 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjVFh-000000000oq-0jTF;
	Fri, 01 Jan 2027 05:32:33 +0000
Date: Fri, 01 Jan 2027 06:31:40 +0100
From: kernel test robot <lkp@intel.com>
To: Maoyi Xie <maoyi.xie@ntu.edu.sg>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jakub Kicinski <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>
Subject: net/ipv6/ip6_flowlabel.c:213:1-20: fl_intern() asserts
 &ip6_fl_lock is held but lacks __must_hold(&ip6_fl_lock) or
 __must_hold_shared(&ip6_fl_lock)
Message-ID: <20270101062443.jPAyjTZL-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 7ce5556f255a680d80daa31b1cedecf7f89e2c22 ipv6: flowlabel: take ip6_fl_lock across mem_check and fl_intern
date:   8 months ago
config: hexagon-randconfig-r2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101062443.jPAyjTZL-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7ce5556f255a ("ipv6: flowlabel: take ip6_fl_lock across mem_check and fl_intern")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101062443.jPAyjTZL-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> net/ipv6/ip6_flowlabel.c:213:1-20: fl_intern() asserts &ip6_fl_lock is held but lacks __must_hold(&ip6_fl_lock) or __must_hold_shared(&ip6_fl_lock)
>> net/ipv6/ip6_flowlabel.c:467:1-20: mem_check() asserts &ip6_fl_lock is held but lacks __must_hold(&ip6_fl_lock) or __must_hold_shared(&ip6_fl_lock)

vim +213 net/ipv6/ip6_flowlabel.c

   207	
   208	static struct ip6_flowlabel *fl_intern(struct net *net,
   209					       struct ip6_flowlabel *fl, __be32 label)
   210	{
   211		struct ip6_flowlabel *lfl;
   212	
 > 213		lockdep_assert_held(&ip6_fl_lock);
   214	
   215		fl->label = label & IPV6_FLOWLABEL_MASK;
   216	
   217		if (label == 0) {
   218			for (;;) {
   219				fl->label = htonl(get_random_u32())&IPV6_FLOWLABEL_MASK;
   220				if (fl->label) {
   221					lfl = __fl_lookup(net, fl->label);
   222					if (!lfl)
   223						break;
   224				}
   225			}
   226		} else {
   227			/*
   228			 * we dropper the ip6_fl_lock, so this entry could reappear
   229			 * and we need to recheck with it.
   230			 *
   231			 * OTOH no need to search the active socket first, like it is
   232			 * done in ipv6_flowlabel_opt - sock is locked, so new entry
   233			 * with the same label can only appear on another sock
   234			 */
   235			lfl = __fl_lookup(net, fl->label);
   236			if (lfl) {
   237				atomic_inc(&lfl->users);
   238				return lfl;
   239			}
   240		}
   241	
   242		fl->lastuse = jiffies;
   243		fl->next = fl_ht[FL_HASH(fl->label)];
   244		rcu_assign_pointer(fl_ht[FL_HASH(fl->label)], fl);
   245		fl_size++;
   246		return NULL;
   247	}
   248	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
