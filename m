Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556536;
	b=sv3Osardkh3ytABGG3A4yEEwwT+pYs7RvcbXTzh6fd0TnBxA+zxfyfsQHy0HykJNynUc
	 J+uP+nuAJuA1jfndK9mYuSbE7Aw5gzw7Pj9tqX6rS1KkKni2v0g4i6/uzSAb3E+Sb9hNk
	 dihVXeOW/VRbOEnrrmG3A1zYsHq4UG7YK/+Vhj8Iq15YJj5DmUj+8ZvI7SZKxKgi1ezDs
	 qydwzjqKZQHJ/DXkYmBC+EqlGpesotE2aUxxU88YvNvVW+h+lgvqsqMKRMGIXxbxLn19U
	 Z5JTHY6ClXqL7m+4jtv0ZSHyapj6udjaOCgl2mMrpEQgimkpiZz95ad55IuB2iJgjxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556536;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=r2kDzgBNEDeWFqvfAktH7M/q1h6VOdpGqHEqu4A0d0Q=;
	b=JlP2pTILGOj4zJvtgX1kbchWgryjpBZogV67VDhHEFVUdTvihsuxU9T9ngIB3Ru0tU8Z
	 WVLJF6mtExhUowy6TRsGkNt5bBpe+5Cht7t2v9gQsDbULscue5dDaUaKDABkf1cFZTS1V
	 9Fvc+X4MHhoYGXRFBJY7LlVRuQiZXszuSDRlLLkAWr6x5te7P0anVWGi8eEpsUnWX8aZE
	 3gQAGHvhubY7/agCCGU1FslhyGgg9e3jX9LEmMuWONhesckksfzzZmAiy4NnTL5xeAqq5
	 1B7ZwBbFm86bChU27yxybz4FZnQTtFa2ro/tCH91G0YNjk888a5PicM0TfRNvjZPkwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hVUF4nQc;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA6A606A32F
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA6A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hVUF4nQc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556536; x=1828092536;
  h=date:from:to:cc:subject:message-id;
  bh=r2kDzgBNEDeWFqvfAktH7M/q1h6VOdpGqHEqu4A0d0Q=;
  b=hVUF4nQcdVNHjZKHWWUn36nbSgiSrlSh9kLI9mMvJiiE/ZGt1LuhXR2y
   zLPvjXpLTjfVxTQHLM54I/+adhjH2exWQim4aqE6adcPMWJ3Zeffcr3IV
   7P3vP8xp4Su4mQ3aKoP1wUDhxv0xnD4+v3QimMS9zZMN+VnA+iJstVMh+
   42INL5+aHQeEB5bo/MIs63Y2t2y80rbe1Yhit/HFme06uRi6SOMQqiJXy
   LaMTLbjG7u0vRoChJEarzM4RIMNrkmbRFI1C6S6AxPl/kzM5auDb6uhLq
   mf88+n1eAsvvUssoUwWoUrgnDUAY0p9SE/RCbbASzUmid1Al7Lru6rUao
   A==;
X-CSE-ConnectionGUID: K4oIq4dERVyi5IfgCzv9Bw==
X-CSE-MsgGUID: ovAC+s+ZSK+Tru+n5xfVdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393276"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393276"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: 5DbGCLfbRU+8EmZhSMX3iQ==
X-CSE-MsgGUID: YdkXtC7kTbW6ZyF6MgLA/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930768"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQF-000000004uz-2sRT;
	Sun, 06 Dec 2026 11:28:51 +0000
Date: Sun, 06 Dec 2026 12:27:50 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 6/6]
 arch/arm64/kvm/hyp_events.c:357:5: warning: no previous prototype for
 'hyp_trace_init_mod_events'
