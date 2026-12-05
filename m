Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464564;
	b=PewWzyx8DSrMit+95FsUTc+J96nx8Ik/hy0rpXfsYOmhJ0sTfl3JIho00NBULUQbsNKh
	 pFqLNTwTlnZyE3/w0XijFElqYDmLkZNFxgSIzaB3MNuk+zdQyNobQy+BJ+S1I1WKr2RmV
	 T8APxmPkpAcdXPMVCS4FuLbqjmaansN0ztE5lLDkxqVRenrilSFHuI59ytOH78FpbyBzp
	 siZEDHyJSW2l2ABngLZordTMePXcHQ4SsDKS1i80nbXnIrCBfpueAf0O8GrlELuKr1PG4
	 0I1DMisQHd3TovY7GUjvyr0PwwyAnoEDKGsi1V5qLxloGCslEas8Tih4xfRfgPm7Ilw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464564;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ChyVVKSGS/curKPicamu0C52Vz7oH/5IDo4afdagtf0=;
	b=J8FNVK4+MxmMjjL5kQLwaX2OO8dowTPMIf4Z/S3zWI/GHwHAC7DX4/46DOnx8zgU7qRh
	 02Azi6eiKZrdvOOoLXUDBXjrZXCApAXfznTPEyshSXJT0svfTxG0xczoezClaihPzXX1F
	 GNUIQse5S/w45dKMpE9cA8EmIcRVNW2YL64pXMOjLCyyVaDAlm9NokqWyoS79ZpExWcmI
	 rNGK2MtXXVQ9rN3+YpJCVd9e0SUs7itLiPmIW4SmCfpzTPpHjLMCnVc/IGWBM4gMHAvEE
	 02G8GHtlbSCUb2Fb3kfQRErw4qaGC/lY8h5YAApCuBMZ/SFDc6OyAeZF+sQSzgTWHgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="bjZqIk/e";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CC1606A6B3
	for <oe-kbuild-all@lists.linux.dev>; Sat,  5 Dec 2026 09:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CC1606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bjZqIk/e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464564; x=1828000564;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ChyVVKSGS/curKPicamu0C52Vz7oH/5IDo4afdagtf0=;
  b=bjZqIk/elskU/qqEM3A59lTCytFmnlflvB89Km9Zb0MRMMtZO4c5k6j7
   VKIRLF56lpehxmGL5EGczoWPvhn1s6le+tsYW5pGdGffPM4ySxS3H4p6B
   aJcZF6P6J8vBqWcTKD4vI0RbCB81Xx0P7owo00GkmkxRSeWfm+dL7U0yT
   6JE5WxWNEeU3S9+cuPb/ij+Q6KVrqCVSEtJM1YAMQj2cgwHpskyZN683i
   yo6E35XrC4JSpUKBQn1Jo1fHYqr4cCdkq4cq/GINqFnMPfpt66AerG9tN
   Mku+WJkYPP6ixCQnd4dzWtkLNHQckW+g4L+PI9z/RDleFeeIugjg5eCHm
   w==;
X-CSE-ConnectionGUID: uP00QphnSJqQuTJAfFb1vg==
X-CSE-MsgGUID: TBpBiVJiQ4yeydba4iOHgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457067"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457067"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:04 -0800
X-CSE-ConnectionGUID: 5Bz/U7awRCSNkg8/KsnnTg==
X-CSE-MsgGUID: hb1nrnl+SUioEKCtbhgwbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169152"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m20-0Bzn;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:15 +0800
From: kernel test robot <lkp@intel.com>
To: Ziwei Dai <ziwei.dai@unisoc.com>, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, "Paul E . McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun.feng@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>,
	Waiman Long <longman@redhat.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, lina.yang@unisoc.com
Subject: Re: [PATCH] rcu: Stop re-initializing ->boost_mtx on every boost
 cycle
Message-ID: <20261205023317.dh63GCN3-lkp@intel.com>
References: <20261204100830.226336-1-ziwei.dai@unisoc.com>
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
In-Reply-To: <20261204100830.226336-1-ziwei.dai@unisoc.com>

Hi Ziwei,

kernel test robot noticed the following build warnings:

[auto build test WARNING on tip/locking/core]
[also build test WARNING on linus/master v7.4-rc5 next-20261203]
[cannot apply to rcu/rcu/dev]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ziwei-Dai/rcu-Stop-re-initializing-boost_mtx-on-every-boost-cycle/20261204-180830
base:   tip/locking/core
patch link:    https://lore.kernel.org/r/20261204100830.226336-1-ziwei.dai%40unisoc.com
patch subject: [PATCH] rcu: Stop re-initializing ->boost_mtx on every boost cycle
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261205/20261205023317.dh63GCN3-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205023317.dh63GCN3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205023317.dh63GCN3-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: kernel/locking/rtmutex_api.c:298 bad line:                       by @proxy_owner
>> Warning: kernel/locking/rtmutex_api.c:298 bad line:                       by @proxy_owner

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
