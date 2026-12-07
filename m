Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631966;
	b=QZ5rMZhhWNxnjfWrzptrYy2pOH8H304k+ekPJ5hSCY7esI4i6NlqA0Z2ld5smVjjtwRV
	 T5v6zzNwj3ddnfrJO6HaPaDfhqmuevkThEf4uG9QabmGCuWGd7u6LsHebuJurO5b+43lI
	 03CVwc9z1BAhg1FgeleZtbQZL1EiIp5W+l9SvaIpKDPY4mhrwE1XRVpOAN/gMQqbqiy8k
	 Q/URrvbvhx1kTiSWyVDmv11ajhw0Hr5STYzZ6KqLGj5DnOkf5mvsgv9weBImP6taHKTl0
	 ziVlwn3reiOruUsPtAQfmSC6/0A8aT3rl4Gb0VUqQ4UfUPeWVxTjAXX3op4n8d+wSgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631966;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=p7ISa3OaASO6vJJTuEA9Q1zVyJ+5kDeaZNdvfXYT5eU=;
	b=vHuPxnKwyZxcpA85EVUrgkFZrjBsE1aLTa67hMqri4RGgwC5C6HQ/6QB4yWfwgc3IM9T
	 /uHXbbZxVLsiFq4qj7wiTkXl84LCGmgxRUcQh0IR9SS4YRwpfZu+NO2IGgRPQttN8U+sq
	 2vTc8IexUS/UzQY6ul1AyfsPhtvjSF/2bEa0cNM4t29hiGqgWoit0lGjv4b+JRUGeTsSq
	 m57xaz1IIVaKo+3OEGFB1/I4OO46s84xKEMbCDLnpAbH0NDtanvc0mIGjfRQ7AYttsQeI
	 YERuSwtc/nxMT53fmfhcpLTPT6rjOAR3l0RdU72pQxYrjZm4T/lpY/maEfQA8ASurkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SlIYfWgP;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5941606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon,  7 Dec 2026 08:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5941606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SlIYfWgP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796631965; x=1828167965;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9ZfgacnhN7EbEJDuAmph5fXpAzb0bq1suMFfIuyVcsY=;
  b=SlIYfWgP6mKe6xftXVFViTFQcqKX6ERj7kHAwRpVWSQKyLR5YGXwzfRR
   2Soi1zFmEVUkP19ln1pNAyIk/5dNfKEftBy7F2Jd9duZtKJMDTs6uKFGf
   DrK/UGh1t5F7x7g9Fjmc0rO2jPiZ3f78ElpjlXY2gsw/nsNGk7viFJ7en
   2dPNSQzBImNCal3WdtBUNzUSiFvwR2v4TF+ki6ZASlDzuItQvpWhSMfPt
   fD/oH+AaRGXNrs0RzEd3NxVr0uHE2G8hBs8jvkKPBr3Do7x2ntq2QyWJt
   LWyDhiyZJtBG9W0/9MbbPK4pdtZetIsNqpjDqPMgbr7hw9uLzyi/UIXuf
   A==;
X-CSE-ConnectionGUID: Zh5pVd5xTkGZaMb+fZ1qow==
X-CSE-MsgGUID: Agc6SJFiQS6MDqlcaETcBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="165187"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="165187"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:26:05 -0800
X-CSE-ConnectionGUID: PFLaFbS+SN6zshNHeQ2DSg==
X-CSE-MsgGUID: PmCUSNSZQhavs0Vwg5prKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14932943"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 07 Dec 2026 00:26:03 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaU2p-00000001pCV-3gJ1;
	Mon, 07 Dec 2026 08:25:59 +0000
Date: Mon, 7 Dec 2026 16:25:46 +0800
From: kernel test robot <lkp@intel.com>
To: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>,
	David Airlie <airlied@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org, Dave Airlie <airlied@redhat.com>
Subject: Re: [PATCH 2/8] nouveau/gsp: make libos init per-gsp version.
Message-ID: <20261207162311.qIgpqEqT-lkp@intel.com>
References: <20261207-nouveau-cleanups-v1-2-8f214108993f@redhat.com>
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
In-Reply-To: <20261207-nouveau-cleanups-v1-2-8f214108993f@redhat.com>

Hi Dave,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 292ac9b693fa0ccb541abb54c60a8507507ce364]

url:    https://github.com/intel-lab-lkp/linux/commits/Dave-Airlie-via-B4-Relay/nouveau-gsp-refactor-libos-entry-handling-for-r535/20261207-132831
base:   292ac9b693fa0ccb541abb54c60a8507507ce364
patch link:    https://lore.kernel.org/r/20261207-nouveau-cleanups-v1-2-8f214108993f%40redhat.com
patch subject: [PATCH 2/8] nouveau/gsp: make libos init per-gsp version.
config: parisc-defconfig (https://download.01.org/0day-ci/archive/20261207/20261207162311.qIgpqEqT-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207162311.qIgpqEqT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207162311.qIgpqEqT-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c:1456 expecting prototype for create_pte_array(). Prototype was for r535_gsp_create_pte_array() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
