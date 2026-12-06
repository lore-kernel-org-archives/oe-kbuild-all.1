Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556537;
	b=kbXay1vU+Hi/iebn5YGGvNXpCpvFYqU/pW7zoIcn4KrEtJU1n6RQz0t9ZgV8sDFqgXXp
	 IH6afCYgpbV+SBF/ZxJsAjNB2sJs1hjN03CRI5M2f0Y988eTOBsRcuctMuaUIFaGprTzO
	 8KEm1JB2WpOH4Ti3I7M3sVipCKs0riqQynPu2szs/W/A6kli8OQIikChHNi10ylHOE7ME
	 AiRZ1lmJlYaYFt4ztsRlsI1LnWbh+kKG6dWBIcq1bhYoai9JyZw85xmHK7yqrp/gzfNev
	 Dr1dr6afHYZKrqAP+oYM16YR73AkRXZtlp8thb4m3aLmZzKe4hgLABRf3QhWfDvovEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HW8EO7koLXT9PXJaUBlnC9e8Dd7axuJbghL1I2qlcCA=;
	b=5WOf0Dn978j3ymfgtkgiAV8CyHxHNe6AqgVlo/gQ4mEo7kKUHvQEKqkO3yXC46Z7lpbW
	 ANrHJiVnuWWxSAZJ6zo8/WWcIGgRSLxdsdihTLOLxKI+7ane31ocvyaJtjcYgVPK9O1kU
	 28Bb8cjwYpGaPSzp65eXrGVvqMP1PB4ofPGKPEXZlUcZf/HUaidCdMJFNpsDa74jd0X82
	 u2CLZTvQ1BkQYI+cF0hGX2QubonmBguLMGu/td7Ia3/t10oFFhxI8CH0AH0E8bv4IEiUl
	 llemOuHtut+fVrWuZmPC2u3eFqvyU+rnWQtkqX54mC2i8ov/VeVC4onaajthrTYntjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kmu1TGSu;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35E3606A326
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E35E3606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kmu1TGSu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556537; x=1828092537;
  h=date:from:to:cc:subject:message-id;
  bh=HW8EO7koLXT9PXJaUBlnC9e8Dd7axuJbghL1I2qlcCA=;
  b=Kmu1TGSuzxTt4OWJruKFCkA4yzfd+62zXb2PF9nO/P+NQO5gM77YZ2yi
   BgMrxeZn2MFeyws3MCTVXYrLpvaBx0k6C+bSLEC56R+cSPcqTXUKwIjNh
   S1m+kf9aFtf0jqNiRh3Us1RKJQt2kk+cSAuxss8ig+Bk7fnT4N47UvN8d
   P1MaddFq86xEWZIVOShFVRjL48fTySLjGlpaqupVoP5GO1H01j5mn9PrI
   Lzc0qE2sNuTp5yrThoGuzodV6Ml4A2YoJ39UOrHw6z6eFgU7+OOh3345k
   sg7iY+aKljQgaA/vEjlXnaaXFfQ3ldmYN4Zxiezt9JGjJDfJskCABuKOc
   g==;
X-CSE-ConnectionGUID: PuKHTid8Q+WS8sycFrqh1g==
X-CSE-MsgGUID: Cv6ntXMKRZONufZaGjTUHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393278"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393278"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: uwV6VKVSQeK2LvLnDKbP2w==
X-CSE-MsgGUID: 6L2xHWGnQomsJeU851hePg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930770"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQF-000000004vE-3j4X;
	Sun, 06 Dec 2026 11:28:51 +0000
Date: Sun, 06 Dec 2026 12:28:45 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12 0/1]
 kernel/trace/trace_events.c:2807:6: warning: no previous prototype for
 function 'remove_event_from_tracers'
Message-ID: <20261205104009.fhmPlULo-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Alice,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android16-6.12
head:   a1937e6fef34d96ccbd14616597e1909310c6bfa
commit: 43c26111cafa87d81570c63d96c497e13ec883da [0/1] ANDROID: binder: unload C Binder trace events
config: i386-randconfig-2105-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205104009.fhmPlULo-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205104009.fhmPlULo-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205104009.fhmPlULo-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/trace/trace_events.c:2807:6: warning: no previous prototype for function 'remove_event_from_tracers' [-Wmissing-prototypes]
    2807 | void remove_event_from_tracers(struct trace_event_call *call)
         |      ^
   kernel/trace/trace_events.c:2807:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    2807 | void remove_event_from_tracers(struct trace_event_call *call)
         | ^
         | static 
   1 warning generated.


vim +/remove_event_from_tracers +2807 kernel/trace/trace_events.c

  2806	
> 2807	void remove_event_from_tracers(struct trace_event_call *call)
  2808	{
  2809		struct trace_event_file *file;
  2810		struct trace_array *tr;
  2811	
  2812		do_for_each_event_file_safe(tr, file) {
  2813			if (file->event_call != call)
  2814				continue;
  2815	
  2816			remove_event_file_dir(file);
  2817			/*
  2818			 * The do_for_each_event_file_safe() is
  2819			 * a double loop. After finding the call for this
  2820			 * trace_array, we use break to jump to the next
  2821			 * trace_array.
  2822			 */
  2823			break;
  2824		} while_for_each_event_file();
  2825	}
  2826	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
