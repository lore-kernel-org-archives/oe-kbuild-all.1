Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798205027;
	b=aNxEogKTbmsHfinCNZMcbLYyXJStVXBKgJJ9SC7mfHYzlcfxuFaO06U/iFIa+ny05guB
	 /eK9t0tGXSzXff+WjxMzsEXURHG4TgknKjnBfSF/nW6Zj6U8cktJ4NfXVutPZ+Om1vCDo
	 F6HN8xl6Qv2IhRmY6RE7qG0CH1xEXpqBri+1exAck9gJlivBQ1lrk6ub7Nsqo/sM9vopK
	 dycKORswcW0Sl9pesxgyyiOpxcUuvBp9ADagE+oPklJB9hhOYJqgpgJwDrTnMwQRgllgE
	 FQF0xELuaPzx4pL71EoB6EwH/LyRiAxORIKRAAQi7iT1JOO4K4jrSdDWbv4kn4Et6+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798205027;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qUdFObKn5xvFKb/AynQYb7dOt0xzXS0QrCFmO1ERTsE=;
	b=P2K5w4ITdTPwu+DQBQs8U2CZIo5Nsa69FMsXcfVc7Mcze6LDhZlpBLX7A0D3VKWpOQLh
	 jSUcK8TW0thm8/00yvCnXXLU1MzoAlP7eenITIO7Ad8g8QXWzp/xYCHGvptmmv5HCKZ2p
	 JrDtgtjYcQhYMGvrPaTSs7jPahLA0TdePo8urgIIATBFOXsor7hOjuTT0/zijtXXKfYQu
	 KbDMjn65/30DuRT2kNNKuW1gccWrBGt4p29TrEbhVyizg2M1ZuPnW43ank6Hde1xgtrEq
	 xXtP0dvtlKPRo2+3+G6PJVOjC8Uw7PusQ5zTdso9qidbDWWl5d/TGTuvxr0KIiUeKxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=egrJKvD9;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E882606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 13:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E882606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=egrJKvD9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798205028; x=1829741028;
  h=date:from:to:cc:subject:message-id;
  bh=qUdFObKn5xvFKb/AynQYb7dOt0xzXS0QrCFmO1ERTsE=;
  b=egrJKvD98H4Sz7922TaviDA4ZoxZ9nW0EnAXFJSM7gEWL548/y1JDxV3
   F55p/fyW/s1QeZhwzqoTwJ3s+c9yOGWNZrxnKGKbzaZ7MbQ/d88qwf1Kf
   ACxVIcGHW0UlvEs8wOVX8SBkKGzpNk3NGlLHB2DQBgGil+P5MCEOI/asx
   XofIK0cwn7I18A5hOHiJz6DwVC9sqq45MDZg0G1vjqLT64ulWeoAvv/yw
   toVGLfKSlGpYiAO0bR72hu5XobMggw1i2++L4RP8fLgTyaVUd5sAdU48I
   zJZKONKEdDMs/UhjoBdf5YFEMU+nmmx0okn44L9gSJFW6sDsYhyNNMqyE
   w==;
X-CSE-ConnectionGUID: KRJ2tZ5hTSGDny3lss6duQ==
X-CSE-MsgGUID: zgCD8H5vRJi4ZRfhU7uXlg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7216289"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7216289"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 05:23:47 -0800
X-CSE-ConnectionGUID: 8u9bnWcsRFKPwGwAJmp4Yw==
X-CSE-MsgGUID: MaEDNICLQzmYbmm4/TXFtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="11306348"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 25 Dec 2026 05:23:46 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh5Gp-000000002Op-1EjZ;
	Fri, 25 Dec 2026 13:23:43 +0000
Date: Fri, 25 Dec 2026 14:23:11 +0100
From: kernel test robot <lkp@intel.com>
To: steven@liquorix.net
Cc: oe-kbuild-all@lists.linux.dev
Subject: [zen:7.4/zen-sauce 2/30] drivers/scsi/vhba/vhba.c:192:23:
 error: variable 'vhost' set but not used
Message-ID: <20261225142141.QjRXS5b9-lkp@intel.com>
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
commit: de942230c8e81b3f7c20a8a5cf5221690685d344 [2/30] ZEN: Add VHBA driver
config: loongarch-allyesconfig (https://download.01.org/0day-ci/archive/20261225/20261225142141.QjRXS5b9-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225142141.QjRXS5b9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225142141.QjRXS5b9-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/scsi/vhba/vhba.c:192:23: error: variable 'vhost' set but not used [-Werror,-Wunused-but-set-variable]
     192 |     struct vhba_host *vhost;
         |                       ^
   1 error generated.


vim +/vhost +192 drivers/scsi/vhba/vhba.c

   189	
   190	static int vhba_device_queue (struct vhba_device *vdev, struct scsi_cmnd *cmd)
   191	{
 > 192	    struct vhba_host *vhost;
   193	    struct vhba_command *vcmd;
   194	    unsigned long flags;
   195	
   196	    vhost = platform_get_drvdata(&vhba_platform_device);
   197	
   198	    vcmd = vhba_alloc_command();
   199	    if (!vcmd) {
   200	        return SCSI_MLQUEUE_HOST_BUSY;
   201	    }
   202	
   203	    vcmd->cmd = cmd;
   204	
   205	    spin_lock_irqsave(&vdev->cmd_lock, flags);
   206	#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 15, 0)
   207	    vcmd->metatag = scsi_cmd_to_rq(vcmd->cmd)->tag;
   208	#else
   209	    vcmd->metatag = vcmd->cmd->request->tag;
   210	#endif
   211	    list_add_tail(&vcmd->entry, &vdev->cmd_list);
   212	    spin_unlock_irqrestore(&vdev->cmd_lock, flags);
   213	
   214	    wake_up_interruptible(&vdev->cmd_wq);
   215	
   216	    return 0;
   217	}
   218	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
