Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339017;
	b=JT3UTuKx36DrjcASeTqtL1DabUlKR1ZPaelveR+t3x+VCyCuKbAgsWszaNDWD9msLVV/
	 xF9R30el5hltLnfcJqXMq0UhmRnXpp1qA+XV3Bpv4mwjrHZdXMHh8IHqqCKrpYDwrT0Yd
	 yK8Xdj6C6vFtXte/grlEy/JX8hVcv4KKg+KD8fLym7wP4TqPD2W37tdvdhvdeN4AhtSNL
	 iRssTj3qP3W5T+9/ejTJSbKqibMdK1MO4E3/ujNBVNdsSY4l3ipzJSJnZXvfmCpWknpEu
	 sDP5qbdVh2Li08p3qM+cTtJ/EGlR360T+jT9lbxUYJWfDeIXFncE35E7FlPw5jXtaYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339017;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CZKDTAvVIgQnxO1P1kdwR+SAa0tdIVQbaBiv00lFVQo=;
	b=H2UJNEZ+mLwHsEJFQFxc+NYW+xTdeDoVl6FKpAaPLpjoKCSMc51SorPR+RAZ5WnoWRjR
	 r6f7ASxLxA2lfYT41NFKhSgcPymeNSmJthjKF7ErkGWlwP2Vip4QrMo3lLb8lyZAKbABL
	 apN/bCK7Nb9YRMXrpeofGCMcf0Xa+yrzp7jJVrfuh0iqCzAz4qlb0dJI++17ORcDT8/x+
	 nFGUx+jQKnG/bP5syIqTRqMMeaHA18EzfkOhenHqCAeDHWmzvbKlicAS3qiO5ktuNkO7j
	 3w/AChTnjaOaWJ/QLzgM+g7SiSUXocWcuDF8thiJhGKihp1SVya4ciTNHqTiCaU/zXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LLfEZhDw;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44AD606A32D
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 23:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B44AD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LLfEZhDw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796339012; x=1827875012;
  h=date:from:to:cc:subject:message-id;
  bh=CZKDTAvVIgQnxO1P1kdwR+SAa0tdIVQbaBiv00lFVQo=;
  b=LLfEZhDwOG/JXVUnz9OxEWKRwwllOnTZ5FFTF5pFpoFPGHphCK98/EuG
   sxp/lmdbfxYpGXFyUYdkcoBT7MX5yc5+uF5lMojyrvzCRpFuBwjP+r25Z
   X6cPt74cVYu5l7RIBvmhobJl5SNl6u3tHXFsyIAtSo/zX+a09J2MGyv5i
   3XCQdjMZJBRtfn3L3HHt9a44YdgNcBzLnS/76IFCyifTb9qCNYOGmABuM
   lmFdwd1FQ6uIX/0wdLe9j7csSPZ5Jz0DGHlb6d7G+9Nl0XbasO0EbB/34
   PV1wOuTKvQIzcFGbv34I+AVYriUc/spJ3y7U61sBe6drHDwbUSM/sAtQz
   g==;
X-CSE-ConnectionGUID: 7Q2vmbHHRZCjOWZ1YcSdfg==
X-CSE-MsgGUID: OxoU6YU+RbeZwWMT23BfsA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5171329"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5171329"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:03:30 -0800
X-CSE-ConnectionGUID: o4udxtIMSSW8pZ3LhxKMCg==
X-CSE-MsgGUID: G2hVS4wTQ9ejEgEdamE2gA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14437210"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 03 Dec 2026 15:03:29 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFpm-0000000040w-2ANp;
	Thu, 03 Dec 2026 23:03:26 +0000
Date: Fri, 04 Dec 2026 00:03:17 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 6/6]
 arch/arm64/include/asm/kvm_define_hypevents.h:17:14: warning: no previous
 prototype for 'hyp_event_trace_hyp_enter'
Message-ID: <20261203235503.UMeHVN06-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Vincent,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   79b0613b1469034890f89c55eca1f22691874e5b
commit: f6dbfc683cf5fbbd37b6fdead1b5b08912cf6570 [6/6] ANDROID: KVM: arm64: Add support for nVHE hyp events
config: arm64-randconfig-r2110-20261202 (https://download.01.org/0day-ci/archive/20261203/20261203235503.UMeHVN06-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203235503.UMeHVN06-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203235503.UMeHVN06-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from arch/arm64/kvm/hyp_events.c:9:
>> arch/arm64/include/asm/kvm_define_hypevents.h:17:14: warning: no previous prototype for 'hyp_event_trace_hyp_enter' [-Wmissing-prototypes]
      17 |         void hyp_event_trace_##__name(struct ht_iterator *iter)                 \
         |              ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:14:1: note: in expansion of macro 'HYP_EVENT'
      14 | HYP_EVENT(hyp_enter,
         | ^~~~~~~~~
>> arch/arm64/include/asm/kvm_define_hypevents.h:17:14: warning: no previous prototype for 'hyp_event_trace_hyp_exit' [-Wmissing-prototypes]
      17 |         void hyp_event_trace_##__name(struct ht_iterator *iter)                 \
         |              ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:23:1: note: in expansion of macro 'HYP_EVENT'
      23 | HYP_EVENT(hyp_exit,
         | ^~~~~~~~~
>> arch/arm64/kvm/hyp_events.c:100:6: warning: no previous prototype for 'hyp_trace_init_event_tracefs' [-Wmissing-prototypes]
     100 | void hyp_trace_init_event_tracefs(struct dentry *parent)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> arch/arm64/kvm/hyp_events.c:130:19: warning: no previous prototype for 'hyp_trace_find_event' [-Wmissing-prototypes]
     130 | struct hyp_event *hyp_trace_find_event(int id)
         |                   ^~~~~~~~~~~~~~~~~~~~
>> arch/arm64/kvm/hyp_events.c:143:5: warning: no previous prototype for 'hyp_trace_init_events' [-Wmissing-prototypes]
     143 | int hyp_trace_init_events(void)
         |     ^~~~~~~~~~~~~~~~~~~~~


vim +/hyp_event_trace_hyp_enter +17 arch/arm64/include/asm/kvm_define_hypevents.h

    14	
    15	#define HYP_EVENT(__name, __proto, __struct, __assign, __printk)		\
    16		HYP_EVENT_FORMAT(__name, __struct);					\
  > 17		void hyp_event_trace_##__name(struct ht_iterator *iter)			\
    18		{									\
    19			struct trace_hyp_format_##__name __maybe_unused *__entry =	\
    20				(struct trace_hyp_format_##__name *)iter->ent;		\
    21			trace_seq_puts(&iter->seq, #__name);				\
    22			trace_seq_putc(&iter->seq, ' ');				\
    23			trace_seq_printf(&iter->seq, __printk);				\
    24			trace_seq_putc(&iter->seq, '\n');				\
    25		}
    26	#define HYP_EVENT_MULTI_READ
    27	#include __HYP_EVENT_FILE
    28	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
