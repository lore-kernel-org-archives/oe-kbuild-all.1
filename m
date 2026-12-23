Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055080;
	b=vxSTdZ4KTg+vAQWzpoana9lJp9y5WYKaqagyrYPFtuL5kjETD3VRq0p2H99R9X73zhfp
	 Fvft3iW6RxGXqQQ53alDfY6PYRVHZI/jHA5g8sRh2xkUgd7Li86RebEM4hbhTOn1JAtj4
	 WUx3znSr4nc03SyzQKSSSyeQ0KEJd4nr4zqF52rTCeGkf93aMiX4bikWUJaQSy7UCNRUJ
	 Db+ZosJ1q6SVE7wBhRcD2qe4SjWVKPpEC4DqVm38AJSRVa5SUwd27BekRBzmj3Nnm4rtl
	 u1k5FHpBU339skT7Cja5AkHx2ZjSHhdQvd4aJj/udF2xfwJz7RiPXP3yT7phRRo5wOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055080;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=llGEulZJaPXd5X/AxBgKdFwU4Ns+eZXzYYpHuekEvo0=;
	b=z7jQR5Qu6zKN2Mmxt4Q7abgwcUpR08j4G7c943+MvP9tNZ9rf4HRdiNEUvHXiEGW4n4S
	 ely3MCqCm2JgWDfej9RJ+FYrrpXMgyMgT4XF/0uT5bYB4MaXpo0mcWAFT1TSA7qjGvgAb
	 JASSVDIz51MHt6O8l80i+m1tPKkGuIkUv6TwPL/p03n99HJTwmIxmRZtorCfW2hpACVGC
	 CZVz1Zu6UHr9GrgYhIZ5yUJIO42VO3rW0gscirX793KkKFTInCxERTjB8hTOoZU6+5Phv
	 lHXPQ8dbQEuVr2AvMkFdPI6pd9imBhMEm99DWWYYO6YUIsFK6fka7yBG+SovNsNumFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vtunqrvx;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A72606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 19:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vtunqrvx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798055080; x=1829591080;
  h=date:from:to:cc:subject:message-id;
  bh=KotoLFltAuH2FKY5b2kQRApLRawJSRTGJF49l7E1aYI=;
  b=Vtunqrvx/btlS3DMtpINPu8Pcn/G9CK17pVhlZQIMmmfAwycacXRIDHO
   l1bBh61u7n8Ldy+smCfVel0gWigFxBa5WF64SadjiTspVOzdsA3fAJnBs
   mTLqrLQSUYHckax3gSFDs3QWUEq1JQqoNW/9vAFtKJMpxeOp6ExiVgtvm
   c6j/JwkfmsciSFw8nSIvMnZEgmbHEWRBdji14hd8zr2E1C3tnApA7czi0
   4ooqqSy6EAbsjE7MsE7w4gyGj1Cktm40OBBBfyRt6hOLXZ5rQQ/28oa+3
   srkJmWQ/qCu2gWppPiIf+46XVX7/ayHabH1bfk/VCykuaCU4/EMAgu41u
   Q==;
X-CSE-ConnectionGUID: KOu9h7kZTG6p8BHT1rIqIg==
X-CSE-MsgGUID: +GQOxhgHRei274gzn+jwmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="246145"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="246145"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 11:44:39 -0800
X-CSE-ConnectionGUID: 4AMf1tbvRreqaqGMP9pb8A==
X-CSE-MsgGUID: mAZq7pt3RIiiNlqbpAYCsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="17145958"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 23 Dec 2026 11:44:37 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgSGI-000000001Rn-2E1D;
	Wed, 23 Dec 2026 19:44:34 +0000
Date: Wed, 23 Dec 2026 20:43:52 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12 0/1]
 security/apparmor/file.c:183: warning: expecting prototype for
 aa_lookup_fperms(). Prototype was for aa_lookup_condperms() instead