Message-ID: <20261204152735.TnuEtpH8-lkp@intel.com>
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
commit: 78bed703d25530454c49f696c15ffaa7c02bfeb2 [6/6] ANDROID: KVM: arm64: Allow registration of pKVM module hyp events
config: arm64-randconfig-r2110-20261202 (https://download.01.org/0day-ci/archive/20261204/20261204152735.TnuEtpH8-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204152735.TnuEtpH8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204152735.TnuEtpH8-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from arch/arm64/kvm/hyp_events.c:10:
   arch/arm64/include/asm/kvm_define_hypevents.h:17:14: warning: no previous prototype for 'hyp_event_trace_hyp_enter' [-Wmissing-prototypes]
      17 |         void hyp_event_trace_##__name(struct ht_iterator *iter)                 \
         |              ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:14:1: note: in expansion of macro 'HYP_EVENT'
      14 | HYP_EVENT(hyp_enter,
         | ^~~~~~~~~
   arch/arm64/include/asm/kvm_define_hypevents.h:17:14: warning: no previous prototype for 'hyp_event_trace_hyp_exit' [-Wmissing-prototypes]
      17 |         void hyp_event_trace_##__name(struct ht_iterator *iter)                 \
         |              ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:23:1: note: in expansion of macro 'HYP_EVENT'
      23 | HYP_EVENT(hyp_exit,
         | ^~~~~~~~~
   arch/arm64/include/asm/kvm_define_hypevents.h:17:14: warning: no previous prototype for 'hyp_event_trace_host_hcall' [-Wmissing-prototypes]
      17 |         void hyp_event_trace_##__name(struct ht_iterator *iter)                 \
         |              ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:32:1: note: in expansion of macro 'HYP_EVENT'
      32 | HYP_EVENT(host_hcall,
         | ^~~~~~~~~
   arch/arm64/include/asm/kvm_define_hypevents.h:17:14: warning: no previous prototype for 'hyp_event_trace_host_smc' [-Wmissing-prototypes]
      17 |         void hyp_event_trace_##__name(struct ht_iterator *iter)                 \
         |              ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:46:1: note: in expansion of macro 'HYP_EVENT'
      46 | HYP_EVENT(host_smc,
         | ^~~~~~~~~
   arch/arm64/include/asm/kvm_define_hypevents.h:17:14: warning: no previous prototype for 'hyp_event_trace_host_mem_abort' [-Wmissing-prototypes]
      17 |         void hyp_event_trace_##__name(struct ht_iterator *iter)                 \
         |              ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:61:1: note: in expansion of macro 'HYP_EVENT'
      61 | HYP_EVENT(host_mem_abort,
         | ^~~~~~~~~
   arch/arm64/kvm/hyp_events.c:199:6: warning: no previous prototype for 'hyp_trace_init_event_early' [-Wmissing-prototypes]
     199 | bool hyp_trace_init_event_early(void)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp_events.c:249:19: warning: no previous prototype for 'hyp_trace_find_event' [-Wmissing-prototypes]
     249 | struct hyp_event *hyp_trace_find_event(int id)
         |                   ^~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp_events.c:323:6: warning: no previous prototype for 'hyp_trace_init_event_tracefs' [-Wmissing-prototypes]
     323 | void hyp_trace_init_event_tracefs(struct dentry *parent)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp_events.c:345:5: warning: no previous prototype for 'hyp_trace_init_events' [-Wmissing-prototypes]
     345 | int hyp_trace_init_events(void)
         |     ^~~~~~~~~~~~~~~~~~~~~
>> arch/arm64/kvm/hyp_events.c:357:5: warning: no previous prototype for 'hyp_trace_init_mod_events' [-Wmissing-prototypes]
     357 | int hyp_trace_init_mod_events(struct hyp_event *event,
         |     ^~~~~~~~~~~~~~~~~~~~~~~~~


vim +/hyp_trace_init_mod_events +357 arch/arm64/kvm/hyp_events.c

   245	
   246	#define nr_events(__start, __stop) \
   247		(((unsigned long)__stop - (unsigned long)__start) / sizeof(*__start))
   248	
 > 249	struct hyp_event *hyp_trace_find_event(int id)
   250	{
   251		struct hyp_event *event = __hyp_events_start + id;
   252	
   253		if ((unsigned long)event >= (unsigned long)__hyp_events_end) {
   254			struct hyp_event_table *table;
   255	
   256			event = NULL;
   257			id -= nr_events(__hyp_events_start, __hyp_events_end);
   258	
   259			rcu_read_lock();
   260			table = rcu_dereference(mod_event_tables.tables);
   261	
   262			for (int i = 0; i < mod_event_tables.nr_tables; i++) {
   263				if (table->nr_events < id) {
   264					id -= table->nr_events;
   265					table++;
   266					continue;
   267				}
   268	
   269				event = table->start + id;
   270				break;
   271			}
   272			rcu_read_unlock();
   273		}
   274	
   275		return event;
   276	}
   277	
   278	static void hyp_event_table_init_tracefs(struct hyp_event *event, int nr_events)
   279	{
   280		struct dentry *event_dir;
   281		int i;
   282	
   283		if (!event_tracefs)
   284			return;
   285	
   286		for (i = 0; i < nr_events; event++, i++) {
   287			event_dir = tracefs_create_dir(event->name, event_tracefs);
   288			if (!event_dir) {
   289				pr_err("Failed to create events/hyp/%s\n", event->name);
   290				continue;
   291			}
   292	
   293			tracefs_create_file("enable", 0700, event_dir, (void *)event,
   294					    &hyp_event_fops);
   295			tracefs_create_file("id", 0400, event_dir, (void *)event,
   296					    &hyp_event_id_fops);
   297			tracefs_create_file("format", 0400, event_dir, (void *)event,
   298					    &hyp_event_format_fops);
   299		}
   300	}
   301	
   302	/*
   303	 * Register hyp events and write their id into the hyp section _hyp_event_ids.
   304	 */
   305	static int hyp_event_table_init(struct hyp_event *event,
   306					struct hyp_event_id *event_id, int nr_events)
   307	{
   308		while (nr_events--) {
   309			/*
   310			 * Both the host and the hypervisor rely on the same hyp event
   311			 * declarations from kvm_hypevents.h. We have then a 1:1
   312			 * mapping.
   313			 */
   314			event->id = event_id->id = last_event_id++;
   315	
   316			event++;
   317			event_id++;
   318		}
   319	
   320		return 0;
   321	}
   322	
   323	void hyp_trace_init_event_tracefs(struct dentry *parent)
   324	{
   325		int nr_events = nr_events(__hyp_events_start, __hyp_events_end);
   326	
   327		parent = tracefs_create_dir("events", parent);
   328		if (!parent) {
   329			pr_err("Failed to create tracefs folder for hyp events\n");
   330			return;
   331		}
   332	
   333		tracefs_create_file("header_page", 0400, parent, NULL,
   334				    &hyp_header_page_fops);
   335	
   336		event_tracefs = tracefs_create_dir("hyp", parent);
   337		if (!event_tracefs) {
   338			pr_err("Failed to create tracefs folder for hyp events\n");
   339			return;
   340		}
   341	
   342		hyp_event_table_init_tracefs(__hyp_events_start, nr_events);
   343	}
   344	
   345	int hyp_trace_init_events(void)
   346	{
   347		int nr_events = nr_events(__hyp_events_start, __hyp_events_end);
   348		int nr_event_ids = nr_events(__hyp_event_ids_start, __hyp_event_ids_end);
   349	
   350		if (WARN_ON(nr_events != nr_event_ids))
   351			return -EINVAL;
   352	
   353		return hyp_event_table_init(__hyp_events_start, __hyp_event_ids_start,
   354					    nr_events);
   355	}
   356	
 > 357	int hyp_trace_init_mod_events(struct hyp_event *event,

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
