Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561765;
	b=XKgEGNHr5ANks9yP6mXPtlQAa2ak91GWLRwd4zH4HHK4WoAPsPQst0oQHfxeliskZ1oP
	 BngTOe8ee4j3OD5CpYOXloRoN5OafI4FMZG2UI7bAECjlbNy8rwCu8JTchJkkBMryb8Jh
	 f5MMXySrI2qQA0PPFfKZDE7K1v49iiv41fVgmM916dz4aa4NrMep/wrhEqAexKjYk31JJ
	 99uTNytMtaNyFEr7gYZRn4aTLRUol4LCVdiGly08pC0TTr1kxQ1m11K0eVDicrf/FqQZu
	 8TJgaiBaiXlcAaRLhYBJGog8T7X4MQkM3oW4PwTBDsJPExM2Q9X5OGsOMIEAcNaD2Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561765;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=Dzv38suha1ium9kZvWf6R0gQ7hkqjf6dCK8V8848wUQ=;
	b=ZeYF/PyR2k3hsq2Xaq+nHVBmcx/FjE7nyKPHc5e+Uj/T5rzJUEHjUh+jYjIgsF0KvvVB
	 ws65QR+0ehzoOPa/G09RIL+W3aWI4NbA87fby4HpusWS49sokkkyuQtG2YAf/TnA4eQoO
	 1X12Bv0bD8ESwODKs+BBgGnb5ReWUo3+lq6pud8A0sDQMItDXfBVu5UccRJo5KAZM4dq5
	 04EigUNn//HMBhC4PXR11BY1H4QtQ3XpThwXbd+rHp5In44pWA/zoQnK9vfo+wUmqL59o
	 aqwrE5vD0SjMTB7dmN88DHjtIgEqWFI0rEPiQeP07rbI0b2abqP6eDxgIzKPusQHt3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=uWpWk6Sq;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B793A606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 16:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B793A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=uWpWk6Sq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Dzv38suha1ium9kZvWf6R0gQ7hkqjf6dCK8V8848wUQ=;
  b=uWpWk6Sq7Oa4TRpFUnmJilRUDeWocswMQH0FCpta45ZgyKXYY3hdt8Ov
   yC1vMXCYVR3WGLALrjbCTLySJkADOkU+D80zrzl4OZE0w8PAYP1giaRvB
   /4RoKsBJee3WUCLE6hY2rIcRab/Mfzuh2E4nN3l1AdDz7U/26Di9i4mGx
   s=;
X-CSE-ConnectionGUID: jJjtTAuiQ4+O7dZcBz5wEQ==
X-CSE-MsgGUID: gu0ILhJ2RsOYQWmQWdE0LQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,134,1794870000"; 
   d="scan'208";a="312194913"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 17:29:23 +0100
Date: Tue, 29 Dec 2026 17:29:22 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: James Hilliard <james.hilliard1@gmail.com>, 
    Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
    Jerome Brunet <jbrunet+clk@baylibre.com>
cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
    James Hilliard <james.hilliard1@gmail.com>, 
    Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
    Russell King <linux@armlinux.org.uk>, 
    Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
    oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH v6 19/25] clk: send abort notifications when a parent
 change is vetoed (fwd)
Message-ID: <c554dc43-3d2c-d971-b03a-2790c09786cd@inria.fr>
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

Using __must_hold allows clang to check the callers.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 16:46:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v6 19/25] clk: send abort notifications when a parent change
     is vetoed

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-19-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-19-711ca1c55cfa@gmail.com>
TO: James Hilliard <james.hilliard1@gmail.com>
TO: Stephen Boyd <sboyd@kernel.org>
TO: Brian Masney <bmasney+clk@redhat.com>
TO: Jerome Brunet <jbrunet+clk@baylibre.com>
CC: linux-clk@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: James Hilliard <james.hilliard1@gmail.com>
CC: Thomas Gleixner <tglx@kernel.org>
CC: Arnd Bergmann <arnd@arndb.de>
CC: Russell King <linux@armlinux.org.uk>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Hi James,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b8fd42bc9aa0277d658e13ec485df7eabf04772e]

