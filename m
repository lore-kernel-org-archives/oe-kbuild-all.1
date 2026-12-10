Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928814;
	b=VwcrAVwFmgTMuFsPf5O883bYL+HtucDcl5FLNx40wvuXq0lTCaPegJzEftXkQaAv5FxP
	 X6F/9T2Cj0DSpunKcDLxONtU215MvLohN6bC+GTfKE2406s9sZwDCAzg9/ge9rUHFrZZn
	 gjmIUYa5h1WgVO2PVyakuIgyowVdIqhU2dK4z3BT+pyzBV6kABUFkzo0mpSjHWrRMHmqS
	 hUUdg+76+KZqqX6VeY4o0eF+OIz1wqplXBqmPmbGAKgCfHNIbtZkFb/hwfUTqGXejENza
	 Xn/GnDG72WcIbxXvHZk0YAqZ8Ndg1l3Deh+tnAm7+nTqSPjLIatIS1kD38YfBDsBgNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928814;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CV6D9zxXbNMWf7DMSaR0yXryzhI5eY7hUlZndoZjdgM=;
	b=E84Jl53OVkqXzWyXPzuMQCFJvYkopGyiGs4Vpwg31iKV87mq/rPAoR90Z1uGGd4ypQ4E
	 8Z+25W0XHiMBGJSQBfuJLSvXlZyIhNV3jm43UUlMIZEoy68WKfTgQbAVISHqIR7tOVPFu
	 el+b9xjoL5I/dDmAtXN/V4Jnje2gQODLkWhyOr87eSaFPxrPOtZDx/MGpmoM97EsfU6jt
	 qvdQEizHIcNr8SQBIzgIVSthq67qC7eJxvQkpSeepu2fI6H6IXh2bgAAdufVVs8IhBKRj
	 0x0uZCwa33IRuRXhVAM7ErJFTUs6sySN32ZGavPj9/mdPcWgull/f3wCZ9bUkizb5Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZdX23c20;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC1B606A31D
	for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 18:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZdX23c20
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796928813; x=1828464813;
  h=date:from:to:cc:subject:message-id;
  bh=CV6D9zxXbNMWf7DMSaR0yXryzhI5eY7hUlZndoZjdgM=;
  b=ZdX23c20Sf7mR8XNzaTAozZ3iGdxwimvcF/Md9SFWGeWRO+BWq6pbzF7
   1L2TTPnhBrGgGVtkw0NWRp9/ozjKkovLRlCM7k4vy6fPmJCtsWKspvNqB
   uv9lk77ZZ7Cx5OFYoaoXiXysrt9zhdYp8A9wGNqaCB0HpdFY/Zm7wh4sX
   4vv5cu9UoWeSCjgslYLZqP3lxw1KpoKf7JY4kRgw8D/YK4lifOJn/qBa5
   iPZpnkvxnWBDBPqASRmdzxei0fnlbhz7Hk/t/OtYYuh8XVAjrwEZWAAWy
   poqNCKyid1S2+349TyooUtsNgIs3X9Y+ZVqsoMU6O5mxvsf8X8suy3Rj/
   g==;
X-CSE-ConnectionGUID: MXXML1VZTSSR+tmac2XTQQ==
X-CSE-MsgGUID: K+Gw38dhS/SWbCIHHYtigw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5949100"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5949100"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 10:53:32 -0800
X-CSE-ConnectionGUID: MM5xTcInS0SFbLw0V0P8gA==
X-CSE-MsgGUID: AZKkjXzKSdir0QQHCoZuoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15551088"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 10:53:31 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbjGi-000000001bX-2fR2;
	Thu, 10 Dec 2026 18:53:28 +0000
Date: Thu, 10 Dec 2026 19:53:18 +0100
From: kernel test robot <lkp@intel.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [superna9999:topic/sm8650/lpass-cpu-fixes 3/15]
 sound/soc/qcom/common.c:526:6: error: call to undeclared function
 'qcom_snd_is_wcd_jack_link'; ISO C99 and later do not support implicit
 function declarations
Message-ID: <20261210194547.NBh7fFbW-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/superna9999/linux topic/sm8650/lpass-cpu-fixes
head:   5b1410ff5c7576933c31161d346ab6469a3119f0
commit: 23489c038837b895925cabad8e458f9e6315888f [3/15] ASoC: qcom: sc8280xp: cleanup the WCD headset jack on exit
config: s390-randconfig-2200-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210194547.NBh7fFbW-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210194547.NBh7fFbW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210194547.NBh7fFbW-lkp@intel.com/

All errors (new ones prefixed by >>):

>> sound/soc/qcom/common.c:526:6: error: call to undeclared function 'qcom_snd_is_wcd_jack_link'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     526 |         if (qcom_snd_is_wcd_jack_link(rtd))
         |             ^
   1 error generated.


vim +/qcom_snd_is_wcd_jack_link +526 sound/soc/qcom/common.c

   523	
   524	void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup)
   525	{
 > 526		if (qcom_snd_is_wcd_jack_link(rtd))
   527			qcom_snd_headset_jack_cleanup(rtd);
   528	
   529		*jack_setup = false;
   530	}
   531	EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_cleanup);
   532	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
