Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211151;
	b=eyoBP1dVgP8Stm3GAOVf6znZp3uWKaFCpgSLsPrmKs3GSTyQIpaAtHIyM0+L9i0oLB/a
	 JUpEb8AvaFcWy4mWU81I+LXArRtzxwVm6EegalzLAGKBUvvz9TVwSfsBK8xF2LKA5vdbL
	 +wrMIWXCUtvuRMxYf/Qt3gEU30qcpZMIMvrL5evt1qP434zmGPR2279kagth7LGLfqlfa
	 w1N2swL7BwW0HLR0NOfTRy2ftlkox4xvDXJDj2xxzAYLf6c5tMUy0ISizqHwWKTfaCiTG
	 XbSDW6zKfjZgzca8HyfvT5mj3j67fOaHrbN4mUvFTA7w/67wtnMjc9viytGTywOlQBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211151;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=z890SaIxSe9Yr76InZSUMHx1olhRNQZcmCxbPOLpsQc=;
	b=ZZFvdnLMFfMziOSWXVkW1a6HoCNJ+pOTg6wKLuV6ek9sJ5vIXIoxFUkMlzKasORF9FGf
	 qM/9z9wL5hd5ZZJAReCAOWM34XVhHSQvv+xqWHCNkbGwUX6AUJh9L5wEYmBJHVHCjhL/L
	 cf6VFmtHIwqAoS7PS7pggGZoO0pFeO0RaXPt7JjwRqIGUY13cKGbwLdqzEY5Fi7KXmdvT
	 9re43STi7+gRFdCb1ZUIr4Ju+9U6awz4Be7GQLOWrp1szFV+HUzfFPM02wkzSXdVnrfYE
	 ef5FGjisG6z4TOFMfSp3MXq4/KLOlM6Elxtwek7IMnF8QRZZeW4uo9m93s+R54qrakg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y0dxK1Cg;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782C8606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 15:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 782C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y0dxK1Cg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798211149; x=1829747149;
  h=date:from:to:cc:subject:message-id;
  bh=z890SaIxSe9Yr76InZSUMHx1olhRNQZcmCxbPOLpsQc=;
  b=Y0dxK1Cg6OJIYlX4X2Q/c3fitLlpV9Mt6HGqmOwXgBkUnMNq9C6wychX
   iZhHesDE7ZXpABfym5IGrZU+7/qfoKOKeU3/AwUi7BXw/JYzBVzd8KcWW
   3/xGU1uS+SxIwOjyGi5I35SXyJUWNfmO1Ma4dv3mqYKPONhkjdjCFZG45
   d41OXqBUVkWwRZFYzyL4z/r9rL+oNG9m3yTmtPmmNUkeMlXiaGw51GnZn
   hBDQIuuEU9gYiitiAcjDeI2C4HauYmMSYMa5sM3qxwjYD7YtFuz/bbX7I
   alQaJvsoqRDW+N2mmkLd54esAwf0HWL/VqMcU6id80RFCsHJ7Nl5BcmWa
   Q==;
X-CSE-ConnectionGUID: CVFhEQMWRdCwfRdmWiM53w==
X-CSE-MsgGUID: aexYnxZmTH2jSkFZHHrDhw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7212274"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7212274"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 07:05:49 -0800
X-CSE-ConnectionGUID: RIS1AcJHSWqsvG1pu2raRg==
X-CSE-MsgGUID: yyP+iNLTRieLGISTa3WcPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19451441"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 25 Dec 2026 07:05:48 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh6rZ-000000002RT-1iF7;
	Fri, 25 Dec 2026 15:05:45 +0000
Date: Fri, 25 Dec 2026 16:05:30 +0100
From: kernel test robot <lkp@intel.com>
To: steven@liquorix.net
Cc: oe-kbuild-all@lists.linux.dev
Subject: [zen:7.4/zen-sauce 4/30]
 sound/soc/codecs/wm_adsp_fw_find_test.c:310:75: warning: '%s' directive
 output may be truncated writing up to 44 bytes into a region of size between
 6 and 86
