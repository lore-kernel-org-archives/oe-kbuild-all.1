Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053819;
	b=XACrkdj+UTznCIqZG44jjV7WSWHIRVHHiIgRT8I0qyovWENxJjrJWTKnl5ige+RQesi+
	 +Jiq7uAJy67Fhj5xI8OQhxEMaQaDGfKyipc4qWgciYPWIEGhEGkWOFCw/All2e6qV9GJs
	 cfA9YpOrlAe517cv8oOfDn+MpBa3cwLC4cvdMg1iXRqILBmpjMX0GOFcxKZfeMR3GbhQ8
	 sSH7pcrSJbf9VqrfziujrtUG5ghLPHaUsK1JUT0fwZQ3485YB9APoadRHajf7R4zNiyOO
	 +7ZnLXgU4qzchtS4s9Kj5Jf+aSUIysfVZtFWg6NaKE54nAB+GgpxbopgirZRd+sQVsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053819;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=r++rVI6oCMzMDNiWwxcEWcMOufwtj4hORLjoHDZ+iu8=;
	b=uQclPjqAVPsomjS+LIKo20O/LXMZisWrF6Tt8qhPUn10Lp7kIL0H0QBkuHQSsfbdy+U3
	 KrLAxia6jDdUO5OAT3hyLhdDH3TdZjdf6+rBME84yOAMzJKlH7OIEjS7cWZWlJzvundMy
	 dOdLEkY9JtJP30445YBk0FXrFbv9rIkytB8li7htLNxbiVAX8CmYP746FzmBUM5eTVeDi
	 0vI5E4t+r4DhYUtZGz7Cs7FtEpddnQvlrIg0m1AF4jYO+JRJFGEByYDGlV4yJmI6SE9VH
	 MHZ5y4rIKyuvWK7XLK5TyABZb0p7TvzW8dnk/2xoAMACdC6PJmrIkplcwtV4byshClA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jf9y1QoI;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D06606A333
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 19:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D06606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jf9y1QoI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798053819; x=1829589819;
  h=date:from:to:cc:subject:message-id;
  bh=Ry5zxaqdsvjbD2GKl7lBFvq2HfLDou1R6+tlZVR9pZE=;
  b=jf9y1QoI7sXMCuEk5prp+X5qD8UNoReCjry1foXP/Jej15tTfL3ABk3j
   AXrJpsoG8bTASu3QOzCeyvQ1hrP8jryOFFADRNK8yZBAiURejVb+HgI2+
   MvZqedMLHw4fJsk75819rumt65nhOnx9UnGL2RLHzyGPpmXKJxB32JJe4
   hu27ylNAHP6NsFZUXc09p9p0IjYsFzPb1Gypfodh0cm8rWrDojJUh26dd
   g6bnc/voEDZM7kUZRTatzLu8wt0epIpSFkmoT2wF3KCIcbDmA68Avl50N
   azd7C5azlPOP7BsslUnV6A5P5RL/1iykpGDok7NZaN3TEpCLyiA+cp9k5
   A==;
X-CSE-ConnectionGUID: 2FgjFXOxSam3e+i1bigBdA==
X-CSE-MsgGUID: NVuQ2l1tSbiRVlT/p1RKGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1084969"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="1084969"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 11:23:38 -0800
X-CSE-ConnectionGUID: tWa6dpqISlyui6b9VQBIWQ==
X-CSE-MsgGUID: cNLUj7blReCXou2WjS7rRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="21083682"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 11:23:37 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgRvy-000000001RL-0FaT;
	Wed, 23 Dec 2026 19:23:34 +0000
Date: Wed, 23 Dec 2026 20:23:09 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 18/18] link.c:307:32: error:
 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean
 'kprobe_multi'?
Message-ID: <20261223201744.EOVyGvxj-lkp@intel.com>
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
commit: 3a0a17156ebbb1ac83575dd9dbc78b4f15535ff2 [18/18] bpftool: Add support to display uprobe_multi links
config: i386-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261223/20261223201744.EOVyGvxj-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223201744.EOVyGvxj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223201744.EOVyGvxj-lkp@intel.com/

All errors (new ones prefixed by >>):

   link.c: In function 'show_uprobe_multi_json':
