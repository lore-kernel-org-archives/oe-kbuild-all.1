Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217393;
	b=044IxofIKqKtrmsrsZM8ljEzTNEtkedesDgShz868MTfYeYujCrQAaBc4MWLfdwPha5t
	 ZrXpG+UX5XDD15Kw4Zy5L25+NklgPKIeedjksaEZGEz2cA/E+Qt7m4cWaCGDNjfdu5Mpz
	 KXdjZc/BkJ+URv/JpGK604FnmZXzCm28UCWZ9o/8gP278YccJ4iGsrD+Xi/O22W3bzmE6
	 5qpVPIDhvSXNcdKRIVqI7bI6j8eQpy3tdY97MP4Ar0h5Mq628uXgsAi6F6o9NdkumhkBB
	 2i0bM341gxwrI3zCFlZKi7B6b+JwWYOQZCWCfGihCiVD5KIxXF4c6bHpEn/Y24p+yqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217393;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3uK5Lq1Zm99N7zfec4va4sfyo7szRK5MT61ABG46bYU=;
	b=UyQjt8lEuQJ05+EjaMpuGWkpTg16GugQbPCtspDkQLepNCWnekrnm981KUOQFRDPHhr/
	 woy49IoLE2YDzn43Dd8XpLu4KuacHhXxtWYA1uoD5oxklRAd50a6iriGxvxUYAgDphK+E
	 FG9hp62BvQnDTjlxtwmPHP1CTMPhsiZph/NrhTh4nBYAeDgEmkolhSonD6ACXeqF6UV79
	 l01p6SIEBvdqSn0FNYq4hAtigCyZn/gIT+v7BKxCXGaMd9o2i624jCZDr1c5EXF4CC1b6
	 RAhXXPbWhh7f/7VrdjybXTcZGq8ueEbo3nkoOf+ttWZ7oH7bWAy9s+dB5BgMVToJHZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SK1bNPG5;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121AB606A32C
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 16:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 121AB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SK1bNPG5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798217394; x=1829753394;
  h=date:from:to:cc:subject:message-id;
  bh=3uK5Lq1Zm99N7zfec4va4sfyo7szRK5MT61ABG46bYU=;
  b=SK1bNPG5ARSDN5XoBugNUxe+pkxxjHMr79Lt8GHQZXgi5bgoqa5uZvj3
   0uAiQZQ6Gf68J/NpHMkhzHD1ufcowO0B0wPfV3kVNRESv1mABidKwmbnr
   9IfaHVBq6Xukmbj3Scj5c9OPf95JIDf/FRLYe2SLBl0wOfhg9Zbvhyty/
   8L7C+lNtAX1yoKzbnTLuvLMZz+KpUo4Wf30+N3bAb95eN81CIfvZBUfUm
   zkI51R+KcQ74uHHrJsx5IMTaEmjSrh9ydtb4HzkjYmcjDVjiwkurUhnTZ
   mT4ngP+3qTkkIEbO+vTMUEdiUfCgFvJr5TZFIPLwIMR2ntK1+sDr8/ODu
   Q==;
X-CSE-ConnectionGUID: 7xIEAR6+RIKIWSk3jtKTjA==
X-CSE-MsgGUID: VaeEUK6rT/iZtjWaFZ9M9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7203557"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7203557"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 08:49:53 -0800
X-CSE-ConnectionGUID: qy7sfL3HTmKelPANmpUzew==
X-CSE-MsgGUID: NOa2qadwQmmyhYyDXf0CeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="21479326"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 25 Dec 2026 08:49:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh8UH-000000002Ux-1cT9;
	Fri, 25 Dec 2026 16:49:49 +0000
Date: Fri, 25 Dec 2026 17:49:06 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:typed-arena 9/41]
 arch/x86/net/bpf_jit_comp.c:5968:13: warning: 'is_arena_landing' defined but
 not used
Message-ID: <20261225174416.ptvOeC8I-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux typed-arena
head:   49f1a12d4c27bbe247ca29895ca9d3d16fbee74a
commit: 52330548cf9b12e68ab404ed8dbe2d0224473129 [9/41] bpf, x86: Return to the landing pad of a call that faulted in arena
config: x86_64-randconfig-2006-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225174416.ptvOeC8I-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225174416.ptvOeC8I-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225174416.ptvOeC8I-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/x86/net/bpf_jit_comp.c:5968:13: warning: 'is_arena_landing' defined but not used [-Wunused-function]
    5968 | static bool is_arena_landing(unsigned long addr)
         |             ^~~~~~~~~~~~~~~~


vim +/is_arena_landing +5968 arch/x86/net/bpf_jit_comp.c

  5963	
  5964	/*
  5965	 * Is @addr the landing pad of an ARENA_EXKEY entry of its program? Then an
  5966	 * earlier fault in the call has made the call return there already.
  5967	 */
> 5968	static bool is_arena_landing(unsigned long addr)
  5969	{
  5970		const struct exception_table_entry *e;
  5971		struct bpf_prog *prog;
  5972		int i;
  5973	
  5974		guard(rcu)();
  5975		prog = bpf_prog_ksym_find(addr);
  5976		for (i = 0; prog && i < prog->aux->num_exentries; i++) {
  5977			e = &prog->aux->extable[i];
  5978			if (e->data == (EX_TYPE_BPF | EX_DATA_IMM(ARENA_EXKEY)) &&
  5979			    (unsigned long)&e->insn + e->insn + ARENA_EXKEY + e->fixup == addr)
  5980				return true;
  5981		}
  5982		return false;
  5983	}
  5984	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
