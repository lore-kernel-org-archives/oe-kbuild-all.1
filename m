Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289536;
	b=5pCQdqJeX89k0v3vDsfflF4P1hEK0VrVSEaCQ4hkjuHpxsjEmQo7lh3AsaTPqntiYGkh
	 GjPggDSE2wVhwRFQAYQMrdbS57gP3v265TzJwBOAZsOGGQMizZvq8gaPZPLiyxweacU6a
	 cigitqUOzHdBo4DJ6FkgOneKh4MSedtdVWaRp0e6bIH/mbqdd03b5dBOlcuwzs0y3KTpz
	 DiZaTntEStWU2aZdjjNs3tZdY7WMFpYwS0/YrReRgY065bx8901Iqd9iGyx1O6Bv6vJA3
	 mKfM13aePCrt+YFwSKYXNqFddI0m8anJWlKYsmeQK71RoVsW0Yn7CMkoyy7egB8TKqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289536;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=huDiSIfMFbLEbRLbtZOw5hJZKAyWMne5hkQ229djgRM=;
	b=z9Zv4uef0Lnksatt/wLljY8npLhBwtreAjl5u/PRnOrs2FExUX1rNaR9cv70aQzLdx+0
	 vOX2eVarsdO74oPfQ2QAEuPsmmxxYrTsS4lUjweUqm8lEB2VQl1nyA+yATxMy7QvXbofn
	 bAg8uNAoawhnYgE18keVfPpwql2IWjIMYPNkBIBVF43dw4jtG1N/iSYMNmTN/ZX/rEbX8
	 PT9DaSqvGcZAuzG5mp+ysT8r0t8UsV0vtVQtCoAwdeI5tYBr/h2SwVI+QiJjMqvHch6bX
	 Yn/QhQoSVYAsE7UlDy/ngmngZtig0LGTqrm7+NMsAbXSkiS+iTijKMf5P39OTwJXJ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GmKWZ3Tm;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F15B606A687
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 09:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F15B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GmKWZ3Tm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796289536; x=1827825536;
  h=date:from:to:cc:subject:message-id;
  bh=huDiSIfMFbLEbRLbtZOw5hJZKAyWMne5hkQ229djgRM=;
  b=GmKWZ3TmuRzTxyMdGmmP+SPxrFiZVlezN+YN3VuGdTJUBRVvBjOplgYO
   awqaYLVeiKaezY8isqp2COdGxtf/rtBE2eqVwGmIW0dLOj4FaMQu9w9MQ
   P8RaBCrR8jkN15fbFp/TTMINalfI2HXl0aoxjRM0rH1aoxDzJouXSg1M2
   7kkjvEiDqYWWYT+Y9j01QVIlv8BybkFSRbj9s6/+yQ+bU8jRJCq41MHYy
   eAmLW7+4dPcj7/ahLdYRDhSSIgB3Ouhe5EQ3zuADG4ass5nbW7e87nrK4
   Je0cQxyaR39Rt5/mJOleCv835UDun3/5MEhTdDIK3T51d8mOQFt3/fl1l
   Q==;
X-CSE-ConnectionGUID: zIYvQqbcTSqj2E74Vq+aXQ==
X-CSE-MsgGUID: BTu8/QbaRR+kMsOzSRaiiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5257525"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5257525"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:18:55 -0800
X-CSE-ConnectionGUID: DiDyvA6ZSkijgnGoFLQlyg==
X-CSE-MsgGUID: adHoiv+vSzm1Ycs4AoiW9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14006896"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 03 Dec 2026 01:18:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ2xn-000000003eI-0DfI;
	Thu, 03 Dec 2026 09:18:51 +0000
Date: Thu, 03 Dec 2026 10:18:03 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-kiwi-6.1 550/550]
 arch/arm64/kvm/hyp_events.c:25:27: warning: no previous prototype for
 'hyp_event_trace_host_hcall'
