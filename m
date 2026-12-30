Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632449;
	b=nPHT4DcZPZKl+NXktrIjdelLhAEsY7UJ+xo1CSIm/1enAMb1zpclNicCEV8FESsNYiIt
	 HjnC5jI7LvC7rbS8AiJ2T9UGeNwPkpiNJ8aR0/EYhNKOmoqf2dn5ybYhME0IyDRGyCN9O
	 nGUtiJ/IBS/PEwVD/q2hLTvl0WXAe0nLThX0bTvF2pvaVK5Y0PVdAisMh7p87u+wekvv9
	 g4itoJSwR3Q0DgU99BGh28aZ5+v1Np081De+KLQTQdS45mJo4ynPCoR+yMSOLHw3toRA2
	 PhkVjF0yBQbzjn9/i3+0VQvg7duLeNxvkIEjdoZN3WRRpRMqAcWEVQEKDEHiY5fvQsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632449;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=D5qsFdrcW74YehWSwkA1TZypHcR/HHmN9fwqibtoe50=;
	b=qlUuEYA2ZmcIu6M2NFZbBLhU7nrMl4NDKWg7M1hS05zIz8VhsFYNAGGBNNs74DXo0CX1
	 aFWPDZWdUxCHUg1d3a1rsB7QrUxQ2pVUBxcNJEnqbTi2bp641DYlWgg+8GDoo5+/PWuFj
	 2ogimxqwTbhdbXTBHUO8/tT8yl4UpZyUOWf8v6JkEDyffqUXJTKyz3VY16QD/BDao20WH
	 r1kEkOleQyCxAstaT137F124r4RsiN5XjNU61Je+M642a1V90SdpiUPI9BrBOmZvByepx
	 +9/Acu6KFIGV91y4dNHYM76Y9r7wkmlpX2ZefGGZqSFG3FmykJFtzK47gPQ0osxiQYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b="TWaxi/FQ";
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674CE606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 12:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=TWaxi/FQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=D5qsFdrcW74YehWSwkA1TZypHcR/HHmN9fwqibtoe50=;
  b=TWaxi/FQefBR1x1lfsNIlXxDfEvIhgTMVEMRtA9VYWwPuaf/QoxgsoNY
   kbSZeU4KZX5wcEAYP0CqCjMpHW1z/R9agcihoKBvLi3S1OOciDt97MWAE
   mK3GHrBfmbgOx12jVf3JqlOgLuMR2Y/TWWuqXVLwo6FAubTRT6PcqMYO4
   M=;
X-CSE-ConnectionGUID: 5exkxRIfR+Woml7/bt7hBw==
X-CSE-MsgGUID: yTMOJf+VSmWtuYJBMU5teQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,136,1794870000"; 
   d="scan'208";a="166729641"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 13:07:24 +0100
