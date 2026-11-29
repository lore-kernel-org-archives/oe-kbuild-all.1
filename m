Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995748;
	b=eAfhFpTcIg4T1qnGyeFaUwS0CM3hxBAIFavZ38zD73BSgamnAGbcKcDXTmE3CI4ZXVWS
	 Ewx1R+iQy5x+GwFM5R37jaoRPr+Ou9/YHob68jex0R6GBdPgokjxWnuZUBQ6paMueKGP0
	 KVhabA/tgRPg7qO0blvSszxJskD4geSp/0uk8ygRdEHniJaFXLqP0/DQLP+JCOdRYuNrx
	 cxdjhhIPIbKM6ykctYoVtZg3tvxXG12BEF5ZMJg8102r2omXTwHJ+ZHLUAIgSEIqtoC0P
	 0Yyn8Z+Bb/cWzOejfY+LiC/88Woau33NzWExQdm9ksDGlrvJpfHVfYBjXUhGw7TQHNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2Til04peOjmWa4GA0bMLoxw9E0qwLsgF5lTI1fwNOdc=;
	b=Mp5EkAMj+tezVWBVVUf8Ew+yF4O6Ncorkv6griEP2nUD0K/qEOZVSYa1oijQr+QNVXO7
	 WlSvePpjYoHT+ZNl2q3iCaHWRezQf/VrV8zY1toT7f1XsdFE13SyLq128ycoPdvpuDxqQ
	 xN4fJNCKE/xE0T4qOknBrOjqf8sdOkgmbSFHUjlDAlP4sLe/aDVxxYQrghX912eqfKDq/
	 V6B/bpomQpJizs33WbgVhSEMyVT6Tb26cIh8HS4EBGhrfFR/1xjeahtms63pjbdq0V39O
	 aNn7zELiBDTl/TnHWkJIT7Gb57+DL9B/0xlyt32wxksfkuDifj/BMQ6u7bQ28qYQYkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O2CEKVzq;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F022606A325
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 23:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F022606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O2CEKVzq
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so88855225e9.2
        for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 15:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1795995745; x=1796600545; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2Til04peOjmWa4GA0bMLoxw9E0qwLsgF5lTI1fwNOdc=;
        b=O2CEKVzqu9cd9paKq0CaZHZIt5h9s2at5MOp0rhY1ddlamds4jsZp8aCr6o/v9exyP
         M5m3k5+FnlwvK+Dy3T0hkqi4d4AI3XQRfLU9wIJf3iv4n0ejFr+O8ETdlG8zCBu1UVG0
         rNps7OEkIw1WfJm3kz/dg8pJzhzXyTfK6TgQ0lYfm/wlMTI167dTLpULn5ZXa78QYPo5
         H4Zsxpr01JOWbKawt3LpUjM393phg/M4wLaO60C3WTB8LMffwYWwmF8b0fc7G6OWGQD9
         Df3B4c2oVnPNCoUiEiXDeaYlyjn85aCjnlV3FwVLgZIM+XhhD/xgbK8MtsHCq7dbHCbi
         dUEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995745; x=1796600545;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Til04peOjmWa4GA0bMLoxw9E0qwLsgF5lTI1fwNOdc=;
        b=Az0Y0dRUbpI84pgKEUK+Hsgfta9ANTIf2gaZ6NiawqE4El25TiTBETEa8yrNz+3/Ji
         xQ65laD9+FYKL1X1qwgDkMeMJR5sI9YuLJCLpHf1+cIfk/RfcE/yTsa2Nt679dzo7Sng
         weO8YRgyiO+tYQjwlnW72lzUNg4SQdR93LiMYgVYQFu9lQ74eAzszPvViPMkQxR8RbXx
         XcY8v6y8qwz1jfOK994MfnUfuj78gn9iZfBuxIpNQE6OF7KQhj/HRyFsYF0pp/fItvwD
         nIzQ3EaxlacgYUJJCVSFSsUpR2JCCxkxuHPp9Q2V+KtY2VqWqXRFgUASr7aXXXc3Cs5R
         O9Eg==
X-Forwarded-Encrypted: i=1; AL+hErH0a+ldo0BuKrXx50Lt7J2Ipw6VaRwcj/oU71a5kcpv+FIuxcMcMc5/Rb60cVw6jftEeXBeaPKR3IfHT5vJ@lists.linux.dev
X-Gm-Message-State: APuU4Z/EDcwB1/S1UYEiNJNPbzUOlxpuXb7/zWAO9oXMtxYv5ZCoPj65
	XRUeI4YXzlS/HxwXRmCTrhrO6fI4uqrVbFoPDxle90yizvawxziMGN32cvDgQ6OI3gEos9aJcMI
	12zBq
