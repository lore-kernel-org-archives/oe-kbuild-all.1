Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055079;
	b=An7Yr1gp7ATMV439WPj3ZqOrBkeFMtsfLXdSYJvVSGG4NoN8JxROzj0DFOYPBFJCgPtf
	 ZL5fsjO/t8s6vZ1TEaQf6neetbroYqt5/tZWje5NOnnUir8gc5nf/kmwO+zeozkiuifKf
	 ozzMPZbB7W99rkxBkmZEw479yDwR8ChWPR0iuaIvOofc8gtSAF1NzcYQUOG1GEAkP6Re+
	 FO3yS+WlFMZWXlZX/DzbT2dIxszosq93tQkQlyqDhJzKoiFBg2rk4nKdBPJdABNAe0vdO
	 eeAd5YeeXWatTW9OuQNKD1vYTG5XT9IhISqyvOp/BVxX650EXZfJhGyC5N0NJ66v8kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055079;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+y+i8XQxhFLj35COLyM+R8aJSJbKKVbBfMUU9OP5DYM=;
	b=Y8OphXgl+Vv27iANEVLIO8q0mredatXEubGQomHUVu19a2MBv8bs8xyW8RywFRqVJUT7
	 aNLXI77PYCSwMfqjOxV9cbr0a9zCMq8aNiNudJCQWmN1Ip0AiB0731Jds+GGqPb1uCVWv
	 eb2IanqetIK/X5AnyJrXk7HnLsu70YD0ZEBIi4o8iOLygfFfzcfvyeF9p0kR72e54Knds
	 9xHMAIOZ+PIMAcY96+oSz+dcSH0eS+vo3i4SwImf3atR4h7J9BMYO2m8z+6QsKXQ9ELph
	 wv19C/nWuS/lxT+QR5LcKIspInNoxzjWdtQIjJ43FXNqSFZIi245Se9wnfd7Xw0GyOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GROjMFeN;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54650606A333
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 19:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54650606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GROjMFeN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798055079; x=1829591079;
  h=date:from:to:cc:subject:message-id;
  bh=goaCkmNpVffoUivtrMXmmsh3xMjfMuGMJmKicgTP3kE=;
  b=GROjMFeNrS51h4O8IvYBughi+Q7UPS2ykTN66rwlTKey/nr11hWvMQ6I
   YABSVs8NgSshRuuH1hcLiZ3cUAhaBjPffMhdKwMDB1oh8Pj/DquMeYg1t
   4v4GkNXUoBNI4eZfH70TA83JB/8S+nAeY72Q1UYk3eam8ui5iGv+Dkz1C
   LSGAWlamX91qHISWCKdSrcPYVBgtEdMLFtGCJ6eV8Zpj0oaM1eSV+SEAS
   UODpIjrWSWZqxBwrBVRwvY3/f1EIj1AFGrohpu2uM+m467VP3D/stm3Co
   oXd+A+VcScHYIT9rA6h4kYmb8huIsPZ6m4VjyhHDeWL8h1TcSN69A2N+A
   w==;
X-CSE-ConnectionGUID: WzQxgtDxS3ulLZohSGiggA==
X-CSE-MsgGUID: 0yyncKWrQcSLDyZAs+IUwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="246143"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="246143"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 11:44:38 -0800
X-CSE-ConnectionGUID: bbRifPGzTnmRLkW8xwpaGQ==
X-CSE-MsgGUID: wC+KIMhVR4mcDaODdHjSrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="17145956"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 23 Dec 2026 11:44:36 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgSGI-000000001Rj-1sGP;
	Wed, 23 Dec 2026 19:44:34 +0000
Date: Wed, 23 Dec 2026 20:44:07 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 0/18]
 arch/x86/kvm/vmx/nested.c:1185:13: error: implicit declaration of function
 'to_hv_vcpu'
Message-ID: <20261223204317.SSst7nfm-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   24ed9ed6cd5a870ca1d9053c5df39830c31aa767
commit: 51383f32fe9e2aca55583dd03859613c59f2ee57 [0/18] KVM: x86: Make Hyper-V emulation optional
config: x86_64-randconfig-2002-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223204317.SSst7nfm-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223204317.SSst7nfm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223204317.SSst7nfm-lkp@intel.com/

