Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475876;
	b=Cn/yYBolTJX2Tw1njnDSrRLwftA28EUN3nJW8OFWtIHiX22en9PKTmSaMAOu44AmODh+
	 hsacMDK3cVL+e+PcD5lOsQTTIUxyhXSvibTF3dz8o7O6YeQACoOTpZ2DQaCx082aikrSU
	 B0Etv1OkTo7FnC/9vWHIeB/fmshDAhY7bmnwd+qK6RneL0dZSFZ3+FCnowGgAQ9so1QJZ
	 bSvPQs26W0uIr74MTsDIls7eIY7xJ+4arDg2BA7ntwyZ0SCisJ+gEzxTM/xwPfuHd4nJf
	 9bjt+hR8kUUuGg/GFbopWUxO9WEeI4UhuZ5uVcVuNr6o+RiuEnq/msWPOplUmvh4swQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475876;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=32GIq4F+hJQdj5F0FIMqeYwejyn9hrFVc4+tjUi8rdc=;
	b=Pq6EaOoqdYouIkOq0wePIJiYDnyoxixogSLHzdhWpJq6LdZaRtmNYsbz/4SrXcNvaGvN
	 w+HkxQNPkg+0x7AQY7G7nhLrLQdpJOUU8Y960lRlTsK30OwiBZFjeBmbyPUGZYnZ3V4yq
	 3Ms6Cdj9/yGvJfqMW2vlAX7+U3px10EDNI4NQljQtuTj3hu4+UId36d9ushz+lBn4X8mI
	 7lRMZknv3bWJegFcmNb8d98cx5ycHzktx7uXfXMAJOS/T/8eHLoebdAH4ds+JcThRmoiJ
	 2KFuPD8J0kK+jJcW/XnITb+n/30sGpZ712geJpLvD0iAO7XvhHHkcv724i/u2s+Sf3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=FpJlOF3L;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDD0606A31F
	for <oe-kbuild-all@lists.linux.dev>; Mon, 28 Dec 2026 16:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=FpJlOF3L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=32GIq4F+hJQdj5F0FIMqeYwejyn9hrFVc4+tjUi8rdc=;
  b=FpJlOF3LSlajbi60eqpz5mmeZ+5aINcJecp38qbL3knTaJbHLZ5fsBba
   QPW7Q/jFvsK4L4HE6xom34fphv8YXu70xLQ+xitZQJjpwGaNNSUtGSM1G
   tsu1whuItRU7GzXAwaTyDlpp39Tk+p/gYAPenyeHKlXwMXzxyVVrsxXHj
   o=;
X-CSE-ConnectionGUID: vHWA3Yd6T7mntsZ4sq1nEA==
X-CSE-MsgGUID: J8WfbGT1RamE6HMZo/0y+Q==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,132,1794870000"; 
   d="scan'208";a="166637962"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 17:37:54 +0100
Date: Mon, 28 Dec 2026 17:37:53 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Sascha Bischoff <Sascha.Bischoff@arm.com>
cc: Marc Zyngier <maz@kernel.org>, linux-kernel@vger.kernel.org, 
    oe-kbuild-all@lists.linux.dev
Subject: arch/arm64/kvm/vgic/vgic-v5.c:206:1-20: vgic_v5_irs_write_vm_mmio_reg()
 asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock)
 or __must_hold_shared(&vgic_v5_irs_lock) (fwd)
Message-ID: <97bbb93f-6d7c-1c39-fa29-e0468702f167@inria.fr>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold allows clang to check callers.

julia

---------- Forwarded message ----------
Date: Sun, 27 Dec 2026 21:20:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: arch/arm64/kvm/vgic/vgic-v5.c:206:1-20: vgic_v5_irs_write_vm_mmio_reg()
     asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock)
    or __must_hold_shared(&vgic_v5_irs_lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Sascha Bischoff <Sascha.Bischoff@arm.com>
CC: Marc Zyngier <maz@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 884d518cef62c5f4beb940709bf1920021b773b8 KVM: arm64: gic-v5: Implement VMT/vIST IRS MMIO Ops
date:   3 months ago
:::::: branch date: 3 days ago
:::::: commit date: 3 months ago
config: arm64-randconfig-r2111-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227210957.DvwVGn57-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 884d518cef62 ("KVM: arm64: gic-v5: Implement VMT/vIST IRS MMIO Ops")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227210957.DvwVGn57-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/arm64/kvm/vgic/vgic-v5.c:206:1-20: vgic_v5_irs_write_vm_mmio_reg() asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock) or __must_hold_shared(&vgic_v5_irs_lock)
   arch/arm64/kvm/vgic/vgic-v5.c:635:1-20: vgic_v5_set_ppi_dvi() asserts &irq->irq_lock is held but lacks __must_hold(&irq->irq_lock) or __must_hold_shared(&irq->irq_lock); check prototype

vim +206 arch/arm64/kvm/vgic/vgic-v5.c

884d518cef62c5f Sascha Bischoff 2026-09-04  201
884d518cef62c5f Sascha Bischoff 2026-09-04  202  static int vgic_v5_irs_write_vm_mmio_reg(u64 val, u32 offset)
884d518cef62c5f Sascha Bischoff 2026-09-04  203  {
884d518cef62c5f Sascha Bischoff 2026-09-04  204  	int ret;
884d518cef62c5f Sascha Bischoff 2026-09-04  205
884d518cef62c5f Sascha Bischoff 2026-09-04 @206  	lockdep_assert_held(&vgic_v5_irs_lock);
884d518cef62c5f Sascha Bischoff 2026-09-04  207
884d518cef62c5f Sascha Bischoff 2026-09-04  208  	/* Make sure that we are idle to begin with */
884d518cef62c5f Sascha Bischoff 2026-09-04  209  	ret = vgic_v5_irs_wait_for_vm_op();
884d518cef62c5f Sascha Bischoff 2026-09-04  210  	if (ret)
884d518cef62c5f Sascha Bischoff 2026-09-04  211  		return ret;
884d518cef62c5f Sascha Bischoff 2026-09-04  212
884d518cef62c5f Sascha Bischoff 2026-09-04  213  	irs_writeq_relaxed(val, offset);
884d518cef62c5f Sascha Bischoff 2026-09-04  214
884d518cef62c5f Sascha Bischoff 2026-09-04  215  	return vgic_v5_irs_wait_for_vm_op();
884d518cef62c5f Sascha Bischoff 2026-09-04  216  }
884d518cef62c5f Sascha Bischoff 2026-09-04  217

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
