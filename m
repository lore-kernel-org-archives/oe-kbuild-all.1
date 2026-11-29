Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795951218;
	b=OYZOJ+78k9skOmQq27QrbIfasPBUas6olocyIf5wR4dVcBE5I1txe0OWhQz0u/3uf472
	 yS5NgD/bLz8H5686o7S2pYcETfpu1J78jFMwvHKZR9y049RWg7z2bSPXcGwgPV51xbaUW
	 U86ikRdaih5HkOL6NfOzq9OSH74Rz7G8uiOmOpo4U+3Bz0SvprQZ97aZKQJC7bCkAXOpT
	 bcCtGe26cZ3XWgvZlRGJWID6fNmjQ/dzIzwP8RxvTHU+l087CKdAiNlBRQ7g3z5mv0Sho
	 CaGvyAYR6ViX+vp2rmSw9nF8vM2mqvRXkRO12A5ib1da5G4JhxxvQ35CzjkU/+JQZTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951218;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Gew7wAkjfqLK1PCHY52VhpD+EyEu9A0ZEpAP9iE4PZM=;
	b=VotFJhl6gh770RnXAyBFLA8B6ajHsCHj0yTs4y7e+wX85BOGSIn0EVDRkjbXmXQbUOA9
	 JHJsPBbaZUjA1z1tZn/xPdQaFHikfAQ4e7WE0VnaFwNS0oVaAYMLvfYCye8JE4bucSIyI
	 adYyvcF0yiEnAAdf4XrGbgR1IgWEo6ffgHiihVlZhnzuX+yIedqBZADogvx40zV3/XTzp
	 5DTBb1bdwvd8mdpNu1p/X0n5I0XZvWApTWQ1eOKuXMhq/wXfDKkaqXKMp3LGAvfqe0NcL
	 3mx/s8jgNXQrRRPcPEwqYa/mUiylquaWVaX1wSRlsm0bPRCugwLAZLKe1iK6qei8LiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LAUhANxl;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8F6606A31C
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 11:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA8F6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LAUhANxl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795951218; x=1827487218;
  h=date:from:to:cc:subject:message-id;
  bh=iyVP7AkIIYfo1wYdef9sxPbu9tBdvYAaOdrtBWyXNuc=;
  b=LAUhANxleNxq0PDXRmSG8pTxUK5u4cw/IzYF209eBgqD9wExzBhHoXg4
   ++FRmUdvdjxMuVhgwS/2jPTkNdPUVQG9G7RZzVWGNm87udhVkJ/64F1Yb
   or2+dhDFyHJeKWj5KRtBt3D0tYHaFbAPLI9MoIWXLntFrCn/gMnwZP1c6
   9vmyp3yH7j2f4qsiih7p1KSYfB7iFNJhAii58ZytXoeb8x8inXo96KT2H
   jG7dgSZO3JGGORJ8YhJdpRfyNlE8vrmuTxVDATkft987/xU7BFMHYXnfy
   32YqxpHf2lEQFyzt5BLVspO84u3b3S1qQjJ9sc8tc/4O4VhdQ0A5LoPAd
   w==;
X-CSE-ConnectionGUID: EJjNSVYkSEGD7LpTolneCg==
X-CSE-MsgGUID: /mYKr+KUSCC6p1RlBt/+Zg==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4701353"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4701353"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 03:20:17 -0800
X-CSE-ConnectionGUID: FcRXKjRIQBKENJUboJpioQ==
X-CSE-MsgGUID: KS97Uv9FTYWPuJ0du28KEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="14729829"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 29 Nov 2026 03:20:16 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXcx3-0000000012w-2A0j;
	Sun, 29 Nov 2026 11:20:13 +0000
Date: Sun, 29 Nov 2026 12:19:30 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:fermata 410/441] drivers/nvme/host/tcp.c:4464:2:
 error: call to undeclared function 'bpf_struct_ops_for_each_prog'; ISO C99
 and later do not support implicit function declarations
Message-ID: <20261129121627.zKoJ1p3g-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux fermata
head:   71012f36d1d04ec653daeebbce8dccf19aeb205d
commit: c694ea706b13a2ae779cf45a14ae9bdf18c42296 [410/441] nvme-tcp: Let a struct_ops hold a request, its frame in the request
config: arm-randconfig-2200-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129121627.zKoJ1p3g-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129121627.zKoJ1p3g-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129121627.zKoJ1p3g-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/nvme/host/tcp.c:4464:2: error: call to undeclared function 'bpf_struct_ops_for_each_prog'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    4464 |         bpf_struct_ops_for_each_prog(kdata, nvme_tcp_ext_first_prog, &prog);
         |         ^
   1 error generated.


vim +/bpf_struct_ops_for_each_prog +4464 drivers/nvme/host/tcp.c

  4453	
  4454	static int bpf_nvme_tcp_ops_reg(void *kdata, struct bpf_link *link)
  4455	{
  4456		struct nvme_tcp_ctrl *tctrl, *ctrl = NULL;
  4457		struct bpf_nvme_tcp_ops *ops = kdata;
  4458		const struct bpf_prog *prog = NULL;
  4459		struct nvme_tcp_exec *exec;
  4460		struct nvme_tcp_ext *ext;
  4461		unsigned long index;
  4462		int err = 0;
  4463	
> 4464		bpf_struct_ops_for_each_prog(kdata, nvme_tcp_ext_first_prog, &prog);
  4465		if (!prog)
  4466			return -EINVAL;
  4467		mutex_lock(&nvme_tcp_ctrl_mutex);
  4468		list_for_each_entry(tctrl, &nvme_tcp_ctrl_list, list) {
  4469			if (tctrl->ctrl.instance == ops->ctrl &&
  4470			    nvme_ctrl_state(&tctrl->ctrl) < NVME_CTRL_DELETING) {
  4471				ctrl = tctrl;
  4472				break;
  4473			}
  4474		}
  4475		if (!ctrl) {
  4476			err = -ENODEV;
  4477			goto unlock;
  4478		}
  4479		ext = kzalloc(struct_size(ext, execs, ctrl->nr_allocated_queues), GFP_KERNEL);
  4480		if (!ext) {
  4481			err = -ENOMEM;
  4482			goto unlock;
  4483		}
  4484		ext->ops = ops;
  4485		ext->ctrl = ctrl;
  4486		ext->prog = prog;
  4487		ext->held_max = ops->held_max ?: NVME_TCP_HELD_MAX;
  4488		ext->held_bound = msecs_to_jiffies(ops->held_ms ?: NVME_TCP_HELD_MS);
  4489		ext->nr_queues = ctrl->nr_allocated_queues;
  4490	
  4491		mutex_lock(&nvme_tcp_exec_mutex);
  4492		if (nvme_tcp_ext_locked()) {
  4493			err = -EBUSY;
  4494		} else {
  4495			nvme_get_ctrl(&ctrl->ctrl);
  4496			xa_for_each(&nvme_tcp_execs, index, exec)
  4497				if (exec->queue->ctrl == ctrl)
  4498					nvme_tcp_held_open(ext, exec);
  4499			static_call_update(nvme_tcp_ext_arrive_call, prog->bpf_func);
  4500			static_branch_inc(&nvme_tcp_ext_key);
  4501			rcu_assign_pointer(nvme_tcp_ext, ext);
  4502		}
  4503		mutex_unlock(&nvme_tcp_exec_mutex);
  4504		if (err)
  4505			kfree(ext);
  4506	unlock:
  4507		mutex_unlock(&nvme_tcp_ctrl_mutex);
  4508		return err;
  4509	}
  4510	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