X-Gm-Gg: AZFdTZdtoaQAIC8FjCsfpkg080eIcQ+gtNnpExhFzHKH1xQd8Sr2rc7SOgWjxIswpOj
	U3qa7L5ybMAB9d4GrdgDQf6pbj9LkQr7f3RF74oPx7Lvd62ochyqnxCFS2ISO0AKidKG81UKKvk
	XKfkUgbjzkYwSD8DAXU1YlgXK4qX7neOp53DMgPhCGKe6KfekL+hF+gJw6JJo8rYACMnZGsGJmE
	dHt5riyOi6UjvqQYG8Nl7XaAroBd+ffwwfg21kfpyvhmOl/vAfrtW+JpgX6PWW3C02C6DyBNn8j
	NZ0/1oMPRFoyZ+QS75FRypViqaU0DHnfL+u4NQvq047bGaxtHWSRyRGJrjrISN1gwGmtk+c2whY
	4rgxboQMShjlSQdS72SPcLVvOFrn80R4/gwJbjEqzq6Icgm3vlKa/s6tOD6iJYmIWAZUes9LokV
	nZzhcEjHsySfHZMRYYJhQaqQUgt91xpQHe9KRl6cwxCFdnhG+Yqth1da16Aj1JQmfxhXfk3bdVt
	A9+8e8msN+HoyLHHdCp/+Nu86b92b3Tzs/D6P78exNuntvrfpgr7f6He7WZ7DUYkEncF+TxnPj9
	X7mEvlTujMk3X7e4gZ0XTTThf5FO2uIdpAtGOWdwxNxuffSVFj24m+Xctm7GyMNPsyi9QlZ+QUC
	enhcHxs/TFlbwzd1THrIMahU2h6sAyw==
X-Received: by 2002:a05:600c:37c9:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bb888251b4mr560645965e9.32.1795995745030;
        Sun, 29 Nov 2026 15:42:25 -0800 (PST)
Received: from aerith (host109-153-232-219.range109-153.btcentralplus.com. [109.153.232.219])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm61150208f8f.42.2026.11.29.15.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:42:23 -0800 (PST)
Date: Sun, 29 Nov 2026 23:42:18 +0000
From: Qais Yousef <qyousef@layalina.io>
To: kernel test robot <lkp@intel.com>
Cc: Ingo Molnar <mingo@kernel.org>, 
	Vincent Guittot <vincent.guittot@linaro.org>, llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev, 
	Christian Loehle <christian.loehle@arm.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, John Stultz <jstultz@google.com>, linux-kernel@vger.kernel.org, 
	Kayra Cizmeci <kayracizmeci@gmail.com>, Wei Wang <wvw@google.com>
Subject: Re: [PATCH v9 3/3] sched/uclamp: Fix race condition leading to
 imbalanced uclamp_rq
Message-ID: <awy2AZTSruULXO-e@aerith>
References: <20261129184052.15594-4-qyousef@layalina.io>
 <20261130065142.jL2yjqPL-lkp@intel.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130065142.jL2yjqPL-lkp@intel.com>

On 11/30/26 07:03, kernel test robot wrote:
> Hi Qais,
> 
> kernel test robot noticed the following build warnings:
> 
> [auto build test WARNING on tip/sched/core]
> [also build test WARNING on tip/master peterz-queue/sched/core linus/master v7.4-rc4 next-20261127]
> [cannot apply to tip/auto-latest]
> [If your patch is applied to the wrong git tree, kindly drop us a note.
> And when submitting patch, we suggest to use '--base' as documented in
> https://git-scm.com/docs/git-format-patch#_base_tree_information]
> 
> url:    https://github.com/intel-lab-lkp/linux/commits/Qais-Yousef/sched-uclamp-Use-wrappers-instead-of-open-coding-UCLAMP_FLAG_IDLE/20261129-184050
> base:   tip/sched/core
> patch link:    https://lore.kernel.org/r/20261129184052.15594-4-qyousef%40layalina.io
> patch subject: [PATCH v9 3/3] sched/uclamp: Fix race condition leading to imbalanced uclamp_rq
> config: s390-allnoconfig (https://download.01.org/0day-ci/archive/20261130/20261130065142.jL2yjqPL-lkp@intel.com/config)
> compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 04597ff5c4eda9d66da39a536aa26a7bab2fb2dd)
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130065142.jL2yjqPL-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261130065142.jL2yjqPL-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>):
> 
> >> kernel/sched/fair.c:7948:6: warning: no previous prototype for function 'task_is_throttled' [-Wmissing-prototypes]
>     7948 | bool task_is_throttled(struct task_struct *p) { return false; }
>          |      ^
>    kernel/sched/fair.c:7948:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
>     7948 | bool task_is_throttled(struct task_struct *p) { return false; }
>          | ^
>          | static 
>    1 warning generated.
> 

This was also caught by Sashiko. Below should fix it.

--->8---

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 479707e252317..ca1c3e2fce9ae 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -7945,7 +7945,6 @@ static void check_enqueue_throttle(struct cfs_rq *cfs_rq) {}
 static inline void sync_throttle(struct task_group *tg, int cpu) {}
 static __always_inline void return_cfs_rq_runtime(struct cfs_rq *cfs_rq) {}
 static void task_throttle_setup_work(struct task_struct *p) {}
-bool task_is_throttled(struct task_struct *p) { return false; }
 static void dequeue_throttled_task(struct task_struct *p, int flags) {}
 static bool enqueue_throttled_task(struct task_struct *p) { return false; }
 static void record_throttle_clock(struct cfs_rq *cfs_rq) {}
@@ -7987,6 +7986,11 @@ bool cfs_task_bw_constrained(struct task_struct *p)
 {
 	return false;
 }
+
+bool task_is_throttled(struct task_struct *p)
+{
+	return false;
+}
 #endif
 #endif /* !CONFIG_CFS_BANDWIDTH */
 
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 40a39f0a2731b..ca2fefb0450e3 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -623,6 +623,7 @@ static inline int sched_group_set_idle(struct task_group *tg, long idle) { retur
 struct cfs_bandwidth { };
 
 static inline bool cfs_task_bw_constrained(struct task_struct *p) { return false; }
+static inline bool task_is_throttled(struct task_struct *p) { return false; }
 
 #endif /* !CONFIG_CGROUP_SCHED */
