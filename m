Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551891;
	b=lLsjEIjQAMxVYmNz53IKiV7Ov/g8igv5fon+l+R/X8adnz/TA4fbcg4bcT1LanBOF7aW
	 ZZXCvXn6JhUkg/fLJIeg5PGIl2b4nhomqhm/6ngqY8DZ/uAzGRNaIITN2QMoQskFnxrBl
	 dfdL2rLuJoRTcBgSQZ4jKKOXINAIAQU7EYOO7jUSuxmXoldvBFioaoOWqnwMH0lzfYXk1
	 O4hZSwAV9H+OP+q5oivuw/84HvHsKhMCNxyEWg5N38UBHwcmVBljTVP4cb0d92CC+JVV6
	 PsOdymzsivUIz0E4zrUX6/loSyVzy9p5vB53SMuq1JwDZSyHZTHMDQkAP/AFSerJ+4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551891;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=cILhS9WaTpWOnqHN89u6/EFJxF7HpIeoJ9j/t7QjgI0=;
	b=lmlPZuBpJvnFKRibLyxafGJQAv7uGiSzUUmvH//OhGS5uuCSjNth6aSnMKduOm9E2VS4
	 CbrNdeXb1WlC/AnChH0R6fU/IYMQPdVf5nEL7z6dDfPa5DExlqkTAOKBbIKOyQJxLOq30
	 PqB2wlc7Rf8N3WWol61XXhpAvPe/vhRnuipcEunZhsj6e1O5zyCslpxIk1bpOXaPRgdUU
	 cBP67Y3hA1SpaYsE7WZegFPAxfz1ycgbScG4MoMEd2kZ7e8FVIcUEM+wtHcWfTO5NxZHg
	 Asaf+daYEXt41gWZxL1okgKHa3OGiaUXQ0coUeMtszCaZ4JXGJ4exUX/zA42r72w24A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=LOL6urhu;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E191606A335
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 13:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E191606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=LOL6urhu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=cILhS9WaTpWOnqHN89u6/EFJxF7HpIeoJ9j/t7QjgI0=;
  b=LOL6urhufbGaKpaDIjIef21iacDt8tuD7uq7kgLND/KT2f510gHpSDqz
   p21hvS5lTsdFdXlKrKdpTJTlGzz+TFm4iOwRhdJQwg4JzpT8IcyhOUZga
   Hd7EwweKCjrARlAPCvFuzRZ1iGtoHNkSMBBO+4WRerVNPdtF6mnJ5H7Mn
   s=;
X-CSE-ConnectionGUID: jFLZCpNSSbS/NGJZ90dTCw==
X-CSE-MsgGUID: GoCtznIjQa+Uhaboev4+3A==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="312181314"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 14:44:47 +0100
Date: Tue, 29 Dec 2026 14:44:47 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1417:1-20:
 xe_gt_sriov_pf_config_bulk_set_dbs_locked() asserts xe_gt_sriov_pf_master_mutex(gt)
 is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))... (fwd)
Message-ID: <d87e185-549d-e79b-ea91-91b3a86dd4b4@inria.fr>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold allows clang to check callers.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 14:41:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1417:1-20:
    xe_gt_sriov_pf_config_bulk_set_dbs_locked() asserts
    xe_gt_sriov_pf_master_mutex(gt) is held but lacks
    __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
    __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))...

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 267deefc46c0fdd7f1931012e2c325955be3eb97 drm/xe/pf: Add _locked variant of the doorbells bulk config function
date:   5 months ago
:::::: branch date: 20 hours ago
:::::: commit date: 5 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261229/20261229143352.0YOzUJOy-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 267deefc46c0 ("drm/xe/pf: Add _locked variant of the doorbells bulk config function")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229143352.0YOzUJOy-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:254:1-20: pf_pick_vf_config() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:427:1-20: pf_push_vf_cfg() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:462:1-20: pf_get_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:474:1-20: pf_set_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:689:1-20: xe_gt_sriov_pf_config_bulk_set_ggtt_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:879:1-20: pf_get_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:890:1-20: pf_set_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:922:1-20: pf_release_config_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1136:1-20: xe_gt_sriov_pf_config_bulk_set_ctxs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1244:1-20: pf_get_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1255:1-20: pf_set_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1286:1-20: pf_release_config_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1417:1-20: xe_gt_sriov_pf_config_bulk_set_dbs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1532:1-20: pf_get_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1543:1-20: pf_set_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1674:1-20: pf_release_vf_config_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1817:1-20: xe_gt_sriov_pf_config_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1867:1-20: xe_gt_sriov_pf_config_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1886:1-20: xe_gt_sriov_pf_config_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2187:1-20: xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2226:1-20: xe_gt_sriov_pf_config_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2253:1-20: pf_bulk_set_exec_quantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2420:1-20: xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2458:1-20: xe_gt_sriov_pf_config_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2485:1-20: pf_bulk_set_preempt_timeout() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2685:1-20: xe_gt_sriov_pf_config_force_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2701:1-20: pf_reset_config_sched() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2886:1-20: pf_reset_config_thresholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))

vim +1417 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1398
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1399  /**
267deefc46c0fdd Michal Wajdeczko 2026-08-07  1400   * xe_gt_sriov_pf_config_bulk_set_dbs_locked() - Provision many VFs with GuC doorbells.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1401   * @gt: the &xe_gt
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1402   * @vfid: starting VF identifier (can't be 0)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1403   * @num_vfs: number of VFs to provision
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1404   * @num_dbs: requested number of GuC doorbell IDs (0 to release)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1405   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1406   * This function can only be called on PF.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1407   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1408   * Return: 0 on success or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1409   */
267deefc46c0fdd Michal Wajdeczko 2026-08-07  1410  int xe_gt_sriov_pf_config_bulk_set_dbs_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1411  					      unsigned int num_vfs, u32 num_dbs)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1412  {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1413  	unsigned int n;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1414  	int err = 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1415
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1416  	xe_gt_assert(gt, vfid);
267deefc46c0fdd Michal Wajdeczko 2026-08-07 @1417  	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1418
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1419  	if (!num_vfs)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1420  		return 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1421
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1422  	for (n = vfid; n < vfid + num_vfs; n++) {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1423  		err = pf_provision_vf_dbs(gt, n, num_dbs);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1424  		if (err)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1425  			break;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1426  	}
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1427
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1428  	return pf_config_bulk_set_u32_done(gt, vfid, num_vfs, num_dbs,
267deefc46c0fdd Michal Wajdeczko 2026-08-07  1429  					   pf_get_vf_config_dbs,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1430  					   "GuC doorbell IDs", no_unit, n, err);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1431  }
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1432

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
