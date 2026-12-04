Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362622;
	b=4CrazdbucRinkS/9iokpXW05hl3dtk64ah3xE+JHf85S5AS6A9ZRLY/lTduDzDd6oSDh
	 kapqKQfFMBd6mChSu+8GOoP/jckVQaKooLf21+EsnMmaO9/nB+WN16MZynOm+v3okp1g9
	 gjofQRQtXX+0+3aZq1bbNhLMROo1HiDcuWm1LkgL/rvetPY4w7NYZkxyD7PvwV4QUxMmF
	 g1pmu1cqhdUXDQwTdaEey92RnoLyWkrrqShp+v/0OXXGU75eMaUQMpwwEjAtclcUH/wsD
	 yqy8tZgUyvXun9khUp2zAnmeKZfsn/GrHfrmD3KMv99SZ2ywZIM2fBUnJORRlPrR3RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=xsTwJd5uU5lu4/EiQ2M7Qs7fBArs+wR23Kj10f/drK8=;
	b=U9dscYuj2enSQ7PRd/+6LlbCA4coMKvETc4zWAOZqWZ4/n8EGmKtb6OOrS9bel3bn4bh
	 Gs2YAYnTVtVfMisngYoX+pNfWBkHIB2yBKbDvP+tKU4pLbSi8T0+22OrStG3ZJzX3F60f
	 PI7UplwlHtT2z3F+ZL9hBtqmymBTEwdicLTvTXbBaGO+bhHoFkN4lavtYpPjVgCJDopas
	 +x5BQZYuNPOSMoqnhJfk9pnbDIfDnxOzxVQZ15uETNIq4NO5mQF+A09nGvhrrf6gf6UAm
	 8ekGnl6R1K0NYuk1OZ7oxoFd+rt09kLRb1QL3eGfRSowmrUZw/syhCUpHIhwCJ1dlYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyHZ0dGE;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215B4606A322
	for <oe-kbuild-all@lists.linux.dev>; Fri,  4 Dec 2026 05:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 215B4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyHZ0dGE
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso3158455e9.2
        for <oe-kbuild-all@lists.linux.dev>; Thu, 03 Dec 2026 21:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362620; x=1796967420; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsTwJd5uU5lu4/EiQ2M7Qs7fBArs+wR23Kj10f/drK8=;
        b=vyHZ0dGEPRmx52I3dnzvVL3iSWSqYso5ReS7Vkl/GGkrW4Gdra9N1zfixkmsc1Cp0R
         UGa4zM9fX4ylPEdKZQlpAeXXbZzTYiHwllDIXYCyZh+zS5Ttr4oLal1e2ZmoshI5BJsM
         56M5ULpScRQmbh4yaFxSO+uZ2FlC5hGoABMmEO4fcjNaGOaULFAJZjlFK2nzptKxVd4K
         m46XAashPGJYGVQpE0QUGBno0plZPK45iQUspKnEyuPJMMFY5u10s3bYITQIDN2xBDpS
         TCweyWDyNxW+lqvkLctynBg1ZCqvJnII359OzIFImUyKkWKB/gLHCN59dafG9BQIHmNw
         G/1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362620; x=1796967420;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xsTwJd5uU5lu4/EiQ2M7Qs7fBArs+wR23Kj10f/drK8=;
        b=NIpgLs5ohzLMGMkXp9NossYTBAvvltbK1/qiavfxKtvbdgv/JVGXwKVzwemIlQaKw8
         cydv6MrabSP0p4Oo/J83wMGtfv/xT6mHiSJGh9wiok+dJyduNWYVoENlAttPAiiRJpid
         x8St3m+I3xNzDql5mUss45vo3lqCEAoq+OIwusXz9+2wRbb4I+oQPous51ei+bd++dMM
         QCZumquHdSgec3acoXN22joz9lbPD2tzo9fxzXnWi7S+D/UqvZEYITTlv6/BZI/6+BOb
         1ucyo/ymRi0TZjqgyFpFuoDzVW72T3tAd4EhEdSURMXg2Om2YnLR2TdvxQ+yvPfuDOrq
         qcCw==
X-Forwarded-Encrypted: i=1; AL+hErE7pw+q5rvrDDiQiMsp7PP/A1SCjeo1/kMRBJ73GvK0DoghmiyJWjnyzPVLnxzaz20L296yOztzwp6ucNVa@lists.linux.dev
X-Gm-Message-State: APuU4Z9t/fI6XHa4WLHzD3vrZoJk/e4X8t0FnzqiIqoZqX1hCBjniWGc
	kgUuPAJntb9RYz2wnMJOIiDxREyMCyRJ+nQkmC405YQUox3POzc1VCUp
