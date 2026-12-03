Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278189;
	b=VFoVxCrVO6oxDN4OrsvYTsfCouDgN7Zk7ZxhsT2aqg6jXKdnjvh1FsknNf98yNFTsszo
	 ffGsVDYEna0/5Fk1W7ipQgzpqDPm7sC0ZGXCJMxmIH/1BLTl4J+aZ0f3HZ8vUVEHeOPbK
	 GwGxD688ihFzfqdsCXKlBA91GS5PEe6HQZdDL2iaAeaoWlUP/+JuExw1tUtvXXduZgmUX
	 x5V3/LI/8rsmO5D8xuF/MlJ9qAg5mEG460pqIeP2uQh6+X3sGONQmy6qt6XcW2oJbXh5y
	 rhzsqLzVBrKHCrhy4bWkzal5MEb8uAM3TfnxUUfwOUFIR+fHAkx/X6PnYqRvKEAAjQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278189;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3aTuHFUaS/DrobskXJfQkSyCy1uOz/rLYewjBW/+yR0=;
	b=OMJb58hgWYQfVvMuuz5MWkY2KY1WLvJPEgYTwyc09PRSLnI1ve22MglrKC8INSGi8GKk
	 XRt3YyPZ6unba/Tz+LKmwZD6Rs2aCB5E12ENeT/miTthaqKSrT6PLPu0Z0XzdHCHqASpM
	 U5T/NB5KG+3ry+XVDu3iRZIpMjLWrd4csDe0v31t+YTSc9QsPFhtDXuRDb+jaX+VgcgHr
	 Q1lXdzy24cRoeITglHNfwYhMJP5Kskkf+IIDdAG+zhBZovVE1TECtf51kFTrZ633h/lxE
	 8QB4xqHhQq6PQ3vxqeb19mnZW/ozh8bdHs5KLUDm8QV8EqLDLTBF8gGqKeWO0k+86Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QN4bSeWq;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CE8606A332
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 06:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67CE8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QN4bSeWq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796278189; x=1827814189;
  h=date:from:to:cc:subject:message-id;
  bh=3aTuHFUaS/DrobskXJfQkSyCy1uOz/rLYewjBW/+yR0=;
  b=QN4bSeWq745350ixUnm4u5mS5Vf7oVdbRWwHeVcvisamkv1+HP+6HHSq
   oFaeH/H0wgP9NAAE/tPic/XKLbbEyndR5+fx+i7VSarOKfflSeRg8uhlL
   Zt6XeKO+iKu3ZkxYjU0icyHdZzZlzCRw1qform1qmI68QZXQpugIGOBPo
   0cld6QNCzGjv1crlbSQEnXSMjNIw5+w+2DkY5NoIfh1HGFcsWgUnl/TWe
   Vcg6hF9sQoUig6ygoa1LBY5naFCQGkn5e7qPHvh75a2VlLtFc843C8tpO
   Kmb8lkXiEEzUXm14xXfG3A8EENIupSATq3vpoT1E2+Pp3BUufZkanGM3K
   A==;
X-CSE-ConnectionGUID: 5NrZWCk4Tdu+63d00LnaYA==
X-CSE-MsgGUID: /iPcgY31SZaqgKySDDkM7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5326535"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5326535"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:09:48 -0800
X-CSE-ConnectionGUID: IuK2vRURRWWIHeSTxhuzQQ==
X-CSE-MsgGUID: NoWuKmMUS5Ctgp6wIqoNGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13971814"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 02 Dec 2026 22:09:46 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ00m-000000003YE-0pJ1;
	Thu, 03 Dec 2026 06:09:44 +0000
Date: Thu, 03 Dec 2026 07:09:16 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-kiwi-6.1 550/550]
 arch/arm64/kvm/hyp_events.c:22:27: warning: no previous prototype for
 'hyp_event_trace_hyp_enter'
Message-ID: <20261203070405.yfqe1qnu-lkp@intel.com>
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

