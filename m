Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378325;
	b=lPrHiMX3hlb7l1W3dE3P1bxUMzkfhSZlLeiIifPpTYxk4r+8daIXMCEGVQL/ENRU7nlF
	 bThGT9H1un/YPYenm8ytTrc7PgfIkcTF2453xenk1Onr5mbYXYYXXNOX2OvwnxNuSzsgE
	 t2//4RWjWbTJUj/sie7YlQac8O2uxWdfAyFCjb8ygBgmAaVvuAcM1IpvtkFJwRiUI1TRh
	 uXqqsW+qUWZURFYgK86zkqujDgSSOqx1ND/voweBnJFz2hzHmaT4Ah26/hdwqDgn1t4FO
	 3Bu86EHppUxAjdByKNYrLfO/t8kTXM36EcThQIC/KI8fGKVWXzZ7HYKwISUE+cZMQeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378325;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=i7hVnZ9NgUVhxmtqK6ba4AiFAf6muoFtyoYlfQKSa/U=;
	b=QDtzOQKWw5/LjeMRiasoyQKF2IHYci2G88xeS+7e7vDaXf3e1DSHGdoaLHgYAoyKf3V1
	 BkqVRYXROz66i2/lx3DQAaeyB5X+/bpTgxQnkUx5N0dQefqhCzhLKMijWKDZTgjsR5umH
	 s5UF/5dnhhC2oVz3VDYiFR2ZMifmbC1YdXeUUTMNMUnIq9NNxehj+CNLe2n2LCdkMn5lc
	 ERUer18eKs/ZyJiC3a8nUcrGY3Sou+Cw0E6SRZdvNOEaubKcUVNZhOybnI5abeGiql5zI
	 MhPRxGMdbeBrSXiZMEOgy2rUUKKpy/xckdFrydG+/hJhMjTc9kQTliYTaa+O6AFiXsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="L/LeyKl8";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F0E606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 23:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04F0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L/LeyKl8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797378325; x=1828914325;
  h=date:from:to:cc:subject:message-id;
  bh=i7hVnZ9NgUVhxmtqK6ba4AiFAf6muoFtyoYlfQKSa/U=;
  b=L/LeyKl8DHV1Bz3a9gxp85dwLcqd1sWMW/v0+4GqC/QARHZ9rA/iLJ/Y
   PPPynTzkxwtckwKUJCmbbON3FsRadkjmhyfUKLtXlu0mKlHfHNgwmH8Lg
   /1DxpIJ9vBl3sLMz2IPIiqdV0z+6UaTDjXAYkDZggsvTZKx3QfX0NgfXq
   Lum6nyhAfIBkeHmvepEouwlImMpNN+bG39cz+efnQBQ7xxpDaF1Sj8I+Q
   8cLgBsWD4yffYWZ3BiTMg8MBrASZMw+ndPZimgGDLJxhmvzU094vl3eyw
   IYJOJLDCYrcC1KneX7bcMyGOPU42queQPX5HAjpa5QzU2AynkUlaeZ9i/
   A==;
X-CSE-ConnectionGUID: fJm/HRnOTlKHeB5VXUcf5w==
X-CSE-MsgGUID: ZNPSQnZrR0m4kzcAretf5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6472653"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6472653"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:45:24 -0800
X-CSE-ConnectionGUID: sk3Mg7vVS6GGTtYEKAZ9yQ==
X-CSE-MsgGUID: JX+tuzLKQFKmz/SIzpgwBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17282192"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 15 Dec 2026 15:45:23 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdcCu-000000003Sj-0tmv;
	Tue, 15 Dec 2026 23:45:20 +0000
Date: Wed, 16 Dec 2026 00:45:07 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [chrome-os:chromeos-5.10 148/148]
 include/linux/kgdb.h:369:40: warning: unused parameter 'cpu'
