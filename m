Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206290;
	b=MJDwnK1tKSrZXkUe5kyCidaYLoE/Nwks5gwVhQHlrXMCUkd24SvaGqI2vNOmGUuHQmH8
	 XIWNZNzrBHbZZp6YERU+WcMwQxwR51KSot4vEx9ZrPqnm++WD4GJeESvDVnjLSVL9100M
	 A9ZgOZCS5uUEux2PYMqv0VaFpTLfJVvSJ64NHfg3QN1+uOPB10mDxZbPZ92x+Vn9041TA
	 HnKD2/beW/EZU3tPNwAavuV4WjA8oJdw30aN/2iL6A8HXtlFkhNuHAsAs1HgWjdWNrAJ7
	 jBDna7ZemwgZa8HbFuhii1buWa+4+vGPhzQ3DV0AtgYCL+/b/cA8egUVZAFw3+R4hOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206290;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=1NgF/XwN8l1aZisgFIF78ay00mlRxTGa8NloAfg9rXQ=;
	b=1Qx2S4VlyZznfwPIeGvwva8D6JBJ0h9FfWLOTB3KFaKynZ70aMs8FeT15rQehyRzZcSJ
	 +UDMSG2mlQScdvnw876iZGCzeFVY7FSV6Nl0vj7K3J/aLdR5X7SRTX5st47ETG7al7RGT
	 wyJEacdnGvP47O64l01ga7rWek+XTpOkJ5EZPQbCmX7X3QUN1L7hYrOFG493Tg3KBr0tl
	 s0dz+9WGhrtrI1Whif9mKoJyfMSjA2Pbb7NImhCTAAWnOxRhBIp60psscDH2qBhsxcV3Y
	 GhOLLpyey46Q2BBuJPuFwf0GDwmLI00d1UFdpnGOtrO6jgePkaUqLRwhBMdATklJOOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xauen0he;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 155B4606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 13:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 155B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xauen0he
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798206288; x=1829742288;
  h=date:from:to:cc:subject:message-id;
  bh=1NgF/XwN8l1aZisgFIF78ay00mlRxTGa8NloAfg9rXQ=;
  b=Xauen0hedB4PLBjiVaLw4KNKQnyiemZMPcEaiFC9FfQ//LE9mlSp4ZVy
   KkpiLz4N2v9e3PLVJqD0sutdY8I0RYw041esTL+5hP3FpayTocm+w8y7u
   vSR5jD/YOxoQiYQqCOmjhnyl28c6WkK2fkh7mwFnIf2UsyagHqYcGk7xB
   zbHO672nDVjOTb9yU2mjzMdbCr56OGs1BaZuy+QqWskFKW5SVzml2NuX6
   NANlZoGa+YVchLpHkWaaW3dNs7popOU4IOcq48634g9xn2IUvRnoE5MuN
   7sKTWly7h/ywZ2qF9DY4XNPV4M1sxxsBwnep2H7Y1zXTnFsnY6NstQTnU
   g==;
X-CSE-ConnectionGUID: 9B4S++RBQtmOJNgf3ujjPQ==
X-CSE-MsgGUID: SNFnqj8HTVWNtt/uXvFBuA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7174585"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7174585"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 05:44:47 -0800
X-CSE-ConnectionGUID: npQZ1beESCydksSexm9xkg==
X-CSE-MsgGUID: LBQpaJTaQLSVr4zTtglM6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19600135"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 25 Dec 2026 05:44:46 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh5b9-000000002PX-41Qh;
	Fri, 25 Dec 2026 13:44:43 +0000
Date: Fri, 25 Dec 2026 14:43:49 +0100
From: kernel test robot <lkp@intel.com>
To: steven@liquorix.net
Cc: oe-kbuild-all@lists.linux.dev
Subject: [zen:7.4/bbr3 1/2] net/ipv4/tcp_bbr3.c:2054:17: warning:
 variable 'round_delivered' set but not used
Message-ID: <20261225143914.MdDF3CgA-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/zen-kernel/zen-kernel 7.4/bbr3
head:   0451bf49c4988fadfcb90b16b71e1fa5c6bb9a48
commit: 10fbba8dbfc5d8663fcac470093c7062b55ffcc5 [1/2] tcp/bbr3: add BBRv3 congestion control
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261225/20261225143914.MdDF3CgA-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225143914.MdDF3CgA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225143914.MdDF3CgA-lkp@intel.com/

All warnings (new ones prefixed by >>):

   net/ipv4/tcp_bbr3.c: In function 'bbr_main':
>> net/ipv4/tcp_bbr3.c:2054:17: warning: variable 'round_delivered' set but not used [-Wunused-but-set-variable=]
    2054 |         u32 bw, round_delivered;
         |                 ^~~~~~~~~~~~~~~


vim +/round_delivered +2054 net/ipv4/tcp_bbr3.c

  2046	
  2047	__bpf_kfunc static void bbr_main(struct sock *sk, u32 ack, int flag,
  2048					 const struct rate_sample *rs)
  2049	{
  2050		struct tcp_sock *tp = tcp_sk(sk);
  2051		struct bbr *bbr = inet_csk_ca(sk);
  2052		struct bbr_context ctx = { 0 };
  2053		bool update_model = true;
> 2054		u32 bw, round_delivered;
  2055		int ce_ratio = -1;
  2056	
  2057		round_delivered = bbr_update_round_start(sk, rs, &ctx);
  2058		if (bbr->round_start) {
  2059			bbr->rounds_since_probe =
  2060				min_t(s32, bbr->rounds_since_probe + 1, 0xFF);
  2061			ce_ratio = bbr_update_ecn_alpha(sk);
  2062		}
  2063		bbr_plb(sk, rs, ce_ratio);
  2064	
  2065		bbr->ecn_in_round  |= (bbr->ecn_eligible && rs->is_ece);
  2066		bbr_calculate_bw_sample(sk, rs, &ctx);
  2067		bbr_update_latest_delivery_signals(sk, rs, &ctx);
  2068	
  2069		if (bbr_run_fast_path(sk, &update_model, rs, &ctx))
  2070			goto out;
  2071	
  2072		if (update_model)
  2073			bbr_update_model(sk, rs, &ctx);
  2074	
  2075		bbr_update_gains(sk);
  2076		bw = bbr_bw(sk);
  2077		bbr_set_pacing_rate(sk, bw, bbr->pacing_gain);
  2078		bbr_set_cwnd(sk, rs, rs->acked_sacked, bw, bbr->cwnd_gain,
  2079			     tcp_snd_cwnd(tp), &ctx);
  2080		bbr_bound_cwnd_for_inflight_model(sk);
  2081	
  2082	out:
  2083		bbr_advance_latest_delivery_signals(sk, rs, &ctx);
  2084		bbr->prev_ca_state = inet_csk(sk)->icsk_ca_state;
  2085		bbr->loss_in_cycle |= rs->lost > 0;
  2086		bbr->ecn_in_cycle  |= rs->delivered_ce > 0;
  2087	}
  2088	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
