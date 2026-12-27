Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798393950;
	b=K1vhaUuxqfR2Xx+eEe58fgbuDS+MgRfs7FhRoceQnpowUyfYJSgtsFXNa9ROT21fXzuB
	 MkapItUe7+qWEngs+QZnMPgacndbHizJWBi+1+f89uVv86eyp//pK8JZNHG5nqFM4pjeL
	 2/Ynt8ma13NPgBwa57xEZiylpThxKx8i9YDh7JsbnWNu/0YNfkSsv5Ws1Cl16nm01Gcgw
	 zSIVgo1kad976cECR8joFDI4E6EvyIL0McHEw6uYMQCA20zkjPSe6acrykqM/m+T0woL7
	 2rYWp50JIe83HduiXsiutgPjamYGb8CH1vGjd6zZicO4bU3H3cyEoH1IZ+RWlKRK5mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mRh0HvD/5OKCUCFfcchJzJT1a4vskASn6zTqlLIt4Lk=;
	b=gDyWnJwnWFe7kEuor6yIlFU0LgvpSdK1noLublno8n4nmO43pzhIYdr6RbrSvB4/323l
	 gH+8lpCL92vVX2rLYU9cCgHa+rSCq35mEI9I4TNs9vrZwHUtlP1eygnpIy4PD8BMb1/Og
	 tC3REoeYjJUJTntMpWfQvrjtWESrFp3Bo+XWOVh9Yb0MGvjT3IFEti0KU7z1Maw9BU9OH
	 OGO4doKR+IAxE+W7K16XT8j2b/MdbFyzSQ1JoraAwY8budYRhGuBYbjPg1Lp/VHI/BVhT
	 HN/9vbGlxvz4Kh94ESpByrqKRGigdYCXgurS3pqDphpKKTScSSrr0v9LzgCPcmOvtrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtc60xOG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DEC606A31A;
	Sun, 27 Dec 2026 17:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtc60xOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7821F000D9;
	Sun, 27 Dec 2026 17:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798393950;
	bh=mRh0HvD/5OKCUCFfcchJzJT1a4vskASn6zTqlLIt4Lk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mtc60xOGZClJnVpD94fuuAtSiMGvNYR8CYSX5YkNI9kXDcUmVt9kr9re8sWMaXhlo
	 9n97dG6PxWXfC5Iaugi/Fz19JjmF7MR8IiWkpr4WlPtTgJ8aXUZxUML+ZRP50SS5Ek
	 5T6SpONz59tBHLkj8LmJ6KUBsEPFRF4yOeSnpt9lSY4qg7owEqvS5FJQal8IGf09em
	 Ou8cXWJOv7T/6qOG2HqSNLkCG7V11doNJPHHb+beqUixSmIa4RTBd2B0cTwvsO8IY8
	 3QyFV5iSrME6tfPsMH8NfjVA8eIu70edmTwvICgjr+DAO9MB+CcPGxjKL1QTXvRFIn
	 dEGT+Im8YQmcQ==
From: SJ Park <sj@kernel.org>
To: kernel test robot <lkp@intel.com>
Cc: SJ Park <sj@kernel.org>,
	oe-kbuild-all@lists.linux.dev,
	linux-doc@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [sj:damon-hack 239/241] htmldocs: Documentation/admin-guide/mm/damon/index.rst:7: WARNING: unknown document: 'mm/damon/index' [ref.doc]
Date: Sun, 27 Dec 2026 09:52:22 -0800
Message-ID: <20261227175223.156903-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227125839.g1S13pLU-lkp@intel.com>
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

On Sun, 27 Dec 2026 13:01:59 +0100 kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon-hack
> head:   3d77c109a9a184c4e0a94c8407243eccf2a391e0
> commit: 5884e8c2ee4bb27cfe66116d3f083d64d895955a [239/241] Docs/admin-guide/mm/damon/index: rename DAMON to Data Attr Mon/Op eNgine
> compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
> docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
> sphinx: sphinx-build 9.2.0
> reproduce: (https://download.01.org/0day-ci/archive/20261227/20261227125839.g1S13pLU-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261227125839.g1S13pLU-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>):
[...]
> >> Documentation/admin-guide/mm/damon/index.rst:7: WARNING: unknown document: 'mm/damon/index' [ref.doc]
[...]
> vim +7 Documentation/admin-guide/mm/damon/index.rst
> 
>      6	
>    > 7	:doc:`DAMON <mm/damon/index>` is a Linux kernel subsystem for automating

Thank you for reporting this.  I fixed it on the tree.


Thanks,
SJ

[...]