>> link.c:307:32: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     307 |                          info->uprobe_multi.flags & BPF_F_UPROBE_MULTI_RETURN);
         |                                ^~~~~~~~~~~~
         |                                kprobe_multi
   link.c:308:72: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     308 |         jsonw_string_field(json_wtr, "path", (char *) u64_to_ptr(info->uprobe_multi.path));
         |                                                                        ^~~~~~~~~~~~
         |                                                                        kprobe_multi
   link.c:309:54: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     309 |         jsonw_uint_field(json_wtr, "func_cnt", info->uprobe_multi.count);
         |                                                      ^~~~~~~~~~~~
         |                                                      kprobe_multi
   link.c:310:54: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     310 |         jsonw_int_field(json_wtr, "pid", (int) info->uprobe_multi.pid);
         |                                                      ^~~~~~~~~~~~
         |                                                      kprobe_multi
   link.c:314:31: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     314 |         for (i = 0; i < info->uprobe_multi.count; i++) {
         |                               ^~~~~~~~~~~~
         |                               kprobe_multi
   link.c:317:51: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     317 |                                  u64_to_arr(info->uprobe_multi.offsets)[i]);
         |                                                   ^~~~~~~~~~~~
         |                                                   kprobe_multi
   link.c:319:51: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     319 |                                  u64_to_arr(info->uprobe_multi.ref_ctr_offsets)[i]);
         |                                                   ^~~~~~~~~~~~
         |                                                   kprobe_multi
   link.c:321:51: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     321 |                                  u64_to_arr(info->uprobe_multi.cookies)[i]);
         |                                                   ^~~~~~~~~~~~
         |                                                   kprobe_multi
   link.c: In function 'show_uprobe_multi_plain':
   link.c:707:20: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     707 |         if (!info->uprobe_multi.count)
         |                    ^~~~~~~~~~~~
         |                    kprobe_multi
   link.c:710:19: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     710 |         if (info->uprobe_multi.flags & BPF_F_UPROBE_MULTI_RETURN)
         |                   ^~~~~~~~~~~~
         |                   kprobe_multi
   link.c:715:55: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     715 |         printf("path %s  ", (char *) u64_to_ptr(info->uprobe_multi.path));
         |                                                       ^~~~~~~~~~~~
         |                                                       kprobe_multi
   link.c:716:39: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     716 |         printf("func_cnt %u  ", info->uprobe_multi.count);
         |                                       ^~~~~~~~~~~~
         |                                       kprobe_multi
   link.c:718:19: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     718 |         if (info->uprobe_multi.pid)
         |                   ^~~~~~~~~~~~
         |                   kprobe_multi
   link.c:719:42: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     719 |                 printf("pid %d  ", info->uprobe_multi.pid);
         |                                          ^~~~~~~~~~~~
         |                                          kprobe_multi
   link.c:722:31: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     722 |         for (i = 0; i < info->uprobe_multi.count; i++) {
         |                               ^~~~~~~~~~~~
         |                               kprobe_multi
   link.c:724:42: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     724 |                         u64_to_arr(info->uprobe_multi.offsets)[i],
         |                                          ^~~~~~~~~~~~
         |                                          kprobe_multi
   link.c:725:42: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     725 |                         u64_to_arr(info->uprobe_multi.ref_ctr_offsets)[i],
         |                                          ^~~~~~~~~~~~
         |                                          kprobe_multi
   link.c:726:42: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     726 |                         u64_to_arr(info->uprobe_multi.cookies)[i]);
         |                                          ^~~~~~~~~~~~
         |                                          kprobe_multi
   link.c: In function 'do_show_link':
   link.c:944:19: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     944 |             !info.uprobe_multi.offsets) {
         |                   ^~~~~~~~~~~~
         |                   kprobe_multi
   link.c:945:30: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     945 |                 count = info.uprobe_multi.count;
         |                              ^~~~~~~~~~~~
         |                              kprobe_multi
   link.c:953:30: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     953 |                         info.uprobe_multi.offsets = ptr_to_u64(offsets);
         |                              ^~~~~~~~~~~~
         |                              kprobe_multi
   link.c:961:30: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     961 |                         info.uprobe_multi.ref_ctr_offsets = ptr_to_u64(ref_ctr_offsets);
         |                              ^~~~~~~~~~~~
         |                              kprobe_multi
   link.c:970:30: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     970 |                         info.uprobe_multi.cookies = ptr_to_u64(cookies);
         |                              ^~~~~~~~~~~~
         |                              kprobe_multi
   link.c:971:30: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     971 |                         info.uprobe_multi.path = ptr_to_u64(path_buf);
         |                              ^~~~~~~~~~~~
         |                              kprobe_multi
   link.c:972:30: error: 'struct bpf_link_info' has no member named 'uprobe_multi'; did you mean 'kprobe_multi'?
     972 |                         info.uprobe_multi.path_size = sizeof(path_buf);
         |                              ^~~~~~~~~~~~

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
