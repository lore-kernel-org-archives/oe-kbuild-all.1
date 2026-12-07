Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655785;
	b=4KJl9KuL8JGzuitJU5V/p9lje/4GfI7PliElUl1ywyqTh/q/z70GXtb14dGONae9CFKf
	 wGrz3Brc1kkBg/OpjYJF8f/OS8qDpKRAQTtrfx/KlqBZs8zivXlLuy2+v+9awW2KVVMDr
	 KnS9m9kPCcvEO6JxLuB5wkdWBRXyBUSPrpi4DMc0iO1N4sA2IgaeoJrmmhAg+Gwxn8oXI
	 lcxZzq1Ev6B8RgpVr2wGP3+S6Q/nvr/iCmN7jQIE8T0aeRhVvPMIrzF1iR95UPGWyEj51
	 HkkZbEtDaoWEZXgbH5sskTjj75p5WoKOJdxdI7fAE8/S4UCjp/dBqnmbPmKDlLD9C/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655785;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CUHFR01iRGmcQAW//JnNO/M8sQ3ypgRYuuRG0Or6mWs=;
	b=2SOy1ZNgZ3cie5cfN9RJtpvwF+JVMwYjz0LTfTRlclt/loA/wFEvzEW6CMlTlfFfxDZ+
	 jewJ+scjnsWZjlm2OdfgPku5OUtLc5lwiO7q8DgxI4Tqf6pi/NxyxI4U5dUMaiasuFqn+
	 5pqTJkxWzXmfLa/bhvoIDhTuLwd9iU4tXIKss6TH81qvySEEEIYPb7gUTXmKHPWsKu1M2
	 +nztFS5wppkRK9lR9FPiuPEnWV/yeztiAPHj3sieec4u6ko17fELFz17wk8UzZ9AJReBp
	 9FIOZC3byST7GDL+CEUlXijBvRfulYoMS6p1vGSOu5pqN9+OFkudJNlB4+5tHkxLAow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AuVrfePI;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50C160A260C
	for <oe-kbuild-all@lists.linux.dev>; Mon,  7 Dec 2026 15:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50C160A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AuVrfePI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796655768; x=1828191768;
  h=date:from:to:cc:subject:message-id;
  bh=CUHFR01iRGmcQAW//JnNO/M8sQ3ypgRYuuRG0Or6mWs=;
  b=AuVrfePIRqKqS/QTcsqQEJvprnbGFVz1ODI0h52gU2zbtwfDoM8KoOOW
   e6R/FH+z47dUCVN52ACKzIye4R2ufaxt3pZJOE6RZkPO8jGfLaYeykIR5
   LFY2dj9GLA3b9gYvn93fA+zk8i5kcD90VCNFZWnEFyq+WLIGqOkmHDJtr
   fqpAI6Bu0W/yC13wQr1dBDqo4HiN9d/R+2qSjrXYIoSu0boBkNHx0j0Zw
   MgOmFLEhVNPTCSRCUMzCoH33dz9vdxHy/KI7i0j0emc7wO2lggJ8q4tXH
   TtdKcfaxttEhUbJvkUxFHQ6hX3sma88cE/h0ffEty+OVRRH/UgzzcXZTf
   A==;
X-CSE-ConnectionGUID: uQAJ5+43R0Kc1S208/7RqA==
X-CSE-MsgGUID: /+ywLp/fRAGXKkmaWxidsA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5428926"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5428926"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:02:47 -0800
X-CSE-ConnectionGUID: U3ivqIZfS2Cp2GgURdwh9g==
X-CSE-MsgGUID: QRay3mv9TV+Aa555Pp8VPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14743419"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 07 Dec 2026 07:02:45 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaaEk-000000005YC-0rrh;
	Mon, 07 Dec 2026 15:02:42 +0000
Date: Mon, 07 Dec 2026 16:02:18 +0100
From: kernel test robot <lkp@intel.com>
To: Karan Tilak Kumar <kartilak@cisco.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Martin K. Petersen" <martin.petersen@oracle.com>,
 Sesidhar Baddela <sebaddel@cisco.com>,
 Arulprabhu Ponnusamy <arulponn@cisco.com>,
 Gian Carlo Boffa <gcboffa@cisco.com>, Arun Easi <aeasi@cisco.com>,
 Hannes Reinecke <hare@kernel.org>, Lee Duncan <lduncan@suse.com>
Subject: drivers/scsi/fnic/fnic_nvme.c:1660:23: sparse: sparse:
 symbol 'nvfnic_port' was not declared. Should it be static?
Message-ID: <20261207155739.El7rKsje-lkp@intel.com>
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
head:   292ac9b693fa0ccb541abb54c60a8507507ce364
commit: 5efdd5cf928188023080a01312323bb38e02656e scsi: fnic: Add the NVMe/FC transport path
date:   4 months ago
config: x86_64-randconfig-r2305-20261207 (https://download.01.org/0day-ci/archive/20261207/20261207155739.El7rKsje-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207155739.El7rKsje-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5efdd5cf9281 ("scsi: fnic: Add the NVMe/FC transport path")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207155739.El7rKsje-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/scsi/fnic/fnic_nvme.c: note: in included file (through drivers/scsi/fnic/fdls_fc.h, drivers/scsi/fnic/fnic_fdls.h, drivers/scsi/fnic/fnic_io.h, drivers/scsi/fnic/fnic.h):
   include/uapi/scsi/fc/fc_els.h:1152:37: sparse: sparse: array of flexible structures
   include/uapi/scsi/fc/fc_els.h:1170:37: sparse: sparse: array of flexible structures
>> drivers/scsi/fnic/fnic_nvme.c:1660:23: sparse: sparse: symbol 'nvfnic_port' was not declared. Should it be static?

vim +/nvfnic_port +1660 drivers/scsi/fnic/fnic_nvme.c

  1658	
  1659	struct
> 1660	nvme_fc_port_template nvfnic_port = {
  1661		.localport_delete = nvfnic_local_port_delete,
  1662		.remoteport_delete = nvfnic_remote_port_delete,
  1663		.create_queue = nvfnic_create_queue,
  1664		.delete_queue = NULL,
  1665		.ls_req = NULL,
  1666		.ls_abort = nvfnic_ls_req_abort,
  1667		.fcp_io = nvfnic_fcpio_send,
  1668		.fcp_abort = nvfnic_fcpio_abort,
  1669		.max_hw_queues = 1,
  1670		.max_sgl_segments = 256,
  1671		.max_dif_sgl_segments = 64,
  1672		.dma_boundary = 0xFFFFFFFF,
  1673		.local_priv_sz = sizeof(struct fnic_iport_s *),
  1674		.remote_priv_sz = sizeof(struct fnic_tport_s *),
  1675		.lsrqst_priv_sz = sizeof(struct nvfnic_ls_req),
  1676		.fcprqst_priv_sz = sizeof(struct fnic_io_req),
  1677	};
  1678	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