Message-ID: <20261223203401.nRySrPFH-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android16-6.12
head:   414423a66f0e5d71b9867c1bdaf2d78d90d2fd3e
commit: b20cb8c20cf6983a07f78912d777dd1de2b4cbd8 [0/1] apparmor: add additional flags to extended permission.
config: x86_64-randconfig-2302-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223203401.nRySrPFH-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223203401.nRySrPFH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223203401.nRySrPFH-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> security/apparmor/file.c:183: warning: expecting prototype for aa_lookup_fperms(). Prototype was for aa_lookup_condperms() instead


vim +183 security/apparmor/file.c

aebd873e8d3e347 John Johansen  2017-06-09  168  
76862af5d1add61 Randy Dunlap   2023-01-02  169  struct aa_perms default_perms = {};
6380bd8ddf613b2 John Johansen  2010-07-29  170  /**
408d53e923bd852 Mike Salvatore 2020-03-30  171   * aa_lookup_fperms - convert dfa compressed perms to internal perms
b20cb8c20cf6983 John Johansen  2023-07-23  172   * @subj_uid: uid to use for subject owner test
b20cb8c20cf6983 John Johansen  2023-07-23  173   * @rules: the aa_policydb to lookup perms for  (NOT NULL)
6380bd8ddf613b2 John Johansen  2010-07-29  174   * @state: state in dfa
6380bd8ddf613b2 John Johansen  2010-07-29  175   * @cond:  conditions to consider  (NOT NULL)
6380bd8ddf613b2 John Johansen  2010-07-29  176   *
408d53e923bd852 Mike Salvatore 2020-03-30  177   * TODO: convert from dfa + state to permission entry
6380bd8ddf613b2 John Johansen  2010-07-29  178   *
408d53e923bd852 Mike Salvatore 2020-03-30  179   * Returns: a pointer to a file permission set
6380bd8ddf613b2 John Johansen  2010-07-29  180   */
b20cb8c20cf6983 John Johansen  2023-07-23  181  struct aa_perms *aa_lookup_condperms(kuid_t subj_uid, struct aa_policydb *rules,
33fc95d8293cfca John Johansen  2022-01-17  182  				     aa_state_t state, struct path_cond *cond)
6380bd8ddf613b2 John Johansen  2010-07-29 @183  {
b20cb8c20cf6983 John Johansen  2023-07-23  184  	unsigned int index = ACCEPT_TABLE(rules->dfa)[state];
6380bd8ddf613b2 John Johansen  2010-07-29  185  
b20cb8c20cf6983 John Johansen  2023-07-23  186  	if (!(rules->perms))
408d53e923bd852 Mike Salvatore 2020-03-30  187  		return &default_perms;
6380bd8ddf613b2 John Johansen  2010-07-29  188  
b20cb8c20cf6983 John Johansen  2023-07-23  189  	if ((ACCEPT_TABLE2(rules->dfa)[state] & ACCEPT_FLAG_OWNER)) {
b20cb8c20cf6983 John Johansen  2023-07-23  190  		if (uid_eq(subj_uid, cond->uid))
b20cb8c20cf6983 John Johansen  2023-07-23  191  			return &(rules->perms[index]);
b20cb8c20cf6983 John Johansen  2023-07-23  192  		return &(rules->perms[index + 1]);
b20cb8c20cf6983 John Johansen  2023-07-23  193  	}
6380bd8ddf613b2 John Johansen  2010-07-29  194  
b20cb8c20cf6983 John Johansen  2023-07-23  195  	return &(rules->perms[index]);
6380bd8ddf613b2 John Johansen  2010-07-29  196  }
6380bd8ddf613b2 John Johansen  2010-07-29  197  

:::::: The code at line 183 was first introduced by commit
:::::: 6380bd8ddf613b29f478396308b591867d401de4 AppArmor: file enforcement routines

:::::: TO: John Johansen <john.johansen@canonical.com>
:::::: CC: James Morris <jmorris@namei.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
