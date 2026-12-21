Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862605;
	b=np5XKkCSUEWyvxhmQSqme2XHgf85HSb+r5w8edI1lfIvrtlT60abgAoMKFiQHIG4uwVQ
	 ZRxm+MIYRK3IxZqMKOOV3yPv9n9hJX7JBWOz9vGx6XEk7IXS4KEVxW/TfhdWztP6+E4tD
	 2RtuR6kFyOnjLQDpjKx84kTl0kM+4MShPjYgNy8pAR/kPRZcucobby3+T1pjoIqFT+cb/
	 go2HVHiA2EinNHtd0ze/Bq4r0sykZGSx7d/CyA7IFAPmJ5u+VY4bXS91QUXQ1P0JNrOWT
	 V8x+ELKrkgVuYCaoKIKrkgFaOwiwm1z3wDQu2Qc6BLNmzaQDH8jxyRD8n/7jxLSjwkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862605;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=c/TwysnS5N8it/qrwD+wWOtNNo6hN6zaAgCVi4NYjA8=;
	b=YO40HKQsIatyFekYn+HJjd170piG2WQyQUBkSi4n6IE2ZuayW0OISaanNTARnRCRqHFi
	 3uAhZoCtxOF//8OIpwtZ0sGe5/kYWF8hGUOUNF4eZRLKFaFDuiGNsKcYgmsnKcqauTVPU
	 xwM0bt1w6FE+pzTjeI2qMuBU6o5NvbmoAUtSrOl9mnUOEMoCuvkgdTIdBnjBRS8rULk0S
	 4mmN58u/kbyAnJ5aB23UOhhXElr68tjxGTm9rsHF1QROtlR6saGRs66p++UxvAdqqvFTX
	 m/nLOx2TyDv3+w1XPoOHEEPvCPKO/4jgf0K6uSobnvnCTQyzrVEIejsLpOza3jZiHMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dvf3Fr0A;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65233606A31A
	for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 14:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65233606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dvf3Fr0A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797862605; x=1829398605;
  h=date:from:to:cc:subject:message-id;
  bh=c/TwysnS5N8it/qrwD+wWOtNNo6hN6zaAgCVi4NYjA8=;
  b=Dvf3Fr0AW4mzszvClYtRF3+4fBzgBfjAK2Vxdw/VVgdyKLM+nYhHg90Q
   zYlcK1pYPPhjXL252485Q7aqHD6IbOEmzgP1iKXBFRNWIHvRckWleBvwD
   pQWGT3PKY7YWYhwMh2KxNKuAfBlCMhF7uQ8tCTPHbydE4XvIvOH8Cwom0
   AgJNk9W2x0g1RQfqPpOfM0JI3auYtVuAp/83CRLQPgs6sicz7xaTzTlVv
   bZ4FFz6ovwIWtJkgLWkZWA4so4dDZNsAlE6GAB08Sh7GBsR1pGT1wVv3R
   NvwidpGr2KcBF81u2CWqIIu8jARNZOg8wE5bhVpc71F27swr1SL3Wyu+p
   Q==;
X-CSE-ConnectionGUID: cZx6PpacRMeJ8H2F4ryM8g==
X-CSE-MsgGUID: 2QL6JgZGRXylfkDrJeyb9A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6994679"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6994679"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:16:45 -0800
X-CSE-ConnectionGUID: TUdAiQLpShK1+PyRO6gZkg==
X-CSE-MsgGUID: NJ5uKjLuT/2ETpvenvPghQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="10307481"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 21 Dec 2026 06:16:44 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfeBt-000000000Pv-2NfW;
	Mon, 21 Dec 2026 14:16:41 +0000
Date: Mon, 21 Dec 2026 15:15:47 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-5.15 1/1]
 drivers/scsi/mpi3mr/mpi3mr_fw.c:3477: warning: Excess function parameter
 'init_type' description in 'mpi3mr_init_ioc'