Date: Wed, 30 Dec 2026 13:07:23 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: "Piorkowski, Piotr" <piotr.piorkowski@intel.com>
cc: "oe-kbuild-all@lists.linux.dev" <oe-kbuild-all@lists.linux.dev>, 
    "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1853:1-20:
 xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt))
 or __must_hold_shared(xe_gt_sriov_pf_mas...
In-Reply-To: <PH8PR11MB8039116AC0CE5771795F58759720A@PH8PR11MB8039.namprd11.prod.outlook.com>
Message-ID: <65a8cf8a-7d88-7f0a-9426-aabc1e17fc9b@inria.fr>
References: <d938d33c-762d-1385-e1cc-7c6523fe55da@inria.fr> <PH8PR11MB8039116AC0CE5771795F58759720A@PH8PR11MB8039.namprd11.prod.outlook.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-862837379-1798632444=:5684"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-862837379-1798632444=:5684
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8BIT



On Wed, 30 Dec 2026, Piorkowski, Piotr wrote:

> Hi Julia,
>
> Thanks for forwarding these.
>
> This reply covers the whole set of reports for xe_gt_sriov_pf_config.c
> and xe_sriov_pf_provision.c from the last two days, since they all come
> from the same check.
>
> As far as I can see, none of them is a real locking bug. Every flagged
> function already has lockdep_assert_held() on the SR-IOV PF master
> mutex, and all callers take that mutex, either directly or through the
> non-_locked wrappers with guard(mutex). So the warning asks for an extra
> annotation; it does not point at missing locking.
>
> Right now xe is not built with context analysis (there is no
> CONTEXT_ANALYSIS := y for drivers/gpu/drm/xe), so __must_hold() would
> expand to nothing and would not check anything yet. For the same reason
> I don't think these should get Fixes: tags or go to stable.

Seems fine.  If you prefer I can drop any further reports for your code.

julia

>
>
> Thanks,
> Piotr
>
> ____________________________________________________________________________
> From: Julia Lawall <julia.lawall@inria.fr>
> Sent: Wednesday, December 30, 2026 11:34 AM
> To: Piorkowski, Piotr <piotr.piorkowski@intel.com>
> Cc: oe-kbuild-all@lists.linux.dev <oe-kbuild-all@lists.linux.dev>;
> linux-kernel@vger.kernel.org <linux-kernel@vger.kernel.org>
> Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1853:1-20:
> xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts
> xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_...  
> Using __must_hold allows clang to check the callsites.
>
> julia
>
> ---------- Forwarded message ----------
> Date: Wed, 30 Dec 2026 11:11:32 +0100
> From: kernel test robot <lkp@intel.com>
> To: oe-kbuild@lists.linux.dev
> Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
> Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1853:1-20:
>     xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts
>     xe_gt_sriov_pf_master_mutex(gt) is held but lacks
>     __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
>     __must_hold_shared(xe_gt_sriov_pf_master_mut...
>
> BCC: lkp@intel.com
> CC: oe-kbuild-all@lists.linux.dev
> CC: linux-kernel@vger.kernel.org
> CC: "Piotr Piórkowski" <piotr.piorkowski@intel.com>
>
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
> master
> head:   f69035c81d74357401522b7e4275fa6d7f482a85
> commit: 83c02a7f4eca41d577ee547bef4245c19a766f7a drm/xe/pf: Add _locked
> variants of the VF PT config functions
> date:   1 year, 2 months ago
> :::::: branch date: 9 hours ago
> :::::: commit date: 1 year, 2 months ago
> config: x86_64-randconfig-2100-20261228(https://download.01.org/0day-ci/archive/20261230/20261230110146.u05ogPG3-l
> kp@intel.com/config)
> compiler: gcc-13 (Debian 13.3.0-16) 13.3.0
>
> If you fix the issue in a separate patch/commit (i.e. not just a new version
> of
> the same patch/commit), kindly add following tags
> | Fixes: 83c02a7f4eca ("drm/xe/pf: Add _locked variants of the VF PT config
> functions")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Reported-by: Julia Lawall <julia.lawall@inria.fr>
> | Closes: https://lore.kernel.org/r/20261230110146.u05ogPG3-lkp@intel.com/
>
> cocci warnings: (new ones prefixed by >>)
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:236:1-20: pf_pick_vf_config()
> asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:367:1-20: pf_push_vf_cfg()
> asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:402:1-20: pf_get_spare_ggtt()
> asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:414:1-20: pf_set_spare_ggtt()
> asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:741:1-20: pf_get_spare_ctxs()
> asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:752:1-20: pf_set_spare_ctxs()
> asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:784:1-20:
> pf_release_config_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but
> lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1043:1-20: pf_get_spare_dbs()
> asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1054:1-20: pf_set_spare_dbs()
> asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1085:1-20:
> pf_release_config_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but
> lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1297:1-20: pf_get_spare_lmem()
> asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1308:1-20: pf_set_spare_lmem()
> asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1442:1-20:
> pf_release_vf_config_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held
> but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1750:1-20:
> xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts
> xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1789:1-20:
> xe_gt_sriov_pf_config_get_exec_quantum_locked() asserts
> xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
> >> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1853:1-20:
> xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts
> xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
> >> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1891:1-20:
> xe_gt_sriov_pf_config_get_preempt_timeout_locked() asserts
> xe_gt_sriov_pf_master_mutex(gt) is held but lacks
> __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1985:1-20:
> pf_reset_config_sched() asserts xe_gt_sriov_pf_master_mutex(gt) is held but
> lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>    drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2070:1-20:
> pf_reset_config_thresholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held
> but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
> __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>
> vim +1853 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
>
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1836
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1837  /**
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1838   *
> xe_gt_sriov_pf_config_set_preempt_timeout_locked() - Configure PF/VF
> preemption timeout.
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1839   * @gt: the &xe_gt
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1840   * @vfid: the PF or VF
> identifier
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1841   * @preempt_timeout:
> requested preemption timeout in microseconds (0 is infinity)
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1842   *
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1843   * This function can only
> be called on PF with the master mutex hold.
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1844   * It will log the
> provisioned value or an error in case of the failure.
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1845   *
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1846   * Return: 0 on success
> or a negative error code on failure.
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1847   */
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1848  int
> xe_gt_sriov_pf_config_set_preempt_timeout_locked(struct xe_gt *gt, unsigned
> int vfid,
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15 
> 1849                                                     u32
> preempt_timeout)
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1850  {
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1851        int err;
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1852
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30 @1853       
> lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1854
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1855        err =
> pf_provision_preempt_timeout(gt, vfid, preempt_timeout);
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1856
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1857        return
> pf_config_set_u32_done(gt, vfid, preempt_timeout,
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30 
> 1858                                      pf_get_preempt_timeout(gt, vfid),
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15 
> 1859                                      "preemption timeout",
> preempt_timeout_unit, err);
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1860  }
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1861
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1862  /**
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1863   *
> xe_gt_sriov_pf_config_set_preempt_timeout() - Configure PF/VF preemption
> timeout.
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1864   * @gt: the &xe_gt
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1865   * @vfid: the PF or VF
> identifier
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1866   * @preempt_timeout:
> requested preemption timeout in microseconds (0 is infinity)
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1867   *
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1868   * This function can only
> be called on PF.
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1869   *
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1870   * Return: 0 on success
> or a negative error code on failure.
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1871   */
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1872  int
> xe_gt_sriov_pf_config_set_preempt_timeout(struct xe_gt *gt, unsigned int
> vfid,
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30 
> 1873                                              u32 preempt_timeout)
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1874  {
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1875       
> guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
> ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1876
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1877        return
> xe_gt_sriov_pf_config_set_preempt_timeout_locked(gt, vfid, preempt_timeout);
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1878  }
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1879
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1880  /**
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1881   *
> xe_gt_sriov_pf_config_get_preempt_timeout_locked() - Get PF/VF preemption
> timeout.
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1882   * @gt: the &xe_gt
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1883   * @vfid: the PF or VF
> identifier
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1884   *
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1885   * This function can only
> be called on PF with the master mutex hold.
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1886   *
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1887   * Return: preemption
> timeout in microseconds (or 0 if infinity).
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1888   */
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1889  u32
> xe_gt_sriov_pf_config_get_preempt_timeout_locked(struct xe_gt *gt, unsigned
> int vfid)
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1890  {
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30 @1891       
> lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1892
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1893        return
> pf_get_preempt_timeout(gt, vfid);
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1894  }
> 83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1895
>
> --
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki
>
>
--8323329-862837379-1798632444=:5684--