url:    https://github.com/intel-lab-lkp/linux/commits/James-Hilliard/clk-tegra-do-not-stop-clock-change-completion-notifications/20261228-180108
base:   b8fd42bc9aa0277d658e13ec485df7eabf04772e
patch link:    https://lore.kernel.org/r/20261228-submit-clk-parent-abort-v1-v6-19-711ca1c55cfa%40gmail.com
patch subject: [PATCH v6 19/25] clk: send abort notifications when a parent change is vetoed
:::::: branch date: 15 hours ago
:::::: commit date: 15 hours ago
config: m68k-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229163828.Nkdw7Pxn-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229163828.Nkdw7Pxn-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/clk/clk.c:1264:1-20: clk_core_disable() asserts &enable_lock is held but lacks __must_hold(&enable_lock) or __must_hold_shared(&enable_lock)
   drivers/clk/clk.c:1323:1-20: clk_core_enable() asserts &enable_lock is held but lacks __must_hold(&enable_lock) or __must_hold_shared(&enable_lock)
   drivers/clk/clk.c:850:1-20: clk_core_get_boundaries() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:884:1-20: clk_core_check_boundaries() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:970:1-20: clk_core_rate_unprotect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:989:1-20: clk_core_rate_nuke_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1045:1-20: clk_core_rate_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1058:1-20: clk_core_rate_restore_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1123:1-20: clk_core_unprepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1185:1-20: clk_core_prepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1530:1-20: clk_unprepare_unused_subtree() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1556:1-20: clk_disable_unused_subtree() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1644:1-20: clk_core_determine_round_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1765:1-20: clk_core_round_rate_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1904:1-20: clk_notifier_begin_change() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1918:1-20: clk_notifier_is_prepared() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
   drivers/clk/clk.c:1943:1-20: clk_notifier_complete() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
   drivers/clk/clk.c:2071:1-20: __clk_recalc_accuracies() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2150:1-20: __clk_recalc_rates() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
>> drivers/clk/clk.c:2405:1-20: clk_notify_parent_change() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2667:1-20: clk_core_req_round_rate_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2843:1-20: clk_set_rate_range_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3088:1-20: clk_core_set_parent_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3202:1-20: clk_core_set_phase_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3275:1-20: clk_core_get_phase() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3366:1-20: clk_core_set_duty_cycle_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:4336:1-20: clk_core_unlink_consumer() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:4768:1-20: clk_core_evict_parent_cache() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)

vim +2405 drivers/clk/clk.c

b2476490ef11134 Mike Turquette 2012-03-15  2398
9113678c67916d2 James Hilliard 2026-12-28  2399  static int clk_notify_parent_change(struct clk_core *core, unsigned long parent_rate)
b2476490ef11134 Mike Turquette 2012-03-15  2400  {
4dff95dc9477a34 Stephen Boyd   2015-04-30  2401  	struct clk_core *child;
4dff95dc9477a34 Stephen Boyd   2015-04-30  2402  	unsigned long new_rate;
9113678c67916d2 James Hilliard 2026-12-28  2403  	int ret;
b2476490ef11134 Mike Turquette 2012-03-15  2404
4dff95dc9477a34 Stephen Boyd   2015-04-30 @2405  	lockdep_assert_held(&prepare_lock);
864e160ae510f52 Dong Aisheng   2015-04-30  2406
4dff95dc9477a34 Stephen Boyd   2015-04-30  2407  	new_rate = clk_recalc(core, parent_rate);
4dff95dc9477a34 Stephen Boyd   2015-04-30  2408
9113678c67916d2 James Hilliard 2026-12-28  2409  	if (core->notifier_count) {
9113678c67916d2 James Hilliard 2026-12-28  2410  		ret = clk_notify_pre(core, new_rate);
9113678c67916d2 James Hilliard 2026-12-28  2411  		if (ret)
9113678c67916d2 James Hilliard 2026-12-28  2412  			return ret;
4dff95dc9477a34 Stephen Boyd   2015-04-30  2413  	}
4dff95dc9477a34 Stephen Boyd   2015-04-30  2414
4dff95dc9477a34 Stephen Boyd   2015-04-30  2415  	hlist_for_each_entry(child, &core->children, child_node) {
9113678c67916d2 James Hilliard 2026-12-28  2416  		ret = clk_notify_parent_change(child, new_rate);
9113678c67916d2 James Hilliard 2026-12-28  2417  		if (ret)
9113678c67916d2 James Hilliard 2026-12-28  2418  			return ret;
4dff95dc9477a34 Stephen Boyd   2015-04-30  2419  	}
b2476490ef11134 Mike Turquette 2012-03-15  2420
9113678c67916d2 James Hilliard 2026-12-28  2421  	return 0;
b2476490ef11134 Mike Turquette 2012-03-15  2422  }
b2476490ef11134 Mike Turquette 2012-03-15  2423

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
