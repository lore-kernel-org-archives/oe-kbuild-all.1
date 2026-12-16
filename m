Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395851;
	b=4tP8WJ8OzhP6ay4Ft+AZ/daCFmdkzoYxlDj74MfCwpeL4ceCDe+59RjR3LCUYqkQMZwF
	 ye7XzFkUaLzJpJqkFHbZsyEjEu2Vw+gZD/SRIDW5nelRGE5+5gzoDqor1Lbjns3B83MR5
	 3yXKgooQCtYygj1QRGyIJCIALGqdwqbBYcNtgi+HcxrmYerJW7YAZnYCEfT3T2lO/sr+y
	 bGwoxv6kZgAv9r8pVOEaW3kg01ZJqOrLRwlJX0md8+hdeth3IczkAjoQHZC2YvXoN6Vsj
	 2J/y1/pRk+d4+7jXycGn4Pb9F/7oJ+YSZrSuFuopiJuGsfveyd+D3dSS1AkKEZdjNzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395851;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=S2zqbnYjy4e5JJVpTX8gAQFra4naJgo6mU4gxF9YnzY=;
	b=vY4YlRkVDVuG53O955GMMTH9at7/kRdCZ8S8jCoZONKM2nAvAifHBWsh7f5QFD0EsNea
	 j/t/eJy19FZCXTOjG5rZkqaWlPNVZu42yW6NkLas9J2p/tY2xbMUO0zSdg2PYIr270VCA
	 oEHXOAZZM/kLmJCu6OgfVFdRmBTzY02EuwfTa1PYlCLLiLMD/K3K/UB3GZ9Ngc0u5tHaW
	 +WZqhOXMtHdrV7DBhvnbiEBHpOIOXwFPbHmYWhJ3bVMzJhYJqSNQNBmMooHVCzzAlcC+x
	 YUlfPecMkwFXkHelXDhwXQrGQ7g5FonmesZPKJohcmZIgHKtGDkyWyy/Xtoiqsjzttg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GF7L142+;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA1A606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 04:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GF7L142+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797395851; x=1828931851;
  h=date:from:to:cc:subject:message-id;
  bh=S2zqbnYjy4e5JJVpTX8gAQFra4naJgo6mU4gxF9YnzY=;
  b=GF7L142+JFv5gBLE80seHLn99x/xXZT4cYcetJO1+M4h+apO7d80KH95
   6NZlNCUS1ZWZrAMeJIM7pSgkVa8jswoq7Cd2nwaUUvERhdC8gkmCcN5Vw
   Q0INqxsnT3eiCkxYmGReAs1YRuZxrdBD7SQvVRdXbOV/llIA/r9QqQ7ye
   pBWJt5ibzNQN5bdO7a+PKahpdGpgNs5ieVVxnAF4+UHi9SNoiPmO9CEpA
   PTiHP1nlw/B/zQowsSX4cV6mS2PIdAwxZN6aGJYq937mCmZBRCZPm3g01
   tpP5tF99EiLgJi5NpLrlk3wPv5t+N63PkkJB6FIw59BTNgVt07cJ97V3m
   w==;
X-CSE-ConnectionGUID: 7dZZO0mLTo+Fc0eZ5qtrPQ==
X-CSE-MsgGUID: yLyAjDdRT4en/Lpuf9nvRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6441919"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6441919"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:37:31 -0800
X-CSE-ConnectionGUID: ZJcFitB2RjmsdJ03aQaT/g==
X-CSE-MsgGUID: 1/Q5TZAHRPGTEj2wjmty3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17470663"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 20:37:29 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdgla-000000003WX-3GpE;
	Wed, 16 Dec 2026 04:37:26 +0000
Date: Wed, 16 Dec 2026 05:37:15 +0100
From: kernel test robot <lkp@intel.com>
To: Marc Zyngier <maz@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: [arm-platforms:kvm-arm64/simplify-wfi 5/5]
 arch/arm64/kvm/arm.c:1301:4: error: label at end of compound statement
