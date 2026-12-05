Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464564;
	b=SLqCnRTNNWXxrfjl8qLLwTzaGRyg+0dbgs5ftRCZA5vV+P8h3nWZNdLXhLQ80vBUrR9t
	 2y1RRFtiY730q+a1JHTn0M056YHsxEQi1Hy58gD/sPzm/mYDvaoodKf8vAIPuUdkTOI8p
	 CGTimKtkBbv1O87y9eQTxlPbHYLk/CBWTgfd1yHBspO04K+fhr7vRCGD6Tvz5ZMCFuuVk
	 Po13DpiAoweZ43HEyKuR0TmM64hMy9pO5vFwPx0DtmB1gkbNAIb5fSGAQ/mI+bRRRHs87
	 HWMXfW7q2A5HF/3AahHDqoTZnSCX14l8aFISgsnCOvq0NhCAbOf5uO/AJwmQ6s1i2aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464564;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yyv7/iVhpC41rnJW13784hOJxgv47J1aNLy3+jK4EDo=;
	b=Uj7HvG/QGb6FvUDbZcgdm5lJl6itJliGyJz0jkgZN4FiSc8jPi/39rpb0fQo04Xaz9AU
	 zWwdxr8JJmY6gAOEpKqSwCQZGPVHZs5w2zh6Q9f0nck8J7kGtsdByYRJKnV7BvnzCOQrg
	 VJfsyG7S4jgm5Afh0/eTVpBaFt87wSQKfDSUQ34S7gs+QlQrmSSBWKx+ZqszWg5i98hvO
	 rfKR6xFCezeyCuXV93YyzC/JAniw43SBIrs1IJ/XNttM6vBf0iSpSQVponVtJ+R30TyFJ
	 akN67zFYW/9iYEzK8nmcz6BlzxhfI/V53/AqCOI/wNIjluJzkyYlu0AJSX8VAP2+k2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JPBxveIL;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841E9606A33D
	for <oe-kbuild-all@lists.linux.dev>; Sat,  5 Dec 2026 09:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 841E9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JPBxveIL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464564; x=1828000564;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=yyv7/iVhpC41rnJW13784hOJxgv47J1aNLy3+jK4EDo=;
  b=JPBxveILNw3YvpHRiqYoYt9vyTsRliw0G/vSp2yTHO/HkEB9a0ErDQ3d
   3ctbTDJPPicGcLKrb7dwA4Np3megGueYIBsT0npwefGt1LqJwIAuC1AIP
   DBotAsHfKClgzlJPZ2+XwDDcejET252kZxHEBj9ZgDOh993IwZqoeivJ9
   kwFV3e4ZriBIABulD7qQuojkeq92VAR5RFSEYLigiO5Lostyq389sUhJD
   mdNMeOlnl413dSGuKJO/P5UTH2+Zf53UL/E2sRL2qaK8tDAQ4mWwgHh0y
   u8rSCSZWFEwuoLoy6cFWqtSvDnl2+YjlIsZ7kSbI9s8WmYP40TIoG1jkF
   w==;
X-CSE-ConnectionGUID: mgw4sKmjT1Oma+l/Z0XnAQ==
X-CSE-MsgGUID: BMohdfsJSnKuqNo6dt8hlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457052"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457052"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: bLqgJ70wT2+Vjis8wGOhJg==
X-CSE-MsgGUID: bWo7RoraT/+sNcQu198bUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169147"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUm-00000001m1T-2zgE;
	Sat, 05 Dec 2026 09:55:56 +0000
Date: Sat, 5 Dec 2026 17:55:11 +0800
From: kernel test robot <lkp@intel.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: oe-kbuild-all@lists.linux.dev, derekjohn.clark@gmail.com, i@rong.moe,
	hansg@kernel.org, ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 05/13] platform/x86: lenovo: tlmi: New tlmi driver for
 common WMI implementation
Message-ID: <20261205012559.FBN3JiSI-lkp@intel.com>
References: <20261204022032.3074618-6-mpearson-lenovo@squebb.ca>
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
In-Reply-To: <20261204022032.3074618-6-mpearson-lenovo@squebb.ca>

Hi Mark,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc5 next-20261203]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Mark-Pearson/platform-x86-lenovo-think-lmi-Convert-name-arrays-to-pointers/20261203-212010
base:   linus/master
patch link:    https://lore.kernel.org/r/20261204022032.3074618-6-mpearson-lenovo%40squebb.ca
patch subject: [PATCH 05/13] platform/x86: lenovo: tlmi: New tlmi driver for common WMI implementation
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261205/20261205012559.FBN3JiSI-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205012559.FBN3JiSI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205012559.FBN3JiSI-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/platform/x86/lenovo/tlmi-config.c: In function 'tlmi_config_probe':
>> drivers/platform/x86/lenovo/tlmi-config.c:73:73: error: implicit declaration of function 'MKDEV' [-Wimplicit-function-declaration]
      73 |         td->class_dev = device_create(&firmware_attributes_class, NULL, MKDEV(0, 0),
         |                                                                         ^~~~~


vim +/MKDEV +73 drivers/platform/x86/lenovo/tlmi-config.c

    52	
    53	static int tlmi_config_probe(struct wmi_device *wdev, const void *context)
    54	{
    55		struct component_match *match = NULL;
    56		guid_t tlmi_attr_guid;
    57		struct think_lmi *td;
    58		int ret;
    59	
    60		guid_parse(TLMI_ATTRIBUTE_GUID, &tlmi_attr_guid);
    61	
    62		/* At minimum need to support BIOS settings */
    63		if (!wmidev_exists(&tlmi_attr_guid))
    64			return -EOPNOTSUPP;
    65	
    66		td = devm_kzalloc(&wdev->dev, sizeof(struct think_lmi), GFP_KERNEL);
    67		if (!td)
    68			return -ENOMEM;
    69	
    70		td->config_wdev = wdev;
    71		dev_set_drvdata(&wdev->dev, td);
    72	
  > 73		td->class_dev = device_create(&firmware_attributes_class, NULL, MKDEV(0, 0),
    74					      NULL, "%s", "tlmi");
    75		if (IS_ERR(td->class_dev))
    76			return PTR_ERR(td->class_dev);
    77		dev_set_drvdata(td->class_dev, td);
    78	
    79		/* Register the other components */
    80		tlmi_attr_match_add(&wdev->dev, &match);
    81	
    82		ret = component_master_add_with_match(&wdev->dev, &aggregate_ops, match);
    83		if (ret)
    84			device_unregister(td->class_dev);
    85	
    86		return ret;
    87	}
    88	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
