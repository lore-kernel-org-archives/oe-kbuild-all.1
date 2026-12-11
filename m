Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998820;
	b=2Qye86+tTi19IDGol9w2wDoSQSfwKuKWFHTRc0ZPS9E9xdaJtsHrxTdA8AQpfc4NKBRR
	 731pkvbscNRvd0deM2SV48FL3+62tD7PmUaITh2VWFf4EgCm+bNIOac8snZRDB85Bizoa
	 dehTsZlipxaxA2a1DFb0hQg2XVlEL3M2SlDK3/F5c/D2mGIZU7brt9gHASAd2xS6N9ofe
	 HPwUorajBq241C/uKg/Hp0JYFgts5yxC3hmOYVJ+WAAQoFYxbyLJn08yJ+LBD8OyB/6lY
	 wHE3f8MJG1Rng5S/4EYG4iC+WQRwhgAd7lJ2+PMx41pQSiwywplMXMdXAPF/TQw/Cjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998820;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8jPLOfK0YY74+cjdK0NlnPB+oeYGSUJo0vdl9cypRiQ=;
	b=lD72jsQG1/BjT8pPTvzo/SWLkcDRa0fd0+vIzVRyR7etMDk3iy7zgRMMMl0Fml1UobSz
	 i3LHbCFmev1ZFoKMT+775KGuWexHo5JB819EbKNFjf++ZKSMiVSaA+iyZLwPOboLaQ156
	 h5hNlliR55+JU8e3OU+A+/w0EGB1r3IH8JrU1RQnvNrC3yObNA6mWQQz0x7rdLZ8Jz375
	 9EpyeMNxmoiRwRoXgWPhcmpYKg8QeKqg43KYubog88PPzCyFhpzYDEHOtsQmvubc/elgY
	 F5aMD2FzbsAVNrsJAUpFm9IIY4NTvUIktgmsQ78v08N7R9SgmF75xPqiG0engtVvSFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nKvmYCLF;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E6D606A31D
	for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 14:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08E6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nKvmYCLF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796998819; x=1828534819;
  h=date:from:to:cc:subject:message-id;
  bh=l0nz8A0q84AbN5m3simPdhXZLxSoPy/yX1t8M7s2rpY=;
  b=nKvmYCLF3S1wKbkGTON71idVq8GSDiGJGRaZSP2idNZZ2mIwl1ZTOvIo
   VLhYDNdncEgj07l7TjuCBjDXTF502bsVbqDdQNuYZwBhcj/AZoiyv7nQD
   zmgCDFT8pDmbyjdKeQ85nlrT2Y0uWP/RtMhardh+fZSR3LOjP41r92ale
   QQXUj6AQNCsb0Ghw+r88z6fnrjfyW1XVmVGbAQD+eNQMdQjHt1rjKnQmQ
   KYsRfPY93FIIeiQy3ju8khHYppEtrT7x0KgeHIJYd/7YXh3yJEWbpAvPO
   NsQMqMqs69rHo6JNw0r055WuDS1aIe+LY+nxJZ7klZNRepcKjO5yo3qco
   Q==;
X-CSE-ConnectionGUID: K/tnjNFNSMi4Ytis6SlZRw==
X-CSE-MsgGUID: WpVA1hM9RE+3SrQxKd/P0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="773433"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="773433"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:20:18 -0800
X-CSE-ConnectionGUID: 0KeWKbtZQkOYbTDiUMMGfQ==
X-CSE-MsgGUID: ATZ3vbNpQKmA642MAd0liA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15764291"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 11 Dec 2026 06:20:17 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc1Tq-000000001vD-3jOW;
	Fri, 11 Dec 2026 14:20:14 +0000
Date: Fri, 11 Dec 2026 15:19:49 +0100
From: kernel test robot <lkp@intel.com>
To: "Yu-Hsuan Hsu" <yuhsuan@chromium.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Takashi Iwai <tiwai@suse.de>
Subject: {standard input}:6207: Error: flag mismatch for instruction
 'mpydu'
Message-ID: <20261211151830.YtP7OLL2-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   b3b75d4f18c4fe2f2be3cb718095483d46330808
commit: bf08a5f698dcb8495efd94f14d863a8e6b123d25 ALSA: aloop: Add 'hrtimer' option to timer_source
date:   5 months ago
config: arc-randconfig-2004-20261211 (https://download.01.org/0day-ci/archive/20261211/20261211151830.YtP7OLL2-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211151830.YtP7OLL2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: bf08a5f698dc ("ALSA: aloop: Add 'hrtimer' option to timer_source")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211151830.YtP7OLL2-lkp@intel.com/

All errors (new ones prefixed by >>):

   {standard input}: Assembler messages:
>> {standard input}:6207: Error: flag mismatch for instruction 'mpydu'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