Message-ID: <20261225155937.GVXLDK0g-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/zen-kernel/zen-kernel 7.4/zen-sauce
head:   753a56fe8d8b703c2ab62468d1553dd569d18249
commit: c00c08ba8f76e747948b631846dfd7ce989cf6bd [4/30] ZEN: Restore CONFIG_OPTIMIZE_FOR_PERFORMANCE_O3
config: openrisc-randconfig-r2309-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225155937.GVXLDK0g-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225155937.GVXLDK0g-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225155937.GVXLDK0g-lkp@intel.com/

All warnings (new ones prefixed by >>):

   sound/soc/codecs/wm_adsp_fw_find_test.c: In function 'wm_adsp_fw_find_pick_gen_params':
>> sound/soc/codecs/wm_adsp_fw_find_test.c:310:75: warning: '%s' directive output may be truncated writing up to 44 bytes into a region of size between 6 and 86 [-Wformat-truncation=]
     310 |                  "%s %s fwf_name:%s system:%s alsa_name:%s %s expects:(%s %s)",
         |                                                                           ^~
   In function 'wm_adsp_fw_find_test_param_desc',
       inlined from 'wm_adsp_fw_find_pick_gen_params' at sound/soc/codecs/wm_adsp_fw_find_test.c:1217:1:
   sound/soc/codecs/wm_adsp_fw_find_test.c:309:9: note: 'snprintf' output 44 or more bytes (assuming 168) into a destination of size 128
     309 |         snprintf(desc, KUNIT_PARAM_DESC_SIZE,
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     310 |                  "%s %s fwf_name:%s system:%s alsa_name:%s %s expects:(%s %s)",
         |                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     311 |                   param->part, param->dsp_name,
         |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     312 |                   param->fwf_name ? param->fwf_name : "",
         |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     313 |                   param->system_name ? param->system_name : "",
         |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     314 |                   param->alsa_name ? param->alsa_name : "",
         |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     315 |                   param->wmfw_optional ? "wmfw_optional" : "",
         |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     316 |                   param->expect_wmfw ? param->expect_wmfw : "",
         |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     317 |                   param->expect_bin ? param->expect_bin : "");
         |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


vim +310 sound/soc/codecs/wm_adsp_fw_find_test.c

bf2d44d07de726b Richard Fitzgerald 2026-03-10  305  
bf2d44d07de726b Richard Fitzgerald 2026-03-10  306  static void wm_adsp_fw_find_test_param_desc(const struct wm_adsp_fw_find_test_params *param,
bf2d44d07de726b Richard Fitzgerald 2026-03-10  307  					    char *desc)
bf2d44d07de726b Richard Fitzgerald 2026-03-10  308  {
bf2d44d07de726b Richard Fitzgerald 2026-03-10  309  	snprintf(desc, KUNIT_PARAM_DESC_SIZE,
bf2d44d07de726b Richard Fitzgerald 2026-03-10 @310  		 "%s %s fwf_name:%s system:%s alsa_name:%s %s expects:(%s %s)",
bf2d44d07de726b Richard Fitzgerald 2026-03-10  311  		  param->part, param->dsp_name,
bf2d44d07de726b Richard Fitzgerald 2026-03-10  312  		  param->fwf_name ? param->fwf_name : "",
bf2d44d07de726b Richard Fitzgerald 2026-03-10  313  		  param->system_name ? param->system_name : "",
bf2d44d07de726b Richard Fitzgerald 2026-03-10  314  		  param->alsa_name ? param->alsa_name : "",
bf2d44d07de726b Richard Fitzgerald 2026-03-10  315  		  param->wmfw_optional ? "wmfw_optional" : "",
bf2d44d07de726b Richard Fitzgerald 2026-03-10  316  		  param->expect_wmfw ? param->expect_wmfw : "",
bf2d44d07de726b Richard Fitzgerald 2026-03-10  317  		  param->expect_bin ? param->expect_bin : "");
bf2d44d07de726b Richard Fitzgerald 2026-03-10  318  }
bf2d44d07de726b Richard Fitzgerald 2026-03-10  319  

:::::: The code at line 310 was first introduced by commit
:::::: bf2d44d07de726b0393439cb4d4defc5cf89a4fc ASoC: wm_adsp: Add kunit test for firmware file search

:::::: TO: Richard Fitzgerald <rf@opensource.cirrus.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
