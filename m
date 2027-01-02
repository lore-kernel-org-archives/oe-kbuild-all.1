Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874647;
	b=ODdACxSLhADbN3js7EQvrRKOdia61P+EwZR9Z9QE6lVCyl7CJ50yIog7yRzP8no7tWuF
	 PwjZe1MuBspef4LGL9uTFND9GFEUpJQrVK+k7w4Hjn58mKeyc8y4+5jJfr+YRhDPtQGrW
	 CfIHuw7RzIU+MPWj2bwHAGKszgGZ+cw+3rtavhqV1ylyPRVbpdkkISsjU/piip1hf+d/T
	 qnqneONyvVG1TCYlOQ7rd6gWXno6uEFBKoaCWILXdC8nPPk1sKQxLCeJq1AmeNTcOv/nP
	 Ky/XD6NzHFFEJ2PBs/cZGgcpL1CviBo9g1PwsWtBKTUdqgHsWWSc0dyZqFxgH4pw63w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874647;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=H2QEc5FXzUzeESQRIU2sIhCcY0D9ZkMQfOT4opyK1vU=;
	b=S7TNqXDxZqhBnrFvuixIMq8FERuRRHNSJ0DGT/TGlxDxQ6xUFr9RBveyo5iaGHeTMHSf
	 YkM8kIO1oHvRfKgBssh1w7FzjTGfbqatroGDM+EWL/Lsi9wsG3RIwjcET4lIktm7wU4BP
	 MLX+BUKIyaGWGRVPqCR8Mt2337NodL+lfbw4Fb4/PL+Lym31Ma6JSeEYXSXpOpUtqdo0L
	 9LBtiC/Qoga6hwLEhE+sypFivkT8xUDwOYNclr/f3HSfMoxDr6MvKAHmY5nYbggVoLujJ
	 EmjRShV6TUJCm07IPlJ36a93QWxUc/R0bTjcNHH96/02YgkACQUTW5VG0A2vfsgKnWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hZSCdm+v;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61CE606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 07:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A61CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hZSCdm+v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798874646; x=1830410646;
  h=date:from:to:cc:subject:message-id;
  bh=H2QEc5FXzUzeESQRIU2sIhCcY0D9ZkMQfOT4opyK1vU=;
  b=hZSCdm+veFeZhF8rsui/aBTbSi/BDxC1lfh3b5H313Ap8MO/NENRNZto
   b/E4FItMcz5te/6RIfS3Bs0mO3iRzBjGxob/yxmWxf3knEh9dKKMfcSAR
   aul8hhXc8N2Kaj2iv0PFky2NidqAlVoKSVuLChKbX3DPKpHVbzkcQWZsy
   DbNESK+kq9CHcX4N+l6hPIAaRWpWi2JWcNwgqH36RDJ/TRar5aesA2ADg
   TwY5VkrJvlPZe34xysPdnFmk5MBqxTNec9SgKn/6CF0ex3dzyz0afT1PF
   wrp/4MqjI1DawYkO5qO2TyZoEbtCMYlM99tbJeEDnI1qU7z5jEZWCUP5d
   A==;
X-CSE-ConnectionGUID: n3vC5lznTYOy7gzhjBPdvg==
X-CSE-MsgGUID: mOPQn4MaRgyVDqtWSJf36g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7712981"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7712981"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 23:24:06 -0800
X-CSE-ConnectionGUID: YYSNTULnSbGsG1wWbomRQA==
X-CSE-MsgGUID: HOkz9yyNQVq4JZemhx+IHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21505145"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 01 Jan 2027 23:24:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjtT8-000000001BJ-2m8P;
	Sat, 02 Jan 2027 07:24:02 +0000
Date: Sat, 02 Jan 2027 08:23:31 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 577/612]
 kernel/bpf/task_iter.c:454:1: warning: control reaches end of non-void
 function
Message-ID: <20270102082106.FVwdUtxQ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: 72340237c699176fdf66672ba42157671141e993 [577/612] bpf: Replace __context_unsafe() with context annotations
config: nios2-randconfig-2003-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102082106.FVwdUtxQ-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102082106.FVwdUtxQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102082106.FVwdUtxQ-lkp@intel.com/

All warnings (new ones prefixed by >>):

   kernel/bpf/task_iter.c: In function 'task_vma_seq_find_vma':
>> kernel/bpf/task_iter.c:454:1: warning: control reaches end of non-void function [-Wreturn-type]
    }
    ^


vim +454 kernel/bpf/task_iter.c

   427	
   428	static struct vm_area_struct *
   429	task_vma_seq_find_vma(struct bpf_iter_seq_task_vma_info *info,
   430			      struct mm_struct *mm, struct vm_area_struct *curr_vma,
   431			      enum bpf_task_vma_iter_find_op op)
   432		__must_hold_shared(&mm->mmap_lock)
   433	{
   434		switch (op) {
   435		case task_vma_iter_first_vma:
   436			return find_vma(mm, 0);
   437		case task_vma_iter_next_vma:
   438			return find_vma(mm, curr_vma->vm_end);
   439		case task_vma_iter_find_vma:
   440			/* We dropped mmap_lock so it is necessary to use find_vma
   441			 * to find the next vma. This is similar to the  mechanism
   442			 * in show_smaps_rollup().
   443			 */
   444			curr_vma = find_vma(mm, info->prev_vm_end - 1);
   445			/* case 1) and 4.2) in task_vma_seq_get_next() just use curr_vma */
   446	
   447			/* check for case 2) or case 4.1) in task_vma_seq_get_next() */
   448			if (curr_vma &&
   449			    curr_vma->vm_start == info->prev_vm_start &&
   450			    curr_vma->vm_end == info->prev_vm_end)
   451				curr_vma = find_vma(mm, curr_vma->vm_end);
   452			return curr_vma;
   453		}
 > 454	}
   455	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
