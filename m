Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826743;
	b=1fdXewfri6loKgG0kjA2sxmRxELMiyJ5/Fkc12FJtG1I8+iZFqflmzjidkEi5A2F272x
	 wjBuyu+uGR2PGwWpbKCYLl045skX0qbqvsWegBN9J0bU1I7hnY6AwcPNN5ur+m/HHZIja
	 1ToAdI6+8sOET4EJYOCbtfDK3s1dtpdUwrXQQWsAV4OZZyIaL/cGFK/ZkNEN9EkpUwfhM
	 JDXIegRhkiar1L696tO4JKA+04QcsiGrIyZSXUfDa72f/uPiYShqmCvwoL3OdDlGH6s5g
	 sQsBeY/xqtnxfAvAJRzcI0zERkJQKYRM4RTamyRBYkKQYltX/oaix1xHB3IAs4f7QQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Dp29U1j78B59ea53kwz6F984rmJQY/W/wk18o/HzUtw=;
	b=ElVcEs/uzrmVlkXmXhV5lwFhP17awmR44KrdTN1ix459LGA/DPVgljbAqsCfTg2Gbtfw
	 rR63eAMXqxbCLhwaar2AjU5neD27Rb4wnl/X/FscWnYOZp6B2Wz/u6V7378a53luvKHEz
	 8BSXwxUIWFxTW2aecWOiES1n1pHM+wIj2snW+jmK0OTb3zgMD3DZZEVvaOZpEW2v9+xlo
	 jS6kkNtC/Lz0gXWUP6no49YvFqAe4VGZwiVMFhXJwwCmVePPwgdOYiIhSqeKQniQBTNaq
	 eaQCOXtO9nupARunNYQcNJEEWUa4ImwcgFVL21hXjS3wCvUIFKIkvx5pUOWkIa+Vi9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IeZrbVpk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBE1606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 18:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IeZrbVpk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96B4F1F000C4;
	Fri,  1 Jan 2027 18:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798826742;
	bh=Dp29U1j78B59ea53kwz6F984rmJQY/W/wk18o/HzUtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IeZrbVpkoJlcdpaK1dbPFqpcEr8B/vs/DuXh/5QYrb5kKiXfZJWmYscw3vMx7zSbh
	 dXmxKAWSp5FAZaXL/ftf3MvXla13OzDB3XJilqBqjlYLhCkIeSpzOXJ6fq04m7xSfj
	 D7clh5/rVdQsUcicj1Lt8cv+vY/kjQD+L1gN+vgi7ygoobQ17lgQXgLl6n8Qgj4UiJ
	 kFxAum3qQisN+qScIL/rpPUuttZ9Qk8WC+4hvTcCA75Nzeilkv9LOgqt6KvxdCiHYI
	 7BBLIs6f3NsMG8HJcJZdFGq7DNp/G2Lb7FzY49VrJXRcUxnvncB/iUnxoQF6G7KyBF
	 L90wjQmphRqig==
From: SJ Park <sj@kernel.org>
To: kernel test robot <lkp@intel.com>
Cc: SJ Park <sj@kernel.org>,
	oe-kbuild-all@lists.linux.dev
Subject: Re: [sj:damon-hack 235/249] mm/damon/sysfs.c:3204:69: error: 'struct pt_regs' has no member named 'ip'
Date: Fri,  1 Jan 2027 10:05:35 -0800
Message-ID: <20270101180535.65131-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101111128.Xss12Sze-lkp@intel.com>
References: 
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 01 Jan 2027 11:13:23 +0100 kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon-hack
> head:   8f058a6810c28c0cfc08054f93ce4ba8691e60ba
> commit: 1b277040e2f9e4e46ba5a7f0c9a657159f19b0ee [235/249] mm/damon/sysfs: implement cpu cycle sampled access report submission
> config: um-randconfig-2200-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101111128.Xss12Sze-lkp@intel.com/config)
> compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
> smatch: v0.5.0-9187-g5189e3fb
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101111128.Xss12Sze-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20270101111128.Xss12Sze-lkp@intel.com/
> 
> All errors (new ones prefixed by >>):
> 
>    mm/damon/sysfs.c: In function 'damon_report_cpu_cycle_sample_cb':
> >> mm/damon/sysfs.c:3204:69: error: 'struct pt_regs' has no member named 'ip'
>     3204 |         not_copied = copy_from_user_nofault(buf, (void __user *)regs->ip,
>          |                                                                     ^~
> >> mm/damon/sysfs.c:3209:47: error: implicit declaration of function 'any_64bit_mode' [-Wimplicit-function-declaration]
>     3209 |         if (insn_decode(&insn, buf, insn_len, any_64bit_mode(regs) ?
>          |                                               ^~~~~~~~~~~~~~
> 
> 
> vim +3204 mm/damon/sysfs.c
> 
>   3189	
>   3190	#ifdef CONFIG_X86_64
>   3191	static void damon_report_cpu_cycle_sample_cb(struct perf_event *event,
>   3192			struct perf_sample_data *data, struct pt_regs *regs)

Thank you for this report!  I fixed this by guarding for CONFIG_UML, like
below.

-#ifdef CONFIG_X86_64
+#if defined(CONFIG_X86_64) && !defined(CONFIG_UML)



Thanks,
SJ

[...]