tree:   https://android.googlesource.com/kernel/common android14-kiwi-6.1
head:   da0e0cddfd9341660528569376d78f0b57cd8871
commit: 09014fb1f2df192b186cd253fa990925f262f308 [550/550] ANDROID: KVM: arm64: Add support for nVHE hyp events
config: arm64-randconfig-2001-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203070405.yfqe1qnu-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203070405.yfqe1qnu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203070405.yfqe1qnu-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/arm64/kvm/hyp_events.c:22:27: warning: no previous prototype for 'hyp_event_trace_hyp_enter' [-Wmissing-prototypes]
      22 |         enum print_line_t hyp_event_trace_##__name(struct trace_iterator *iter, \
         |                           ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:14:1: note: in expansion of macro 'HYP_EVENT'
      14 | HYP_EVENT(hyp_enter,
         | ^~~~~~~~~
>> arch/arm64/kvm/hyp_events.c:22:27: warning: no previous prototype for 'hyp_event_trace_hyp_exit' [-Wmissing-prototypes]
      22 |         enum print_line_t hyp_event_trace_##__name(struct trace_iterator *iter, \
         |                           ^~~~~~~~~~~~~~~~
   arch/arm64/include/asm/kvm_hypevents.h:23:1: note: in expansion of macro 'HYP_EVENT'
      23 | HYP_EVENT(hyp_exit,
         | ^~~~~~~~~
>> arch/arm64/kvm/hyp_events.c:166:6: warning: no previous prototype for 'kvm_hyp_init_events_tracefs' [-Wmissing-prototypes]
     166 | void kvm_hyp_init_events_tracefs(struct dentry *parent)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~
>> arch/arm64/kvm/hyp_events.c:198:5: warning: no previous prototype for 'kvm_hyp_init_events' [-Wmissing-prototypes]
     198 | int kvm_hyp_init_events(void)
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


vim +/hyp_event_trace_hyp_enter +22 arch/arm64/kvm/hyp_events.c

    19	
    20	#define HYP_EVENT(__name, __proto, __struct, __assign, __printk)		\
    21		HYP_EVENT_FORMAT(__name, __struct);					\
  > 22		enum print_line_t hyp_event_trace_##__name(struct trace_iterator *iter,	\
    23						  int flags, struct trace_event *event) \
    24		{									\
    25			struct ht_iterator *ht_iter = (struct ht_iterator *)iter;	\
    26			struct trace_hyp_format_##__name __maybe_unused *__entry =	\
    27				(struct trace_hyp_format_##__name *)ht_iter->ent;	\
    28			trace_seq_puts(&ht_iter->seq, #__name);				\
    29			trace_seq_putc(&ht_iter->seq, ' ');				\
    30			trace_seq_printf(&ht_iter->seq, __printk);			\
    31			trace_seq_putc(&ht_iter->seq, '\n');				\
    32			return TRACE_TYPE_HANDLED;					\
    33		}
    34	#include <asm/kvm_hypevents.h>
    35	
    36	#undef he_field
    37	#define he_field(_type, _item)						\
    38		{								\
    39			.type = #_type, .name = #_item,				\
    40			.size = sizeof(_type), .align = __alignof__(_type),	\
    41			.is_signed = is_signed_type(_type),			\
    42		},
    43	#undef HYP_EVENT
    44	#define HYP_EVENT(__name, __proto, __struct, __assign, __printk)		\
    45		static struct trace_event_fields hyp_event_fields_##__name[] = {	\
    46			__struct							\
    47			{}								\
    48		};									\
    49	
    50	#undef __ARM64_KVM_HYPEVENTS_H_
    51	#include <asm/kvm_hypevents.h>
    52	
    53	#undef HYP_EVENT
    54	#define HYP_EVENT(__name, __proto, __struct, __assign, __printk)		\
    55		static struct trace_event_functions hyp_event_funcs_##__name = {	\
    56			.trace = &hyp_event_trace_##__name,				\
    57		};									\
    58		static struct trace_event_class hyp_event_class_##__name = {		\
    59			.system		= "nvhe-hypervisor",				\
    60			.fields_array	= hyp_event_fields_##__name,			\
    61			.fields		= LIST_HEAD_INIT(hyp_event_class_##__name.fields),\
    62		};									\
    63		static struct trace_event_call hyp_event_call_##__name = {		\
    64			.class = &hyp_event_class_##__name,				\
    65			.event.funcs = &hyp_event_funcs_##__name,			\
    66		};									\
    67		static bool hyp_event_enabled_##__name;					\
    68		struct hyp_event __section("_hyp_events") hyp_event_##__name = {	\
    69			.name = #__name,						\
    70			.call = &hyp_event_call_##__name,				\
    71			.enabled = &hyp_event_enabled_##__name,				\
    72		}
    73	
    74	#undef __ARM64_KVM_HYPEVENTS_H_
    75	#include <asm/kvm_hypevents.h>
    76	
    77	extern struct hyp_event __start_hyp_events[];
    78	extern struct hyp_event __stop_hyp_events[];
    79	
    80	/* hyp_event section used by the hypervisor */
    81	extern struct hyp_event_id __hyp_event_ids_start[];
    82	extern struct hyp_event_id __hyp_event_ids_end[];
    83	
    84	static ssize_t
    85	hyp_event_write(struct file *filp, const char __user *ubuf, size_t cnt, loff_t *ppos)
    86	{
    87		struct seq_file *seq_file = (struct seq_file *)filp->private_data;
    88		struct hyp_event *evt = (struct hyp_event *)seq_file->private;
    89		unsigned short id = evt->call->event.type;
    90		bool enabling;
    91		int ret;
    92		char c;
    93	
    94		if (cnt != 2)
    95			return -EINVAL;
    96	
    97		if (get_user(c, ubuf))
    98			return -EFAULT;
    99	
   100		switch (c) {
   101		case '1':
   102			enabling = true;
   103			break;
   104		case '0':
   105			enabling = false;
   106			break;
   107		default:
   108			return -EINVAL;
   109		}
   110	
   111		if (enabling != *evt->enabled) {
   112			ret = kvm_call_hyp_nvhe(__pkvm_enable_event, id, enabling);
   113			if (ret)
   114				return ret;
   115		}
   116	
   117		*evt->enabled = enabling;
   118	
   119		return cnt;
   120	}
   121	
   122	static int hyp_event_show(struct seq_file *m, void *v)
   123	{
   124		struct hyp_event *evt = (struct hyp_event *)m->private;
   125	
   126		/* lock ?? Ain't no time for that ! */
   127		seq_printf(m, "%d\n", *evt->enabled);
   128	
   129		return 0;
   130	}
   131	
   132	static int hyp_event_open(struct inode *inode, struct file *filp)
   133	{
   134		return single_open(filp, hyp_event_show, inode->i_private);
   135	}
   136	
   137	static const struct file_operations hyp_event_fops = {
   138		.open		= hyp_event_open,
   139		.write		= hyp_event_write,
   140		.read		= seq_read,
   141		.llseek		= seq_lseek,
   142		.release	= single_release,
   143	};
   144	
   145	static int hyp_event_id_show(struct seq_file *m, void *v)
   146	{
   147		struct hyp_event *evt = (struct hyp_event *)m->private;
   148	
   149		seq_printf(m, "%d\n", evt->call->event.type);
   150	
   151		return 0;
   152	}
   153	
   154	static int hyp_event_id_open(struct inode *inode, struct file *filp)
   155	{
   156		return single_open(filp, hyp_event_id_show, inode->i_private);
   157	}
   158	
   159	static const struct file_operations hyp_event_id_fops = {
   160		.open = hyp_event_id_open,
   161		.read = seq_read,
   162		.llseek = seq_lseek,
   163		.release = single_release,
   164	};
   165	
 > 166	void kvm_hyp_init_events_tracefs(struct dentry *parent)
   167	{
   168		struct hyp_event *event = __start_hyp_events;
   169		struct dentry *d, *event_dir;
   170	
   171		parent = tracefs_create_dir("events", parent);
   172		if (!parent) {
   173			pr_err("Failed to create tracefs folder for hyp events\n");
   174			return;
   175		}
   176	
   177		for (; (unsigned long)event < (unsigned long)__stop_hyp_events; event++) {
   178			event_dir = tracefs_create_dir(event->name, parent);
   179			if (!event_dir) {
   180				pr_err("Failed to create events/hyp/%s\n", event->name);
   181				continue;
   182			}
   183			d = tracefs_create_file("enable", 0700, event_dir, (void *)event,
   184					&hyp_event_fops);
   185			if (!d)
   186				pr_err("Failed to create events/hyp/%s/enable\n", event->name);
   187	
   188			d = tracefs_create_file("id", 0400, event_dir, (void *)event,
   189					&hyp_event_id_fops);
   190			if (!d)
   191				pr_err("Failed to create events/hyp/%s/id\n", event->name);
   192		}
   193	}
   194	
   195	/*
   196	 * Register hyp events and write their id into the hyp section _hyp_event_ids.
   197	 */
 > 198	int kvm_hyp_init_events(void)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