X-Gm-Gg: AZFdTZeP03KmJtqe1I9ikliuz4Qb1YwZsU5Stlw6xd0X5lN79huecgK/2Xddn2e/OWW
	n0YlbKkVHIufCuNUMpdGWP3a9WlILYfVvwpf+HGWa/MIzLOdIrT8b5YPLi/RtCKW3eNip/vbtar
	311bWAphDnKkuhE42z26dCK9eBrhXpvVvUHOaCh2Tgfignopxo5xdFpYIegv2v9Zd9ARBSNn1aZ
	JrTGWq6SNdn6wvoM2uwnpAEtHnvDdhhszkO5BFjTrazoPlzwM0Ux6Z3lBqrjAS1mlwRUKFFb/Ya
	aNTfW2KkHHvw+aOikungJuvkalMKQc1FWnhqLiun+H6ViOxyjRtQxmiehgkeAtpW97RNpLJPNBD
	2fgAQfJOqr+bJ33wBbn2LUf9SShN5nqMisHjjab19YpriNmphNy+s+PjciOiJiFfPQo6CzJv35x
	hRz12F0mSbrh1Y617jJGdVWK00smUXoDfzb4ho1SQuG49cj22rDeh+nj7mDBisyK7dZC4ixYOP0
	BSUuPS8H6vh6p03gxgCe9gvnd1dpLLwI8+95WWOEB155EyGWpKnKARRj6dqcAs5GAZ9Mk+JRL7l
	sCp+Deo0CvLxJlf4kp4TVR3xkXoxWal2r02tCiuMrsbizfHWwihTBQeYvRyRahiOY92/epFu5FP
	kzPoRJUr1H9BXeimXd/iRmX4hS37XRE3KH1j8v1bXkMwxQHZmfg778zDa+YONFw2J3Q==
X-Received: by 2002:a05:600c:4f84:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bbeb8f719amr13567205e9.30.1796362620388;
        Thu, 03 Dec 2026 21:37:00 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm3210045f8f.23.2026.12.03.21.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:36:59 -0800 (PST)
Date: Fri, 4 Dec 2026 08:36:56 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Kunwu Chan <kunwu.chan@gmail.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
	"Paul E. McKenney" <paulmck@kernel.org>
Subject: [paulmckrcu:dev 25/45] kernel/rcu/srcutree.c:1032 __srcu_gp_end()
 warn: mixing irqsave and irq
Message-ID: <20261204044744.g723gsTX-lkp@intel.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

tree:   https://github.com/paulmckrcu/linux dev
head:   bd3077e798e3587ef9aa91c6d8122ca2f0e08064
commit: 27d78ee5235ad852ea1dd497ba01b5884d76d405 [25/45] srcu: Move callback mutex acquisition to the GP end wrapper
config: s390-randconfig-2200-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204044744.g723gsTX-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261204044744.g723gsTX-lkp@intel.com/

smatch warnings:
kernel/rcu/srcutree.c:1032 __srcu_gp_end() warn: mixing irqsave and irq

vim +1032 kernel/rcu/srcutree.c