Message-ID: <20261216052749.LN9NMg4S-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/maz/arm-platforms.git kvm-arm64/simplify-wfi
head:   20c032bb84da40c393d5859c9254f61d78276ee5
commit: 20c032bb84da40c393d5859c9254f61d78276ee5 [5/5] KVM: arm64: vgic: use a common KVM_REQ_RELOAD_GIC request
config: arm64-randconfig-2004-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216052749.LN9NMg4S-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216052749.LN9NMg4S-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216052749.LN9NMg4S-lkp@intel.com/

All errors (new ones prefixed by >>):

   arch/arm64/kvm/arm.c: In function 'check_vcpu_requests':
>> arch/arm64/kvm/arm.c:1301:4: error: label at end of compound statement
       default:
       ^~~~~~~


vim +1301 arch/arm64/kvm/arm.c

  1254	
  1255	/**
  1256	 * check_vcpu_requests - check and handle pending vCPU requests
  1257	 * @vcpu:	the VCPU pointer
  1258	 *
  1259	 * Return: 1 if we should enter the guest
  1260	 *	   0 if we should exit to userspace
  1261	 *	   < 0 if we should exit to userspace, where the return value indicates
  1262	 *	   an error
  1263	 */
  1264	static int check_vcpu_requests(struct kvm_vcpu *vcpu)
  1265	{
  1266		if (kvm_request_pending(vcpu)) {
  1267			if (kvm_test_request(KVM_REQ_VM_DEAD, vcpu))
  1268				return -EIO;
  1269	
  1270			if (kvm_check_request(KVM_REQ_SLEEP, vcpu))
  1271				kvm_vcpu_sleep(vcpu);
  1272	
  1273			if (kvm_check_request(KVM_REQ_VCPU_RESET, vcpu))
  1274				kvm_reset_vcpu(vcpu);
  1275	
  1276			/*
  1277			 * Clear IRQ_PENDING requests that were made to guarantee
  1278			 * that a VCPU sees new virtual interrupts.
  1279			 */
  1280			kvm_check_request(KVM_REQ_IRQ_PENDING, vcpu);
  1281	
  1282			/* Process interrupts deactivated through a trap */
  1283			if (kvm_check_request(KVM_REQ_VGIC_PROCESS_UPDATE, vcpu))
  1284				kvm_vgic_process_async_update(vcpu);
  1285	
  1286			if (kvm_check_request(KVM_REQ_RECORD_STEAL, vcpu))
  1287				kvm_update_stolen_time(vcpu);
  1288	
  1289			if (kvm_check_request(KVM_REQ_RELOAD_GIC, vcpu)) {
  1290				/* The distributor/IRS enable bits were changed */
  1291				preempt_disable();
  1292				switch (vcpu->kvm->arch.vgic.vgic_model) {
  1293				case KVM_DEV_TYPE_ARM_VGIC_V3:
  1294					vgic_v4_put(vcpu);
  1295					vgic_v4_load(vcpu);
  1296					break;
  1297				case KVM_DEV_TYPE_ARM_VGIC_V5:
  1298					vgic_v5_put(vcpu);
  1299					vgic_v5_load(vcpu);
  1300					break;
> 1301				default:
  1302				}
  1303				preempt_enable();
  1304			}
  1305	
  1306			if (kvm_check_request(KVM_REQ_RELOAD_PMU, vcpu))
  1307				kvm_vcpu_reload_pmu(vcpu);
  1308	
  1309			if (kvm_check_request(KVM_REQ_RESYNC_PMU_EL0, vcpu))
  1310				kvm_vcpu_pmu_restore_guest(vcpu);
  1311	
  1312			if (kvm_check_request(KVM_REQ_SUSPEND, vcpu))
  1313				return kvm_vcpu_suspend(vcpu);
  1314	
  1315			if (kvm_dirty_ring_check_request(vcpu))
  1316				return 0;
  1317	
  1318			check_nested_vcpu_requests(vcpu);
  1319		}
  1320	
  1321		return 1;
  1322	}
  1323	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
