Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798794161;
	b=fWe0HD6u0T9U6oS8lapBm2ObU2NW/lzt1bagjrHzHV722yQqysjBB5KdDkV5ncfxHie+
	 g4vLTTi+9IIouxN2N5v+wCSH8j85b7eMkEHDzPxe0/ZpWJ3L3oXQydgAKB4IgagVU92mV
	 QPQBZnk56nMU1cQZ74wA0FGAOPRSelo3J2ZhAlbSchr2ZMpD2JYSzBA3Pl0vyKipuPHAH
	 n69XQgDDSZb8ALUdvynvdKUIOiMXpOKA4C9qisMgE18PLbLjQxR1DXHDbAxdqNFZv1mK9
	 /xiF2qX7UlUNkPJW3TPI+Nj4k3sV97tC2g/RciUcNJ+BCbH0vCjwCuYomsgfKbdHhuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798794161;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IreauK33+9fyifSvAUctPe3gsrR2I14tbgFgaetJcvo=;
	b=4EeHV2Myoyys3lYWQo+JVGNcYdKIOubQXvvxAQN/fScZMdo05uLWVnSZtMdRrrdstGzu
	 S6jVT+Wk/F45t3+Ns3sqM1iFfANxUVFB/lj9jd6wvNTKhIt6rbB0uKhCPvqvmXA0y9Kfs
	 hB/ScupVYCu4QKhTzz4UCp/BIetpbr9mJQpik03sJeHl+z7hZpeosoOu23H5i8EonUrvR
	 UCSIr/lN51dntyZ6UiQdvfsIHWlhjSyrkz310Qcl/rgye1nYP1VQNf0CXGcuYzL67MHuQ
	 VG2tyeowjlZWa4yhAIjNQtS1+3d5GB4AlGbP5ubBVwbi2Je1Q7QElS5tRv+EjamduLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C+tXFA21;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FB0606A683
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 09:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83FB0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C+tXFA21
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798794161; x=1830330161;
  h=date:from:to:cc:subject:message-id;
  bh=IreauK33+9fyifSvAUctPe3gsrR2I14tbgFgaetJcvo=;
  b=C+tXFA21884q7qk46X0m15MnBgelIghLKAwsTgJCxYaCWzc92/fpbxRf
   OoxNL2uWSVQajvRH1t1mkGAlGjBj5kfd2+Rgqvg5Uy9iwcNvrJXvONltD
   PMXba6AxqoPjLmdCGRup3pEwSkH/aqFiFMT0slwFmvr3WuQGmMHXyPi7w
   AeEdFAJJUp6wURydPZf3uOc+/vg75LjxeejJy38/mZowThKDcbwaT8omJ
   nYmxah+yDjU20VLMmjWCdMqn5ldl8t2CI87mpAZ2TtdHsz4Zn6keKeXYC
   C8T6BHwX/wO4k8DKfss6vZHr/6enxQ2ck1mL4xiOngtNZ+yXdd4mcLBEL
   w==;
X-CSE-ConnectionGUID: rHsJw/GpTGWWR5kYa/cOKQ==
X-CSE-MsgGUID: UrmV4AsnTmyCk3gdz/P8fw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7271038"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7271038"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 01:02:40 -0800
X-CSE-ConnectionGUID: U+dTRgF2SnK2NQvPiFmDTA==
X-CSE-MsgGUID: Nw4OXBsRR8Cjsv1RZ/KSEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21207259"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 01 Jan 2027 01:02:38 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjYWy-000000000sd-12jW;
	Fri, 01 Jan 2027 09:02:36 +0000
Date: Fri, 01 Jan 2027 10:02:17 +0100
From: kernel test robot <lkp@intel.com>
To: Max Kellermann <max.kellermann@ionos.com>
Cc: oe-kbuild-all@lists.linux.dev, ceph-devel@vger.kernel.org,
 Xiubo Li <xiubo.li@clyso.com>
Subject: [ceph-client:testing 33/68] fs/ceph/mds_client.c:4629:1-20:
 __session_open_expected() asserts &mdsc->mutex is held but lacks
 __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
Message-ID: <20270101095322.URDu3p1m-lkp@intel.com>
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
commit: 72908c34c468a9ee51e2b9186254c6b8399967a8 [33/68] ceph: ignore stale OPEN replies
config: x86_64-randconfig-2104-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101095322.URDu3p1m-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101095322.URDu3p1m-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   fs/ceph/mds_client.c:1107:1-20: __verify_registered_session() asserts &mdsc->mutex is held but lacks __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
>> fs/ceph/mds_client.c:4629:1-20: __session_open_expected() asserts &mdsc->mutex is held but lacks __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
   fs/ceph/mds_client.c:1124:1-20: ceph_mdsc_session_alive() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex); check prototype
>> fs/ceph/mds_client.c:4628:1-20: __session_open_expected() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex)
   fs/ceph/mds_client.c:6585:1-20: inc_session_sequence() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex); check prototype
   fs/ceph/mds_client.c:1949:1-20: detach_cap_releases() asserts &session->s_cap_lock is held but lacks __must_hold(&session->s_cap_lock) or __must_hold_shared(&session->s_cap_lock)

vim +4629 fs/ceph/mds_client.c

  4619	
  4620	/*
  4621	 * Called under s_mutex and mdsc->mutex: whether an OPEN reply is
  4622	 * expected, i.e. the session is registered and opening, reconnecting or
  4623	 * closing.
  4624	 */
  4625	static bool __session_open_expected(struct ceph_mds_client *mdsc,
  4626					    struct ceph_mds_session *s)
  4627	{
> 4628		lockdep_assert_held(&s->s_mutex);
> 4629		lockdep_assert_held(&mdsc->mutex);
  4630	
  4631		return (s->s_state == CEPH_MDS_SESSION_OPENING ||
  4632			s->s_state == CEPH_MDS_SESSION_RECONNECTING ||
  4633			s->s_state == CEPH_MDS_SESSION_CLOSING) &&
  4634		       !__verify_registered_session(mdsc, s);
  4635	}
  4636	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
