Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797748141;
	b=wv8eTKczoSv240IfEq+OtZFrUa7ICbbIi8ddf3Am7noyepJXaeEeWM9bSq/ynDQFG/MR
	 XpgyDxxNBHIzigYQ2+ALXS8xnh0amlwMtiAyH1au/x1VWbMpef3MhBfPzNZcy8+Mixu2e
	 v5cklLea3OSPTpVPrt/IOjPbduDKHRH8nmlktYkVvC2EgUet9wL6kC58crftovn1CCB7t
	 Bhk60EEFoRL4WDLBpt2PPCl2yvLSWQTrFh119zIG/57kZwnAWPiQ+C9uQ0gw2EQAp+ASz
	 W8qN9VZHEE9fcIUGN/w77ROtAy4HIO72ioKO0YZW3Tnp3Pwf0PsyE8ve0YzORF0dpAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797748141;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2rM0yuhWMxz/Xph4rBcBgFZbraXpEmiHzro74+p1WV4=;
	b=Qxy5UWggO1JzZIcf5DqU0DpPAAoA2oKHmXDj6+XnPS6BfL+OyXfpKzMZ4Vpb7Cu+TkY2
	 qce5a2K1PYvCLNvKFUQ0YchnO/l0L4i3hOCuB7PQy2chLej79GDUyrb4S47JYM+tWjHgX
	 PGDnK22jWEtN8FVKEF9tJTyJlJwXXb4UnKS1u8wDSJTg9k4VDfN3ceyedWC1F6RQ+/c6g
	 ReznJqipjTcmg/qTLTFh5Jf1tmdcEmF/BOE3avAkfGd/Wz213+14NljeOUVTTkrBOUoXv
	 rm7OjrvkCDJ2XiXB30e5JJvQZn5v4q1mTulvOpN0kWghUYyqS5nokJhpNEAM/YpeXNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mDLZJmAQ;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE61F606A32F
	for <oe-kbuild-all@lists.linux.dev>; Sun, 20 Dec 2026 06:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE61F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mDLZJmAQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797748141; x=1829284141;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=2rM0yuhWMxz/Xph4rBcBgFZbraXpEmiHzro74+p1WV4=;
  b=mDLZJmAQQBZAi9YepZU2XpnyYOgOVAZT4pPDYQGgfeZgcHetiSecAcWS
   +olEEHkOalck84vgQ7z+137ZzILQn23oxyU4rZzXfIvjUTGUawr8YgwMJ
   RpWL9IyyQ3yxXv93BQpmGLLOflz9D4s0bnNRsHil0AfbBg3V2tXGTiztl
   OkLDv9C+rQ6YDdBQa0tCeif9aTnLje7uWexgKWNawGi2oR6Xuc+SmBwo5
   vXe30TOql1BinHeesDThfmVQfkSh9xi7BZkT+KS+6NdLMJ2HDZPdmMGTE
   Eo3gHymzftMsmP0aIAPMzC/sx7Z+TYvhDDf6H8i2M4m0KuTjK/8voHRiU
   g==;
X-CSE-ConnectionGUID: UTZFcrjgQBakvQLK5g3YQQ==
X-CSE-MsgGUID: X8kvzwnbRRCMnYnFjmRDaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6875776"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6875776"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 22:28:57 -0800
X-CSE-ConnectionGUID: RMbpKIwDRzmfL0ZDSmnJGw==
X-CSE-MsgGUID: zUEB6lheR9OtqevOs6cc9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18431599"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 19 Dec 2026 22:28:56 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfAPe-000000005Fx-032L;
	Sun, 20 Dec 2026 06:28:54 +0000
Date: Sun, 20 Dec 2026 07:28:27 +0100
From: kernel test robot <lkp@intel.com>
To: Jani Nikula <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: oe-kbuild-all@lists.linux.dev, dri-devel@lists.freedesktop.org,
	jani.nikula@intel.com, jeevan.b@intel.com
Subject: Re: [PATCH v4 3/4] drm/intel-display: introduce new kernel module
 for Intel display
Message-ID: <20261220072727.gaL5WqqF-lkp@intel.com>
References: <7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula@intel.com>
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
In-Reply-To: <7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula@intel.com>

Hi Jani,

kernel test robot noticed the following build errors:

[auto build test ERROR on 8edd09dce60210eccc19c11e1842f281183027a3]

url:    https://github.com/intel-lab-lkp/linux/commits/Jani-Nikula/drm-xe-display-remove-xe-display-kunit-tests/20261217-193613
base:   8edd09dce60210eccc19c11e1842f281183027a3
patch link:    https://lore.kernel.org/r/7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula%40intel.com
patch subject: [PATCH v4 3/4] drm/intel-display: introduce new kernel module for Intel display
config: parisc-defconfig (https://download.01.org/0day-ci/archive/20261220/20261220072727.gaL5WqqF-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220072727.gaL5WqqF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261220072727.gaL5WqqF-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dsc_setup_rc_params' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_dcs_read' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_dcs_nop' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_create_packet' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dsc_dp_pps_header_init' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_attach' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_dcs_write' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dsc_compute_rc_parameters' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_hdcp_update_content_protection' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_generic_write' undefined!
WARNING: modpost: suppressed 11 unresolved symbol warnings because there were too many)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
