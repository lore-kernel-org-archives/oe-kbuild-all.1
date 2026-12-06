Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556536;
	b=a5zVj7UD4SiKqX8Ov3mNrVU1VRSUXDMOfiXqdEAbUvCSGUXuUO8hRAuw7ayHUMl4paJi
	 fLTWSwlGNmRu/sn/5bzeQDKSZEAa1RDPqgQC7ZJXPFDXvmS2PJ4yVsiJW5CJA5e5Y08u6
	 GLZByLaaEOrGaRFw1WELJHM29oLJoFwk7aC0rCohdhiATWc7uBCVm3+HU4LgjAh344eoQ
	 cdO+sAjYWimJfnTSEhQ4+tb8qTZskhz47FV7JPcsQMFJHrxidpppw20e228fG6m33B5Tb
	 bP5+HGgagB8sedfQtqAWOlfFBMI0h6uCEiPNH4ipsRdRe9fImRAzPLEhMLFjx9TyWWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556536;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tZUnPQkTcu2Ec2jtYlAaICbkrUioebJ19Xe3LvomDV4=;
	b=gIIeJe4FJ6BLtIhmPweQ7TCVCO7m7q5JK2RQ6NhgBCoFkURUukB2nFZpbPxUtimR0QJR
	 InUpDtPLDZUJbhpVjeoCWvV+9quxwFcsK9MCYn8lbDGXi18lbWHW2xlcPbPSEr/5Rm+Qw
	 a/2KBBqb/v5kLsJYauv2QeZRaP6r0tXYecS8rMxtraY7n5GtmqsnCNzNTkDyEh9XrtRiD
	 XWFXGgAlQPaCDYVIOWMhmzMrHkDA8Gac5vk3+Cp74qLyePrlxtlMl2a+gPhcdcyFgJEVJ
	 u7ZKfPOcGtzC/Pph0tQv7Lzig+r29iylNwkvkhcepAJDhnv6i4zakWMy858Rkbxrk2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dj9hiNJW;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC23C606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC23C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dj9hiNJW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556535; x=1828092535;
  h=date:from:to:cc:subject:message-id;
  bh=tZUnPQkTcu2Ec2jtYlAaICbkrUioebJ19Xe3LvomDV4=;
  b=Dj9hiNJWzJ/KD36VPWc0Pzufe11UBE2kU9WmVudA6uLbvg49Xfjmrhdm
   4rrSyIZ+/OZ7fnuCxkTbN4XbO0G+8pzFeu0wN32eJdZUZ7v/3yvZeYroM
   hHoaimcliuxL+EeVSti3dDgwNlwuDwHBhPSH/ijD9jxhjMcBtbCmgJEnu
   HYeSQEue4W5s0PVJuPMT+jA2BCKnbw/eWW65OdSsQF0wof7IUpsugO9Zm
   CKuwGcowa/R7yX3yofq0l5biqRslYUVJXIA6d3ZiRBYnU5mT2koENULwH
   BXwt2UxTBus/9ISYJexoNLOBShryzp437/v1afUJTqy/nx+nGW3NkXUSl
   w==;
X-CSE-ConnectionGUID: XE/dWQ2cQVeC2UuEVFG8Ew==
X-CSE-MsgGUID: YkUXgmDrQoSWH+h2Z3PaeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498685"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498685"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:54 -0800
X-CSE-ConnectionGUID: ame3Z7LWQ/6WCMv+rxOuyA==
X-CSE-MsgGUID: 4p2Ma4D9Rdm1QSjIvBf9Og==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804085"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQF-000000004vG-3uA7;
	Sun, 06 Dec 2026 11:28:51 +0000
Date: Sun, 06 Dec 2026 12:28:44 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12 1/1]
 kernel/trace/trace_events.c:2807:6: warning: no previous prototype for
 'remove_event_from_tracers'
Message-ID: <20261205103818.f6klLiDd-lkp@intel.com>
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
commit: 43c26111cafa87d81570c63d96c497e13ec883da [1/1] ANDROID: binder: unload C Binder trace events
config: arm-randconfig-2002-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205103818.f6klLiDd-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205103818.f6klLiDd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205103818.f6klLiDd-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/trace/trace_events.c:2807:6: warning: no previous prototype for 'remove_event_from_tracers' [-Wmissing-prototypes]
    void remove_event_from_tracers(struct trace_event_call *call)
         ^~~~~~~~~~~~~~~~~~~~~~~~~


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
