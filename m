Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624669;
	b=M1PSaBxyYQAF1wNkGd6qSPwNRnl2F3cptrhnKBwMBcoJkU7pLvLWUd+JT94KL+qKnOr8
	 p/Tf+MFeOA7X6qsRZKZrfHgkQamPsOMWjr826i9RFt8QU4JPs381muc5wGTUVCKVf3Hdx
	 moY7XqdyivgFMAHn5B1zqc0p/0jbWFQ0n2BfP4LFYhf9jRCMIt1mmjtfRuGSKR7jj9dkF
	 8IiV3GsHpGYr7c8UU0/yYYu52ET7A4AyDAmz+xFWDrhon8tta83ZI4TNZmYB9dVJo3er5
	 m4hxc9YpyNqyziIdTMHkzcFSBlmYypRIPIcxURj77kDYT5+OytRKsWWTHTR1xIsNxCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624669;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+fwiJ8UE5nTCdNuJ0R3aaBy//aUZInce6aWXintuT8Y=;
	b=GqPk51HrT/cAEOPgYSkJoLDmC+z9PE4tiDB+PII3768K+50g7vaCpZg7fafoPMDAxWqB
	 iYHBDc+0D8MJVPl/XI/Lj8yaPXsUaxV11glPDgxrF3TczcidV/Z+2PmmAzpLkbXEJIhHG
	 eoZiG/++fqLO5HOTRbc5kPRO0aoIz0/AA6fUouPcT3/CWTn5bJwXP1Wrlijrz9zwwcjDy
	 JVFKE9eJG/H33xCPYBwfIDix0OYY1uv0mvbyHwTGWUaJSwRfXZ7sEc09PbFFrAaaqe7wo
	 3l4Pda8jYA6dosmAQLBSXilE4PgOh2CxSyslDUL/UxH+MIRuNapvU1pt5F/wELq9BFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lKumqj5x;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBD8606A32F
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 20:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFBD8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lKumqj5x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797624668; x=1829160668;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Us2PNVOu8g+Dk/D9StlOCTUrljzPEMsf2sY0Y8TKT1A=;
  b=lKumqj5xxkPxMtzqPXiMkGW2LvqYgG0gJJOz/GN2k1uXuzZA/oeNmQcS
   91wbo/fq8depU+rhN7Gx919AY8znA3BoQ1bzlCsGhhoVvy1b7aME3XL/b
   oPd3V57gkZGoxphLlmDfS1xI56XuVN/gb+sGEqjaG1HM1rknDS/edDGHF
   AbC0LN/fvz4DeGk8Xiyjj1rIMbW+Gi3q9kRPvjPJ8jQMO4jozP0c8kzbi
   79gb2Qd67yWb+8ZaOnV39Px/YnofANIcH0jKxPSxcHBCsUpZtJttyK5sQ
   De876v60ZpeoLGH9t213YMeaK9fydEI89Pyj1FLxbeYz1tAPyzKYNth3t
   Q==;
X-CSE-ConnectionGUID: t8XlEBrRTpmCtuN3uVvrwA==
X-CSE-MsgGUID: W63cyRgkT5+G+w9jFOxJBA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1555469"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="1555469"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 12:11:08 -0800
X-CSE-ConnectionGUID: pRbsBFWRQq29OsgeHWqXew==
X-CSE-MsgGUID: 6ABcrfQWQDeto51LnrLECw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18196584"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 18 Dec 2026 12:11:06 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeeIC-000000004gv-0BpJ;
	Fri, 18 Dec 2026 20:11:04 +0000
Date: Fri, 18 Dec 2026 21:10:07 +0100
From: kernel test robot <lkp@intel.com>
To: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Arec Kao <arec.kao@intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, linux-media@vger.kernel.org,
	Jialin Yang <zeshimengxin71453@gmail.com>
Subject: Re: [PATCH v2 1/2] media: i2c: ov13b10: implement get_selection pad
 op
Message-ID: <20261218210557.gSpRPI2K-lkp@intel.com>
References: <20261218-ov13b10-ov8856-get-selection-v2-1-c137ffb247a5@gmail.com>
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
In-Reply-To: <20261218-ov13b10-ov8856-get-selection-v2-1-c137ffb247a5@gmail.com>

Hi Jialin,

kernel test robot noticed the following build errors:

[auto build test ERROR on fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa]

url:    https://github.com/intel-lab-lkp/linux/commits/Jialin-Yang-via-B4-Relay/media-i2c-ov13b10-implement-get_selection-pad-op/20261218-182121
base:   fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
patch link:    https://lore.kernel.org/r/20261218-ov13b10-ov8856-get-selection-v2-1-c137ffb247a5%40gmail.com
patch subject: [PATCH v2 1/2] media: i2c: ov13b10: implement get_selection pad op
config: openrisc-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218210557.gSpRPI2K-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218210557.gSpRPI2K-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218210557.gSpRPI2K-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/media/i2c/ov13b10.c:1434:26: error: initialization of 'int (*)(struct v4l2_subdev *, const struct v4l2_subdev_client_info *, struct v4l2_subdev_state *, struct v4l2_subdev_selection *)' from incompatible pointer type 'int (*)(struct v4l2_subdev *, struct v4l2_subdev_state *, struct v4l2_subdev_selection *)' [-Werror=incompatible-pointer-types]
    1434 |         .get_selection = ov13b10_get_selection,
         |                          ^~~~~~~~~~~~~~~~~~~~~
   drivers/media/i2c/ov13b10.c:1434:26: note: (near initialization for 'ov13b10_pad_ops.get_selection')
   cc1: some warnings being treated as errors


vim +1434 drivers/media/i2c/ov13b10.c

  1429	
  1430	static const struct v4l2_subdev_pad_ops ov13b10_pad_ops = {
  1431		.enum_mbus_code = ov13b10_enum_mbus_code,
  1432		.get_fmt = ov13b10_get_pad_format,
  1433		.set_fmt = ov13b10_set_pad_format,
> 1434		.get_selection = ov13b10_get_selection,
  1435		.enum_frame_size = ov13b10_enum_frame_size,
  1436	};
  1437	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