All errors (new ones prefixed by >>):

   arch/x86/kvm/vmx/nested.c: In function 'nested_vmx_transition_tlb_flush':
>> arch/x86/kvm/vmx/nested.c:1185:13: error: implicit declaration of function 'to_hv_vcpu' [-Wimplicit-function-declaration]
    1185 |         if (to_hv_vcpu(vcpu) && enable_ept)
         |             ^~~~~~~~~~
--
   arch/x86/kvm/vmx/vmx.c: In function 'hv_enable_l2_tlb_flush':
>> arch/x86/kvm/vmx/vmx.c:542:26: error: implicit declaration of function 'to_kvm_hv'; did you mean 'to_kvm_vmx'? [-Wimplicit-function-declaration]
     542 |                         &to_kvm_hv(vcpu->kvm)->hv_pa_pg;
         |                          ^~~~~~~~~
         |                          to_kvm_vmx
>> arch/x86/kvm/vmx/vmx.c:542:46: error: invalid type argument of '->' (have 'int')
     542 |                         &to_kvm_hv(vcpu->kvm)->hv_pa_pg;
         |                                              ^~
--
   arch/x86/kvm/x86.c: In function 'kvm_arch_free_vm':
>> arch/x86/kvm/x86.c:12473:15: error: implicit declaration of function 'to_kvm_hv' [-Wimplicit-function-declaration]
   12473 |         kfree(to_kvm_hv(kvm)->hv_pa_pg);
         |               ^~~~~~~~~
>> arch/x86/kvm/x86.c:12473:29: error: invalid type argument of '->' (have 'int')
   12473 |         kfree(to_kvm_hv(kvm)->hv_pa_pg);
         |                             ^~
--
   arch/x86/kvm/lapic.c: In function 'apic_set_eoi':
