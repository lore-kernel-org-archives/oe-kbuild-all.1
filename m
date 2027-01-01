Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789720;
	b=2kyY8ELEFqa3lt/dw16bC0kppjpXf0jcwhUeo2oMfy6ixJpeVWQR9e6OPMlNo8dnNHft
	 vG8q3EDrecjexreCr66xFkKACrPYj4HFJZ/7eTQLBRoWwIljLSLq1kTQxGd/X7nVdWXWA
	 eJwrMuRAo6qY9kQ2w1QdA3wMdCv+ZwDTjbWG+CE1aSVPnnfDwZXN6y3DXkcI/uFhaHpXR
	 FPbIGYU10I53vmo9HLuNxutcmGD71e3vjZrITKfluDj8g/BPdYM+rCxnOAjrJzKLmEaR8
	 rI6BRfJ296hZlYtUT7ggsRH5RfDXpiF0vWli1bGB/Uv40dVXonL/8dtXzfOKarYgn9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789720;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=FgdS/jG36uBQhI+95UNkLBdHjDhCs7Pe86t/ZOt0dbw=;
	b=q1ejqZup1qrByaieDf9fys2+0UoyAi3ux+iiktqcF+cZZfg04uU/S4H0pImbcR+b30dU
	 hS9DK7IaEeqS+2QBbYP1lrRAnVlJn3tfDvk8i8cR9c7UCM2EmOnRlUYhBa0Cpl8xq5P7Y
	 3t7Jt9qKb7aWhYVBZ5aTm/DE7jIwjdJzq6eJz2gHJr548PLctN/RGMIu2P20/1JxH3wN5
	 uCfXlkNyzFUxWv+kWXzZQEpN1UgO0j7rQX3iO0qZl1yL8kReLv7gtkLXqMB+DSsom9u2J
	 4ySX6jFz4XFjTgv8b02Ao7HlbPQeTRA9Gv9Ica0qU9jyt3Dxrm4kpRbrXNDkYV7XQRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="f26/4Ggb";
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9F4606A683
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 07:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE9F4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f26/4Ggb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798789720; x=1830325720;
  h=date:from:to:cc:subject:message-id;
  bh=FgdS/jG36uBQhI+95UNkLBdHjDhCs7Pe86t/ZOt0dbw=;
  b=f26/4Ggb586+KGXa0ov6E1+D1OxQmriijdIhD3mg4H/mShs1Cq4qLdut
   8vj/H2nZWLWaSeMp8C9FI4u73Cj42MXYO4kFgbuLRyfVuqtRHBaWLnhBs
   sh4+2IuzBxXP0rEtBB6pyYDWdbR7OvxqV/863tPXRbOx/gld7eshky7Pp
   WrwrHSv8fU5Ha2UWJSHYMqjVvERdgtqRxTRW2lAMaG48WSzxZMoEWssle
   m4fBmWbKNUyWnLaenNWv31D4VOegmiIbYEH7kLa3McE4Bn5Bl+1wEF+5I
   0y7JaVkSfs1tscYtEScK5Hq2/esKhBPlqhU59MZ0onZ0Wpj4dtkQHOzGK
   g==;
X-CSE-ConnectionGUID: ZgvHf+skReuZnr08GFrY8A==
X-CSE-MsgGUID: JKYyEkzETnypNThIqrfayg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7691936"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7691936"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 23:48:39 -0800
X-CSE-ConnectionGUID: bMH3cyDzRUGLPUD9rkuJPw==
X-CSE-MsgGUID: q+ouL+3VQTiFr+XKYYDPBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21729260"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 31 Dec 2026 23:48:37 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjXNK-000000000r1-3jBb;
	Fri, 01 Jan 2027 07:48:34 +0000
Date: Fri, 01 Jan 2027 08:48:03 +0100
From: kernel test robot <lkp@intel.com>
To: Max Kellermann <max.kellermann@ionos.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>
Subject: fs/ceph/caps.c:998:1-20: __ceph_is_any_revoking() asserts
 &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or
 __must_hold_shared(&ci->i_ceph_lock)
Message-ID: <20270101084407.3KmwG2LV-lkp@intel.com>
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
commit: 8fdf946445732c2bcd685abc8bd0e509d2ebc158 ceph: force a cap message when a deferred revoke can't be acked immediately
date:   4 months ago
config: x86_64-randconfig-2104-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101084407.3KmwG2LV-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 8fdf94644573 ("ceph: force a cap message when a deferred revoke can't be acked immediately")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101084407.3KmwG2LV-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   fs/ceph/caps.c:586:1-20: __check_cap_issue() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock)
   fs/ceph/caps.c:629:1-20: change_auth_cap_ses() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock); check prototype
>> fs/ceph/caps.c:998:1-20: __ceph_is_any_revoking() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock)
   fs/ceph/caps.c:1166:1-20: __ceph_remove_cap() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock)
   fs/ceph/caps.c:1241:1-20: ceph_remove_cap() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock); check prototype
   fs/ceph/caps.c:1431:1-20: __prep_cap() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock)
   fs/ceph/caps.c:1828:1-20: __ceph_mark_dirty_caps() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock); check prototype
   fs/ceph/caps.c:2791:1-20: ceph_kick_flushing_inode_caps() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock); check prototype
   fs/ceph/caps.c:2820:1-20: ceph_take_cap_refs() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock); check prototype
   fs/ceph/caps.c:2756:1-20: ceph_kick_flushing_caps() asserts &session->s_mutex is held but lacks __must_hold(&session->s_mutex) or __must_hold_shared(&session->s_mutex); check prototype

vim +998 fs/ceph/caps.c

   989	
   990	/*
   991	 * Return true if any cap of this inode holds caps which the MDS has
   992	 * revoked, but which we have not released yet.
   993	 */
   994	static bool __ceph_is_any_revoking(const struct ceph_inode_info *ci)
   995	{
   996		const struct rb_node *p;
   997	
 > 998		lockdep_assert_held(&ci->i_ceph_lock);
   999	
  1000		for (p = rb_first(&ci->i_caps); p; p = rb_next(p)) {
  1001			const struct ceph_cap *cap =
  1002				rb_entry(p, struct ceph_cap, ci_node);
  1003	
  1004			if (cap->implemented & ~cap->issued)
  1005				return true;
  1006		}
  1007	
  1008		return false;
  1009	}
  1010	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
