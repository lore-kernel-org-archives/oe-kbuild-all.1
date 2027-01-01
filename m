Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789061;
	b=ssGtxKP+bQ4dnfNLlMH/dqlDQxJdq0pktlXwuW2X77CRSN8UeZ43c1Ak0Ju3pu1HkPTo
	 gJoHiGqq+76DoO5DaCQ770tBGaF4HWnJ5nN79fVEoCQaLVqsstEVEH5Wd7rCFqXuX88l1
	 cUsotvQ8xE43LOwyybTMLkQMtH4PpIdfDUEqN7SWuUMV+t296cW5QsAfXEXJhhqS1R7Ps
	 yHV0N0ZdEHZY1bRzvKvzalMggB9oj3JcvqlPIyAogz0xkIJ0R+LrYGacDrQGA+ByGFApN
	 PipvSB0LnZYlQMKSbSdM41xm3pVGKlYFHri9U6WzK2+bTdz4idxZ6WNglhKJWkPLyKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789061;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0x6dqzqgyKt7XrGRj+dUC5l0sxuf/SuKW/c8Y9wuXEI=;
	b=rTefu5up6IGcj1MjV1LTlGvC47JRJFbUDwl7g7PBo1bhxkBtvUFLCnzfzoqbcpmNpqeF
	 Fk9G2+hlaukoDL5kKFOcXUdxgAziassQs0MyQjryloBZClHyiKeFRPy4hO7C6D4AvU3HN
	 +KeK8NkTe/Zlhx1zSVDdovWMDbDUEzA/uVhO4cKO+RHKQJ7GJrcnlVYF4eOXAU3QyJ+Si
	 +ZXaqcR5ncdup3fL/V5AiuQGnXcJQudIwnQP/8eYkdepauE6h8S8oOCtTZ08yw8/CFjgh
	 xDIhslYnoY5bNy6lWt7lxti+ICAt+t7+UpfoBGZEkGnqnXhZDF8YaOGvuxqpTi7JjVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MdN4odiP;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFBE606A684
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 07:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFBE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MdN4odiP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798789061; x=1830325061;
  h=date:from:to:cc:subject:message-id;
  bh=0x6dqzqgyKt7XrGRj+dUC5l0sxuf/SuKW/c8Y9wuXEI=;
  b=MdN4odiPUTFeZUskaFUDUHg6XRuKYpPBR87qEJOsOeBFcqXeU97iOjX/
   rhp76kAUmRDuGKdD0LBduLA6ONp04TCYySYQKVmivVI1BSLimyO7N4l5y
   VJbKDnc+QJ70ozHdvgy/l6U3u4qcL4qyoVnou0t9qIe3JTdK5TY6dU5Rc
   wQkZVz64RDZWawW+pn0sACsNCH0zXSh5S2wQVhxJtzTBt9a3BVInaqvES
   BGpfGReJe3Ib05f2pFcIKdkWO38freOZLeU2Gzq4AUQOe+or9Pkz+Odps
   TXbz/ZC6Ac5qFD6pEWzisksMh9vM3DCuI5Bry1w1Nw+MSA0KdthMVLFPM
   Q==;
X-CSE-ConnectionGUID: xs1/ooRoRICdSDP56MXRow==
X-CSE-MsgGUID: ORqZaP7JRgeeZdJedvBCfw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7569180"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7569180"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 23:37:39 -0800
X-CSE-ConnectionGUID: Js5sT8k7QUCs9X4VuVuvPA==
X-CSE-MsgGUID: MhsUZFknTzmSM26PxwVENQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21081998"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 23:37:37 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjXCg-000000000qf-2kWa;
	Fri, 01 Jan 2027 07:37:34 +0000
Date: Fri, 01 Jan 2027 08:37:27 +0100
From: kernel test robot <lkp@intel.com>
To: Max Kellermann <max.kellermann@ionos.com>
Cc: oe-kbuild-all@lists.linux.dev, ceph-devel@vger.kernel.org,
 Xiubo Li <xiubo.li@clyso.com>
Subject: [ceph-client:testing 7/68] fs/ceph/mds_client.c:1096:1-20:
 __verify_registered_session() asserts &mdsc->mutex is held but lacks
 __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
Message-ID: <20270101083452.2VCrWVMJ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/ceph/ceph-client.git testing
head:   127058de295206664fadfb9e80398bc4975ac0f5
commit: 5ea2c768b117b81a47561acbd7114ff1a9301238 [7/68] ceph: assert mdsc->mutex in __verify_registered_session()
config: x86_64-randconfig-2104-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101083452.2VCrWVMJ-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101083452.2VCrWVMJ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/ceph/mds_client.c:1096:1-20: __verify_registered_session() asserts &mdsc->mutex is held but lacks __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
   fs/ceph/mds_client.c:6495:1-20: inc_session_sequence() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex); check prototype
   fs/ceph/mds_client.c:1909:1-20: detach_cap_releases() asserts &session->s_cap_lock is held but lacks __must_hold(&session->s_cap_lock) or __must_hold_shared(&session->s_cap_lock)

vim +1096 fs/ceph/mds_client.c

  1092	
  1093	static int __verify_registered_session(struct ceph_mds_client *mdsc,
  1094					       struct ceph_mds_session *s)
  1095	{
> 1096		lockdep_assert_held(&mdsc->mutex);
  1097	
  1098		if (s->s_mds >= mdsc->max_sessions ||
  1099		    mdsc->sessions[s->s_mds] != s)
  1100			return -ENOENT;
  1101		return 0;
  1102	}
  1103	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