>> arch/x86/kvm/lapic.c:1492:13: error: implicit declaration of function 'to_hv_vcpu' [-Wimplicit-function-declaration]
    1492 |         if (to_hv_vcpu(apic->vcpu) &&
         |             ^~~~~~~~~~
   In file included from include/linux/kernel.h:23,
                    from arch/x86/include/asm/percpu.h:27,
                    from arch/x86/include/asm/preempt.h:6,
                    from include/linux/preempt.h:79,
                    from include/linux/percpu.h:6,
                    from include/linux/context_tracking_state.h:5,
                    from include/linux/hardirq.h:5,
                    from include/linux/kvm_host.h:7,
                    from arch/x86/kvm/lapic.c:20:
>> arch/x86/kvm/lapic.c:1493:30: error: implicit declaration of function 'to_hv_synic' [-Wimplicit-function-declaration]
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |                              ^~~~~~~~~~~
   include/linux/bitops.h:51:44: note: in definition of macro 'bitop'
      51 |           __builtin_constant_p((uintptr_t)(addr) != (uintptr_t)NULL) && \
         |                                            ^~~~
   arch/x86/kvm/lapic.c:1493:13: note: in expansion of macro 'test_bit'
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |             ^~~~~~~~
>> arch/x86/kvm/lapic.c:1493:53: error: invalid type argument of '->' (have 'int')
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |                                                     ^~
   include/linux/bitops.h:51:44: note: in definition of macro 'bitop'
      51 |           __builtin_constant_p((uintptr_t)(addr) != (uintptr_t)NULL) && \
         |                                            ^~~~
   arch/x86/kvm/lapic.c:1493:13: note: in expansion of macro 'test_bit'
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |             ^~~~~~~~
>> arch/x86/kvm/lapic.c:1493:53: error: invalid type argument of '->' (have 'int')
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |                                                     ^~
   include/linux/bitops.h:52:23: note: in definition of macro 'bitop'
      52 |           (uintptr_t)(addr) != (uintptr_t)NULL &&                       \
         |                       ^~~~
   arch/x86/kvm/lapic.c:1493:13: note: in expansion of macro 'test_bit'
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |             ^~~~~~~~
>> arch/x86/kvm/lapic.c:1493:53: error: invalid type argument of '->' (have 'int')
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |                                                     ^~
   include/linux/bitops.h:53:57: note: in definition of macro 'bitop'
      53 |           __builtin_constant_p(*(const unsigned long *)(addr))) ?       \
         |                                                         ^~~~
   arch/x86/kvm/lapic.c:1493:13: note: in expansion of macro 'test_bit'
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |             ^~~~~~~~
>> arch/x86/kvm/lapic.c:1493:53: error: invalid type argument of '->' (have 'int')
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |                                                     ^~
   include/linux/bitops.h:54:24: note: in definition of macro 'bitop'
      54 |          const##op(nr, addr) : op(nr, addr))
         |                        ^~~~
   arch/x86/kvm/lapic.c:1493:13: note: in expansion of macro 'test_bit'
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |             ^~~~~~~~
>> arch/x86/kvm/lapic.c:1493:53: error: invalid type argument of '->' (have 'int')
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |                                                     ^~
   include/linux/bitops.h:54:39: note: in definition of macro 'bitop'
      54 |          const##op(nr, addr) : op(nr, addr))
         |                                       ^~~~
   arch/x86/kvm/lapic.c:1493:13: note: in expansion of macro 'test_bit'
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |             ^~~~~~~~
   arch/x86/kvm/lapic.c: In function 'kvm_get_apic_interrupt':
   arch/x86/kvm/lapic.c:2985:67: error: invalid type argument of '->' (have 'int')
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                                                   ^~
   include/linux/bitops.h:51:44: note: in definition of macro 'bitop'
      51 |           __builtin_constant_p((uintptr_t)(addr) != (uintptr_t)NULL) && \
         |                                            ^~~~
   arch/x86/kvm/lapic.c:2985:33: note: in expansion of macro 'test_bit'
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                 ^~~~~~~~
   arch/x86/kvm/lapic.c:2985:67: error: invalid type argument of '->' (have 'int')
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                                                   ^~
   include/linux/bitops.h:52:23: note: in definition of macro 'bitop'
      52 |           (uintptr_t)(addr) != (uintptr_t)NULL &&                       \
         |                       ^~~~
   arch/x86/kvm/lapic.c:2985:33: note: in expansion of macro 'test_bit'
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                 ^~~~~~~~
   arch/x86/kvm/lapic.c:2985:67: error: invalid type argument of '->' (have 'int')
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                                                   ^~
   include/linux/bitops.h:53:57: note: in definition of macro 'bitop'
      53 |           __builtin_constant_p(*(const unsigned long *)(addr))) ?       \
         |                                                         ^~~~
   arch/x86/kvm/lapic.c:2985:33: note: in expansion of macro 'test_bit'
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                 ^~~~~~~~
   arch/x86/kvm/lapic.c:2985:67: error: invalid type argument of '->' (have 'int')
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                                                   ^~
   include/linux/bitops.h:54:24: note: in definition of macro 'bitop'
      54 |          const##op(nr, addr) : op(nr, addr))
         |                        ^~~~
   arch/x86/kvm/lapic.c:2985:33: note: in expansion of macro 'test_bit'
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                 ^~~~~~~~
   arch/x86/kvm/lapic.c:2985:67: error: invalid type argument of '->' (have 'int')
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                                                   ^~
   include/linux/bitops.h:54:39: note: in definition of macro 'bitop'
      54 |          const##op(nr, addr) : op(nr, addr))
         |                                       ^~~~
   arch/x86/kvm/lapic.c:2985:33: note: in expansion of macro 'test_bit'
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                 ^~~~~~~~


vim +/to_hv_vcpu +1185 arch/x86/kvm/vmx/nested.c

