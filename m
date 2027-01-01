Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813853;
	b=fEi5gnRob6aURJEy8naSnR8HhjgrTTnJiWaCbsDeS8P99LVfiJvgRuKC7QDFClI+BNxA
	 QycWveaiOVhHQd+2nii7DTTt34glgSo+W7aVyYcuyo3EncSeIcPiOYCR2BkZ5uxASmvWw
	 WP3WxoV5Tez0tGo19mfhN1dz7sTyxBDoEaZA080KgKq8YzUlcs79w/HHpCm/ZkmmukG+Z
	 UI1DY98cI4IttME8A+PYskiDuK6nxTCu5lO6AJdwSi5gcLp4M+KhIH+LSvTzR4oE8gvwz
	 d0pjPPlER2iCCMHh0lylxTAcRN7mZHzliSvzjP2/WmZ0mZc7bGegYt/gl9lFD/IZgsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813853;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=txmDKWlQ+h1mCZNTHaNYnu9h8NtebaVzF9omIao3VNs=;
	b=dVZ6YPi4t0SkVHN4oNxWze8g/qM0bMfEjzBPaVUOT+JA6/Ui8+O19U5QFriyaHD0o19f
	 pMBvZ9MnL/NJRCPESD9fDrlse74qbJZsb2/QBusSzIU43xcJztZQDJA2dNz+E2ZQ6952P
	 mv5Lqxt4UAB9zPlK3nIN/bx1M6RJiCKrow2SLcedzZLkgW/LjbZx6rII/cUGus5jcWxBL
	 NFn15eKkEnfHi3uMTBd2ESovOq4cX4edqATW/fKDAmYE63DXSWA5LqWTKgrP95szZT48s
	 R6+vveV21r72Mz8WPq9dM9dqZNGMPoGywR9KpUjyPxJGVU5yBL2oDxny5djEuU17FLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NaHKMn1y;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFAD606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 14:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFAD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NaHKMn1y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798813852; x=1830349852;
  h=date:from:to:cc:subject:message-id;
  bh=txmDKWlQ+h1mCZNTHaNYnu9h8NtebaVzF9omIao3VNs=;
  b=NaHKMn1ypaLTlFtQm5qmbGjiCE2lNQU7arN5jFf2gKFEDbpVc6A00nSl
   +yOkcNVWRHdzRPN5TSu5CdfVbfIWV+KPOEuZ5539nrvHiIBoATooXwdlB
   AojQqV27J8q5PVYAYRI+9IAkAYqRcuMRiTJyDEm9qQB0zmKkmn3xGafMI
   +dQNs/Eqmv+P5wgofZtgMWkCdU4bzkej5xOmO+O8AjGK4C/2GuW12APGn
   X5uhohSpkkkL454pQXmSeMR9fIN1uKBLniJBU/P5Tj3Dj9sJnuabe2RzP
   VfW2wTFfZIjQYlZ/IL3Pr5StuUeW4WeQDay+jFFjmYbJ9/kExO24NXo+x
   Q==;
X-CSE-ConnectionGUID: qGPjIFRrT4isybgMQIIyBQ==
X-CSE-MsgGUID: 96nbUjEBTFm6yocwHUcWPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7594802"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7594802"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 06:30:52 -0800
X-CSE-ConnectionGUID: vv7SnWSoSv2g9fgzT+VEhA==
X-CSE-MsgGUID: /LMFvgg+SnmxGoty9NyMbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="20937200"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 01 Jan 2027 06:30:50 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjdeZ-000000000xb-226H;
	Fri, 01 Jan 2027 14:30:47 +0000
Date: Fri, 01 Jan 2027 15:30:45 +0100
From: kernel test robot <lkp@intel.com>
To: Maoyi Xie <maoyi.xie@ntu.edu.sg>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jakub Kicinski <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>
Subject: net/ipv6/ip6_flowlabel.c:213:1-20: fl_intern() asserts
 &ip6_fl_lock is held but lacks __must_hold(&ip6_fl_lock) or
 __must_hold_shared(&ip6_fl_lock)
Message-ID: <20270101152516.J9hTMKOt-lkp@intel.com>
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
config: hexagon-randconfig-r2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101152516.J9hTMKOt-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7ce5556f255a ("ipv6: flowlabel: take ip6_fl_lock across mem_check and fl_intern")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101152516.J9hTMKOt-lkp@intel.com/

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
