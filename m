Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363569;
	b=fQ52VvBCDmuta5BjKtTn/qQ5mKPcrn6faIm0N3lUFxr4eBxZ6G9f4Euy052WF2wyHFyk
	 gte4obLqhniq1wy0cE2cQGDbwheFHZFBhQryz5nmAtlwY1RUS7TcxFwGPSoNltSk4Jydk
	 WAiEmE7jE96T06pyqJzByzys77EH//CDZIJTqwmAWTA4DQhYvfeKkWWT5jkd7ii4SaBne
	 YAZsoZtvSFVCnGT4Y6FWkdw3RhpzYWGYFKGzbdqMSxHzgu0WvefsL+e3WDWVCChd97vGB
	 2FFdfAGMcHJYHDRXytkoOS0asmbZ9Rq0v9ldPje3vS7etcQFajKpI3IK5s1CZyUzKcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363569;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9SnezhcUZAGaf6oTTGGe7CqYQHwxwFJHaGxphv9OaQA=;
	b=KwAs9B0y++DmFbZaoYu3IgUEjGeO978XCsrER1cv+FD0VGphXIaU4LRQ7CZ3zwaOgSxV
	 0HgVMeiDv/626g86p69uL8fH7sbp0Ma2hhllWoOiP1YAfRP1zU6WhPUhwu244EXFygkwx
	 zhBRcSBhubpwaZj3lepwezZ0FmsJ6eowTNa7N8tQaLapsCTdcKv3IMbVL66MMmn7CgYr4
	 eLceNCG0J1JNRI2ucnEG0sxARiVwO8xtmiVvBq5ba0xvGdEzZGIq5sb1TakURfVqdYAyD
	 cbRbhWfC9t+wXTAMWvIqDS+lRj/NYrfcO4+JiDB0fEGZGPhLzEfJyeNuuKQMm3QbAsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HH6NKldC;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F4B606A32C
	for <oe-kbuild-all@lists.linux.dev>; Fri,  4 Dec 2026 05:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F4B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HH6NKldC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796363569; x=1827899569;
  h=date:from:to:cc:subject:message-id;
  bh=9SnezhcUZAGaf6oTTGGe7CqYQHwxwFJHaGxphv9OaQA=;
  b=HH6NKldC36HR7PwX+F3qFVA7Iag8FDANfuhPb6th3uTezdKdopXX/en1
   6IqxeZcwiGv+6wvU9tphZBKsMnv5f9qf+bVMMkiTeB2XmnikR1d2O0mj3
   w2yuxf/SvGo+9nleXVjAXZ3R8vmab1+Qaa4xFGWhe1xsc79MG5G+48POQ
   duL2onVjy5uB7x+So30+J+XQaoLBnN3FsY7ktCT1XU0te4OirYdnYNoW1
   ALZ0HndRORHqmLTx9a1FyB98CfmSS5V+6lOn4IiqOmDstIEfjbCXvqIXs
   qG9NspB/EnNTaS6v2L1wnsc3Z1JlL1jXiZuRJl7ICL/lWaG0JrIpCENMa
   g==;
X-CSE-ConnectionGUID: cEWgiIZGS12iogLRNZAv0w==
X-CSE-MsgGUID: yBwuDiPkQD2QYMtEH8cnAg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5261896"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5261896"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:52:46 -0800
X-CSE-ConnectionGUID: YpGMq4OLQEyKER2WVWcRHQ==
X-CSE-MsgGUID: 4uI43XrsRQKUP0rq4znRkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14368251"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 21:52:44 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZMDm-000000004Bm-2DRS;
	Fri, 04 Dec 2026 05:52:38 +0000
Date: Fri, 04 Dec 2026 06:52:18 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android18-7.3 2/2]
 arch/arm64/kvm/hyp/include/nvhe/modules.h:45:9: error: use of undeclared
 identifier 'GUEST_SMC_NOT_HANDLED'