55d2375e58a61be Sean Christopherson 2018-12-03  1172  
50b265a4eee0d9f Sean Christopherson 2020-03-20  1173  static void nested_vmx_transition_tlb_flush(struct kvm_vcpu *vcpu,
50b265a4eee0d9f Sean Christopherson 2020-03-20  1174  					    struct vmcs12 *vmcs12,
50b265a4eee0d9f Sean Christopherson 2020-03-20  1175  					    bool is_vmenter)
50b265a4eee0d9f Sean Christopherson 2020-03-20  1176  {
50b265a4eee0d9f Sean Christopherson 2020-03-20  1177  	struct vcpu_vmx *vmx = to_vmx(vcpu);
50b265a4eee0d9f Sean Christopherson 2020-03-20  1178  
c30e9bc8b606077 Vitaly Kuznetsov    2022-11-01  1179  	/*
c30e9bc8b606077 Vitaly Kuznetsov    2022-11-01  1180  	 * KVM_REQ_HV_TLB_FLUSH flushes entries from either L1's VP_ID or
c30e9bc8b606077 Vitaly Kuznetsov    2022-11-01  1181  	 * L2's VP_ID upon request from the guest. Make sure we check for
c30e9bc8b606077 Vitaly Kuznetsov    2022-11-01  1182  	 * pending entries in the right FIFO upon L1/L2 transition as these
c30e9bc8b606077 Vitaly Kuznetsov    2022-11-01  1183  	 * requests are put by other vCPUs asynchronously.
c30e9bc8b606077 Vitaly Kuznetsov    2022-11-01  1184  	 */
c30e9bc8b606077 Vitaly Kuznetsov    2022-11-01 @1185  	if (to_hv_vcpu(vcpu) && enable_ept)
c30e9bc8b606077 Vitaly Kuznetsov    2022-11-01  1186  		kvm_make_request(KVM_REQ_HV_TLB_FLUSH, vcpu);
c30e9bc8b606077 Vitaly Kuznetsov    2022-11-01  1187  
50b265a4eee0d9f Sean Christopherson 2020-03-20  1188  	/*
190b344caadc6d0 Sean Christopherson 2024-10-31  1189  	 * If VPID is disabled, then guest TLB accesses use VPID=0, i.e. the
190b344caadc6d0 Sean Christopherson 2024-10-31  1190  	 * same VPID as the host, and so architecturally, linear and combined
190b344caadc6d0 Sean Christopherson 2024-10-31  1191  	 * mappings for VPID=0 must be flushed at VM-Enter and VM-Exit.  KVM
190b344caadc6d0 Sean Christopherson 2024-10-31  1192  	 * emulates L2 sharing L1's VPID=0 by using vpid01 while running L2,
190b344caadc6d0 Sean Christopherson 2024-10-31  1193  	 * and so KVM must also emulate TLB flush of VPID=0, i.e. vpid01.  This
190b344caadc6d0 Sean Christopherson 2024-10-31  1194  	 * is required if VPID is disabled in KVM, as a TLB flush (there are no
190b344caadc6d0 Sean Christopherson 2024-10-31  1195  	 * VPIDs) still occurs from L1's perspective, and KVM may need to
190b344caadc6d0 Sean Christopherson 2024-10-31  1196  	 * synchronize the MMU in response to the guest TLB flush.
50a417962a80525 Sean Christopherson 2021-06-09  1197  	 *
50a417962a80525 Sean Christopherson 2021-06-09  1198  	 * Note, using TLB_FLUSH_GUEST is correct even if nested EPT is in use.
50a417962a80525 Sean Christopherson 2021-06-09  1199  	 * EPT is a special snowflake, as guest-physical mappings aren't
50a417962a80525 Sean Christopherson 2021-06-09  1200  	 * flushed on VPID invalidations, including VM-Enter or VM-Exit with
50a417962a80525 Sean Christopherson 2021-06-09  1201  	 * VPID disabled.  As a result, KVM _never_ needs to sync nEPT
50a417962a80525 Sean Christopherson 2021-06-09  1202  	 * entries on VM-Enter because L1 can't rely on VM-Enter to flush
50a417962a80525 Sean Christopherson 2021-06-09  1203  	 * those mappings.
50b265a4eee0d9f Sean Christopherson 2020-03-20  1204  	 */
50a417962a80525 Sean Christopherson 2021-06-09  1205  	if (!nested_cpu_has_vpid(vmcs12)) {
50a417962a80525 Sean Christopherson 2021-06-09  1206  		kvm_make_request(KVM_REQ_TLB_FLUSH_GUEST, vcpu);
50b265a4eee0d9f Sean Christopherson 2020-03-20  1207  		return;
50a417962a80525 Sean Christopherson 2021-06-09  1208  	}
50a417962a80525 Sean Christopherson 2021-06-09  1209  
50a417962a80525 Sean Christopherson 2021-06-09  1210  	/* L2 should never have a VPID if VPID is disabled. */
50a417962a80525 Sean Christopherson 2021-06-09  1211  	WARN_ON(!enable_vpid);
50b265a4eee0d9f Sean Christopherson 2020-03-20  1212  
50b265a4eee0d9f Sean Christopherson 2020-03-20  1213  	/*
712494de96f35f3 Sean Christopherson 2021-11-25  1214  	 * VPID is enabled and in use by vmcs12.  If vpid12 is changing, then
712494de96f35f3 Sean Christopherson 2021-11-25  1215  	 * emulate a guest TLB flush as KVM does not track vpid12 history nor
712494de96f35f3 Sean Christopherson 2021-11-25  1216  	 * is the VPID incorporated into the MMU context.  I.e. KVM must assume
712494de96f35f3 Sean Christopherson 2021-11-25  1217  	 * that the new vpid12 has never been used and thus represents a new
712494de96f35f3 Sean Christopherson 2021-11-25  1218  	 * guest ASID that cannot have entries in the TLB.
62604376c313178 Yosry Ahmed         2026-06-16  1219  	 *
62604376c313178 Yosry Ahmed         2026-06-16  1220  	 * Note, last_vpid is initialized as 0, so the first nested VM-Enter
62604376c313178 Yosry Ahmed         2026-06-16  1221  	 * after VMXON will always flush the TLB to avoid using stale entries.
50b265a4eee0d9f Sean Christopherson 2020-03-20  1222  	 */
712494de96f35f3 Sean Christopherson 2021-11-25  1223  	if (is_vmenter && vmcs12->virtual_processor_id != vmx->nested.last_vpid) {
50b265a4eee0d9f Sean Christopherson 2020-03-20  1224  		vmx->nested.last_vpid = vmcs12->virtual_processor_id;
712494de96f35f3 Sean Christopherson 2021-11-25  1225  		kvm_make_request(KVM_REQ_TLB_FLUSH_GUEST, vcpu);
712494de96f35f3 Sean Christopherson 2021-11-25  1226  		return;
50b265a4eee0d9f Sean Christopherson 2020-03-20  1227  	}
712494de96f35f3 Sean Christopherson 2021-11-25  1228  
712494de96f35f3 Sean Christopherson 2021-11-25  1229  	/*
712494de96f35f3 Sean Christopherson 2021-11-25  1230  	 * If VPID is enabled, used by vmc12, and vpid12 is not changing but
712494de96f35f3 Sean Christopherson 2021-11-25  1231  	 * does not have a unique TLB tag (ASID), i.e. EPT is disabled and
712494de96f35f3 Sean Christopherson 2021-11-25  1232  	 * KVM was unable to allocate a VPID for L2, flush the current context
712494de96f35f3 Sean Christopherson 2021-11-25  1233  	 * as the effective ASID is common to both L1 and L2.
712494de96f35f3 Sean Christopherson 2021-11-25  1234  	 */
712494de96f35f3 Sean Christopherson 2021-11-25  1235  	if (!nested_has_guest_tlb_tag(vcpu))
712494de96f35f3 Sean Christopherson 2021-11-25  1236  		kvm_make_request(KVM_REQ_TLB_FLUSH_CURRENT, vcpu);
50b265a4eee0d9f Sean Christopherson 2020-03-20  1237  }
50b265a4eee0d9f Sean Christopherson 2020-03-20  1238  

:::::: The code at line 1185 was first introduced by commit
:::::: c30e9bc8b606077142969a807ada42ca921e605a KVM: nVMX: hyper-v: Enable L2 TLB flush

:::::: TO: Vitaly Kuznetsov <vkuznets@redhat.com>
:::::: CC: Paolo Bonzini <pbonzini@redhat.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
