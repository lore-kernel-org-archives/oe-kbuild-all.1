Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925157;
	b=oSVHOMvhlNCYAhf4M1ZZ22jEdsdpiRzoX4UDs3QQogpzEZPAlAKLqgAnRyAcbRTUfJS9
	 P0Z2ZznMHICIIza+SyPq+PvtSEvrzk54zRp4uDLWlc4EeedpC012XO9e9NJ0sExzuJY8O
	 lPBJ0vU+dJ0GXZuaARk3Tq9s37FWHkmdfqv3upQa3VGT9oHh3CMmihzACih88wAAMAFJN
	 gx/6R52HpXqrrMT7cDoXD/U6UCzbD/5JREI0MJdQTqYArfdupYBgqV4A3o8rO3q/42Ylm
	 P2EwDjcc7UnVeT4rgqguWS6e5LhCYsaSQ61XwABWfZFJj/6cDzmDSB9jKcHr5bjeI4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925157;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wk0RDTZliTa1LJz77R6/nMBj3qH7DD2/qkfz2mqWuiM=;
	b=0NvfOKCYzYUaKY+Lh9P2lbFdbHZFmeL1k1Ni5zpfv94HWjTMHZhHxoTx8DtIQRmtlbUx
	 fa0OvyMKY9lElH/oWhs3CXF7NE5qNpT53pRqLe8Auf5WKblCy7A/C7QvqikhbTG8BStl+
	 yZ0TRsZD7T+eaBrRS4lSJFIxG9UMK1uhBoP8TStJoDrdEKB+1r8xSjod/tosbuIK1wQig
	 rcmG0Yi3kOEfHBAC6XXkb7BfzkpaAy9U8Vm0ogOE/bnr+9XSh1J6Bb7DfxmJ+VEKvkkHm
	 G54ABNRSZ77IU7hF4XdQKwopQS1Kev12pBm5b/e/RSGLtr3n5dwL+Lj0HLQv1Rqy41g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=djW6xoRQ;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580B2606A6BA
	for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 17:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 580B2606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=djW6xoRQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796925158; x=1828461158;
  h=date:from:to:cc:subject:message-id;
  bh=wk0RDTZliTa1LJz77R6/nMBj3qH7DD2/qkfz2mqWuiM=;
  b=djW6xoRQIdL4mqCq6N59K4vJnqQIMbf7GMAdnUHs89ThbO/WbSEKnUzY
   3ZGbSsmSMj316U5PxI5PrEPT3b3FG8XNE80rE/691P3gVcc8CnaQnrxuj
   L7DHdpYfFNRO/YmK0ZtpnWvWtVdfZCrwRFYxHoS99jacyLIhyPCp9Ok33
   QH/FmfAZgp7E2VrGv9DfUqYr1NYOFR///diPvmEztZy2y9+r1SeqVscU8
   b5ERZbyzIXL6GVLI0ISfzarrJ8JGKp1tZKRltV61vD+4MNg5eRfnQ9T0u
   67faLtFQXlUJoMVUVw6SE3RLRSHeP9zB3p+CRedSfhzBWVzpxIrh9NG59
   A==;
X-CSE-ConnectionGUID: EyUS+mXbQ0e8T9AQYRWEHw==
X-CSE-MsgGUID: 0yBuUC5AQXGgawbvmlC+aA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5853563"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5853563"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 09:52:32 -0800
X-CSE-ConnectionGUID: 0LUQlSKhQ0OWL/Q26a5ulw==
X-CSE-MsgGUID: fff87OjBQkuchzv3IGNdwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="16185556"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 10 Dec 2026 09:52:30 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbiJf-000000001au-3bR1;
	Thu, 10 Dec 2026 17:52:27 +0000
Date: Thu, 10 Dec 2026 18:52:17 +0100
From: kernel test robot <lkp@intel.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [superna9999:topic/sm8650/lpass-cpu-fixes 3/15]
 sound/soc/qcom/common.c:526:6: error: implicit declaration of function
 'qcom_snd_is_wcd_jack_link'; did you mean 'qcom_snd_setup_dai_link'?
Message-ID: <20261210184035.Lp7iOhQ7-lkp@intel.com>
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
config: xtensa-randconfig-2200-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210184035.Lp7iOhQ7-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210184035.Lp7iOhQ7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210184035.Lp7iOhQ7-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/soc/qcom/common.c: In function 'qcom_snd_wcd_jack_cleanup':
>> sound/soc/qcom/common.c:526:6: error: implicit declaration of function 'qcom_snd_is_wcd_jack_link'; did you mean 'qcom_snd_setup_dai_link'? [-Werror=implicit-function-declaration]
     if (qcom_snd_is_wcd_jack_link(rtd))
         ^~~~~~~~~~~~~~~~~~~~~~~~~
         qcom_snd_setup_dai_link
   cc1: some warnings being treated as errors


vim +526 sound/soc/qcom/common.c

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
