Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302144;
	b=K/gZTPFQKJILg7EhR61Oez10gMlrauaAInRzLVNqV3gqlCzvVXYtpjdu4f4tq4DsECzJ
	 brdY24Vk7K1AZrNL4vJ//js6OwIQ8MUcpWz1B7NUYm0YZ9T06NBit+w2kOuj1iJlTLYXC
	 xV++260W3A9vJpD3rDgsdMs+mWiVXCB9UVhLqJPAD5QFXFIygRktxP9Y5amSLzhVZjFzT
	 96PanYRjxhu7DoEhGO4aVv0UZ4bQG7snrzLTRx0RjrNgLinKvbsPkK2rhSrUjPQWOyazC
	 7XsMlfix/sxzpyvXDGmkQ69CGUxyXLDDC9/ZnyBte1vYvmYFfNbFZbOwK7cPyXr3HGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302144;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=AEzj3yIki6qHiqBP06AsMrLiGkzGucjS3ZwQsUAtH9I=;
	b=NML5JAks2Dty/S0RVB2lWf5Qnd0R3d8i2jiPnWy83FrIWYsok0Tbi6dDoC9qirmpJgvy
	 P0UovfO/5OrysGyZR09W/m95JyBVsYNz59eiqLtD8cTPWAUCeVSjB9+crDirV9/DiQrxS
	 t0LLmIEW0+cOJ5yHIHTrBW3pg10qeDjXBFlj9MGEr6T6OGdhww6jeHeijCA/lzzdVfwHt
	 qhlJyz8fTfzEvi1t3DZrgZcbVsdLLGG5qz8Otisem/CMO20JcZp7s98mW4IaxXbVnF5u2
	 mCjf3MCfKiJcaCirttUXUCCgtEC3faNEWTqdzl2hhlyWhmO+ud9noXNwd5DFyCBc7MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jVf7HMGv;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDA4606A336
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 12:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFDA4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jVf7HMGv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796302144; x=1827838144;
  h=date:from:to:cc:subject:message-id;
  bh=AEzj3yIki6qHiqBP06AsMrLiGkzGucjS3ZwQsUAtH9I=;
  b=jVf7HMGv/aNVjR4w9FlCS182bsHHpeLjFDzbB5ypO5YMrfsyv7pyLXoq
   vxv9xK7nVuUZUhCuwKuAW2ne7cFZcn7URcm4zShnD2iGequGtHj2IoGYx
   B0UoKKIKcSxWaSvSab+AjPmYjXH6kkTGEEa/4xv7RWiOGztQcDD6vhzwL
   YWQMlMbpoTFN+kPgS2qjxU4urR7ao7DV3L64p/ia0xkSz/BNWMh44C3+g
   4jzO65puYK6gBDC96vKMccn6uoz+lljV1CnWinn/PJ9lpwoNUpV7+x9Oa
   X8AU2Y6XnUGjzaIlPq45gcpC2J8f6vnw3dbE8AlE5Y/yqn82L7h30Ra5J
   A==;
X-CSE-ConnectionGUID: Pf8smp5GTBmW7Zv5rv3B0w==
X-CSE-MsgGUID: oKBl+TgSQnawuDpTmPpxLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5141625"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5141625"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:49:03 -0800
X-CSE-ConnectionGUID: 85ZFnSdUR7ixGff3+cXeQg==
X-CSE-MsgGUID: jye9kiCMSs6EctS4jAK6OQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="15554025"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 03 Dec 2026 04:49:02 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ6FA-000000003k6-0V0B;
	Thu, 03 Dec 2026 12:49:00 +0000
Date: Thu, 03 Dec 2026 13:48:35 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-kiwi-6.1 550/550]
 drivers/hv/channel_mgmt.c:116:9: sparse: sparse: Initializer entry defined
 twice
Message-ID: <20261203133859.IlY4l0pC-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android14-kiwi-6.1
head:   da0e0cddfd9341660528569376d78f0b57cd8871
commit: fbd47a3862809f7b3249404f9e4655e978a60d11 [550/550] Drivers: hv: vmbus: Add utility function for querying ring size
config: x86_64-randconfig-2301-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203133859.IlY4l0pC-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203133859.IlY4l0pC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203133859.IlY4l0pC-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/hv/channel_mgmt.c: note: in included file:
   include/linux/hyperv.h:646:31: sparse: sparse: array of flexible structures
>> drivers/hv/channel_mgmt.c:116:9: sparse: sparse: Initializer entry defined twice
   drivers/hv/channel_mgmt.c:124:9: sparse:   also defined here

vim +116 drivers/hv/channel_mgmt.c