27d78ee5235ad8 Kunwu Chan       2026-12-02   986  static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
da915ad5cf25b5 Paul E. McKenney 2017-04-05   987  {
4f2bfd9494a072 Neeraj Upadhyay  2022-07-01   988  	unsigned long cbdelay = 1;
da915ad5cf25b5 Paul E. McKenney 2017-04-05   989  	bool cbs;
8ddbd8832d2546 Ildar Ismagilov  2018-01-31   990  	bool last_lvl;
c350c008297643 Paul E. McKenney 2017-05-03   991  	int cpu;
13fbbaefb0ac4e Kunwu Chan       2026-09-14   992  	unsigned long flags;
da915ad5cf25b5 Paul E. McKenney 2017-04-05   993  	unsigned long gpseq;
da915ad5cf25b5 Paul E. McKenney 2017-04-05   994  	int idx;
c7e88067c1ae89 Paul E. McKenney 2017-04-18   995  	unsigned long mask;
c350c008297643 Paul E. McKenney 2017-05-03   996  	struct srcu_data *sdp;
cbdc98e93efa7b Paul E. McKenney 2022-01-26   997  	unsigned long sgsne;
da915ad5cf25b5 Paul E. McKenney 2017-04-05   998  	struct srcu_node *snp;
e2f638365dd628 Paul E. McKenney 2022-01-24   999  	int ss_state;
6c366522e10f2b Paul E. McKenney 2023-03-18  1000  	struct srcu_usage *sup = ssp->srcu_sup;
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1001  
27d78ee5235ad8 Kunwu Chan       2026-12-02  1002  	if (!is_atomic) {
27d78ee5235ad8 Kunwu Chan       2026-12-02  1003  		lockdep_assert_held(&sup->srcu_gp_mutex);
27d78ee5235ad8 Kunwu Chan       2026-12-02  1004  		lockdep_assert_held(&sup->srcu_cb_mutex);
27d78ee5235ad8 Kunwu Chan       2026-12-02  1005  	}
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1006  
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1007  	/* End the current grace period. */
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1008  	raw_spin_lock_irqsave_rcu_node(sup, flags);

irqsave here

6c366522e10f2b Paul E. McKenney 2023-03-18  1009  	idx = rcu_seq_state(sup->srcu_gp_seq);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1010  	WARN_ON_ONCE(idx != SRCU_STATE_SCAN2);
e3d67186776286 Paul E. McKenney 2024-10-15  1011  	if (srcu_gp_is_expedited(ssp))
4f2bfd9494a072 Neeraj Upadhyay  2022-07-01  1012  		cbdelay = 0;
4f2bfd9494a072 Neeraj Upadhyay  2022-07-01  1013  
6c366522e10f2b Paul E. McKenney 2023-03-18  1014  	WRITE_ONCE(sup->srcu_last_gp_end, ktime_get_mono_fast_ns());
6c366522e10f2b Paul E. McKenney 2023-03-18  1015  	rcu_seq_end(&sup->srcu_gp_seq);
6c366522e10f2b Paul E. McKenney 2023-03-18  1016  	gpseq = rcu_seq_current(&sup->srcu_gp_seq);
6c366522e10f2b Paul E. McKenney 2023-03-18  1017  	if (ULONG_CMP_LT(sup->srcu_gp_seq_needed_exp, gpseq))
6c366522e10f2b Paul E. McKenney 2023-03-18  1018  		WRITE_ONCE(sup->srcu_gp_seq_needed_exp, gpseq);
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1019  	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
60df507b60919b Paul E. McKenney 2026-08-18  1020  	if (!is_atomic)
6c366522e10f2b Paul E. McKenney 2023-03-18  1021  		mutex_unlock(&sup->srcu_gp_mutex);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1022  	/* A new grace period can start at this point.  But only one. */
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1023  
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1024  	/* Initiate callback invocation as needed. */
6c366522e10f2b Paul E. McKenney 2023-03-18  1025  	ss_state = smp_load_acquire(&sup->srcu_size_state);
41f899f18d0e1f Kunwu Chan       2026-09-07  1026  	if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
7f24626d6dd844 Pingfan Liu      2022-10-31  1027  		srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
7f24626d6dd844 Pingfan Liu      2022-10-31  1028  					cbdelay);
41f899f18d0e1f Kunwu Chan       2026-09-07  1029  	} else if (!is_atomic) {
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1030  		idx = rcu_seq_ctr(gpseq) % ARRAY_SIZE(snp->srcu_have_cbs);
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1031  		srcu_for_each_node_breadth_first(ssp, snp) {
175b45ed343a9c Paul E. McKenney 2026-03-14 @1032  			raw_spin_lock_irq_rcu_node(snp);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1033  			cbs = false;
6c366522e10f2b Paul E. McKenney 2023-03-18  1034  			last_lvl = snp >= sup->level[rcu_num_lvls - 1];
8ddbd8832d2546 Ildar Ismagilov  2018-01-31  1035  			if (last_lvl)
c69a00a12e26cf Paul E. McKenney 2022-01-25  1036  				cbs = ss_state < SRCU_SIZE_BIG || snp->srcu_have_cbs[idx] == gpseq;
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1037  			snp->srcu_have_cbs[idx] = gpseq;
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1038  			rcu_seq_set_state(&snp->srcu_have_cbs[idx], 1);
cbdc98e93efa7b Paul E. McKenney 2022-01-26  1039  			sgsne = snp->srcu_gp_seq_needed_exp;
cbdc98e93efa7b Paul E. McKenney 2022-01-26  1040  			if (srcu_invl_snp_seq(sgsne) || ULONG_CMP_LT(sgsne, gpseq))
7ff8b4502bc0f5 Paul E. McKenney 2019-12-22  1041  				WRITE_ONCE(snp->srcu_gp_seq_needed_exp, gpseq);
c69a00a12e26cf Paul E. McKenney 2022-01-25  1042  			if (ss_state < SRCU_SIZE_BIG)
c69a00a12e26cf Paul E. McKenney 2022-01-25  1043  				mask = ~0;
c69a00a12e26cf Paul E. McKenney 2022-01-25  1044  			else
c7e88067c1ae89 Paul E. McKenney 2017-04-18  1045  				mask = snp->srcu_data_have_cbs[idx];
c7e88067c1ae89 Paul E. McKenney 2017-04-18  1046  			snp->srcu_data_have_cbs[idx] = 0;
175b45ed343a9c Paul E. McKenney 2026-03-14  1047  			raw_spin_unlock_irq_rcu_node(snp);

Enabled unconditionally here.  Should this be irqrestore or should
the other callers change?

a3883df3935e10 Paul E. McKenney 2017-05-09  1048  			if (cbs)
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1049  				srcu_schedule_cbs_snp(ssp, snp, mask, cbdelay);
994f706872e6ce Paul E. McKenney 2022-01-24  1050  		}
994f706872e6ce Paul E. McKenney 2022-01-24  1051  	}
c350c008297643 Paul E. McKenney 2017-05-03  1052  
c350c008297643 Paul E. McKenney 2017-05-03  1053  	/* Occasionally prevent srcu_data counter wrap. */
994f706872e6ce Paul E. McKenney 2022-01-24  1054  	if (!(gpseq & counter_wrap_check))
994f706872e6ce Paul E. McKenney 2022-01-24  1055  		for_each_possible_cpu(cpu) {
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1056  			sdp = per_cpu_ptr(ssp->sda, cpu);
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1057  			raw_spin_lock_irqsave_rcu_node(sdp, flags);
994f706872e6ce Paul E. McKenney 2022-01-24  1058  			if (ULONG_CMP_GE(gpseq, sdp->srcu_gp_seq_needed + 100))
c350c008297643 Paul E. McKenney 2017-05-03  1059  				sdp->srcu_gp_seq_needed = gpseq;
994f706872e6ce Paul E. McKenney 2022-01-24  1060  			if (ULONG_CMP_GE(gpseq, sdp->srcu_gp_seq_needed_exp + 100))
a35d13ec368661 Ildar Ismagilov  2018-01-31  1061  				sdp->srcu_gp_seq_needed_exp = gpseq;
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1062  			raw_spin_unlock_irqrestore_rcu_node(sdp, flags);
c350c008297643 Paul E. McKenney 2017-05-03  1063  		}
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1064  
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1065  	/* Callback initiation done, allow grace periods after next. */
60df507b60919b Paul E. McKenney 2026-08-18  1066  	if (!is_atomic)
6c366522e10f2b Paul E. McKenney 2023-03-18  1067  		mutex_unlock(&sup->srcu_cb_mutex);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1068  
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1069  	/* Start a new grace period if needed. */
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1070  	raw_spin_lock_irqsave_rcu_node(sup, flags);
6c366522e10f2b Paul E. McKenney 2023-03-18  1071  	gpseq = rcu_seq_current(&sup->srcu_gp_seq);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1072  	if (!rcu_seq_state(gpseq) &&
6c366522e10f2b Paul E. McKenney 2023-03-18  1073  	    ULONG_CMP_LT(gpseq, sup->srcu_gp_seq_needed)) {
60df507b60919b Paul E. McKenney 2026-08-18  1074  		WARN_ON_ONCE(ssp->srcu_reader_flavor & SRCU_READ_FLAVOR_ATOMIC);
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1075  		srcu_gp_start(ssp);
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1076  		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1077  		srcu_reschedule(ssp, 0);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1078  	} else {
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1079  		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1080  	}
e2f638365dd628 Paul E. McKenney 2022-01-24  1081  
378ee30c813edf Kunwu Chan       2026-09-11  1082  	/* Transition to big if needed, but never for atomic SRCU. */
378ee30c813edf Kunwu Chan       2026-09-11  1083  	if (ssp->srcu_reader_flavor == SRCU_READ_FLAVOR_ATOMIC && ss_state != SRCU_SIZE_SMALL) {
378ee30c813edf Kunwu Chan       2026-09-11  1084  		WARN_ON_ONCE(1);
378ee30c813edf Kunwu Chan       2026-09-11  1085  	} else if (ss_state != SRCU_SIZE_SMALL && ss_state != SRCU_SIZE_BIG) {
e2f638365dd628 Paul E. McKenney 2022-01-24  1086  		if (ss_state == SRCU_SIZE_ALLOC)
c69a00a12e26cf Paul E. McKenney 2022-01-25  1087  			init_srcu_struct_nodes(ssp, GFP_KERNEL);
e2f638365dd628 Paul E. McKenney 2022-01-24  1088  		else
6c366522e10f2b Paul E. McKenney 2023-03-18  1089  			smp_store_release(&sup->srcu_size_state, ss_state + 1);
e2f638365dd628 Paul E. McKenney 2022-01-24  1090  	}
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1091  }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

