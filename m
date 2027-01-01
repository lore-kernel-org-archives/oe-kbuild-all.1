Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798777778;
	b=sAM7HGupenkKyLP1W31d0vijkOMal9EGCKhTlKHxQMlec0BDA6T7JvZqHSCNoeY9DVvL
	 z8hnX+D8YKlWN0g1oB0ZbISZc0OxB8BOJn0qaQAfEJxhpB7WJXaSVNpmsTkArdp+SLzSW
	 A0of5pFnpUgrlAeB+W+lyokJjvShwvIBXtx03valPbiO7RZKbYswjZvUFa4FkCSdbNalY
	 rrN8OhNvQzscsEOl0SMQWdcXTK4qYV6Z3milxFNhnOjfCvK35sIrBoip0sG4dwoNUuuos
	 oEkY5XxJgHiOrqiB/l68FJ9FW6GboGyJtAVxEiQtt5wJXRYkepzEh3l3kn/J9FFGf+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798777778;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qNJUkbETiVjOivUaP/rfeZjDssPttMUCYujp+a/kypc=;
	b=UdHjcrf+rDn44TFqn20ph5UPlnQEm5onV4vdD7eosXOU04X1SEyGOCaZvXkGY/aQJA18
	 N/8MlZy5UIYdFJNJiuqy7DewsGRkjjH+AAdk3pR9Oe7h1fCYPnFwfHrRadx0toeGOhioO
	 86TBt+PO88TYGvqKt3MOCGvPE+hJjMs+pBdx5UP76kTVyr87EkLITWKJDWSYiGV9hy2Xw
	 Wr1uyHT4uuypLKYyTChxTNyQOOXogQe/uuPUFh7mYTST9b0HYOnbX9c9aUNUxQ8Pju9XF
	 jGx3Z8sFmVeE7Tmjlm26FOcIno2edEXkFdaHVYK+uhTh57wswZC48QUr5SmjFjudN4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bdFPxnkY;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B527E606A683
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 04:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B527E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bdFPxnkY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798777778; x=1830313778;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=qNJUkbETiVjOivUaP/rfeZjDssPttMUCYujp+a/kypc=;
  b=bdFPxnkYKPm+G8QYFLdz4DXYLjX1JdRdga21VgCS4/3VKxUgdlhpChPw
   L3DJBe8CyZf4QFuqMngBz1P7UipDg0oh7rwQB1GiTMMxHxF7rOf1YpbZv
   /uDEN/vbUGeP6T9pHSSJ1JelSUL8JWYEJnlxIpAN25tADhqv70dtkSgkO
   9gp/uhnKarOxu/FwPXmxZGkNZCqiEf9fjIf1XJ03KbRJ47Q85MA+2z2Lu
   AfTQka30AsccPLWeYLawcuzfduaCifv/wLqRVEyU0zujGOGTr9PrG08je
   HGQ5k12UP5cN0xGG6V9jtes6nVng5Q7WiDksCJwcZG6hrbc8ggxJYpwRE
   g==;
X-CSE-ConnectionGUID: CdpA/4BQSJ+SUgxlfZgm1A==
X-CSE-MsgGUID: dYKEHzfKSXaD9oFLrPIWFA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7631600"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7631600"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 20:29:37 -0800
X-CSE-ConnectionGUID: hcly0fw+Q8qCMXyF1w8Z8g==
X-CSE-MsgGUID: NaFTgbKkQEiB5z6ZVMXA4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="20858436"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 31 Dec 2026 20:29:35 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjUGi-000000000nn-1O4l;
	Fri, 01 Jan 2027 04:29:32 +0000
Date: Fri, 1 Jan 2027 05:29:29 +0100
From: kernel test robot <lkp@intel.com>
To: Yuansheng Yang <0xbeac@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: oe-kbuild-all@lists.linux.dev, netdev@vger.kernel.org,
	Corentin Labbe <clabbe.montjoie@gmail.com>,
	linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] crypto: atmel - quiesce hardware and free IRQ on
 remove and probe error
Message-ID: <20270101052838.stZWbflG-lkp@intel.com>
References: <20261231073653.2236148-1-0xbeac@gmail.com>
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
In-Reply-To: <20261231073653.2236148-1-0xbeac@gmail.com>

Hi Yuansheng,

kernel test robot noticed the following build warnings:

[auto build test WARNING on f69035c81d74357401522b7e4275fa6d7f482a85]

url:    https://github.com/intel-lab-lkp/linux/commits/Yuansheng-Yang/crypto-atmel-quiesce-hardware-and-free-IRQ-on-remove-and-probe-error/20261231-153653
base:   f69035c81d74357401522b7e4275fa6d7f482a85
patch link:    https://lore.kernel.org/r/20261231073653.2236148-1-0xbeac%40gmail.com
patch subject: [PATCH v3] crypto: atmel - quiesce hardware and free IRQ on remove and probe error
config: hexagon-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101052838.stZWbflG-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101052838.stZWbflG-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/crypto/atmel-aes.c:429:1-20: atmel_aes_is_quiesced() asserts &dd->lock is held but lacks __must_hold(&dd->lock) or __must_hold_shared(&dd->lock)
--
>> drivers/crypto/atmel-sha.c:290:1-20: atmel_sha_is_quiesced() asserts &dd->lock is held but lacks __must_hold(&dd->lock) or __must_hold_shared(&dd->lock)

vim +429 drivers/crypto/atmel-aes.c

   426	
   427	static bool atmel_aes_is_quiesced(struct atmel_aes_dev *dd)
   428	{
 > 429		lockdep_assert_held(&dd->lock);
   430	
   431		return dd->stopping && !dd->active &&
   432		       !(dd->flags & AES_FLAGS_BUSY) &&
   433		       !crypto_queue_len(&dd->queue);
   434	}
   435	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
