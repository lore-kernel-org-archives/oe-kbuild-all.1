Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287617;
	b=C4EYzfaCHC+nGt/h2rnFp1ifXlonXhgAha1MIho64SzoZGvl2dzlIbyz7XheYDEMiP5m
	 pzoFdlcVaYL5LxM8bAVipXOwrxXVd/iYo5Ab1lhGRucN0kMpV7NfAOdWJd54IKdo5eZU1
	 Lgz3ecxiBlHnn4FgFZkisIc+pgz/WUNM85qDpURPP62H7opqjJ/s6Ff1tmeo7578Pz5mq
	 pqKFY5f5keFGuNBrpG/aOEz5o6bl1A5JwqmBG+e56bE1E/7FdlGRUjx1B0PDNY7N4JrHz
	 u2uUbbhbkofdmNrcqb4UVh7O3egahJDafQzE5vv05zjKM900Lc3RNu2laMFezWQALrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287617;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Cu+1AXG2RPdL0XAq+3Qm4f3CFMfOnfLBxBfaJpFZo8o=;
	b=MwzDUbd1g+XxiydyuxslhqJgeMZmnYt+6Vv9OX+geVJ+0edbHowP0G4Bmw9t6HQAUBQB
	 Zjs/rDLhxHY29u767b5VCX/dRv+EOHNu6x+zusORfFJxJbJb8qasPTIeC5OVRd5fJ128G
	 l4/IC4TBfmhr1rkfbXNPHBnaJkPGN6E04Wxo3fy+7DHUsFAtirM8GxH3StZ307GuGUPpO
	 /z9PA0qAWjR1QRImpLWfBUje4sPg1NYJNK99lpmjf8c1A1IrJ0AXmEvH7UxXF9idTk1hR
	 U/m/XDFTEOsznRfvylqbKtHlkvV+ZDPaXnVoDYs6ng7+ejECjHdrZFlZeQDbUJpf0zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MEeC5U8Y;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D831606A339
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 08:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D831606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MEeC5U8Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796287617; x=1827823617;
  h=date:from:to:cc:subject:message-id;
  bh=Cu+1AXG2RPdL0XAq+3Qm4f3CFMfOnfLBxBfaJpFZo8o=;
  b=MEeC5U8Y0bDi+Jq9eWXAs2h5qF+23OeEuLopcSTOpGcpVCAIxiTi6yHb
   MuULkWbOtwyW8FZjeYT+UEQUbGTJc8PAdEST7tIaEkzfcwOZ8D5LVJSqe
   AulU7tdrfhFURRRECFwaqN93qA3xif2eboA02+Dmt7+cwWV2FLdMrTVIu
   aSWmpsChCfVM68MvbO2WTVp+iy0DHO5PsWGK6k8HzXW50Ps0MTndsvyMD
   AU5sHlu0ORstD6bX9STjNqRFuRL2myc0v5RAoh1MsfhI2Oh4Hb2ELjnf1
   u4ERsEnppIS/9f20ih0V/6+wAMFFp/db1jqAwGQR9ShDlbjt5x+ULj4Kk
   Q==;
X-CSE-ConnectionGUID: MujGALGaS4u0Re4+aG2sxw==
X-CSE-MsgGUID: WmdohYRESPimMy1ydBbONQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5234339"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5234339"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:46:55 -0800
X-CSE-ConnectionGUID: zXPeXIMjQ1u2e5+Uk6IsOA==
X-CSE-MsgGUID: iIAW8GnWTJGP3kLHM4aOzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13685638"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 03 Dec 2026 00:46:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ2So-000000003da-1FlU;
	Thu, 03 Dec 2026 08:46:50 +0000
Date: Thu, 03 Dec 2026 09:46:08 +0100
From: kernel test robot <lkp@intel.com>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jiri Kosina <jikos@kernel.org>,
 Mark Pearson <mpearson-lenovo@squebb.ca>
Subject: drivers/hid/hid-lenovo-go.c:295:18: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203094116.08YPBFog-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: d69ccfcbc9551988190895bc125a8bf709aa5931 HID: hid-lenovo-go: Add Lenovo Legion Go Series HID Driver
date:   9 months ago
config: parisc-randconfig-r2301-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203094116.08YPBFog-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203094116.08YPBFog-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d69ccfcbc955 ("HID: hid-lenovo-go: Add Lenovo Legion Go Series HID Driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203094116.08YPBFog-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hid/hid-lenovo-go.c:295:18: sparse: sparse: Initializer entry defined twice
   drivers/hid/hid-lenovo-go.c:295:18: sparse:   also defined here

vim +295 drivers/hid/hid-lenovo-go.c

   280	
   281	static int mcu_property_out(struct hid_device *hdev, u8 id, u8 command,
   282				    u8 index, enum dev_type device, u8 *data, size_t len)
   283	{
   284		unsigned char *dmabuf __free(kfree) = NULL;
   285		u8 header[] = { GO_OUTPUT_REPORT_ID, id, command, index, device };
   286		size_t header_size = ARRAY_SIZE(header);
   287		int timeout = 50;
   288		int ret;
   289	
   290		if (header_size + len > GO_PACKET_SIZE)
   291			return -EINVAL;
   292	
   293		guard(mutex)(&drvdata.cfg_mutex);
   294		/* We can't use a devm_alloc reusable buffer without side effects during suspend */
 > 295		dmabuf = kzalloc(GO_PACKET_SIZE, GFP_KERNEL);
   296		if (!dmabuf)
   297			return -ENOMEM;
   298	
   299		memcpy(dmabuf, header, header_size);
   300		memcpy(dmabuf + header_size, data, len);
   301	
   302		dev_dbg(&hdev->dev, "Send data as raw output report: [%*ph]\n",
   303			GO_PACKET_SIZE, dmabuf);
   304	
   305		ret = hid_hw_output_report(hdev, dmabuf, GO_PACKET_SIZE);
   306		if (ret < 0)
   307			return ret;
   308	
   309		ret = ret == GO_PACKET_SIZE ? 0 : -EINVAL;
   310		if (ret)
   311			return ret;
   312	
   313		ret = wait_for_completion_interruptible_timeout(&drvdata.send_cmd_complete,
   314								msecs_to_jiffies(timeout));
   315	
   316		if (ret == 0) /* timeout occurred */
   317			ret = -EBUSY;
   318	
   319		reinit_completion(&drvdata.send_cmd_complete);
   320		return 0;
   321	}
   322	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