Message-ID: <20261203100946.rTuUqjTW-lkp@intel.com>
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

First bad commit (maybe != root cause):

tree:   https://android.googlesource.com/kernel/common android14-kiwi-6.1
head:   da0e0cddfd9341660528569376d78f0b57cd8871
commit: 508af69a745a81d6fedd161b4d5d614a9d1f9788 [550/550] ANDROID: KVM: arm64: Add EL2 wakeup cause hyp events
config: arm64-randconfig-2001-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203100946.rTuUqjTW-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203100946.rTuUqjTW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203100946.rTuUqjTW-lkp@intel.com/

All warnings (new ones prefixed by >>):

   arch/arm64/kvm/hyp_events.c:25:27: warning: no previous prototype for 'hyp_event_trace_hyp_enter' [-Wmissing-prototypes]
      25 |         enum print_line_t hyp_event_trace_##__name(struct trace_iterator *iter, \
         |                           ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:14:1: note: in expansion of macro 'HYP_EVENT'
      14 | HYP_EVENT(hyp_enter,
         | ^~~~~~~~~
   arch/arm64/kvm/hyp_events.c:25:27: warning: no previous prototype for 'hyp_event_trace_hyp_exit' [-Wmissing-prototypes]
      25 |         enum print_line_t hyp_event_trace_##__name(struct trace_iterator *iter, \
         |                           ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:23:1: note: in expansion of macro 'HYP_EVENT'
      23 | HYP_EVENT(hyp_exit,
         | ^~~~~~~~~
>> arch/arm64/kvm/hyp_events.c:25:27: warning: no previous prototype for 'hyp_event_trace_host_hcall' [-Wmissing-prototypes]
      25 |         enum print_line_t hyp_event_trace_##__name(struct trace_iterator *iter, \
         |                           ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:32:1: note: in expansion of macro 'HYP_EVENT'
      32 | HYP_EVENT(host_hcall,
         | ^~~~~~~~~
>> arch/arm64/kvm/hyp_events.c:25:27: warning: no previous prototype for 'hyp_event_trace_host_smc' [-Wmissing-prototypes]
      25 |         enum print_line_t hyp_event_trace_##__name(struct trace_iterator *iter, \
         |                           ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:46:1: note: in expansion of macro 'HYP_EVENT'
      46 | HYP_EVENT(host_smc,
         | ^~~~~~~~~
>> arch/arm64/kvm/hyp_events.c:25:27: warning: no previous prototype for 'hyp_event_trace_host_mem_abort' [-Wmissing-prototypes]
      25 |         enum print_line_t hyp_event_trace_##__name(struct trace_iterator *iter, \
         |                           ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:61:1: note: in expansion of macro 'HYP_EVENT'
      61 | HYP_EVENT(host_mem_abort,
         | ^~~~~~~~~
   arch/arm64/kvm/hyp_events.c:249:6: warning: no previous prototype for 'kvm_hyp_events_enable_early' [-Wmissing-prototypes]
     249 | bool kvm_hyp_events_enable_early(void)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp_events.c:284:6: warning: no previous prototype for 'kvm_hyp_init_events_tracefs' [-Wmissing-prototypes]
     284 | void kvm_hyp_init_events_tracefs(struct dentry *parent)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp_events.c:323:5: warning: no previous prototype for 'kvm_hyp_init_events' [-Wmissing-prototypes]
     323 | int kvm_hyp_init_events(void)
         |     ^~~~~~~~~~~~~~~~~~~

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for PHYLINK
   Depends on [n]: NETDEVICES [=n]
   Selected by [y]:
   - GKI_HIDDEN_ETHERNET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_ELD
   Depends on [n]: SOUND [=n] && !UML && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for WEXT_PROC
   Depends on [n]: NET [=n] && WIRELESS [=n] && PROC_FS [=y] && WEXT_CORE [=y]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for PAGE_POOL
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_NET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for WEXT_PRIV
   Depends on [n]: NET [=n] && WIRELESS [=n]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for BALLOON_COMPACTION
   Depends on [n]: COMPACTION [=n] && MEMORY_BALLOON [=y]
   Selected by [y]:
   - GKI_HIDDEN_MM_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for WEXT_SPY
   Depends on [n]: NET [=n] && WIRELESS [=n]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for WIRELESS_EXT
   Depends on [n]: NET [=n] && WIRELESS [=n]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for WEXT_CORE
   Depends on [n]: NET [=n] && WIRELESS [=n] && (CFG80211_WEXT [=n] || WIRELESS_EXT [=y])
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for NET_PTP_CLASSIFY
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_NET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_JACK
   Depends on [n]: SOUND [=n] && !UML && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_VMASTER
   Depends on [n]: SOUND [=n] && !UML && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for CAN_RX_OFFLOAD
   Depends on [n]: NETDEVICES [=n] && CAN_DEV [=n] && CAN_NETLINK [=n]
   Selected by [y]:
   - GKI_HIDDEN_MCP251XFD_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_IEC958
   Depends on [n]: SOUND [=n] && !UML && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_SOC_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_JACK_INPUT_DEV
   Depends on [n]: SOUND [=n] && !UML && SND [=n] && SND_JACK [=y]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]


vim +/hyp_event_trace_host_hcall +25 arch/arm64/kvm/hyp_events.c

09014fb1f2df19 Vincent Donnefort 2023-01-26  22  
09014fb1f2df19 Vincent Donnefort 2023-01-26  23  #define HYP_EVENT(__name, __proto, __struct, __assign, __printk)		\
09014fb1f2df19 Vincent Donnefort 2023-01-26  24  	HYP_EVENT_FORMAT(__name, __struct);					\
09014fb1f2df19 Vincent Donnefort 2023-01-26 @25  	enum print_line_t hyp_event_trace_##__name(struct trace_iterator *iter,	\
09014fb1f2df19 Vincent Donnefort 2023-01-26  26  					  int flags, struct trace_event *event) \
09014fb1f2df19 Vincent Donnefort 2023-01-26  27  	{									\
09014fb1f2df19 Vincent Donnefort 2023-01-26  28  		struct ht_iterator *ht_iter = (struct ht_iterator *)iter;	\
09014fb1f2df19 Vincent Donnefort 2023-01-26  29  		struct trace_hyp_format_##__name __maybe_unused *__entry =	\
09014fb1f2df19 Vincent Donnefort 2023-01-26  30  			(struct trace_hyp_format_##__name *)ht_iter->ent;	\
09014fb1f2df19 Vincent Donnefort 2023-01-26  31  		trace_seq_puts(&ht_iter->seq, #__name);				\
09014fb1f2df19 Vincent Donnefort 2023-01-26  32  		trace_seq_putc(&ht_iter->seq, ' ');				\
09014fb1f2df19 Vincent Donnefort 2023-01-26  33  		trace_seq_printf(&ht_iter->seq, __printk);			\
09014fb1f2df19 Vincent Donnefort 2023-01-26  34  		trace_seq_putc(&ht_iter->seq, '\n');				\
09014fb1f2df19 Vincent Donnefort 2023-01-26  35  		return TRACE_TYPE_HANDLED;					\
09014fb1f2df19 Vincent Donnefort 2023-01-26  36  	}
09014fb1f2df19 Vincent Donnefort 2023-01-26  37  #include <asm/kvm_hypevents.h>
09014fb1f2df19 Vincent Donnefort 2023-01-26  38  

:::::: The code at line 25 was first introduced by commit
:::::: 09014fb1f2df192b186cd253fa990925f262f308 ANDROID: KVM: arm64: Add support for nVHE hyp events

:::::: TO: Vincent Donnefort <vdonnefort@google.com>
:::::: CC: Vincent Donnefort <vdonnefort@google.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