7047f17d70fc05 K. Y. Srinivasan         2015-12-25   29  
afaa33da08abd1 Andrea Parri (Microsoft  2020-05-22   30) const struct vmbus_device vmbus_devs[] = {
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   31  	/* IDE */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   32  	{ .dev_type = HV_IDE,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   33  	  HV_IDE_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   34  	  .perf_device = true,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01   35) 	  .allowed_in_isolated = false,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   36  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   37  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   38  	/* SCSI */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   39  	{ .dev_type = HV_SCSI,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   40  	  HV_SCSI_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   41  	  .perf_device = true,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01   42) 	  .allowed_in_isolated = true,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   43  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   44  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   45  	/* Fibre Channel */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   46  	{ .dev_type = HV_FC,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   47  	  HV_SYNTHFC_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   48  	  .perf_device = true,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01   49) 	  .allowed_in_isolated = false,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   50  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   51  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   52  	/* Synthetic NIC */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   53  	{ .dev_type = HV_NIC,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   54  	  HV_NIC_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   55  	  .perf_device = true,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01   56) 	  .allowed_in_isolated = true,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   57  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   58  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   59  	/* Network Direct */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   60  	{ .dev_type = HV_ND,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   61  	  HV_ND_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   62  	  .perf_device = true,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01   63) 	  .allowed_in_isolated = false,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   64  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   65  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   66  	/* PCIE */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   67  	{ .dev_type = HV_PCIE,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   68  	  HV_PCIE_GUID,
238064f13d0573 Dexuan Cui               2018-03-27   69  	  .perf_device = false,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01   70) 	  .allowed_in_isolated = false,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   71  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   72  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   73  	/* Synthetic Frame Buffer */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   74  	{ .dev_type = HV_FB,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   75  	  HV_SYNTHVID_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   76  	  .perf_device = false,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01   77) 	  .allowed_in_isolated = false,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   78  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   79  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   80  	/* Synthetic Keyboard */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   81  	{ .dev_type = HV_KBD,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   82  	  HV_KBD_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   83  	  .perf_device = false,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01   84) 	  .allowed_in_isolated = false,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   85  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   86  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   87  	/* Synthetic MOUSE */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   88  	{ .dev_type = HV_MOUSE,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   89  	  HV_MOUSE_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   90  	  .perf_device = false,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01   91) 	  .allowed_in_isolated = false,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   92  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   93  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   94  	/* KVP */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   95  	{ .dev_type = HV_KVP,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   96  	  HV_KVP_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   97  	  .perf_device = false,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01   98) 	  .allowed_in_isolated = false,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25   99  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  100  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  101  	/* Time Synch */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  102  	{ .dev_type = HV_TS,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  103  	  HV_TS_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  104  	  .perf_device = false,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01  105) 	  .allowed_in_isolated = true,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  106  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  107  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  108  	/* Heartbeat */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  109  	{ .dev_type = HV_HB,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  110  	  HV_HEART_BEAT_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  111  	  .perf_device = false,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01  112) 	  .allowed_in_isolated = true,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  113  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  114  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  115  	/* Shutdown */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25 @116  	{ .dev_type = HV_SHUTDOWN,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  117  	  HV_SHUTDOWN_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  118  	  .perf_device = false,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01  119) 	  .allowed_in_isolated = true,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  120  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  121  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  122  	/* File copy */
fbd47a3862809f Saurabh Sengar           2024-03-30  123  	/* fcopy always uses 16KB ring buffer size and is working well for last many years */
fbd47a3862809f Saurabh Sengar           2024-03-30  124  	{ .pref_ring_size = 0x4000,
fbd47a3862809f Saurabh Sengar           2024-03-30  125  	  .dev_type = HV_FCOPY,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  126  	  HV_FCOPY_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  127  	  .perf_device = false,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01  128) 	  .allowed_in_isolated = false,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  129  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  130  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  131  	/* Backup */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  132  	{ .dev_type = HV_BACKUP,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  133  	  HV_VSS_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  134  	  .perf_device = false,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01  135) 	  .allowed_in_isolated = false,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  136  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  137  
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  138  	/* Dynamic Memory */
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  139  	{ .dev_type = HV_DM,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  140  	  HV_DM_GUID,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  141  	  .perf_device = false,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01  142) 	  .allowed_in_isolated = false,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  143  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  144  
fbd47a3862809f Saurabh Sengar           2024-03-30  145  	/*
fbd47a3862809f Saurabh Sengar           2024-03-30  146  	 * Unknown GUID
fbd47a3862809f Saurabh Sengar           2024-03-30  147  	 * 64 KB ring buffer + 4 KB header should be sufficient size for any Hyper-V device apart
fbd47a3862809f Saurabh Sengar           2024-03-30  148  	 * from HV_NIC and HV_SCSI. This case avoid the fallback for unknown devices to allocate
fbd47a3862809f Saurabh Sengar           2024-03-30  149  	 * much bigger (2 MB) of ring size.
fbd47a3862809f Saurabh Sengar           2024-03-30  150  	 */
fbd47a3862809f Saurabh Sengar           2024-03-30  151  	{ .pref_ring_size = 0x11000,
fbd47a3862809f Saurabh Sengar           2024-03-30  152  	  .dev_type = HV_UNKNOWN,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  153  	  .perf_device = false,
21a4e356d35888 Andrea Parri (Microsoft  2021-02-01  154) 	  .allowed_in_isolated = false,
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  155  	},
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  156  };
fbd47a3862809f Saurabh Sengar           2024-03-30  157  EXPORT_SYMBOL_GPL(vmbus_devs);
7047f17d70fc05 K. Y. Srinivasan         2015-12-25  158  

:::::: The code at line 116 was first introduced by commit
:::::: 7047f17d70fc0599563d30d0791692cb5fe42ae6 Drivers: hv: vmbus: Add vendor and device atttributes

:::::: TO: K. Y. Srinivasan <kys@microsoft.com>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
