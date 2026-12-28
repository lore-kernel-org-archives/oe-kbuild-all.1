Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427601;
	b=AYOwEtYyNuq77sfh6GE8PpLidmOt+N7b/Tn4HTBtHIiwLD0hDGddjUFmVfCnEEYLob+J
	 HEZcETvsbwh3wzxZACq7TLEKThg+durDLC46YvUtZrIyXgCW0n0vOna5qTdzNAb2qkQnN
	 8Us7gBiheWOm/ueqc5crNkOU3+2dH1KakeMqvymcLiMvDk5s6B0C/Py8xQDku7qRr5VTb
	 9kIx2U0TKMfUm7+2jWuCGnV0R45cYpJjLGXOMtU/HS4Ed2j5qk4WBBZgKyrPtEUkJ3ifl
	 GL6erncBHmvNNtSE9ruXqc+wAepZuwH1dbsseJ045NXPDg7My2svadoifP2lh+jU+AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427601;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gJvy9U2gSw6wKIB1nDpaJHJGfO12am8QrdzXy3Pze3o=;
	b=ivcDml7CsJsTU76A7Rmf4vDJqP2UPFRsKUO5u/TWg9Su5h/QFeIemaERryaxpsDMJFNB
	 D1xLgMGo7I+Inj+OsIJvbm4qVQ52CpF54teo31VoYyLIdcLMHHg9AoXpoFhmf810RPjw8
	 LyPYDKuJqj6ZWxwrQAiS0KsMynjeK4MWCrmC2cIM9MTC5jg89Y1z3KUptRNBx4AiH/DBN
	 u0JnGgK8Ei/4wi14a+WPlGoCl13tDc3uFX4FFSTiSwQPZnpelsANpoLMx29pBlUWnPc8U
	 ehwMLJNAmQ5/vk27BvuTdIx3BS0GTUAO5LU8+2GrQZFCdl/pELCJRMTQOygvBTXtkhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="VYY/1KSI";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A8A606A31F
	for <oe-kbuild-all@lists.linux.dev>; Mon, 28 Dec 2026 03:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A8A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VYY/1KSI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798427596; x=1829963596;
  h=date:from:to:cc:subject:message-id;
  bh=gJvy9U2gSw6wKIB1nDpaJHJGfO12am8QrdzXy3Pze3o=;
  b=VYY/1KSI2kNOowyGEmWwRoTNizEU7SPrhd6w46QJ1tC2JqpJ8NkyX62Q
   uEhwmOS6NGGsKM3nL1BBsN0I2yFb8naO7uXJLD+5U9pdYgumkr63b52Jk
   Dd8UmvVGGXHZ068/rc4W6WP0tQJrOiIzu1cDSO2FARfT/GMLmCZZUvVjX
   yUeL5EWDU+J5aQFWHKxN2w5ZU4WgIidAR32aDt1kSV5eFvTfUuT56gRYQ
   m7dpzPuPSBiPvXudgLY64NCuR89Me611Kw77qfgq5KRQ1IXUj8wwPIbaz
   fLpcluzVaia1i6jCqUWBrNfvoGEgh0xr5kvCcaMKvdG6JZslIZmds91uk
   Q==;
X-CSE-ConnectionGUID: reV4WWpWTG28NhkVAyhyoQ==
X-CSE-MsgGUID: GJZw/TodTp2mUNEQMPQv8w==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7393272"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7393272"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 19:13:15 -0800
X-CSE-ConnectionGUID: e526gOYQRluS1SX6dfo6uQ==
X-CSE-MsgGUID: X/klfgZXShCT1apGxHitWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="20128374"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 27 Dec 2026 19:13:13 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xi1Ad-000000003cJ-3YHm;
	Mon, 28 Dec 2026 03:13:11 +0000
Date: Mon, 28 Dec 2026 04:13:00 +0100
From: kernel test robot <lkp@intel.com>
To: "Paul E. McKenney" <paulmck@linux.vnet.ibm.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [himanshujha199640-next:pr/1 6238/6703]
 kernel/rcu/rcutorture.c:320:29: warning: suggest braces around empty body in
 an 'if' statement
Message-ID: <20261228040842.QHLGq1nI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/himanshujha199640/linux-next pr/1
head:   84e5773cd09bf48a2960f0e8372e9eb8e18a307a
commit: da82f7f781dbcc702a528d1c32fd3dd9a4674c6f [6238/6703] torture: Reduce #ifdefs for preempt_schedule()
config: mips-randconfig-2001-20261222 (https://download.01.org/0day-ci/archive/20261228/20261228040842.QHLGq1nI-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 7.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228040842.QHLGq1nI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261228040842.QHLGq1nI-lkp@intel.com/

All warnings (new ones prefixed by >>):

   kernel/rcu/rcutorture.c: In function 'rcu_read_delay':
>> kernel/rcu/rcutorture.c:320:29: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
      torture_preempt_schedule();  /* QS only if preemptible. */
                                ^
   kernel/rcu/rcutorture.c:302:21: warning: variable 'ts' set but not used [-Wunused-but-set-variable]
     unsigned long long ts;
                        ^~
   kernel/rcu/rcutorture.c:299:16: warning: variable 'completed' set but not used [-Wunused-but-set-variable]
     unsigned long completed;
                   ^~~~~~~~~
   kernel/rcu/rcutorture.c:298:16: warning: variable 'started' set but not used [-Wunused-but-set-variable]
     unsigned long started;
                   ^~~~~~~
   kernel/rcu/rcutorture.c: In function 'rcu_torture_timer':
   kernel/rcu/rcutorture.c:1088:21: warning: variable 'ts' set but not used [-Wunused-but-set-variable]
     unsigned long long ts;
                        ^~
   kernel/rcu/rcutorture.c: In function 'rcu_torture_reader':
   kernel/rcu/rcutorture.c:1161:21: warning: variable 'ts' set but not used [-Wunused-but-set-variable]
     unsigned long long ts;
                        ^~


vim +/if +320 kernel/rcu/rcutorture.c

   295	
   296	static void rcu_read_delay(struct torture_random_state *rrsp)
   297	{
   298		unsigned long started;
   299		unsigned long completed;
   300		const unsigned long shortdelay_us = 200;
   301		const unsigned long longdelay_ms = 50;
   302		unsigned long long ts;
   303	
   304		/* We want a short delay sometimes to make a reader delay the grace
   305		 * period, and we want a long delay occasionally to trigger
   306		 * force_quiescent_state. */
   307	
   308		if (!(torture_random(rrsp) % (nrealreaders * 2000 * longdelay_ms))) {
   309			started = cur_ops->completed();
   310			ts = rcu_trace_clock_local();
   311			mdelay(longdelay_ms);
   312			completed = cur_ops->completed();
   313			do_trace_rcu_torture_read(cur_ops->name, NULL, ts,
   314						  started, completed);
   315		}
   316		if (!(torture_random(rrsp) % (nrealreaders * 2 * shortdelay_us)))
   317			udelay(shortdelay_us);
   318		if (!preempt_count() &&
   319		    !(torture_random(rrsp) % (nrealreaders * 20000)))
 > 320			torture_preempt_schedule();  /* QS only if preemptible. */
   321	}
   322	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