Message-ID: <20261204065107.Gs3qvp2z-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android18-7.3
head:   61d02782b82c7c4c976ef9ee933389832feadcd7
commit: 000dd0273ddf672cf2abc21884219238b438a155 [2/2] BACKPORT: ANDROID: KVM: arm64: Allow memcache topup from guest SMC handler
config: arm64-randconfig-r2300-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204065107.Gs3qvp2z-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c99f32ca9e5361a2006927ca6839a4eb93832d0e)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204065107.Gs3qvp2z-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204065107.Gs3qvp2z-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/arm64/kvm/hyp/nvhe/psci-relay.c:19:
   arch/arm64/kvm/hyp/include/nvhe/modules.h:39:6: warning: no previous prototype for function 'module_handle_host_perm_fault' [-Wmissing-prototypes]
      39 | bool module_handle_host_perm_fault(struct user_pt_regs *regs, u64 esr, u64 addr) { return false; }
         |      ^
   arch/arm64/kvm/hyp/include/nvhe/modules.h:39:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
      39 | bool module_handle_host_perm_fault(struct user_pt_regs *regs, u64 esr, u64 addr) { return false; }
         | ^
         | static 
   arch/arm64/kvm/hyp/include/nvhe/modules.h:40:6: warning: no previous prototype for function 'module_handle_host_smc' [-Wmissing-prototypes]
      40 | bool module_handle_host_smc(struct user_pt_regs *regs) { return false; }
         |      ^
   arch/arm64/kvm/hyp/include/nvhe/modules.h:40:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
      40 | bool module_handle_host_smc(struct user_pt_regs *regs) { return false; }
         | ^
         | static 
   arch/arm64/kvm/hyp/include/nvhe/modules.h:42:1: error: incomplete result type 'enum pkvm_smc_handler_ret' in function definition
      42 | module_handle_guest_smc(struct arm_smccc_1_2_regs *regs, struct arm_smccc_1_2_regs *res,
         | ^
   arch/arm64/kvm/hyp/include/nvhe/modules.h:41:6: note: forward declaration of 'enum pkvm_smc_handler_ret'
      41 | enum pkvm_smc_handler_ret
         |      ^
>> arch/arm64/kvm/hyp/include/nvhe/modules.h:45:9: error: use of undeclared identifier 'GUEST_SMC_NOT_HANDLED'
      45 |         return GUEST_SMC_NOT_HANDLED;
         |                ^~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/psci-relay.c:32:58: error: variable has incomplete type 'enum pkvm_psci_notification'
      32 | static void pkvm_psci_notify(enum pkvm_psci_notification notif, struct kvm_cpu_context *host_ctxt)
         |                                                          ^
   arch/arm64/kvm/hyp/include/nvhe/modules.h:14:6: note: forward declaration of 'enum pkvm_psci_notification'
      14 | enum pkvm_psci_notification;
         |      ^
   arch/arm64/kvm/hyp/nvhe/psci-relay.c:193:19: error: use of undeclared identifier 'PKVM_PSCI_CPU_SUSPEND'
     193 |         pkvm_psci_notify(PKVM_PSCI_CPU_SUSPEND, host_ctxt);
         |                          ^~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/psci-relay.c:222:19: error: use of undeclared identifier 'PKVM_PSCI_SYSTEM_SUSPEND'
     222 |         pkvm_psci_notify(PKVM_PSCI_SYSTEM_SUSPEND, host_ctxt);
         |                          ^~~~~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/psci-relay.c:292:19: error: use of undeclared identifier 'PKVM_PSCI_CPU_ENTRY'
     292 |         pkvm_psci_notify(PKVM_PSCI_CPU_ENTRY, host_ctxt);
         |                          ^~~~~~~~~~~~~~~~~~~
   2 warnings and 6 errors generated.
--
   In file included from arch/arm64/kvm/hyp/nvhe/pkvm.c:24:
   arch/arm64/kvm/hyp/include/nvhe/modules.h:39:6: warning: no previous prototype for function 'module_handle_host_perm_fault' [-Wmissing-prototypes]
      39 | bool module_handle_host_perm_fault(struct user_pt_regs *regs, u64 esr, u64 addr) { return false; }
         |      ^
   arch/arm64/kvm/hyp/include/nvhe/modules.h:39:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
      39 | bool module_handle_host_perm_fault(struct user_pt_regs *regs, u64 esr, u64 addr) { return false; }
         | ^
         | static 
   arch/arm64/kvm/hyp/include/nvhe/modules.h:40:6: warning: no previous prototype for function 'module_handle_host_smc' [-Wmissing-prototypes]
      40 | bool module_handle_host_smc(struct user_pt_regs *regs) { return false; }
         |      ^
   arch/arm64/kvm/hyp/include/nvhe/modules.h:40:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
      40 | bool module_handle_host_smc(struct user_pt_regs *regs) { return false; }
         | ^
         | static 
   arch/arm64/kvm/hyp/include/nvhe/modules.h:42:1: error: incomplete result type 'enum pkvm_smc_handler_ret' in function definition
      42 | module_handle_guest_smc(struct arm_smccc_1_2_regs *regs, struct arm_smccc_1_2_regs *res,
         | ^
   arch/arm64/kvm/hyp/include/nvhe/modules.h:41:6: note: forward declaration of 'enum pkvm_smc_handler_ret'
      41 | enum pkvm_smc_handler_ret
         |      ^
>> arch/arm64/kvm/hyp/include/nvhe/modules.h:45:9: error: use of undeclared identifier 'GUEST_SMC_NOT_HANDLED'
      45 |         return GUEST_SMC_NOT_HANDLED;
         |                ^~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/pkvm.c:1972:8: error: call to undeclared function 'module_get_guest_trng_rng'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    1972 |         ret = module_get_guest_trng_rng(entropy, nbits);
         |               ^
   arch/arm64/kvm/hyp/nvhe/pkvm.c:1972:8: note: did you mean 'module_handle_guest_trng_rng'?
   arch/arm64/kvm/hyp/nvhe/pkvm.c:1958:13: note: 'module_handle_guest_trng_rng' declared here
    1958 | static bool module_handle_guest_trng_rng(struct kvm_vcpu *vcpu)
         |             ^
    1959 | {
    1960 |         u64 ret;
    1961 |         u64 entropy[DIV_ROUND_UP(ARM_SMCCC_TRNG_SMC64_BITS, 64)];
    1962 |         u64 nbits;
    1963 | 
    1964 |         nbits = smccc_get_arg1(vcpu);
    1965 |         if (nbits == 0 || nbits > ARM_SMCCC_TRNG_SMC64_BITS) {
    1966 |                 ret = ARM_SMCCC_TRNG_INVALID_PARAMETERS;
    1967 |                 goto err;
    1968 |         }
    1969 | 
    1970 |         memset(entropy, 0, sizeof(entropy));
    1971 | 
    1972 |         ret = module_get_guest_trng_rng(entropy, nbits);
         |               ~~~~~~~~~~~~~~~~~~~~~~~~~
         |               module_handle_guest_trng_rng
   arch/arm64/kvm/hyp/nvhe/pkvm.c:1991:9: error: call to undeclared function 'module_get_guest_trng_uuid'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    1991 |         uuid = module_get_guest_trng_uuid();
         |                ^
   arch/arm64/kvm/hyp/nvhe/pkvm.c:1991:7: error: incompatible integer to pointer conversion assigning to 'const uuid_t *' from 'int' [-Wint-conversion]
    1991 |         uuid = module_get_guest_trng_uuid();
         |              ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/pkvm.c:2058:7: error: use of undeclared identifier 'GUEST_SMC_HANDLED'
    2058 |         case GUEST_SMC_HANDLED:
         |              ^~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/pkvm.c:2061:7: error: use of undeclared identifier 'GUEST_SMC_NOT_HANDLED'
    2061 |         case GUEST_SMC_NOT_HANDLED:
         |              ^~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/pkvm.c:2064:7: error: use of undeclared identifier 'GUEST_SMC_NEED_TOPUP'
    2064 |         case GUEST_SMC_NEED_TOPUP:
         |              ^~~~~~~~~~~~~~~~~~~~
   2 warnings and 8 errors generated.
--
   In file included from arch/arm64/kvm/hyp/nvhe/hyp-main.c:27:
   arch/arm64/kvm/hyp/include/nvhe/modules.h:39:6: warning: no previous prototype for function 'module_handle_host_perm_fault' [-Wmissing-prototypes]
      39 | bool module_handle_host_perm_fault(struct user_pt_regs *regs, u64 esr, u64 addr) { return false; }
         |      ^
   arch/arm64/kvm/hyp/include/nvhe/modules.h:39:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
      39 | bool module_handle_host_perm_fault(struct user_pt_regs *regs, u64 esr, u64 addr) { return false; }
         | ^
         | static 
   arch/arm64/kvm/hyp/include/nvhe/modules.h:40:6: warning: no previous prototype for function 'module_handle_host_smc' [-Wmissing-prototypes]
      40 | bool module_handle_host_smc(struct user_pt_regs *regs) { return false; }
         |      ^
   arch/arm64/kvm/hyp/include/nvhe/modules.h:40:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
      40 | bool module_handle_host_smc(struct user_pt_regs *regs) { return false; }
         | ^
         | static 
   arch/arm64/kvm/hyp/include/nvhe/modules.h:42:1: error: incomplete result type 'enum pkvm_smc_handler_ret' in function definition
      42 | module_handle_guest_smc(struct arm_smccc_1_2_regs *regs, struct arm_smccc_1_2_regs *res,
         | ^
   arch/arm64/kvm/hyp/include/nvhe/modules.h:41:6: note: forward declaration of 'enum pkvm_smc_handler_ret'
      41 | enum pkvm_smc_handler_ret
         |      ^
>> arch/arm64/kvm/hyp/include/nvhe/modules.h:45:9: error: use of undeclared identifier 'GUEST_SMC_NOT_HANDLED'
      45 |         return GUEST_SMC_NOT_HANDLED;
         |                ^~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:545:22: warning: initializer overrides prior initialization of this subobject [-Winitializer-overrides]
     545 |         [ESR_ELx_EC_WFx]                = handle_pvm_entry_wfx,
         |                                           ^~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:544:28: note: previous initialization is here
     544 |         [0 ... ESR_ELx_EC_MAX]          = NULL,
         |                                           ^~~~
   include/linux/stddef.h:8:14: note: expanded from macro 'NULL'
       8 | #define NULL ((void *)0)
         |              ^~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:546:24: warning: initializer overrides prior initialization of this subobject [-Winitializer-overrides]
     546 |         [ESR_ELx_EC_SYS64]              = handle_pvm_entry_sys64,
         |                                           ^~~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:544:28: note: previous initialization is here
     544 |         [0 ... ESR_ELx_EC_MAX]          = NULL,
         |                                           ^~~~
   include/linux/stddef.h:8:14: note: expanded from macro 'NULL'
       8 | #define NULL ((void *)0)
         |              ^~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:547:27: warning: initializer overrides prior initialization of this subobject [-Winitializer-overrides]
     547 |         [ESR_ELx_EC_IABT_LOW]           = handle_pvm_entry_iabt,
         |                                           ^~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:544:28: note: previous initialization is here
     544 |         [0 ... ESR_ELx_EC_MAX]          = NULL,
         |                                           ^~~~
   include/linux/stddef.h:8:14: note: expanded from macro 'NULL'
       8 | #define NULL ((void *)0)
         |              ^~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:548:27: warning: initializer overrides prior initialization of this subobject [-Winitializer-overrides]
     548 |         [ESR_ELx_EC_DABT_LOW]           = handle_pvm_entry_dabt,
         |                                           ^~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:544:28: note: previous initialization is here
     544 |         [0 ... ESR_ELx_EC_MAX]          = NULL,
         |                                           ^~~~
   include/linux/stddef.h:8:14: note: expanded from macro 'NULL'
       8 | #define NULL ((void *)0)
         |              ^~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:549:24: warning: initializer overrides prior initialization of this subobject [-Winitializer-overrides]
     549 |         [ESR_ELx_EC_HVC64]              = handle_pvm_entry_hvc64,
         |                                           ^~~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:544:28: note: previous initialization is here
     544 |         [0 ... ESR_ELx_EC_MAX]          = NULL,
         |                                           ^~~~
   include/linux/stddef.h:8:14: note: expanded from macro 'NULL'
       8 | #define NULL ((void *)0)
         |              ^~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:554:22: warning: initializer overrides prior initialization of this subobject [-Winitializer-overrides]
     554 |         [ESR_ELx_EC_WFx]                = handle_pvm_exit_wfx,
         |                                           ^~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:553:28: note: previous initialization is here
     553 |         [0 ... ESR_ELx_EC_MAX]          = NULL,
         |                                           ^~~~
   include/linux/stddef.h:8:14: note: expanded from macro 'NULL'
       8 | #define NULL ((void *)0)
         |              ^~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:555:24: warning: initializer overrides prior initialization of this subobject [-Winitializer-overrides]
     555 |         [ESR_ELx_EC_SYS64]              = handle_pvm_exit_sys64,
         |                                           ^~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:553:28: note: previous initialization is here
     553 |         [0 ... ESR_ELx_EC_MAX]          = NULL,
         |                                           ^~~~
   include/linux/stddef.h:8:14: note: expanded from macro 'NULL'
       8 | #define NULL ((void *)0)
         |              ^~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:556:27: warning: initializer overrides prior initialization of this subobject [-Winitializer-overrides]
     556 |         [ESR_ELx_EC_IABT_LOW]           = handle_pvm_exit_iabt,
         |                                           ^~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:553:28: note: previous initialization is here
     553 |         [0 ... ESR_ELx_EC_MAX]          = NULL,
         |                                           ^~~~
   include/linux/stddef.h:8:14: note: expanded from macro 'NULL'
       8 | #define NULL ((void *)0)
         |              ^~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:557:27: warning: initializer overrides prior initialization of this subobject [-Winitializer-overrides]
     557 |         [ESR_ELx_EC_DABT_LOW]           = handle_pvm_exit_dabt,
         |                                           ^~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:553:28: note: previous initialization is here
     553 |         [0 ... ESR_ELx_EC_MAX]          = NULL,
         |                                           ^~~~
   include/linux/stddef.h:8:14: note: expanded from macro 'NULL'
       8 | #define NULL ((void *)0)
         |              ^~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:558:24: warning: initializer overrides prior initialization of this subobject [-Winitializer-overrides]
     558 |         [ESR_ELx_EC_HVC64]              = handle_pvm_exit_hvc64,
         |                                           ^~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:553:28: note: previous initialization is here
     553 |         [0 ... ESR_ELx_EC_MAX]          = NULL,
         |                                           ^~~~
   include/linux/stddef.h:8:14: note: expanded from macro 'NULL'
       8 | #define NULL ((void *)0)
         |              ^~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/hyp-main.c:1858:32: error: incompatible pointer types passing 'struct user_pt_regs *' to parameter of type 'struct kvm_cpu_context *' [-Wincompatible-pointer-types]
    1858 |         if (handle_host_dynamic_hcall(&host_ctxt->regs, id) == HCALL_HANDLED)
         |                                       ^~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/include/nvhe/modules.h:34:51: note: passing argument to parameter 'host_ctxt' here
      34 | handle_host_dynamic_hcall(struct kvm_cpu_context *host_ctxt, int id)
         |                                                   ^
   12 warnings and 3 errors generated.
--
   In file included from arch/arm64/kvm/hyp/nvhe/mem_protect.c:26:
   arch/arm64/kvm/hyp/include/nvhe/modules.h:39:6: warning: no previous prototype for function 'module_handle_host_perm_fault' [-Wmissing-prototypes]
      39 | bool module_handle_host_perm_fault(struct user_pt_regs *regs, u64 esr, u64 addr) { return false; }
         |      ^
   arch/arm64/kvm/hyp/include/nvhe/modules.h:39:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
      39 | bool module_handle_host_perm_fault(struct user_pt_regs *regs, u64 esr, u64 addr) { return false; }
         | ^
         | static 
   arch/arm64/kvm/hyp/include/nvhe/modules.h:40:6: warning: no previous prototype for function 'module_handle_host_smc' [-Wmissing-prototypes]
      40 | bool module_handle_host_smc(struct user_pt_regs *regs) { return false; }
         |      ^
   arch/arm64/kvm/hyp/include/nvhe/modules.h:40:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
      40 | bool module_handle_host_smc(struct user_pt_regs *regs) { return false; }
         | ^
         | static 
   arch/arm64/kvm/hyp/include/nvhe/modules.h:42:1: error: incomplete result type 'enum pkvm_smc_handler_ret' in function definition
      42 | module_handle_guest_smc(struct arm_smccc_1_2_regs *regs, struct arm_smccc_1_2_regs *res,
         | ^
   arch/arm64/kvm/hyp/include/nvhe/modules.h:41:6: note: forward declaration of 'enum pkvm_smc_handler_ret'
      41 | enum pkvm_smc_handler_ret
         |      ^
>> arch/arm64/kvm/hyp/include/nvhe/modules.h:45:9: error: use of undeclared identifier 'GUEST_SMC_NOT_HANDLED'
      45 |         return GUEST_SMC_NOT_HANDLED;
         |                ^~~~~~~~~~~~~~~~~~~~~
   2 warnings and 2 errors generated.

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for XFRM_OFFLOAD
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_XFRM_OFFLOAD_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for VIDEO_V4L2_SUBDEV_API
   Depends on [n]: MEDIA_SUPPORT [=y] && VIDEO_DEV [=n] && MEDIA_CONTROLLER [=y]
   Selected by [y]:
   - GKI_HIDDEN_MEDIA_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_IEC958
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_SOC_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for CAN_RX_OFFLOAD
   Depends on [n]: NETDEVICES [=n] && CAN_DEV [=n] && CAN_NETLINK [=n]
   Selected by [y]:
   - GKI_HIDDEN_MCP251XFD_CONFIGS [=y]


vim +/GUEST_SMC_NOT_HANDLED +45 arch/arm64/kvm/hyp/include/nvhe/modules.h

    16	
    17	#ifdef CONFIG_MODULES
    18	int __pkvm_init_module(void *host_mod);
    19	int __pkvm_register_hcall(unsigned long hfn_hyp_va);
    20	int handle_host_dynamic_hcall(struct user_pt_regs *regs, int id);
    21	void __pkvm_close_module_registration(void);
    22	bool module_handle_host_perm_fault(struct user_pt_regs *regs, u64 esr, u64 addr);
    23	bool module_handle_host_smc(struct user_pt_regs *regs);
    24	enum pkvm_smc_handler_ret
    25	module_handle_guest_smc(struct arm_smccc_1_2_regs *regs, struct arm_smccc_1_2_regs *res,
    26				pkvm_handle_t handle);
    27	const uuid_t *module_get_guest_trng_uuid(void);
    28	u64 module_get_guest_trng_rng(u64 *entropy, int nbits);
    29	#else
    30	static inline int __pkvm_init_module(void *module_init) { return -EOPNOTSUPP; }
    31	static inline int
    32	__pkvm_register_hcall(unsigned long hfn_hyp_va) { return -EOPNOTSUPP; }
    33	static inline int
    34	handle_host_dynamic_hcall(struct kvm_cpu_context *host_ctxt, int id)
    35	{
    36		return HCALL_UNHANDLED;
    37	}
    38	static inline void __pkvm_close_module_registration(void) { }
    39	bool module_handle_host_perm_fault(struct user_pt_regs *regs, u64 esr, u64 addr) { return false; }
    40	bool module_handle_host_smc(struct user_pt_regs *regs) { return false; }
    41	enum pkvm_smc_handler_ret
  > 42	module_handle_guest_smc(struct arm_smccc_1_2_regs *regs, struct arm_smccc_1_2_regs *res,
    43				pkvm_handle_t handle)
    44	{
  > 45		return GUEST_SMC_NOT_HANDLED;

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
