Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878970;
	b=ZtPeYM/PRmx9gPx6Sma82KQzH0xbBwgb5CJwzy+B2o4rIUuWmehtJzYvv+VndtWtkPUb
	 Id5JKUDX2jXc12AQEdt+M4m+NTJRx9INgPUk10InoX8wD/V47K7kkQmJGkFcEUNgaqi/L
	 xFBixIN7gB0OVykVZ6kzpfHwSrkF7ceN346lBiaXAGUdmKjCsJ3Slamxp/Hf3CPeqDLtZ
	 00ZCZlcySHgz40Orlnr0/1ZG43BOtB7n03lyJZQeo5Kxnn9lEDcWscTUJXfFneI8vxhIO
	 eIb2aPJ88kdtWZRCtp3vp6fFuMd5SMNRq0BlHVnqV2KrXttSJOjtllUtG1bWBMmqfQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878970;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=CpbAKeGp3Er4o/kdOL5lV2o7GaR7jsMvf4DEbZTzLPw=;
	b=olBHWfDvNL6mMhhXu7MjH+coLLoaUxMLeeyfJWVrPpAQ2qvx3+w9p0HJHTlBRhMgl3Ed
	 gGB9+e3x4+bPCcyLvMxU1H4jjJCfhxAYB83w+sHO5FyM9xOqeZcRFacTkbbHXCh98aMZH
	 rNR5V7IWUYXLp4uYfRWna3eN8jS7dxGdKAyrPSzTfkpMVg9i+KYsRWFLjK8MmcSCeIGAl
	 4+5jGE8FDMsV3rO40eqAVw5uxej2u7BwXVNjVUEci3alWLp5xrnBbnP+mN3QAKE018QLZ
	 uky9Wc19O6wE8vss24K7CB8rFw3kUk3r6zJLjgUROObqHBnnA49Nc+ZXz2Xe7RZPDFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=avzV7rH8;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1044E606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 08:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1044E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=avzV7rH8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798878971; x=1830414971;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=khWB7/0mbc+CPJQoo0r/uBtufnh3GFJ05tRHKXQKAGc=;
  b=avzV7rH8rZ1+OP/kkz9AhDj2f6aimUwKfnTuWofawkj7GKIsbKp8cNRL
   wfs2asa32+Vw5lZbWzpAdGp6tq8SYXGnADNdNJy/EEqEJphqqjeMqIvl1
   S4oOVSrV6D69nwIk9q9d+953cR2o2W5sP1ATLl/wFJIYTvlgGpClAoGhe
   P444n35NUGJgHDGhA8Sltg9t9Io5d7v8xoeF9EX0zIFJ/47erfPZm3NjG
   fGTOTtSOg6u8CftP5dR+Kq2+nF+r2SI3To8c/G1GApJtwYaVowO2Yy+1y
   D/4hG8R6vwKem5gGD5rb6CDymUeJSpy2dzdNtztTD0LBHOJSrf72vuP4V
   A==;
X-CSE-ConnectionGUID: +hYIfqYETA2wDdw46OHVrg==
X-CSE-MsgGUID: C1Dp7/9LSpelPVv1f+IezQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="1355513"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="1355513"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 00:36:09 -0800
X-CSE-ConnectionGUID: K1KU+APgR8WupKnkPiFZQw==
X-CSE-MsgGUID: QeyGwjuKRU+nTA0/OUfVsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21515113"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 02 Jan 2027 00:36:05 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjuap-000000004ZH-1RFF;
	Sat, 02 Jan 2027 08:36:03 +0000
Date: Sat, 2 Jan 2027 16:35:12 +0800
From: kernel test robot <lkp@intel.com>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: stable@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH v2] vhost-scsi: sync RCU readers when freeing workers
Message-ID: <azi2wKKSytvgvHTJ@468179ee2278>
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
In-Reply-To: <20270102083321.642245-1-0xbeac@gmail.com>

Hi,

Thanks for your patch.

FYI: kernel test robot notices the stable kernel rule is not satisfied.

  Patch:   [PATCH v2] vhost-scsi: sync RCU readers when freeing workers
  Found:   stable@vger.kernel.org is in Cc
  Missing: the "Cc: stable" tag in the commit message

To fix, pick one:

  a) For stable: add the tag in the next version

       Cc: stable@vger.kernel.org
       Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

     Already in mainline? Then email stable@vger.kernel.org the commit ID,
     why it should be applied and the kernel versions.

  b) Not for stable: remove stable@vger.kernel.org from the recipients

Stable takes only fixes for real bugs and new device IDs.

Rule: https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html#option-1
Link: https://lore.kernel.org/r/20270102083321.642245-1-0xbeac@gmail.com

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki



