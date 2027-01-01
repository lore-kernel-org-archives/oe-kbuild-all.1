Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798772136;
	b=oB3zZFzmehWQrqa8CJncmJPB3A8ABN3uJ6SrdSw0F4kZTw5pI2gvIOKS2jkIWAdJ9w7b
	 U+x2lFs2p53bpBspZjtUjlZCixuuRqoecrbXI+HpOxpP37I5Z5daGZG1V86oOW4Sjzgev
	 IV6yYxBsOV20861AxUIKtqY+vGL/siubmDH/7N0rE4yOW23JIQ87kPeRxQmp4MmCPGhmR
	 ioRViIg8373+qM/bMgS5XVpbPEQcKxeY4yowIz+ZVuk45xKbio9JuuImBXcpDjg3ArlEq
	 2qSFQ5BzUnPkrIrRMU5hiRflg+WOId+tkdi1WBWqLbNL3c3dwFJ8UHMaRv6uokruXog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798772136;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/HBm/nLFup/dGZTEchW0H+sN1VYmMN42z8Qt6alwKz8=;
	b=4Y0jBCZ0Jo9UjZ8HbxgXShgqGxw7WRAQd5Dxdiq/4pEYwO57u2621aQf1sakr8s3Zikf
	 izigoWvYdESxM+B7auk8t/v1JrFuvnBwvmwMbnYjbfeV2faiQKQ3YxXGENs0FEC7SLEAU
	 Mwcv5tXMDO1bOSRkZbefyC9p7NANCoWxoagqdB//8XOUZMLqiCAr/Csyxfrlc72xkcZfm
	 ikXkuFP4trDrlMhaa/C3DHhuo8bDX1163dFUa1SpKvZRbpAXqaTSrXK49WbVHxPMeXNCf
	 jmAQGXcXDSNc2JgBX0cP0+XbG5Yz1KKHfiZT+zd3pSGlGXC7bF4Q5PHnHO6wE6nTnPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UamleHVf;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5A5606A683
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 02:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B5A5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UamleHVf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798772135; x=1830308135;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/HBm/nLFup/dGZTEchW0H+sN1VYmMN42z8Qt6alwKz8=;
  b=UamleHVf3JdBQSrrMZJJTBiW2UgpZCya6EZzLw6jw11fVLgQ1SOpg+vj
   oHPbYTni2QAUOASHBTQqPmVKqa2wnR2YmgKC6XtE5M61uji5JU/DtyNMr
   OO5sHxlyi88dWYJMCQGewvGFJOAdQsUIH+xD6kzHjvMnGEqc6KB1eu2C0
   8mx8pCVFJKoG6te4kyPb3nd9XQ9SqM93HxTtEeO6lmvSyebWqHVFXIY3x
   fOrbgkbMQkZhEt8Cgdg0herodGUBsIgxBS/jpp+qyoatUEPqWsrQtxWFu
   RqX6Jt7ea/LVE5iG7rv4CK7nGXAK8LYI8HwLxgyABrqzLHemgumfcpz3I
   A==;
X-CSE-ConnectionGUID: MIj1nWnjQ2SOYZlIp+kYww==
X-CSE-MsgGUID: +iIaQeKKRLme74dpGQoglg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7519119"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7519119"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 18:55:35 -0800
X-CSE-ConnectionGUID: qdSOJt14Sg+YSgUwPRRPyA==
X-CSE-MsgGUID: 1jd0i3rdRZ6NFysNEwXrNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="20663487"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 31 Dec 2026 18:55:33 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjSni-000000000m7-2tUZ;
	Fri, 01 Jan 2027 02:55:30 +0000
Date: Fri, 1 Jan 2027 03:55:16 +0100
From: kernel test robot <lkp@intel.com>
To: Jacob Robertson <jdrober98@gmail.com>, dan.scally@ideasonboard.com,
	sakari.ailus@linux.intel.com
Cc: oe-kbuild-all@lists.linux.dev, hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com, linux-media@vger.kernel.org,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: int3472: Add board data for Panasonic
 CF-33 Mk1
Message-ID: <20270101035047.YPSdvkCu-lkp@intel.com>
References: <20261231172441.3932-1-jdrober98@gmail.com>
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
In-Reply-To: <20261231172441.3932-1-jdrober98@gmail.com>

Hi Jacob,

kernel test robot noticed the following build warnings:

[auto build test WARNING on sailus-media-tree/master]
[also build test WARNING on linus/master v7.4 next-20261229]
[cannot apply to sailus-media-tree/streams]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Jacob-Robertson/platform-x86-int3472-Add-board-data-for-Panasonic-CF-33-Mk1/20261231-112441
base:   git://linuxtv.org/sailus/media_tree.git master
patch link:    https://lore.kernel.org/r/20261231172441.3932-1-jdrober98%40gmail.com
patch subject: [PATCH] platform/x86: int3472: Add board data for Panasonic CF-33 Mk1
config: x86_64-rhel-10.3 (https://download.01.org/0day-ci/archive/20270101/20270101035047.YPSdvkCu-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101035047.YPSdvkCu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101035047.YPSdvkCu-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/platform/x86/intel/int3472/tps68470_board_data.c:419:41: warning: 'panasonic_cf33_1_tps68470_vio_reg_init_data' defined but not used [-Wunused-const-variable=]
     419 | static const struct regulator_init_data panasonic_cf33_1_tps68470_vio_reg_init_data = {
         |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/panasonic_cf33_1_tps68470_vio_reg_init_data +419 drivers/platform/x86/intel/int3472/tps68470_board_data.c

   418	
 > 419	static const struct regulator_init_data panasonic_cf33_1_tps68470_vio_reg_init_data = {
   420		.constraints = {
   421			.min_uV = 1800600,
   422			.max_uV = 1800600,
   423			.apply_uV = true,
   424			.always_on = true,
   425		},
   426	};
   427	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
