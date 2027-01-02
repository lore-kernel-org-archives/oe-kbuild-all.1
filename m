Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872728;
	b=OgYVT7PvNS4TMKB2dgS6Kgvnpkude0+xS7j2V5VpC1cOM5d4Jep3hKAKAKSqD6Qf7Bo0
	 IZZX76AB25XY8siAJ/4A5OxZUtAjikaVP8KHiEbBEzfsbUzMShs1gq2iKpi/asRq7o3PE
	 Y/5F6pZb+As63Dwi9IitxvRUY7+p6jbLFoMOIKrTMXp8NagcTJt6TK0v3n35dE1DdpRtw
	 r+Q5yAZnMM7+3bkg+0sI6aB2eWOW6NtkmBwUB/+2hzsOp30BPeUthgbCLomXMva6/G6pb
	 lTEOzGZNrljkFaxJDqKPpQ58eNNY3sogMXk1yOTH27fTLhj9W2E4G8ziebhXqUdDvQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872728;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=XxTT1TbN/SDhSBMBZXqfzg0XCRH3DfPQD437kEWBHrQ=;
	b=LmfLWn6xuGdNL1xxdOK5WX3JbUKmIwORUxMdMW4WCqBRXun1ms8f8vR56T3u3XndlfIU
	 q68hHZLD5pvg6nzNDyxNAADmb118/jMPs8Diiug0FQ8yGlT6rRFPSLFgfXDVOyAVJxHdh
	 /MZDWfQ4WZbLcIhAMnygZ8llrPleXj4I/M8nBovVXdIeLXatH1gNxeS/mlSHeIPLwrCji
	 NXkA1RAX5REOq1zVgUaKfbhSpaqde/ZUViXcn+916xgPex9ylxFFibRS4wSAsBOaLaWvz
	 8nh7fNm9+jsOk29DgLm5J3KTC1E7wEaPh3Xs4scdyhLIOmZ/1yFZJ5EfTYbxrmAhpZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fy6AzCCs;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FEB606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 06:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6FEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fy6AzCCs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798872727; x=1830408727;
  h=date:from:to:cc:subject:message-id;
  bh=XxTT1TbN/SDhSBMBZXqfzg0XCRH3DfPQD437kEWBHrQ=;
  b=Fy6AzCCsli8dXYMpwXZlrET2TALBTAvQ/TRS8mZOFMpnX92J5q8dXxwS
   NJs+91mV7O+mGCA1t387mjsHcDBlKCjyK9HG24sKudcnluf0EmwTnFtES
   3X9BE4zVweWo5fS8tCc+mkLldH3+m/4RnHEiyj4mhRQFAg9TkiXOxZhnw
   QfcKa1IM7Fk/1ruAN0PIQ5c28i0F1wBkoC3iSvKwxe6qRTon4CWBvh4uT
   jFpfIOy5M9BeUITqOMSAFsIztW9aIt3GEin84vLiB/tGDA6Hm/o24s76Z
   JlHDz4+a3r8tyI4bIRhpi51pv8L9TfGlgQIqAr8vG1wM/6Ie2CGQPwhA0
   w==;
X-CSE-ConnectionGUID: ROZpzV+vSCWkIez9bRXL8A==
X-CSE-MsgGUID: KMC0lPUPQJewJfgjAutaaA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7558220"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7558220"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 22:52:05 -0800
X-CSE-ConnectionGUID: mhmWL1JeSIWOkPmxJtYlBQ==
X-CSE-MsgGUID: 6yI1HBS1SGafMqYvYgCGdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="18371407"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 01 Jan 2027 22:52:05 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjsyA-000000001Ab-0Anq;
	Sat, 02 Jan 2027 06:52:02 +0000
Date: Sat, 02 Jan 2027 07:51:52 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 532/612] Warning:
 drivers/usb/dwc2/gadget.c:1754 function parameter 'hsotg' not described in
 'dwc2_gadget_start_next_request'
Message-ID: <20270102074746.Rd1cDokT-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: b117c045f4a263eb82373d5d15135ec109074606 [532/612] usb: Replace __context_unsafe() with __must_hold()
config: csky-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102074746.Rd1cDokT-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 9.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102074746.Rd1cDokT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102074746.Rd1cDokT-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/usb/dwc2/gadget.c:1754 function parameter 'hsotg' not described in 'dwc2_gadget_start_next_request'
>> Warning: drivers/usb/dwc2/gadget.c:2895 function parameter 'hsotg' not described in 'dwc2_gadget_handle_ep_disabled'
>> Warning: drivers/usb/dwc2/gadget.c:2960 function parameter 'hsotg' not described in 'dwc2_gadget_handle_out_token_ep_disabled'
>> Warning: drivers/usb/dwc2/gadget.c:3029 function parameter 'hsotg' not described in 'dwc2_gadget_handle_nak'
>> Warning: drivers/usb/dwc2/gadget.c:4366 function parameter 'hsotg' not described in 'dwc2_hsotg_ep_disable'
>> Warning: drivers/usb/dwc2/gadget.c:4507 function parameter 'hs' not described in 'dwc2_hsotg_ep_sethalt'
--
>> Warning: drivers/usb/gadget/udc/udc-xilinx.c:553 function parameter 'udc' not described in 'xudc_done'
>> Warning: drivers/usb/gadget/udc/udc-xilinx.c:588 function parameter 'udc' not described in 'xudc_read_fifo'
>> Warning: drivers/usb/gadget/udc/udc-xilinx.c:679 function parameter 'udc' not described in 'xudc_write_fifo'
>> Warning: drivers/usb/gadget/udc/udc-xilinx.c:737 function parameter 'udc' not described in 'xudc_nuke'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
