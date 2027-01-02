Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873987;
	b=trnfLxldWG1klBgPcsBkEnpUhZH7WWRxEANUWkIbqsyaBbHtOdJvxzqdRdEtI1SQj94r
	 Z90ZgzLUTgpheSjqhgP3YExdD1VhzH/STyTB8mAhdC/WtBYua+LkT1ASJXMV9gSFDAgCI
	 STo9Xxk09hf3Bbp2lcIYWYR2pd54Zn92DM6Cfp5bFIrStIPf5iBA74oSbeZF0eWghgdqH
	 qGCpJ2tond/rQQVjnBIkbQ+usSJ4FHETtfQw2n/A/OuMFNCUVdHDlPBuPKrNbG7vH6a/t
	 c86AOkvUe2jP6TUUKWOVkHMqdMUYaMYF76JTkmlZ9aju9QZDUUyUXUEBjWrvr+dqXrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873987;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=37IavIc6hfndxKiyvCyCpcM+utUFFZZj/887g6BtIfA=;
	b=M2anN8jFVv/rlpvfARS9/+S4wuRyiqm1/926ZWVhohUbdHLmAU5Fsrf3uGp7TQ27lQs9
	 P7IF1imTbCFlGTho8VgzViBPpSB+IAwKs4CEbG0g2teXsv4nydARxL4oso+H53qe+4zvs
	 oIWjByDnnwGe8JoejwB81AQ0nsYIfxnmIMIN7jDxp9rP9YaZEzDQ0kTNxvIqWzbinjWYz
	 yi8qBsdTSioTpBnlSaCEHlGOlrJnL2BsOyEi0JbpoNXIURQ9m4XUriF3km8LHKMq+9KZE
	 Y1uv2BgjJ051YcuId24NChLZjefAuXH5k+tfD2gur6knBtAcYnHOaKAyHt+DNJrU1pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j2JLQ9Ff;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6308606A684
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 07:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6308606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j2JLQ9Ff
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798873987; x=1830409987;
  h=date:from:to:cc:subject:message-id;
  bh=37IavIc6hfndxKiyvCyCpcM+utUFFZZj/887g6BtIfA=;
  b=j2JLQ9FfQ9G/o+FnmuMZwa/suqaqBY7eXZ89cN4md2Y+Z/oTf91W0X2Z
   Js6aBQCtk6aLvG5vdwCkCLIT892POKSCIMHfpS8RuM2NC/7N3w2HmYQEJ
   bPM7Sz3aq4//zzGhOHVjlp8cMrIDvxJA2I8HUhU2XrJJbqsZkEKn6f5Ra
   b736mUoBhcbG6Tlw5DXvSEBh/he1S+Jwf62X16Se4nPPqdy3JgTh6llW/
   8nWKXdf78RQ5GERlQQULDnyCiGZHZTm2ZyvOxi2eSP3LOvM6nVxMblseN
   ek0LybyfTXFAodJXuU8yj1sYBNaB95+pOswc7kg5PJg6oPSkHoWT8t1LX
   Q==;
X-CSE-ConnectionGUID: pxkbGhVvQ8GZuz28SRFXMw==
X-CSE-MsgGUID: 92ESfRgTRjuSjFvMAjO65A==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7589301"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7589301"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 23:13:06 -0800
X-CSE-ConnectionGUID: l8E35CAUR1SxH4+eJd0wrQ==
X-CSE-MsgGUID: 8lUYQslCRt6Uhoho8FlNMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="17862059"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 01 Jan 2027 23:13:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjtIU-000000001Av-14Bz;
	Sat, 02 Jan 2027 07:13:02 +0000
Date: Sat, 02 Jan 2027 08:12:49 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 534/612] Warning:
 drivers/misc/mei/main.c:415 function parameter 'dev' not described in
 'mei_ioctl_connect_client'
Message-ID: <20270102080545.FuKGYep7-lkp@intel.com>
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
commit: 6bd486829add2e925f972e76caf1d87d4615f26d [534/612] misc: mei: Replace __context_unsafe() with context annotations
config: x86_64-defconfig (https://download.01.org/0day-ci/archive/20270102/20270102080545.FuKGYep7-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102080545.FuKGYep7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102080545.FuKGYep7-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/misc/mei/main.c:415 function parameter 'dev' not described in 'mei_ioctl_connect_client'
>> Warning: drivers/misc/mei/main.c:535 function parameter 'dev' not described in 'mei_ioctl_connect_vtag'
>> Warning: drivers/misc/mei/main.c:630 function parameter 'dev' not described in 'mei_ioctl_client_notify_request'
>> Warning: drivers/misc/mei/main.c:651 function parameter 'dev' not described in 'mei_ioctl_client_notify_get'
--
>> Warning: drivers/misc/mei/client.c:904 function parameter 'dev' not described in '__mei_cl_disconnect'
>> Warning: drivers/misc/mei/client.c:959 function parameter 'dev' not described in 'mei_cl_disconnect'
>> Warning: drivers/misc/mei/client.c:1099 function parameter 'dev' not described in 'mei_cl_connect'
>> Warning: drivers/misc/mei/client.c:1497 function parameter 'dev' not described in 'mei_cl_notify_request'
>> Warning: drivers/misc/mei/client.c:1599 function parameter 'dev' not described in 'mei_cl_notify_get'
>> Warning: drivers/misc/mei/client.c:2283 function parameter 'dev' not described in 'mei_cl_dma_alloc_and_map'
>> Warning: drivers/misc/mei/client.c:2374 function parameter 'dev' not described in 'mei_cl_dma_unmap'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
