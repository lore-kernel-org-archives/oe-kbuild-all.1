Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355580;
	b=1ALqtMy7roLBf0iLWj1wphiLT8DXLuEwRUBnAXFHELiA7YireWAF4NjmABkfRd8TRMfL
	 FdS9M7yLouGplY2dE/4uSjldhLjB8yFdc8ximf2S61WrONHUCiVfm69r9ivSfgZAOqsaU
	 WWl9Aq1284iiZw4wI3QN2T/Ys5yisFLomKmOr3sFMTG5b7V+2Y40zhib7GL6q6vrVAAiD
	 Ac6XrpHmvjeJcaPoGhTbFgn9Rja41Lo3f5srxPw+vzL6qa7gNe1xZk6HUzvsLHwuKadPL
	 VUsiB3XOu3q0KaDYJB3JZb9NmLOV7JnSnnAIRUDA9j45xSaRx6zazMtN1C9X/8hoCdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355580;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HEKeXZwoW4kY8Q39S0QhwG3kVqPq7dHEC59Htn1HGX0=;
	b=gxXq4hIDTZKlDxIr1lRryABM3t85HMoIQyz81MVMBk2AY+oJNIX9qQOCCxEVsGdjJzgt
	 /lQAlSSdmynb+xicRbpaLkQssuVKaZfy1J97MnX1Sn1/q6li3eNBEoz73fHuzRj0JYBwL
	 svDdmxGaSIJsHB8uPauH5Jq3H21bCmxcnjdKDc4CpTXFBYBNgH5TRLDSs7l6QQWEOO2bu
	 wQbe7rdgTiSRKYWHPb2CcPolrszYXuQoBNChL8YeNXA/vmrFZWk7ac1kRJBn8Ktqq8oeU
	 AHaPe5vpgzMi5sF+oasMAGbqS3BNK9fPE3TSV7VrKoaE6UUoX0dQWOlhWKlcCc2jQjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lQf6zm0H;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627F6606A322
	for <oe-kbuild-all@lists.linux.dev>; Fri,  4 Dec 2026 03:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 627F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lQf6zm0H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796355580; x=1827891580;
  h=date:from:to:cc:subject:message-id;
  bh=HEKeXZwoW4kY8Q39S0QhwG3kVqPq7dHEC59Htn1HGX0=;
  b=lQf6zm0HkkoAoHFSDWIC5Mwg+6bsbVWgKFboWcEHJV+u3ozI4OCPm9Vv
   BHyBIrOQ2AHkEFZzwvzkLBBC4GjVn7iLzz9tGcFoUZ4ZgYAhNacLqJZzN
   /YKexBuLaQuQJ2s/+zrhX3C/IbLeFy83fs3VvmVBRiWOtztsy6ybx0f9e
   nJOw/utgxoxFirJwGz6YrlrTTcum2Qd1mYen6GmQVzczcCO5dNpOMPRhD
   DWxsoI5e+rcCGpxOi11jonovapiQdTSXxlahbpdVhMm0DB4oBE8mSkcEF
   Yx2iMpZIBU4g+zp7fK8EbbCf6iTuysVciWkyj3pCu6qQNY4nXXrmD+Xlj
   A==;
X-CSE-ConnectionGUID: cKAvo9RxQSG3p5LOyLxJLw==
X-CSE-MsgGUID: kg4fPszkRSC7nPDTwF0bRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5187142"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5187142"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 19:39:39 -0800
X-CSE-ConnectionGUID: 27Z8cczPRXyO5u3WcfJK3w==
X-CSE-MsgGUID: V175DH7QRMiuS3+3WD5PoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13795320"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 03 Dec 2026 19:39:39 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZK92-000000004AI-15A8;
	Fri, 04 Dec 2026 03:39:36 +0000
Date: Fri, 04 Dec 2026 04:38:57 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [chrome-os:chromeos-6.6 127/127] versioncheck:
 ./drivers/gpu/mediatek/arm/mali/backend/gpu/mali_kbase_irq_linux.c: 776: need
 linux/version.h
