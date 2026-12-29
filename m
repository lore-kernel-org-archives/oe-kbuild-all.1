Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579936;
	b=FprLC0h6kuZPqB2X8KGGZug6Q5ezfYF7FfqW+DIwbNLZY3zIrAVBGX7vUX89NyUIJUeU
	 STWlPu3kzEenrZVsrMMHxQdOoYhgDkW3j5IXY6anYsrayRg7rvrxn/fUuRCWpX/lnhreX
	 P8ny70LrX0AQpqhSTpz6eb3Amp+zuD/KjCReBF1Q3wSwJzRJv7jARCS7XPWFU8Qy7rRyZ
	 UJ65gCVIFBMRHvai0jDOWvcUjPlc9TILJBN2vXm5lVSDGUJRNKpJwSctSQeIfSlLuf75C
	 rdKw9liETNQQ/2nIqNfZpyNZKflML9kIQCczWx1/ClNReWqYGP2LbAwLX2KmmuIKWLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579936;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=z6H9jOcgp1fw0fng6CuIFdgF8XIhsqTz8Ava+mhK4/s=;
	b=1cBi26wnqsPYFH92odQ5ryBgnXwdniQIL/JPO3hBex3UuPlcJ3Xp+1Es7ydU5TWxCXxq
	 ZgjP1OvhF0HOybvqrwJb1cMrJhW9nUwEl0MsIlcEAaGOyBWgxsjUxnSmP/Z/aoBMbLuz/
	 fNLp4x3+MiDqWXBKCYQqoZsne5nd/Pv1F2AzcYUrpzyU4HXAZNZYZy4aPzRVi5Hr0//Jj
	 gh92wqrINQlY8fJRwgeTCmErk2CJsoNsORZyxEx9ku8gVfOrtvboF9jmGJmxg0fXih6Ov
	 8VTPvPYh1PAB4lk8B1vJ92isqXrNVgKOlW6AdsR9MachrEjuZNr3IzYy3ovX3dnmdtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j3LVl27h;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3C5606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 21:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B3C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j3LVl27h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798579934; x=1830115934;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=z6H9jOcgp1fw0fng6CuIFdgF8XIhsqTz8Ava+mhK4/s=;
  b=j3LVl27hX66sDwBTd7qK9Ua8U87HBE7bmQc0jaSFkVFOkPWzRzBx4PNf
   N+LTqi87Dl83RJ3Rq78NWpI9RCpzV1VHAoEbH1l2b4dP37xrvCGGdUSwh
   y8TLVbOmFmnRNlWpeNEVWxxe8A4MK8LJasK9UGaiQW2FLjk3SkEdFl4jF
   e8xSMEze03w70vkphxzoznqao2UwvoIscOyXm3pvI19y8fR2jxjNu63TG
   WNxjBFXq+MZZh/1aNCCm/iBubG2LbB1OdI2vweh5dtBUhUcQJXL856lNd
   qfk5XgcJNyXj6FZ+bq5eDOugS/cy65y/LgTxoK/rH2rt8uVDw4uE92UUr
   A==;
X-CSE-ConnectionGUID: EZma0kGQQXCo8DXzTA5M7Q==
X-CSE-MsgGUID: aMCOuRizQ86f0baWL8CO2g==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7534683"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7534683"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 13:32:14 -0800
X-CSE-ConnectionGUID: +2bFeO/QSKuAMMPsSLMH0g==
X-CSE-MsgGUID: iirYNDxwScO803Gxk3PHrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20411197"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 29 Dec 2026 13:32:11 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiend-000000004Lv-01Mt;
	Tue, 29 Dec 2026 21:32:05 +0000
Date: Tue, 29 Dec 2026 22:31:56 +0100
From: kernel test robot <lkp@intel.com>
To: Mathesh Velayudan <123v.mathesh@gmail.com>, mchehab@kernel.org,
	sakari.ailus@linux.intel.com, dan.scally@ideasonboard.com,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, git@apitzsch.eu,
	linux-media@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: Re: [PATCH 4/6] media: i2c: ov13855: Add OmniVision OV13855 sensor
 driver
Message-ID: <20261229222408.8EUxQZqR-lkp@intel.com>
References: <20261229091725.345469-4-123v.mathesh@gmail.com>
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
In-Reply-To: <20261229091725.345469-4-123v.mathesh@gmail.com>

Hi Mathesh,

kernel test robot noticed the following build warnings:

[auto build test WARNING on robh/for-next]
[also build test WARNING on linuxtv-media-pending/master sailus-media-tree/master linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Mathesh-Velayudan/media-i2c-dw9719-Add-support-for-DW9800W/20261229-144719
base:   https://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git for-next
patch link:    https://lore.kernel.org/r/20261229091725.345469-4-123v.mathesh%40gmail.com
patch subject: [PATCH 4/6] media: i2c: ov13855: Add OmniVision OV13855 sensor driver
config: m68k-allmodconfig (https://download.01.org/0day-ci/archive/20261229/20261229222408.8EUxQZqR-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229222408.8EUxQZqR-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229222408.8EUxQZqR-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/media/i2c/ov13855.c:2697:20: error: initialization of 'int (*)(struct v4l2_subdev *, const struct v4l2_subdev_client_info *, struct v4l2_subdev_state *, struct v4l2_subdev_format *)' from incompatible pointer type 'int (*)(struct v4l2_subdev *, struct v4l2_subdev_state *, struct v4l2_subdev_format *)' [-Wincompatible-pointer-types]
    2697 |         .set_fmt = ov13855_set_pad_format,
         |                    ^~~~~~~~~~~~~~~~~~~~~~
   drivers/media/i2c/ov13855.c:2697:20: note: (near initialization for 'ov13855_pad_ops.set_fmt')
   drivers/media/i2c/ov13855.c:2456:12: note: 'ov13855_set_pad_format' declared here
    2456 | static int ov13855_set_pad_format(struct v4l2_subdev *sd,
         |            ^~~~~~~~~~~~~~~~~~~~~~
>> drivers/media/i2c/ov13855.c:2669:12: warning: 'ov13855_runtime_suspend' defined but not used [-Wunused-function]
    2669 | static int ov13855_runtime_suspend(struct device *dev)
         |            ^~~~~~~~~~~~~~~~~~~~~~~
>> drivers/media/i2c/ov13855.c:2660:12: warning: 'ov13855_runtime_resume' defined but not used [-Wunused-function]
    2660 | static int ov13855_runtime_resume(struct device *dev)
         |            ^~~~~~~~~~~~~~~~~~~~~~


vim +/ov13855_runtime_suspend +2669 drivers/media/i2c/ov13855.c

  2659	
> 2660	static int ov13855_runtime_resume(struct device *dev)
  2661	{
  2662		struct i2c_client *client = to_i2c_client(dev);
  2663		struct v4l2_subdev *sd = i2c_get_clientdata(client);
  2664		struct ov13855 *ov13855 = to_ov13855(sd);
  2665	
  2666		return ov13855_power_on(ov13855);
  2667	}
  2668	
> 2669	static int ov13855_runtime_suspend(struct device *dev)
  2670	{
  2671		struct i2c_client *client = to_i2c_client(dev);
  2672		struct v4l2_subdev *sd = i2c_get_clientdata(client);
  2673		struct ov13855 *ov13855 = to_ov13855(sd);
  2674	
  2675		ov13855_power_off(ov13855);
  2676	
  2677		return 0;
  2678	}
  2679	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
