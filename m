Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197030;
	b=loNOmYbxRLNGhr+qLVBYQSCio7XCIYYqa1UuqwWu57+R3E0bhfieWOnWIQEzjHCHN9wa
	 U3FPZapMronRmEy4wYPDNqGmS+42ekHojEqiXKMfxt3n2NPsapqhm3fNRAtfuBYu9si0C
	 efECjfJzkf/YW6fCfNCB/Hkh7wvdvLWZ2kGI8ko6XwGv7Hjvs9eLGfLt/5EV29hkp/FOd
	 3wC9Gr1bEI0CNBu2tBAV5KwXkV5jEQIPKL8THz9TDHhqkdF/V9y+KpzuobrzQlWnBBcd3
	 ePyjRXx1Q29tUDv4ler/OIJUtxBbkYm6LbkgtVClIqd0al/sVW2GHqsmmpe5yiapl4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197030;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=g/3zPUxKgiO4SNpuSb8KL169mNkcup9n+lI3iI96Ebo=;
	b=hjl+zj8uzG0YnZKVX/BJ1TGkup+aJSTwrhp0XvuRxZ8QqWXplvsHABjfQ7dS0V43bBuC
	 b4tX0VLtdE18Cujt6q2UnE2tMzBJscZItzU9KvxYTQKbbwo5DBEBSg0O4esrlduMI+RQi
	 ZsjAk3U42Y9WgWM6utOoLZovFsg2QJ8CSs+8JiNmqcriNKSQhUdJ5xDM0BQRMVHAvqora
	 yB2FgcKTZAW5jYGzOjXEp5U97nKFLOpaP1kuiJ9MWoVf29E7HqjNVq5/Fmz7OMvMwERw1
	 oxdO3xf3G59GR8QeiM0uB8nLCsmSxhtSMNonGxGqdebKvj/Tyj08xaSwqiDvvCm6b0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=S3tvS72C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDEE9606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 21:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=S3tvS72C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DDDB1F00936;
	Sun, 13 Dec 2026 21:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797197030;
	bh=g/3zPUxKgiO4SNpuSb8KL169mNkcup9n+lI3iI96Ebo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=S3tvS72CDTt53qssnmIwQUxZv+v6UIJYTMvqcDFGHRV8/V4/B9N3jCQbx92EZa7uv
	 BHN50bQrxpGtjDJNAxecPTNn2Q9qjMctBtNqgAb7zYJ5aiATSzZ9A0QygcGDKXyG9g
	 VTMX93cWQR+jyEKnTz8lZ7ZfPfe08x0WmekWmYq4=
Date: Sun, 13 Dec 2026 13:23:49 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Linux Memory Management List <linux-mm@kvack.org>
Subject: Re: [mm:for-test 6/7] mm/userfaultfd.c:648:29: warning: variable
 'dst_ptep' is uninitialized when used here
Message-Id: <20261213132349.ab95faeeeaa9dd5100caecab@linux-foundation.org>
In-Reply-To: <20261213214650.Rkq3PdLG-lkp@intel.com>
References: <20261213214650.Rkq3PdLG-lkp@intel.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 21:50:29 +0100 kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git for-test
> head:   68784161be9b7c5c6e1be441163f41ef137c9477
> commit: 5c0e1e8a9b6bdb94774c81baffc50e64a4ebc1f2 [6/7] Merge https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new into for-test
> config: powerpc-randconfig-2200-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213214650.Rkq3PdLG-lkp@intel.com/config)
> compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
> smatch: v0.5.0-9187-g5189e3fb
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213214650.Rkq3PdLG-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261213214650.Rkq3PdLG-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>):
> 
> >> mm/userfaultfd.c:648:29: warning: variable 'dst_ptep' is uninitialized when used here [-Wuninitialized]
>      648 |                 if (pte_is_uffd_wp_marker(dst_ptep))
>          |                                           ^~~~~~~~
>    mm/userfaultfd.c:627:36: note: initialize the variable 'dst_ptep' to silence this warning
>      627 |         pte_t _dst_pte, *dst_pte, dst_ptep;
>          |                                           ^
>          |                                            = 0
>    1 warning generated.

hm, for-test seemed to pick up an intermediate version of that patch.

is OK, I'll disable that series while waiting for reviewers to chew on it.
