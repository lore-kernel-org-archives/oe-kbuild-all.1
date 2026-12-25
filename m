Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203167;
	b=edoPUAd8NFFHf7lv92k3n6Yoc45TQkLOXYOAaNG4a0M68nA/5lg/ZoBOWYzgwgpePYhO
	 Ljpw7y+gkCi1wsuV6qQVeWKgenuwPMA9AqJQwHT/i8IMpZLWd+pnxxs/VKYkjd9IM0MUu
	 WftJrvGUEG6ZFSttL8gqDsyUM0QQ+CQNzCqkCxk3mfQ4R3WYxmSInzozQ2fSEVLtpEphY
	 nl6tVYdzILgBeVRnqI9NVtkLfjJzk3uV1mZIR77GbXY8rCI38IdRdS5RL3gldSrnftNJU
	 XbyngeNCCW7ibbrkhx0BT50cX3+oqpaLZFtDpbi937/rnRKl1+nYOUFy97DLXAmAoUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203167;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=FMzJ6M6h+MUIDLPFbdjFL7soLvtRLSWjeCGMnJr91W0=;
	b=aqCna1otJX//ElDjomv3zNF2sQyFeu385CG0XrTKbrwlkFbt7gyzkFc5LLbFRTAc5X0c
	 wz4yTw0gOo21b6Vb15nu1Tm4qBzYZfu7UhbjLUQmraib2S4dq11tI7N21pde9ux9UCDJ6
	 DAhbV2jpLqL+Hhn3sWlxkErHsc2tgU3vr/W8luEuE1FxDOABqyO1l6OPi2lhXh6qWI0fT
	 A0awiTgeC9TcVLwiSVXl1mH5RP4hKYrxmC2LrXYeT+Oh8dtrlS5/cfGB3RWyBdRdO6dEP
	 IFX5S2oofO6MGUtdfu0DXpCpm/sQT0vO2UbkN7wGy9wxe1uq0DYhwF/qOvoMHBYT/jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XN4Wfy33;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80328606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 12:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80328606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XN4Wfy33
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798203167; x=1829739167;
  h=date:from:to:cc:subject:message-id;
  bh=FMzJ6M6h+MUIDLPFbdjFL7soLvtRLSWjeCGMnJr91W0=;
  b=XN4Wfy33MW3ShHDsvxgJR1aeZSCgDQxLba6rAzp7y7RubP0g6YfJ0MqP
   a41lOjaS8cgLjlB3/FVFkncnC7HBYZLT+M1JJyhFNbdCzvxyouMgLzkLu
   elEvv2Xhg+J/EWlZbhsidS9ZwQniNaI7z0TVpn2wTHz98ODw1E0pu+vmF
   H2Zx3CuyBGQO5ffn47+IzLXk5jyWbBLx+cw/nKP+WhaRDXJnPYgq0Rdvh
   6t4x0q7mwvHsTloBzMPOicME3ThFtUt6uD9+IR5jxQWIi1bJcyzM43fYF
   8n0Q1XUVYtPIBbKIcl73wChIgcdPdb2+7iTZrUmAJY7BRAkliYkBTNYYg
   Q==;
X-CSE-ConnectionGUID: gD20xlcVTMCDG8xDWVDKDg==
X-CSE-MsgGUID: ZLB3jZgRQWKKecSSx950pA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7219246"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7219246"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 04:52:47 -0800
X-CSE-ConnectionGUID: I+lhq5DVQBS1eld8ZrKVAw==
X-CSE-MsgGUID: r44dQD/OTumrFcA+Y4pIQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="21373261"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 25 Dec 2026 04:52:44 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh4mo-000000002O7-3JLI;
	Fri, 25 Dec 2026 12:52:42 +0000
Date: Fri, 25 Dec 2026 13:51:57 +0100
From: kernel test robot <lkp@intel.com>
To: steven@liquorix.net
Cc: oe-kbuild-all@lists.linux.dev
Subject: [zen:7.4/zen-sauce 2/30] drivers/scsi/vhba/vhba.c:192:23:
 error: variable 'vhost' set but not used
Message-ID: <20261225134406.618Ye9eo-lkp@intel.com>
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
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261225/20261225134406.618Ye9eo-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225134406.618Ye9eo-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225134406.618Ye9eo-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/scsi/vhba/vhba.c: In function 'vhba_device_queue':
>> drivers/scsi/vhba/vhba.c:192:23: error: variable 'vhost' set but not used [-Werror=unused-but-set-variable=]
     192 |     struct vhba_host *vhost;
         |                       ^~~~~
   cc1: all warnings being treated as errors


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