Message-ID: <20261216003559.iaD4R8i4-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://chromium.googlesource.com/chromiumos/third_party/kernel chromeos-5.10
head:   e243120e479a257af70427073cbd9fc6848a3782
commit: 21baf3b68c56e80b0684b64407fb5f14152289e8 [148/148] UPSTREAM: kgdb: Provide a stub kgdb_nmicallback() if !CONFIG_KGDB
config: i386-randconfig-2001-20261215 (https://download.01.org/0day-ci/archive/20261216/20261216003559.iaD4R8i4-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216003559.iaD4R8i4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216003559.iaD4R8i4-lkp@intel.com/

All warnings (new ones prefixed by >>):

     454 | static inline void register_nosave_region(unsigned long b, unsigned long e) {}
         |                                                                          ^
   include/linux/suspend.h:455:57: warning: unused parameter 'p' [-Wunused-parameter]
     455 | static inline int swsusp_page_is_forbidden(struct page *p) { return 0; }
         |                                                         ^
   include/linux/suspend.h:456:54: warning: unused parameter 'p' [-Wunused-parameter]
     456 | static inline void swsusp_set_page_free(struct page *p) {}
         |                                                      ^
   include/linux/suspend.h:457:56: warning: unused parameter 'p' [-Wunused-parameter]
     457 | static inline void swsusp_unset_page_free(struct page *p) {}
         |                                                        ^
   include/linux/suspend.h:459:79: warning: unused parameter 'ops' [-Wunused-parameter]
     459 | static inline void hibernation_set_ops(const struct platform_hibernation_ops *ops) {}
         |                                                                               ^
   include/linux/suspend.h:464:46: warning: unused parameter 'func' [-Wunused-parameter]
     464 | static inline int hibernate_quiet_exec(int (*func)(void *data), void *data) {
         |                                              ^
   include/linux/suspend.h:464:71: warning: unused parameter 'data' [-Wunused-parameter]
     464 | static inline int hibernate_quiet_exec(int (*func)(void *data), void *data) {
         |                                                                       ^
   include/linux/suspend.h:472:49: warning: unused parameter 'dev' [-Wunused-parameter]
     472 | static inline int is_hibernate_resume_dev(dev_t dev) { return 0; }
         |                                                 ^
   In file included from drivers/gpu/drm/i915/intel_runtime_pm.c:33:
   In file included from drivers/gpu/drm/i915/i915_drv.h:41:
   In file included from include/linux/backlight.h:13:
   In file included from include/linux/fb.h:6:
   In file included from include/linux/kgdb.h:19:
   In file included from include/linux/kprobes.h:29:
   In file included from include/linux/ftrace.h:10:
   include/linux/trace_recursion.h:142:71: warning: unused parameter 'ip' [-Wunused-parameter]
     142 | static __always_inline int trace_test_and_set_recursion(unsigned long ip, unsigned long pip,
         |                                                                       ^
   include/linux/trace_recursion.h:142:89: warning: unused parameter 'pip' [-Wunused-parameter]
     142 | static __always_inline int trace_test_and_set_recursion(unsigned long ip, unsigned long pip,
         |                                                                                         ^
   In file included from drivers/gpu/drm/i915/intel_runtime_pm.c:33:
   In file included from drivers/gpu/drm/i915/i915_drv.h:41:
   In file included from include/linux/backlight.h:13:
   In file included from include/linux/fb.h:6:
   In file included from include/linux/kgdb.h:19:
   In file included from include/linux/kprobes.h:29:
   In file included from include/linux/ftrace.h:15:
   In file included from include/linux/ptrace.h:10:
   include/linux/pid_namespace.h:84:25: warning: unused parameter 'user_ns' [-Wunused-parameter]
      84 |         struct user_namespace *user_ns, struct pid_namespace *ns)
         |                                ^
   include/linux/pid_namespace.h:91:53: warning: unused parameter 'ns' [-Wunused-parameter]
      91 | static inline void put_pid_ns(struct pid_namespace *ns)
         |                                                     ^
   include/linux/pid_namespace.h:95:63: warning: unused parameter 'ns' [-Wunused-parameter]
      95 | static inline void zap_pid_ns_processes(struct pid_namespace *ns)
         |                                                               ^
   include/linux/pid_namespace.h:100:55: warning: unused parameter 'pid_ns' [-Wunused-parameter]
     100 | static inline int reboot_pid_ns(struct pid_namespace *pid_ns, int cmd)
         |                                                       ^
   include/linux/pid_namespace.h:100:67: warning: unused parameter 'cmd' [-Wunused-parameter]
     100 | static inline int reboot_pid_ns(struct pid_namespace *pid_ns, int cmd)
         |                                                                   ^
   In file included from drivers/gpu/drm/i915/intel_runtime_pm.c:33:
   In file included from drivers/gpu/drm/i915/i915_drv.h:41:
   In file included from include/linux/backlight.h:13:
   In file included from include/linux/fb.h:6:
   In file included from include/linux/kgdb.h:19:
   In file included from include/linux/kprobes.h:29:
   In file included from include/linux/ftrace.h:22:
   arch/x86/include/asm/ftrace.h:7:3: error: Compiler does not support fentry?
       7 | # error Compiler does not support fentry?
         |   ^
   In file included from drivers/gpu/drm/i915/intel_runtime_pm.c:33:
   In file included from drivers/gpu/drm/i915/i915_drv.h:41:
   In file included from include/linux/backlight.h:13:
   In file included from include/linux/fb.h:6:
   In file included from include/linux/kgdb.h:19:
   In file included from include/linux/kprobes.h:29:
   include/linux/ftrace.h:830:9: warning: calling '__builtin_return_address' with a nonzero argument is unsafe [-Wframe-address]
     830 |         addr = CALLER_ADDR1;
         |                ^~~~~~~~~~~~
   include/linux/ftrace.h:817:38: note: expanded from macro 'CALLER_ADDR1'
     817 | #define CALLER_ADDR1 ((unsigned long)ftrace_return_address(1))
         |                                      ^~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/ftrace.h:810:36: note: expanded from macro 'ftrace_return_address'
     810 | #  define ftrace_return_address(n) __builtin_return_address(n)
         |                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/ftrace.h:833:9: warning: calling '__builtin_return_address' with a nonzero argument is unsafe [-Wframe-address]
     833 |         return CALLER_ADDR2;
         |                ^~~~~~~~~~~~
   include/linux/ftrace.h:818:38: note: expanded from macro 'CALLER_ADDR2'
     818 | #define CALLER_ADDR2 ((unsigned long)ftrace_return_address(2))
         |                                      ^~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/ftrace.h:810:36: note: expanded from macro 'ftrace_return_address'
     810 | #  define ftrace_return_address(n) __builtin_return_address(n)
         |                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
   In file included from drivers/gpu/drm/i915/intel_runtime_pm.c:33:
   In file included from drivers/gpu/drm/i915/i915_drv.h:41:
   In file included from include/linux/backlight.h:13:
   In file included from include/linux/fb.h:6:
   include/linux/kgdb.h:367:43: warning: unused parameter 'msg' [-Wunused-parameter]
     367 | static inline void kgdb_panic(const char *msg) {}
         |                                           ^
>> include/linux/kgdb.h:369:40: warning: unused parameter 'cpu' [-Wunused-parameter]
     369 | static inline int kgdb_nmicallback(int cpu, void *regs) { return 1; }
         |                                        ^
>> include/linux/kgdb.h:369:51: warning: unused parameter 'regs' [-Wunused-parameter]
     369 | static inline int kgdb_nmicallback(int cpu, void *regs) { return 1; }
         |                                                   ^
   In file included from drivers/gpu/drm/i915/intel_runtime_pm.c:33:
   In file included from drivers/gpu/drm/i915/i915_drv.h:41:
   In file included from include/linux/backlight.h:13:
   include/linux/fb.h:670:47: warning: unused parameter 'info' [-Wunused-parameter]
     670 | static inline bool fb_be_math(struct fb_info *info)
         |                                               ^
   In file included from drivers/gpu/drm/i915/intel_runtime_pm.c:33:
   In file included from drivers/gpu/drm/i915/i915_drv.h:43:
   In file included from include/linux/intel-iommu.h:14:
   In file included from include/linux/iova.h:16:
   include/linux/dma-mapping.h:83:59: warning: unused parameter 'dev' [-Wunused-parameter]
      83 | static inline void debug_dma_mapping_error(struct device *dev,
         |                                                           ^
   include/linux/dma-mapping.h:84:14: warning: unused parameter 'dma_addr' [-Wunused-parameter]
      84 |                 dma_addr_t dma_addr)
         |                            ^
   include/linux/dma-mapping.h:87:56: warning: unused parameter 'dev' [-Wunused-parameter]
      87 | static inline void debug_dma_map_single(struct device *dev, const void *addr,
         |                                                        ^
   include/linux/dma-mapping.h:87:73: warning: unused parameter 'addr' [-Wunused-parameter]
      87 | static inline void debug_dma_map_single(struct device *dev, const void *addr,
         |                                                                         ^
   include/linux/dma-mapping.h:88:17: warning: unused parameter 'len' [-Wunused-parameter]
      88 |                 unsigned long len)
         |                               ^
   In file included from drivers/gpu/drm/i915/intel_runtime_pm.c:33:
   In file included from drivers/gpu/drm/i915/i915_drv.h:43:
   In file included from include/linux/intel-iommu.h:14:
   include/linux/iova.h:181:47: warning: unused parameter 'iova' [-Wunused-parameter]
     181 | static inline void free_iova_mem(struct iova *iova)
         |                                               ^
   include/linux/iova.h:185:50: warning: unused parameter 'iovad' [-Wunused-parameter]
     185 | static inline void free_iova(struct iova_domain *iovad, unsigned long pfn)
         |                                                  ^
   include/linux/iova.h:185:71: warning: unused parameter 'pfn' [-Wunused-parameter]
     185 | static inline void free_iova(struct iova_domain *iovad, unsigned long pfn)
         |                                                                       ^
   include/linux/iova.h:189:52: warning: unused parameter 'iovad' [-Wunused-parameter]
     189 | static inline void __free_iova(struct iova_domain *iovad, struct iova *iova)
         |                                                    ^
   include/linux/iova.h:189:72: warning: unused parameter 'iova' [-Wunused-parameter]
     189 | static inline void __free_iova(struct iova_domain *iovad, struct iova *iova)
         |                                                                        ^
   include/linux/iova.h:193:59: warning: unused parameter 'iovad' [-Wunused-parameter]
     193 | static inline struct iova *alloc_iova(struct iova_domain *iovad,
         |                                                           ^
   include/linux/iova.h:194:25: warning: unused parameter 'size' [-Wunused-parameter]
     194 |                                       unsigned long size,
         |                                                     ^
   include/linux/iova.h:195:25: warning: unused parameter 'limit_pfn' [-Wunused-parameter]
     195 |                                       unsigned long limit_pfn,
         |                                                     ^
   include/linux/iova.h:196:16: warning: unused parameter 'size_aligned' [-Wunused-parameter]
     196 |                                       bool size_aligned)
         |                                            ^
   include/linux/iova.h:201:55: warning: unused parameter 'iovad' [-Wunused-parameter]
     201 | static inline void free_iova_fast(struct iova_domain *iovad,
         |                                                       ^
   include/linux/iova.h:202:21: warning: unused parameter 'pfn' [-Wunused-parameter]
     202 |                                   unsigned long pfn,
         |                                                 ^
   include/linux/iova.h:203:21: warning: unused parameter 'size' [-Wunused-parameter]
     203 |                                   unsigned long size)
         |                                                 ^
   include/linux/iova.h:207:51: warning: unused parameter 'iovad' [-Wunused-parameter]
     207 | static inline void queue_iova(struct iova_domain *iovad,
         |                                                   ^
   include/linux/iova.h:208:24: warning: unused parameter 'pfn' [-Wunused-parameter]
     208 |                               unsigned long pfn, unsigned long pages,
         |                                             ^
   include/linux/iova.h:208:43: warning: unused parameter 'pages' [-Wunused-parameter]
     208 |                               unsigned long pfn, unsigned long pages,
         |                                                                ^
   include/linux/iova.h:209:24: warning: unused parameter 'data' [-Wunused-parameter]
     209 |                               unsigned long data)
         |                                             ^
   include/linux/iova.h:213:65: warning: unused parameter 'iovad' [-Wunused-parameter]
     213 | static inline unsigned long alloc_iova_fast(struct iova_domain *iovad,
         |                                                                 ^
   include/linux/iova.h:214:24: warning: unused parameter 'size' [-Wunused-parameter]
     214 |                                             unsigned long size,
         |                                                           ^
   include/linux/iova.h:215:24: warning: unused parameter 'limit_pfn' [-Wunused-parameter]
     215 |                                             unsigned long limit_pfn,
         |                                                           ^
   include/linux/iova.h:216:15: warning: unused parameter 'flush_rcache' [-Wunused-parameter]
     216 |                                             bool flush_rcache)
         |                                                  ^
   include/linux/iova.h:221:61: warning: unused parameter 'iovad' [-Wunused-parameter]
     221 | static inline struct iova *reserve_iova(struct iova_domain *iovad,
         |                                                             ^
   include/linux/iova.h:222:20: warning: unused parameter 'pfn_lo' [-Wunused-parameter]
     222 |                                         unsigned long pfn_lo,
         |                                                       ^
   include/linux/iova.h:223:20: warning: unused parameter 'pfn_hi' [-Wunused-parameter]
     223 |                                         unsigned long pfn_hi)
         |                                                       ^
   include/linux/iova.h:228:59: warning: unused parameter 'from' [-Wunused-parameter]
--
     454 | static inline void register_nosave_region(unsigned long b, unsigned long e) {}
         |                                                                          ^
   include/linux/suspend.h:455:57: warning: unused parameter 'p' [-Wunused-parameter]
     455 | static inline int swsusp_page_is_forbidden(struct page *p) { return 0; }
         |                                                         ^
   include/linux/suspend.h:456:54: warning: unused parameter 'p' [-Wunused-parameter]
     456 | static inline void swsusp_set_page_free(struct page *p) {}
         |                                                      ^
   include/linux/suspend.h:457:56: warning: unused parameter 'p' [-Wunused-parameter]
     457 | static inline void swsusp_unset_page_free(struct page *p) {}
         |                                                        ^
   include/linux/suspend.h:459:79: warning: unused parameter 'ops' [-Wunused-parameter]
     459 | static inline void hibernation_set_ops(const struct platform_hibernation_ops *ops) {}
         |                                                                               ^
   include/linux/suspend.h:464:46: warning: unused parameter 'func' [-Wunused-parameter]
     464 | static inline int hibernate_quiet_exec(int (*func)(void *data), void *data) {
         |                                              ^
   include/linux/suspend.h:464:71: warning: unused parameter 'data' [-Wunused-parameter]
     464 | static inline int hibernate_quiet_exec(int (*func)(void *data), void *data) {
         |                                                                       ^
   include/linux/suspend.h:472:49: warning: unused parameter 'dev' [-Wunused-parameter]
     472 | static inline int is_hibernate_resume_dev(dev_t dev) { return 0; }
         |                                                 ^
   In file included from drivers/gpu/drm/i915/intel_pcode.c:6:
   In file included from drivers/gpu/drm/i915/i915_drv.h:41:
   In file included from include/linux/backlight.h:13:
   In file included from include/linux/fb.h:6:
   In file included from include/linux/kgdb.h:19:
   In file included from include/linux/kprobes.h:29:
   In file included from include/linux/ftrace.h:10:
   include/linux/trace_recursion.h:142:71: warning: unused parameter 'ip' [-Wunused-parameter]
     142 | static __always_inline int trace_test_and_set_recursion(unsigned long ip, unsigned long pip,
         |                                                                       ^
   include/linux/trace_recursion.h:142:89: warning: unused parameter 'pip' [-Wunused-parameter]
     142 | static __always_inline int trace_test_and_set_recursion(unsigned long ip, unsigned long pip,
         |                                                                                         ^
   In file included from drivers/gpu/drm/i915/intel_pcode.c:6:
   In file included from drivers/gpu/drm/i915/i915_drv.h:41:
   In file included from include/linux/backlight.h:13:
   In file included from include/linux/fb.h:6:
   In file included from include/linux/kgdb.h:19:
   In file included from include/linux/kprobes.h:29:
   In file included from include/linux/ftrace.h:15:
   In file included from include/linux/ptrace.h:10:
   include/linux/pid_namespace.h:84:25: warning: unused parameter 'user_ns' [-Wunused-parameter]
      84 |         struct user_namespace *user_ns, struct pid_namespace *ns)
         |                                ^
   include/linux/pid_namespace.h:91:53: warning: unused parameter 'ns' [-Wunused-parameter]
      91 | static inline void put_pid_ns(struct pid_namespace *ns)
         |                                                     ^
   include/linux/pid_namespace.h:95:63: warning: unused parameter 'ns' [-Wunused-parameter]
      95 | static inline void zap_pid_ns_processes(struct pid_namespace *ns)
         |                                                               ^
   include/linux/pid_namespace.h:100:55: warning: unused parameter 'pid_ns' [-Wunused-parameter]
     100 | static inline int reboot_pid_ns(struct pid_namespace *pid_ns, int cmd)
         |                                                       ^
   include/linux/pid_namespace.h:100:67: warning: unused parameter 'cmd' [-Wunused-parameter]
     100 | static inline int reboot_pid_ns(struct pid_namespace *pid_ns, int cmd)
         |                                                                   ^
   In file included from drivers/gpu/drm/i915/intel_pcode.c:6:
   In file included from drivers/gpu/drm/i915/i915_drv.h:41:
   In file included from include/linux/backlight.h:13:
   In file included from include/linux/fb.h:6:
   In file included from include/linux/kgdb.h:19:
   In file included from include/linux/kprobes.h:29:
   In file included from include/linux/ftrace.h:22:
   arch/x86/include/asm/ftrace.h:7:3: error: Compiler does not support fentry?
       7 | # error Compiler does not support fentry?
         |   ^
   In file included from drivers/gpu/drm/i915/intel_pcode.c:6:
   In file included from drivers/gpu/drm/i915/i915_drv.h:41:
   In file included from include/linux/backlight.h:13:
   In file included from include/linux/fb.h:6:
   In file included from include/linux/kgdb.h:19:
   In file included from include/linux/kprobes.h:29:
   include/linux/ftrace.h:830:9: warning: calling '__builtin_return_address' with a nonzero argument is unsafe [-Wframe-address]
     830 |         addr = CALLER_ADDR1;
         |                ^~~~~~~~~~~~
   include/linux/ftrace.h:817:38: note: expanded from macro 'CALLER_ADDR1'
     817 | #define CALLER_ADDR1 ((unsigned long)ftrace_return_address(1))
         |                                      ^~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/ftrace.h:810:36: note: expanded from macro 'ftrace_return_address'
     810 | #  define ftrace_return_address(n) __builtin_return_address(n)
         |                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/ftrace.h:833:9: warning: calling '__builtin_return_address' with a nonzero argument is unsafe [-Wframe-address]
     833 |         return CALLER_ADDR2;
         |                ^~~~~~~~~~~~
   include/linux/ftrace.h:818:38: note: expanded from macro 'CALLER_ADDR2'
     818 | #define CALLER_ADDR2 ((unsigned long)ftrace_return_address(2))
         |                                      ^~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/ftrace.h:810:36: note: expanded from macro 'ftrace_return_address'
     810 | #  define ftrace_return_address(n) __builtin_return_address(n)
         |                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
   In file included from drivers/gpu/drm/i915/intel_pcode.c:6:
   In file included from drivers/gpu/drm/i915/i915_drv.h:41:
   In file included from include/linux/backlight.h:13:
   In file included from include/linux/fb.h:6:
   include/linux/kgdb.h:367:43: warning: unused parameter 'msg' [-Wunused-parameter]
     367 | static inline void kgdb_panic(const char *msg) {}
         |                                           ^
>> include/linux/kgdb.h:369:40: warning: unused parameter 'cpu' [-Wunused-parameter]
     369 | static inline int kgdb_nmicallback(int cpu, void *regs) { return 1; }
         |                                        ^
>> include/linux/kgdb.h:369:51: warning: unused parameter 'regs' [-Wunused-parameter]
     369 | static inline int kgdb_nmicallback(int cpu, void *regs) { return 1; }
         |                                                   ^
   In file included from drivers/gpu/drm/i915/intel_pcode.c:6:
   In file included from drivers/gpu/drm/i915/i915_drv.h:41:
   In file included from include/linux/backlight.h:13:
   include/linux/fb.h:670:47: warning: unused parameter 'info' [-Wunused-parameter]
     670 | static inline bool fb_be_math(struct fb_info *info)
         |                                               ^
   In file included from drivers/gpu/drm/i915/intel_pcode.c:6:
   In file included from drivers/gpu/drm/i915/i915_drv.h:43:
   In file included from include/linux/intel-iommu.h:14:
   In file included from include/linux/iova.h:16:
   include/linux/dma-mapping.h:83:59: warning: unused parameter 'dev' [-Wunused-parameter]
      83 | static inline void debug_dma_mapping_error(struct device *dev,
         |                                                           ^
   include/linux/dma-mapping.h:84:14: warning: unused parameter 'dma_addr' [-Wunused-parameter]
      84 |                 dma_addr_t dma_addr)
         |                            ^
   include/linux/dma-mapping.h:87:56: warning: unused parameter 'dev' [-Wunused-parameter]
      87 | static inline void debug_dma_map_single(struct device *dev, const void *addr,
         |                                                        ^
   include/linux/dma-mapping.h:87:73: warning: unused parameter 'addr' [-Wunused-parameter]
      87 | static inline void debug_dma_map_single(struct device *dev, const void *addr,
         |                                                                         ^
   include/linux/dma-mapping.h:88:17: warning: unused parameter 'len' [-Wunused-parameter]
      88 |                 unsigned long len)
         |                               ^
   In file included from drivers/gpu/drm/i915/intel_pcode.c:6:
   In file included from drivers/gpu/drm/i915/i915_drv.h:43:
   In file included from include/linux/intel-iommu.h:14:
   include/linux/iova.h:181:47: warning: unused parameter 'iova' [-Wunused-parameter]
     181 | static inline void free_iova_mem(struct iova *iova)
         |                                               ^
   include/linux/iova.h:185:50: warning: unused parameter 'iovad' [-Wunused-parameter]
     185 | static inline void free_iova(struct iova_domain *iovad, unsigned long pfn)
         |                                                  ^
   include/linux/iova.h:185:71: warning: unused parameter 'pfn' [-Wunused-parameter]
     185 | static inline void free_iova(struct iova_domain *iovad, unsigned long pfn)
         |                                                                       ^
   include/linux/iova.h:189:52: warning: unused parameter 'iovad' [-Wunused-parameter]
     189 | static inline void __free_iova(struct iova_domain *iovad, struct iova *iova)
         |                                                    ^
   include/linux/iova.h:189:72: warning: unused parameter 'iova' [-Wunused-parameter]
     189 | static inline void __free_iova(struct iova_domain *iovad, struct iova *iova)
         |                                                                        ^
   include/linux/iova.h:193:59: warning: unused parameter 'iovad' [-Wunused-parameter]
     193 | static inline struct iova *alloc_iova(struct iova_domain *iovad,
         |                                                           ^
   include/linux/iova.h:194:25: warning: unused parameter 'size' [-Wunused-parameter]
     194 |                                       unsigned long size,
         |                                                     ^
   include/linux/iova.h:195:25: warning: unused parameter 'limit_pfn' [-Wunused-parameter]
     195 |                                       unsigned long limit_pfn,
         |                                                     ^
   include/linux/iova.h:196:16: warning: unused parameter 'size_aligned' [-Wunused-parameter]
     196 |                                       bool size_aligned)
         |                                            ^
   include/linux/iova.h:201:55: warning: unused parameter 'iovad' [-Wunused-parameter]
     201 | static inline void free_iova_fast(struct iova_domain *iovad,
         |                                                       ^
   include/linux/iova.h:202:21: warning: unused parameter 'pfn' [-Wunused-parameter]
     202 |                                   unsigned long pfn,
         |                                                 ^
   include/linux/iova.h:203:21: warning: unused parameter 'size' [-Wunused-parameter]
     203 |                                   unsigned long size)
         |                                                 ^
   include/linux/iova.h:207:51: warning: unused parameter 'iovad' [-Wunused-parameter]
     207 | static inline void queue_iova(struct iova_domain *iovad,
         |                                                   ^
   include/linux/iova.h:208:24: warning: unused parameter 'pfn' [-Wunused-parameter]
     208 |                               unsigned long pfn, unsigned long pages,
         |                                             ^
   include/linux/iova.h:208:43: warning: unused parameter 'pages' [-Wunused-parameter]
     208 |                               unsigned long pfn, unsigned long pages,
         |                                                                ^
   include/linux/iova.h:209:24: warning: unused parameter 'data' [-Wunused-parameter]
     209 |                               unsigned long data)
         |                                             ^
   include/linux/iova.h:213:65: warning: unused parameter 'iovad' [-Wunused-parameter]
     213 | static inline unsigned long alloc_iova_fast(struct iova_domain *iovad,
         |                                                                 ^
   include/linux/iova.h:214:24: warning: unused parameter 'size' [-Wunused-parameter]
     214 |                                             unsigned long size,
         |                                                           ^
   include/linux/iova.h:215:24: warning: unused parameter 'limit_pfn' [-Wunused-parameter]
     215 |                                             unsigned long limit_pfn,
         |                                                           ^
   include/linux/iova.h:216:15: warning: unused parameter 'flush_rcache' [-Wunused-parameter]
     216 |                                             bool flush_rcache)
         |                                                  ^
   include/linux/iova.h:221:61: warning: unused parameter 'iovad' [-Wunused-parameter]
     221 | static inline struct iova *reserve_iova(struct iova_domain *iovad,
         |                                                             ^
   include/linux/iova.h:222:20: warning: unused parameter 'pfn_lo' [-Wunused-parameter]
     222 |                                         unsigned long pfn_lo,
         |                                                       ^
   include/linux/iova.h:223:20: warning: unused parameter 'pfn_hi' [-Wunused-parameter]
     223 |                                         unsigned long pfn_hi)
         |                                                       ^
   include/linux/iova.h:228:59: warning: unused parameter 'from' [-Wunused-parameter]
..


vim +/cpu +369 include/linux/kgdb.h

   355	
   356	extern int			kgdb_single_step;
   357	extern atomic_t			kgdb_active;
   358	#define in_dbg_master() \
   359		(irqs_disabled() && (smp_processor_id() == atomic_read(&kgdb_active)))
   360	extern bool dbg_is_early;
   361	extern void __init dbg_late_init(void);
   362	extern void kgdb_panic(const char *msg);
   363	extern void kgdb_free_init_mem(void);
   364	#else /* ! CONFIG_KGDB */
   365	#define in_dbg_master() (0)
   366	#define dbg_late_init()
 > 367	static inline void kgdb_panic(const char *msg) {}
   368	static inline void kgdb_free_init_mem(void) { }
 > 369	static inline int kgdb_nmicallback(int cpu, void *regs) { return 1; }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