Message-ID: <20261221151014.zlQ5dAj4-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android14-5.15
head:   e685717503b81a558df76453bf20a225257df7ee
commit: cf480e320e7ac436b4144bfb32a0d8e49406b34b [1/1] scsi: mpi3mr: Handle offline FW activation in graceful manner
config: arm-randconfig-2006-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221151014.zlQ5dAj4-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 7.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221151014.zlQ5dAj4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221151014.zlQ5dAj4-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/scsi/mpi3mr/mpi3mr_fw.c:3477: warning: Excess function parameter 'init_type' description in 'mpi3mr_init_ioc'
>> drivers/scsi/mpi3mr/mpi3mr_fw.c:3868: warning: bad line: 


vim +3477 drivers/scsi/mpi3mr/mpi3mr_fw.c

c7e8c93acde89d6 Sreekanth Reddy 2021-12-20  3459  
824a156633dfdb0 Kashyap Desai   2021-05-20  3460  /**
824a156633dfdb0 Kashyap Desai   2021-05-20  3461   * mpi3mr_init_ioc - Initialize the controller
824a156633dfdb0 Kashyap Desai   2021-05-20  3462   * @mrioc: Adapter instance reference
0da66348c26ffde Kashyap Desai   2021-08-18  3463   * @init_type: Flag to indicate is the init_type
824a156633dfdb0 Kashyap Desai   2021-05-20  3464   *
824a156633dfdb0 Kashyap Desai   2021-05-20  3465   * This the controller initialization routine, executed either
824a156633dfdb0 Kashyap Desai   2021-05-20  3466   * after soft reset or from pci probe callback.
824a156633dfdb0 Kashyap Desai   2021-05-20  3467   * Setup the required resources, memory map the controller
824a156633dfdb0 Kashyap Desai   2021-05-20  3468   * registers, create admin and operational reply queue pairs,
824a156633dfdb0 Kashyap Desai   2021-05-20  3469   * allocate required memory for reply pool, sense buffer pool,
824a156633dfdb0 Kashyap Desai   2021-05-20  3470   * issue IOC init request to the firmware, unmask the events and
824a156633dfdb0 Kashyap Desai   2021-05-20  3471   * issue port enable to discover SAS/SATA/NVMe devies and RAID
824a156633dfdb0 Kashyap Desai   2021-05-20  3472   * volumes.
824a156633dfdb0 Kashyap Desai   2021-05-20  3473   *
824a156633dfdb0 Kashyap Desai   2021-05-20  3474   * Return: 0 on success and non-zero on failure.
824a156633dfdb0 Kashyap Desai   2021-05-20  3475   */
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3476  int mpi3mr_init_ioc(struct mpi3mr_ioc *mrioc)
824a156633dfdb0 Kashyap Desai   2021-05-20 @3477  {
824a156633dfdb0 Kashyap Desai   2021-05-20  3478  	int retval = 0;
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3479  	u8 retry = 0;
824a156633dfdb0 Kashyap Desai   2021-05-20  3480  	struct mpi3_ioc_facts_data facts_data;
824a156633dfdb0 Kashyap Desai   2021-05-20  3481  
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3482  retry_init:
824a156633dfdb0 Kashyap Desai   2021-05-20  3483  	retval = mpi3mr_bring_ioc_ready(mrioc);
824a156633dfdb0 Kashyap Desai   2021-05-20  3484  	if (retval) {
824a156633dfdb0 Kashyap Desai   2021-05-20  3485  		ioc_err(mrioc, "Failed to bring ioc ready: error %d\n",
824a156633dfdb0 Kashyap Desai   2021-05-20  3486  		    retval);
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3487  		goto out_failed_noretry;
824a156633dfdb0 Kashyap Desai   2021-05-20  3488  	}
824a156633dfdb0 Kashyap Desai   2021-05-20  3489  
824a156633dfdb0 Kashyap Desai   2021-05-20  3490  	retval = mpi3mr_setup_isr(mrioc, 1);
824a156633dfdb0 Kashyap Desai   2021-05-20  3491  	if (retval) {
824a156633dfdb0 Kashyap Desai   2021-05-20  3492  		ioc_err(mrioc, "Failed to setup ISR error %d\n",
824a156633dfdb0 Kashyap Desai   2021-05-20  3493  		    retval);
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3494  		goto out_failed_noretry;
824a156633dfdb0 Kashyap Desai   2021-05-20  3495  	}
824a156633dfdb0 Kashyap Desai   2021-05-20  3496  
824a156633dfdb0 Kashyap Desai   2021-05-20  3497  	retval = mpi3mr_issue_iocfacts(mrioc, &facts_data);
824a156633dfdb0 Kashyap Desai   2021-05-20  3498  	if (retval) {
824a156633dfdb0 Kashyap Desai   2021-05-20  3499  		ioc_err(mrioc, "Failed to Issue IOC Facts %d\n",
824a156633dfdb0 Kashyap Desai   2021-05-20  3500  		    retval);
824a156633dfdb0 Kashyap Desai   2021-05-20  3501  		goto out_failed;
824a156633dfdb0 Kashyap Desai   2021-05-20  3502  	}
824a156633dfdb0 Kashyap Desai   2021-05-20  3503  
824a156633dfdb0 Kashyap Desai   2021-05-20  3504  	mpi3mr_process_factsdata(mrioc, &facts_data);
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3505  
824a156633dfdb0 Kashyap Desai   2021-05-20  3506  	retval = mpi3mr_check_reset_dma_mask(mrioc);
824a156633dfdb0 Kashyap Desai   2021-05-20  3507  	if (retval) {
824a156633dfdb0 Kashyap Desai   2021-05-20  3508  		ioc_err(mrioc, "Resetting dma mask failed %d\n",
824a156633dfdb0 Kashyap Desai   2021-05-20  3509  		    retval);
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3510  		goto out_failed_noretry;
fb9b04574f14783 Kashyap Desai   2021-05-20  3511  	}
824a156633dfdb0 Kashyap Desai   2021-05-20  3512  
ff9561e910fc590 Kashyap Desai   2021-05-20  3513  	mpi3mr_print_ioc_info(mrioc);
ff9561e910fc590 Kashyap Desai   2021-05-20  3514  
824a156633dfdb0 Kashyap Desai   2021-05-20  3515  	retval = mpi3mr_alloc_reply_sense_bufs(mrioc);
824a156633dfdb0 Kashyap Desai   2021-05-20  3516  	if (retval) {
824a156633dfdb0 Kashyap Desai   2021-05-20  3517  		ioc_err(mrioc,
824a156633dfdb0 Kashyap Desai   2021-05-20  3518  		    "%s :Failed to allocated reply sense buffers %d\n",
824a156633dfdb0 Kashyap Desai   2021-05-20  3519  		    __func__, retval);
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3520  		goto out_failed_noretry;
824a156633dfdb0 Kashyap Desai   2021-05-20  3521  	}
824a156633dfdb0 Kashyap Desai   2021-05-20  3522  
824a156633dfdb0 Kashyap Desai   2021-05-20  3523  	retval = mpi3mr_alloc_chain_bufs(mrioc);
824a156633dfdb0 Kashyap Desai   2021-05-20  3524  	if (retval) {
824a156633dfdb0 Kashyap Desai   2021-05-20  3525  		ioc_err(mrioc, "Failed to allocated chain buffers %d\n",
824a156633dfdb0 Kashyap Desai   2021-05-20  3526  		    retval);
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3527  		goto out_failed_noretry;
fb9b04574f14783 Kashyap Desai   2021-05-20  3528  	}
824a156633dfdb0 Kashyap Desai   2021-05-20  3529  
824a156633dfdb0 Kashyap Desai   2021-05-20  3530  	retval = mpi3mr_issue_iocinit(mrioc);
824a156633dfdb0 Kashyap Desai   2021-05-20  3531  	if (retval) {
824a156633dfdb0 Kashyap Desai   2021-05-20  3532  		ioc_err(mrioc, "Failed to Issue IOC Init %d\n",
824a156633dfdb0 Kashyap Desai   2021-05-20  3533  		    retval);
824a156633dfdb0 Kashyap Desai   2021-05-20  3534  		goto out_failed;
824a156633dfdb0 Kashyap Desai   2021-05-20  3535  	}
824a156633dfdb0 Kashyap Desai   2021-05-20  3536  
c13341b422d18e7 Sreekanth Reddy 2021-12-20  3537  	retval = mpi3mr_print_pkg_ver(mrioc);
c13341b422d18e7 Sreekanth Reddy 2021-12-20  3538  	if (retval) {
c13341b422d18e7 Sreekanth Reddy 2021-12-20  3539  		ioc_err(mrioc, "failed to get package version\n");
c13341b422d18e7 Sreekanth Reddy 2021-12-20  3540  		goto out_failed;
c13341b422d18e7 Sreekanth Reddy 2021-12-20  3541  	}
c13341b422d18e7 Sreekanth Reddy 2021-12-20  3542  
824a156633dfdb0 Kashyap Desai   2021-05-20  3543  	retval = mpi3mr_setup_isr(mrioc, 0);
824a156633dfdb0 Kashyap Desai   2021-05-20  3544  	if (retval) {
824a156633dfdb0 Kashyap Desai   2021-05-20  3545  		ioc_err(mrioc, "Failed to re-setup ISR, error %d\n",
824a156633dfdb0 Kashyap Desai   2021-05-20  3546  		    retval);
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3547  		goto out_failed_noretry;
fb9b04574f14783 Kashyap Desai   2021-05-20  3548  	}
824a156633dfdb0 Kashyap Desai   2021-05-20  3549  
c9566231cfaf448 Kashyap Desai   2021-05-20  3550  	retval = mpi3mr_create_op_queues(mrioc);
c9566231cfaf448 Kashyap Desai   2021-05-20  3551  	if (retval) {
c9566231cfaf448 Kashyap Desai   2021-05-20  3552  		ioc_err(mrioc, "Failed to create OpQueues error %d\n",
c9566231cfaf448 Kashyap Desai   2021-05-20  3553  		    retval);
c9566231cfaf448 Kashyap Desai   2021-05-20  3554  		goto out_failed;
c9566231cfaf448 Kashyap Desai   2021-05-20  3555  	}
c9566231cfaf448 Kashyap Desai   2021-05-20  3556  
c7e8c93acde89d6 Sreekanth Reddy 2021-12-20  3557  	retval = mpi3mr_enable_events(mrioc);
13ef29ea4aa0655 Kashyap Desai   2021-05-20  3558  	if (retval) {
c7e8c93acde89d6 Sreekanth Reddy 2021-12-20  3559  		ioc_err(mrioc, "failed to enable events %d\n",
13ef29ea4aa0655 Kashyap Desai   2021-05-20  3560  		    retval);
13ef29ea4aa0655 Kashyap Desai   2021-05-20  3561  		goto out_failed;
13ef29ea4aa0655 Kashyap Desai   2021-05-20  3562  	}
13ef29ea4aa0655 Kashyap Desai   2021-05-20  3563  
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3564  	ioc_info(mrioc, "controller initialization completed successfully\n");
824a156633dfdb0 Kashyap Desai   2021-05-20  3565  	return retval;
824a156633dfdb0 Kashyap Desai   2021-05-20  3566  out_failed:
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3567  	if (retry < 2) {
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3568  		retry++;
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3569  		ioc_warn(mrioc, "retrying controller initialization, retry_count:%d\n",
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3570  		    retry);
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3571  		mpi3mr_memset_buffers(mrioc);
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3572  		goto retry_init;
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3573  	}
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3574  out_failed_noretry:
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3575  	ioc_err(mrioc, "controller initialization failed\n");
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3576  	mpi3mr_issue_reset(mrioc, MPI3_SYSIF_HOST_DIAG_RESET_ACTION_DIAG_FAULT,
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3577  	    MPI3MR_RESET_FROM_CTLR_CLEANUP);
cf480e320e7ac43 Sreekanth Reddy 2021-12-20  3578  	mrioc->unrecoverable = 1;
824a156633dfdb0 Kashyap Desai   2021-05-20  3579  	return retval;
824a156633dfdb0 Kashyap Desai   2021-05-20  3580  }
824a156633dfdb0 Kashyap Desai   2021-05-20  3581  

:::::: The code at line 3477 was first introduced by commit
:::::: 824a156633dfdb0e17979a0d0bb2c757d1bb949c scsi: mpi3mr: Base driver code

:::::: TO: Kashyap Desai <kashyap.desai@broadcom.com>
:::::: CC: Martin K. Petersen <martin.petersen@oracle.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
