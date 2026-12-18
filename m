Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633850;
	b=3ry1RBYJNxeeV//WLKavG0kjwi0qEy/mUgY7rZt1XwovI5a8uXvMW8hWWSeMQz3E2/BI
	 BGn0PVcxMHVWnQMhi6aJzGcOVuF0qTWIT6pPds45RD0mRu5NBPkYBfvi0IkCljRGIeUrk
	 Q8fdnhZ8s4TumUTr8urHqDeSnn3Hf8173tZOpLGiJVtbARp+aZ1KikpSTr+VjBPawMNDe
	 kih2X6S3HjJlbCY5xC8n3wgi/lf1srejkZftFN814PZpUwkEaNEIHxyM/r4tj+AjNzAjh
	 7FKFEs+D6VBYvfgI9e8ow0AS8WY0OZU49tlCaQKKCptbbrnOcJto92EzEJg2IQqHujw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633850;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=wpH/8Kd2MXam32iJ6kfnGVOg3jfZrJ9uyf+hZkOYpn0=;
	b=XsuPOIAyDkFV7ZwYuwvmGk9SLbi7p0GF/WQFg1ZRKbMB0HH6KrL5mY0NTs/vvU60PZJH
	 7GD0E5825NNzyKDoY+wcGzDDKsHxsmrm0ZN1RIIFT3s1E4SgSylfrHX6eVPQNqREr9Vgm
	 eOgCrkUn6JdSrUS829D7SruiHst8Kneaunp0QZ4KZ671fTc3Eiy1mLsfzA7He/voATUUu
	 CtIKa+46X7X6v82HgK8yE+kM+NMfw63sUtdj2jaS8xmYMKogsLUEZANbewWD5VRW3DgH5
	 Ur2eOOUDtcreZR7f+pRAW977eCET5f6qJr4Zj3AS27jYNyY8nwze3svetAgafshADcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iFLiHvSk;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0166E606A32D
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 22:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0166E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iFLiHvSk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797633850; x=1829169850;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=wpH/8Kd2MXam32iJ6kfnGVOg3jfZrJ9uyf+hZkOYpn0=;
  b=iFLiHvSkApEtr4NJPRPwrITOGJDzaxoudCu40xi2IHpey8HqYNkVNUuf
   kMC2ipDQVcfaDUfb+XF4LPHxYD6moqhclunWTNsQ/ZjVySYwaBWDMbEfE
   3ePgjFTQ3YSlbh930J5qvAOoiKUaYL21hrV9N5huroLZx1Nf4dm1LmJoF
   90megXQXfOtGpfnxj2h6vKU58mrGx0Icgf/6lp/1QR3e12xHu3BOxCkhv
   3QA/c+uGSQ35jCoTsDnUBj0IrvGRkPSaKV61GU1iHI5fz3e1vVKGZIKKT
   E3d99ILyoqnO7Fo0vFvnPrIdiP3dKXe28aU9FSMnWhKfu2EMgClymWn/J
   Q==;
X-CSE-ConnectionGUID: YDlz4JGqTU6QDwKn7VaWPw==
X-CSE-MsgGUID: jsL4RLd1Q+auFGlPy/+d4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6725963"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6725963"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:44:10 -0800
X-CSE-ConnectionGUID: HKuSqmxGRBGlNsIvAj/Obw==
X-CSE-MsgGUID: ldxWfE+SSLqW/KbGP8cUgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18175453"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 18 Dec 2026 14:44:08 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeggH-000000004if-370c;
	Fri, 18 Dec 2026 22:44:05 +0000
Date: Fri, 18 Dec 2026 23:43:45 +0100
From: kernel test robot <lkp@intel.com>
To: Chipang Kao <chipang_kao@asus.com>
Cc: oe-kbuild-all@lists.linux.dev,
 "Ilpo =?utf-8?Q?J=C3=A4rvinen"?= <ilpo.jarvinen@linux.intel.com>,
 Denis Benato <denis.benato@linux.dev>
Subject: [linux-next:master 4025/23168]
 drivers/platform/asus/asus-wmi.c:2887:33: sparse: sparse: incorrect type in
 argument 3 (different base types)
Message-ID: <20261218233906.3aNMaA8M-lkp@intel.com>
User-Agent: s-nail v14.9.25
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

Hi Chipang,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   1c7085b7b1c1af7a491a7c8275f02acb853e4045
commit: ef696e89f836c31825b754abe181b490b82fbee7 [4025/23168] platform/asus: Move ASUS platform drivers out of drivers/platform/x86
config: i386-randconfig-r2309-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218233906.3aNMaA8M-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218233906.3aNMaA8M-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218233906.3aNMaA8M-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/platform/asus/asus-wmi.c:2887:33: sparse: sparse: incorrect type in argument 3 (different base types) @@     expected unsigned int [usertype] val @@     got restricted __le32 [usertype] @@
   drivers/platform/asus/asus-wmi.c:2887:33: sparse:     expected unsigned int [usertype] val
   drivers/platform/asus/asus-wmi.c:2887:33: sparse:     got restricted __le32 [usertype]

vim +2887 drivers/platform/asus/asus-wmi.c

54a3121f00dad3 drivers/platform/x86/asus-wmi.c Yurii Pavlovskyi 2019-05-14  2869  
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2870  static void asus_wmi_set_xusb2pr(struct asus_wmi *asus)
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2871  {
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2872  	struct pci_dev *xhci_pdev;
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2873  	u32 orig_ports_available;
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2874  	u32 ports_available = asus->driver->quirks->xusb2pr;
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2875  
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2876  	xhci_pdev = pci_get_device(PCI_VENDOR_ID_INTEL,
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2877  			PCI_DEVICE_ID_INTEL_LYNXPOINT_LP_XHCI,
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2878  			NULL);
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2879  
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2880  	if (!xhci_pdev)
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2881  		return;
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2882  
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2883  	pci_read_config_dword(xhci_pdev, USB_INTEL_XUSB2PR,
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2884  				&orig_ports_available);
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2885  
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2886  	pci_write_config_dword(xhci_pdev, USB_INTEL_XUSB2PR,
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01 @2887  				cpu_to_le32(ports_available));
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2888  
d0cdd85046b150 drivers/platform/x86/asus-wmi.c Xiongfeng Wang   2022-11-11  2889  	pci_dev_put(xhci_pdev);
d0cdd85046b150 drivers/platform/x86/asus-wmi.c Xiongfeng Wang   2022-11-11  2890  
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2891  	pr_info("set USB_INTEL_XUSB2PR old: 0x%04x, new: 0x%04x\n",
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2892  			orig_ports_available, ports_available);
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2893  }
8023eff10e7b03 drivers/platform/x86/asus-wmi.c Kai-Chuan Hsieh  2016-09-01  2894  

:::::: The code at line 2887 was first introduced by commit
:::::: 8023eff10e7b0327898f17f0b553d2e45c71cef3 platform/x86: asus-wmi: Set specified XUSB2PR value for X550LB

:::::: TO: Kai-Chuan Hsieh <kai.chiuan@gmail.com>
:::::: CC: Darren Hart <dvhart@linux.intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
