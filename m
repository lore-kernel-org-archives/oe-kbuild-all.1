Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583885;
	b=b1WLaQGRXkSXQ+o/RlZSCV1Y16lVvaAxaIzDmJTQgfTGbqwrezXGhPdyBEVueNX7AaIg
	 quMEim9eOmC2tEFT6ZhK9ybol1bwZkO2qi0SP+n1lGalylaJD0XPPz5dYHWGivOGNhu+U
	 pPeQcgIaxScxmKW1TocYn5bmMRQ60yhtz7B45VNIBOd3+GvQNEzNS9LJmkEHhjDMLRJqr
	 ihMUZnQOpz55ELELwAqLdOEtT2f7xmzrAG5eWfVy0CuEJBEjhXsPl1MDUdg/lRXWVCh86
	 /YsK0HScFDH7Pyif+VoEqv7AcFV1s2tJrY6rH755I8FpL/LauIj9bAlDY2csleJOOKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583885;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kbk2XiRW7/aQTsxQx33RqGCSY5MxB1oEwtvgxeEvqB8=;
	b=veIy7PeJwTlro1DU9OmG8n7elgyiao9Ztw2T39kl97Fq0N3+3lID19IXq3MWdo1eWGHq
	 zTpxCpo3kzpNkYB8RkBrSwsfc8fwL8/KgdbscwabFkSuLEhwOQ50C/vB3XCmaqHuoC5u9
	 Je4JIHJlsxtiCQtgL8fLn3h+9CbWmztsj++pKFY6PL6LYUD9rVJpAJHFt1jHa/VJHq5XU
	 bbrMWHyd8Wwz7rm4A9XVPidByKKK9iwVVh4/i+KSrgLvhf0Fkq0j1YU7bEYivL2dkn9jw
	 1W++cTgB51pAf6RcyLePqAnydpqaalTVcySQEzDB/2s6GGOKWHHOwfH2s22Ds9G6Qcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYLSOd49;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D714606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 19:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYLSOd49
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D103B1F0093B;
	Sun,  6 Dec 2026 19:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583884;
	bh=kbk2XiRW7/aQTsxQx33RqGCSY5MxB1oEwtvgxeEvqB8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OYLSOd49UQUaR27j9V74+onxGcw2RLNvcvfBsAnMSxa2zYWPdGev3lBk65yIZ99j9
	 pNnzZPwHSSfMr7Jk6Hv9zvaQ560Y2MRrIpJYHy5y1xiYqg4jzmmFnD3iL5omI2tCpi
	 A+S4BLoGFDEc35zRKmY7/g/7fxETSdkfYqvzc0otQ/sjb77FbCc467TmbWnbsId1dt
	 WatdvINaq8unZQrP+CVt+c2CYSodJZb+3M3BFVw+h79RhkkD2Z94kwP7rUbqLjxST3
	 S/w7wdmT8egCtWGPKLLOoA3DGjbGBJbL3HG+WttvyVd1h7IlObxlrHRSDXyOF3eskX
	 KdmZ0jlQPQ7fw==
From: SJ Park <sj@kernel.org>
To: kernel test robot <lkp@intel.com>
Cc: SJ Park <sj@kernel.org>,
	oe-kbuild-all@lists.linux.dev
Subject: Re: [sj:damon/next 115/122] mm/damon/paddr.c:424:3: warning: variable 'applied' is uninitialized when used here
Date: Sun,  6 Dec 2026 11:04:37 -0800
Message-ID: <20261206190438.87318-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206101720.oJArUdtx-lkp@intel.com>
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

On Sun, 06 Dec 2026 12:29:55 +0100 kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon/next
> head:   2c3434c082e44500925916cca03e0abd978bae77
> commit: 1707d6b8e0c6f68339bad90ddecbda9c9fa0e77e [115/122] mm/damon/paddr: use damos_pa_walk_folio() in damon_pa_de_activate()
> config: sparc64-randconfig-2200-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206101720.oJArUdtx-lkp@intel.com/config)
> compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
> smatch: v0.5.0-9187-g5189e3fb
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206101720.oJArUdtx-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261206101720.oJArUdtx-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>):
> 
> >> mm/damon/paddr.c:424:3: warning: variable 'applied' is uninitialized when used here [-Wuninitialized]
>      424 |         *applied += folio_nr_pages(folio);
>          |          ^~~~~~~
>    mm/damon/paddr.c:410:22: note: initialize the variable 'applied' to silence this warning
>      410 |         phys_addr_t *applied;
>          |                             ^
>          |                              = NULL

Thank you for this report!  I added a fix to damon/next tree.


Thanks,
SJ

[...]
