Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797649161;
	b=NCzpOjKArNSOqNpZV1If9EyxqGPAu83u8Qx0AE1jM67l0Vu++dOtVVnEbokamt1LB2pM
	 60uSeNU0cuEvcBVj2WC8eEdbOxvHD2ZzDkAszXDxoOKa4gYmANS9pGjJBg8UD0TF/1jO+
	 ircZAa9m4ujOKZXXVhTLcoFh4ybxYnN6gaHvxJrTJWjkvd71nr4SYVXScyd9k1VzAyNDM
	 P1L5I1Ae0IHwqa1xBPygshJci7cZ5kavvs3YWClDpPi4vYf05DK/6+4KJ8CqbspW31+mB
	 zdadUi+IF9isfXBGLVGdA/Gr5gF7BAclQ0MJzyi8IW0IXBUl2okXB0FgHzBAPlfkWJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649161;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rwZRnfEoi6IkuJSeaY/nx6kHSxmwdoBUiDIPKaB2t0s=;
	b=0ZooGqdo+ZVBBKWwa37ZQuo6/ZEZREJqTiFsSYgHgxaLQC3wULfvynV722J94f1M2Kqi
	 AgTmH8vOW8HYgLV4fAORAKoC0geyDi1IA0XU3u+4Wypxs8pJkdqYPcTChdBYie6uBVyN9
	 cTOIjZoLed4zN1Erh1o8BmnlFaMeoC/ZDWmvMztrMpMMkXg4Lc7jnT/hMEfY04Spq5C+m
	 a7K5CgmtKTUliK4RyHRz1Bh5E1k6NwlOerzBe/ifPVmoVYWbWs7pGFgJ1UulTx46UJ0pV
	 zj0h8rPntn8cM7iY3WvlvZMe41J8lfPhMgJZAX32Huzp+q6PXtTnd6anM+DH0Nzkiqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y7lxetVG;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F83606A32F
	for <oe-kbuild-all@lists.linux.dev>; Sat, 19 Dec 2026 02:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F83606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y7lxetVG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797649161; x=1829185161;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=rwZRnfEoi6IkuJSeaY/nx6kHSxmwdoBUiDIPKaB2t0s=;
  b=Y7lxetVGaGOAv3pVpN5YCH95ShesO7BoRkXTY9Q0zkafjEMk9uzZ1mRY
   Z4VzH69VuTLcZkVa2bzlnFkL9aeJOVMRQ59fuUmsROlk/Gsz2SRteNYAz
   T7MK4PugfRXnLerKu9MfHk6AJvRFfg5Ez4MfDxdzUc62MAwH++4j2czro
   eryEQZvGvnma4H+6Lskr9Nma+knI+lVzNwXa/xEgqh6zabCGLe68b5PXk
   ml4wogmkBCjMvu56iTEyIR16Cs1RTzPxZLbD9QJLFoFaAv9dinAK1WzQI
   UmhY0G9CrDIxZClv2SLRwGl/P84ScjSdQ4Gvdx5eL5nrGRMBaSMTov0HG
   A==;
X-CSE-ConnectionGUID: TPzjaB8ZS7GAe3x0FCHr1w==
X-CSE-MsgGUID: eTRv3MXySwemwYGWWXp9dg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6832883"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6832883"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 18:59:21 -0800
X-CSE-ConnectionGUID: ILdxz4T6RP+A973sAgyogg==
X-CSE-MsgGUID: K3sCxlDqQU+xUlL02o9f0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18311083"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 18 Dec 2026 18:59:16 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xekfA-000000004p7-3HBY;
	Sat, 19 Dec 2026 02:59:12 +0000
Date: Sat, 19 Dec 2026 03:58:30 +0100
From: kernel test robot <lkp@intel.com>
To: Albert Esteve <aesteve@redhat.com>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Igor Korotin <igor.korotin@linux.dev>
Cc: oe-kbuild-all@lists.linux.dev, rust-for-linux@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org, Albert Esteve <aesteve@redhat.com>,
	mripard@kernel.org, luca.ceresoli@bootlin.com
Subject: Re: [PATCH 1/7] rust: of: add Node type
Message-ID: <20261219035136.u0HmtsJ7-lkp@intel.com>
References: <20261216-drm_bridge_bindings-v1-1-6d6239c260c0@redhat.com>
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
In-Reply-To: <20261216-drm_bridge_bindings-v1-1-6d6239c260c0@redhat.com>

Hi Albert,

kernel test robot noticed the following build warnings:

[auto build test WARNING on d74658b96e25068f71203c4be3d2c2c827f8b10c]

url:    https://github.com/intel-lab-lkp/linux/commits/Albert-Esteve/rust-of-add-Node-type/20261216-094419
base:   d74658b96e25068f71203c4be3d2c2c827f8b10c
patch link:    https://lore.kernel.org/r/20261216-drm_bridge_bindings-v1-1-6d6239c260c0%40redhat.com
patch subject: [PATCH 1/7] rust: of: add Node type
config: x86_64-rhel-9.4-rust (https://download.01.org/0day-ci/archive/20261219/20261219035136.u0HmtsJ7-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219035136.u0HmtsJ7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219035136.u0HmtsJ7-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> warning: `as` casting between raw pointers while changing only its constness
   --> rust/kernel/of.rs:84:9
   |
   84 |         self.0.get() as _
   |         ^^^^^^^^^^^^^^^^^ help: try `pointer::cast_const`, a safer alternative: `self.0.get().cast_const()`
   |
   = help: for further information visit https://rust-lang.github.io/rust-clippy/rust-1.96.0/index.html#ptr_cast_constness
   = note: requested on the command line with `-W clippy::ptr-cast-constness`

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