Message-ID: <20261204043603.O3loEu9R-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://chromium.googlesource.com/chromiumos/third_party/kernel chromeos-6.6
head:   2c5562820416d78da15b8ae442a52f4a8c17ae9c
commit: ae902e4f949b6c1812c9668b3ec40d34748c0f30 [127/127] CHROMIUM: gpu/mediatek: uprev avalon kbase to Mali DDK r56p1
reproduce: (https://download.01.org/0day-ci/archive/20261204/20261204043603.O3loEu9R-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204043603.O3loEu9R-lkp@intel.com/

versioncheck warnings: (new ones prefixed by >>)
   INFO PATH=/opt/cross/rustc-1.96.0-bindgen-0.72.1/cargo/bin:/opt/cross/clang-22/bin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
   /usr/bin/timeout -k 100 3h /usr/bin/make KCFLAGS=\ -fno-crash-diagnostics\ -Wno-error=return-type\ -Wreturn-type\ -funsigned-char\ -Wundef\ -falign-functions=64 W=1 --keep-going LLVM=1 -j32 ARCH=x86_64 versioncheck 
   find ./* \( -name SCCS -o -name BitKeeper -o -name .svn -o -name CVS -o -name .pc -o -name .hg -o -name .git \) -prune -o \
   	-name '*.[hcS]' -type f -print | sort \
   	| xargs perl -w ./scripts/checkversion.pl
   ./drivers/accessibility/speakup/genmap.c: 13 linux/version.h not needed.
   ./drivers/accessibility/speakup/makemapdata.c: 13 linux/version.h not needed.
   ./drivers/gpu/arm/mali/backend/gpu/mali_kbase_pm_driver.c: 3699: need linux/version.h
   ./drivers/gpu/arm/mali/backend/gpu/mali_kbase_pm_policy.c: 456: need linux/version.h
   ./drivers/gpu/arm/mali/backend/gpu/mali_kbase_time.c: 418: need linux/version.h
   ./drivers/gpu/arm/mali/csf/mali_kbase_csf_firmware.c: 3422: need linux/version.h
   ./drivers/gpu/arm/mali/csf/mali_kbase_csf_firmware_no_mali.c: 1679: need linux/version.h
   ./drivers/gpu/arm/mali/csf/mali_kbase_csf_kcpu.c: 2960: need linux/version.h
   ./drivers/gpu/arm/mali/csf/mali_kbase_csf_kcpu_fence_debugfs.c: 22 linux/version.h not needed.
   ./drivers/gpu/arm/mali/csf/mali_kbase_csf_reset_gpu.c: 645: need linux/version.h
   ./drivers/gpu/arm/mali/csf/mali_kbase_csf_tiler_heap_reclaim.c: 395: need linux/version.h
   ./drivers/gpu/arm/mali/device/mali_kbase_device.c: 636: need linux/version.h
   ./drivers/gpu/arm/mali/include/priority_control_manager.h: 27 linux/version.h not needed.
   ./drivers/gpu/arm/mali/ipa/mali_kbase_ipa.c: 731: need linux/version.h
   ./drivers/gpu/arm/mali/mali_kbase.h: 799: need linux/version.h
   ./drivers/gpu/arm/mali/mali_kbase_debug_job_fault.c: 544: need linux/version.h
   ./drivers/gpu/arm/mali/mali_kbase_debug_mem_view.c: 391: need linux/version.h
   ./drivers/gpu/arm/mali/mali_kbase_defs.h: 2151: need linux/version.h
   ./drivers/gpu/arm/mali/mali_kbase_fence_ops.c: 95: need linux/version.h
   ./drivers/gpu/arm/mali/mali_kbase_gwt.c: 266: need linux/version.h
   ./drivers/gpu/arm/mali/mali_kbase_kinstr_jm.h: 69 linux/version.h not needed.
   ./drivers/gpu/arm/mali/mali_kbase_kinstr_prfcnt.c: 2139: need linux/version.h
   ./drivers/gpu/arm/mali/mali_kbase_mem.h: 2607: need linux/version.h
   ./drivers/gpu/arm/mali/mali_kbase_mem_linux.h: 513: need linux/version.h
   ./drivers/gpu/arm/mali/mali_kbase_mem_migrate.c: 777: need linux/version.h
   ./drivers/gpu/arm/mali/mali_kbase_mem_migrate.h: 131: need linux/version.h
   ./drivers/gpu/arm/mali/platform/mediatek/mt8183_mali_kbase_runtime_pm.c: 84: need linux/version.h
   ./drivers/gpu/arm/mali/thirdparty/mali_kbase_mmap.c: 538: need linux/version.h
   ./drivers/gpu/arm/mali/tl/mali_kbase_timeline_io.c: 462: need linux/version.h
>> ./drivers/gpu/mediatek/arm/mali/backend/gpu/mali_kbase_irq_linux.c: 776: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/backend/gpu/mali_kbase_pm_driver.c: 4217: need linux/version.h
>> ./drivers/gpu/mediatek/arm/mali/backend/gpu/mali_kbase_pm_metrics.c: 352: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/backend/gpu/mali_kbase_pm_policy.c: 452: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/backend/gpu/mali_kbase_time.c: 415: need linux/version.h
>> ./drivers/gpu/mediatek/arm/mali/csf/mali_kbase_csf_defs.h: 2129: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/csf/mali_kbase_csf_firmware.c: 3847: need linux/version.h
>> ./drivers/gpu/mediatek/arm/mali/csf/mali_kbase_csf_firmware_log.c: 548: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/csf/mali_kbase_csf_firmware_no_mali.c: 1707: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/csf/mali_kbase_csf_kcpu.c: 2966: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/csf/mali_kbase_csf_kcpu_fence_debugfs.c: 22 linux/version.h not needed.
>> ./drivers/gpu/mediatek/arm/mali/csf/mali_kbase_csf_nx_debugfs.c: 22 linux/version.h not needed.
   ./drivers/gpu/mediatek/arm/mali/csf/mali_kbase_csf_reset_gpu.c: 773: need linux/version.h
>> ./drivers/gpu/mediatek/arm/mali/csf/mali_kbase_csf_scheduler.c: 8798: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/csf/mali_kbase_csf_tiler_heap_reclaim.c: 461: need linux/version.h
>> ./drivers/gpu/mediatek/arm/mali/csf/mali_kbase_csf_tl_reader.c: 429: need linux/version.h
>> ./drivers/gpu/mediatek/arm/mali/device/mali_kbase_device.c: 674: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/include/linux/priority_control_manager.h: 27 linux/version.h not needed.
   ./drivers/gpu/mediatek/arm/mali/ipa/mali_kbase_ipa.c: 731: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/mali_kbase.h: 548: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/mali_kbase_debug_mem_view.c: 400: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/mali_kbase_defs.h: 2011: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/mali_kbase_fence_ops.c: 91: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/mali_kbase_kinstr_prfcnt.c: 2198: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/mali_kbase_mem.h: 2702: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/mali_kbase_mem_linux.h: 514: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/mali_kbase_mem_migrate.c: 951: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/mali_kbase_mem_migrate.h: 200: need linux/version.h
>> ./drivers/gpu/mediatek/arm/mali/mali_kbase_softjobs.c: 35 linux/version.h not needed.
   ./drivers/gpu/mediatek/arm/mali/platform/mediatek/mtk_platform_common/mtk_platform_devfreq_thermal.c: 6 linux/version.h not needed.
   ./drivers/gpu/mediatek/arm/mali/thirdparty/mali_kbase_mmap.c: 527: need linux/version.h
>> ./drivers/gpu/mediatek/arm/mali/tl/mali_kbase_timeline.c: 394: need linux/version.h
   ./drivers/gpu/mediatek/arm/mali/tl/mali_kbase_timeline_io.c: 457: need linux/version.h
   ./drivers/gpu/mediatek/mtk_proprietary/ged/src/ged_base.c: 9 linux/version.h not needed.
   ./drivers/gpu/mediatek/mtk_proprietary/ged/src/ged_eb.c: 12 linux/version.h not needed.
   ./drivers/gpu/mediatek/mtk_proprietary/ged/src/ged_hal.c: 6 linux/version.h not needed.
   ./drivers/gpu/mediatek/mtk_proprietary/ged/src/ged_kpi.c: 11 linux/version.h not needed.
   ./drivers/gpu/mediatek/mtk_proprietary/ged/src/ged_log.c: 6 linux/version.h not needed.
   ./drivers/gpu/mediatek/mtk_proprietary/ged/src/ged_monitor_3D_fence.c: 6 linux/version.h not needed.
   ./drivers/gpu/mediatek/mtk_proprietary/ged/src/ged_notify_sw_vsync.c: 7 linux/version.h not needed.
   ./drivers/media/pci/intel/ipu6/psys/ipu-psys.c: 16 linux/version.h not needed.
   ./drivers/media/pci/intel/ipu6/psys/ipu6-psys.c: 12 linux/version.h not needed.
   ./drivers/net/wireless/iwl7000/hdrs/linux/kernel.h: 4 linux/version.h not needed.
   ./drivers/staging/media/atomisp/include/linux/atomisp.h: 23 linux/version.h not needed.
   ./samples/bpf/spintest.bpf.c: 8 linux/version.h not needed.
   ./samples/trace_events/trace_custom_sched.c: 11 linux/version.h not needed.
   ./sound/soc/codecs/cs42l42.c: 14 linux/version.h not needed.
   ./tools/lib/bpf/bpf_helpers.h: 402: need linux/version.h
   ./tools/testing/selftests/bpf/progs/dev_cgroup.c: 9 linux/version.h not needed.
   ./tools/testing/selftests/bpf/progs/netcnt_prog.c: 3 linux/version.h not needed.
   ./tools/testing/selftests/bpf/progs/test_map_lock.c: 4 linux/version.h not needed.
   ./tools/testing/selftests/bpf/progs/test_send_signal_kern.c: 4 linux/version.h not needed.
   ./tools/testing/selftests/bpf/progs/test_spin_lock.c: 4 linux/version.h not needed.
   ./tools/testing/selftests/bpf/progs/test_tcp_estats.c: 37 linux/version.h not needed.
   ./tools/testing/selftests/wireguard/qemu/init.c: 27 linux/version.h not needed.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
