Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040970;
	b=2qTV211+a3XQt+OUqWgdIP5Fq8DSlpNkHJrjiRliKzFJNKUP1ODDz4jAMoCzNbuZ/Dqd
	 N3rnty2JAkidmdnAGwU8I+2w3iFCcZ3YGKEs0oWCmrikfSO5WWM2GrTrKnIC+jYUdc+t7
	 V6vCIkHFqNQJW4wXQoZVwLjoOGnr5NQmMh3qHjwVb7v+QntLQ5iDzhCouor+mP2Mb3AbT
	 jJvOBp8YyhFxDhOC7U387l2Cv3bB30o+L+VsIe8k06mXHXuH+I3LfZqhsGhowZcFGHbsx
	 yVBPZvRTiEkT0XcfoQeaUwwMpRYQsDp8J1FVkH80UjOzCYAF1WJxeVfcuLnaGlN8DLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040970;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WVexgbiIGHzpkT3/dwJt+sTqMjGlU+ZJrDu7B0e1YF4=;
	b=ouUixRvceu8WAnkvHzmaipZQebKELpB7eMsjXFPqMAlnEukOPnbI65xDVipIxjEc3sD/
	 ifUh/+rDcxCojEozXFgV+PHT/O9iuF8XHlREjFfo6700nK1E/zv5c26lLOqMx7HCJQHdH
	 vbOjRLr+gg0B0I4O1jdA+8OtmQJK1dB1ahWEjNIxvgF+/xMpLX+IkmcuyV+i6e7btyxgc
	 iTpFPHIWKaW/1ZXadsssetEbnffHfKjdSXayoufQBl9HypL300iL913HRWmmVxoYVfK05
	 0IajgAiDO/H7vP2c337Np+vHFKapScqvCiOYUi8c0Nru/irINPX0jso9MJvkJAn1AhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eDZbMQIh;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA5B606A33C
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 12:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA5B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eDZbMQIh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796040969; x=1827576969;
  h=date:from:to:cc:subject:message-id;
  bh=WVexgbiIGHzpkT3/dwJt+sTqMjGlU+ZJrDu7B0e1YF4=;
  b=eDZbMQIhakS1fNFFTsR2OqB6pcQQAZn0tZ6tF1fGHU4RE8wmYh8TqbzC
   HXF0NqH0UNK4LBwXPnNZIG2XL5cBKvT0exZhS1FWnW1ToD+k5RSPzjW5z
   x6c5WJgi00bi2zvrWp2v/XRLGRxpKUwHW2GKtEFOdDR5vvdpjsSAabcD6
   VOKw8aSf5FYuNr5GbxtOhtmDTzmr7j4Vq9RzLAR0wWwiZgHtK9duB3skO
   pxDzMowqpbUYOSLNNZXwtHDbIsfJpZU1LTJz8AMr+5PkFGw7tanbK4xcG
   am8dkNk9p+Y4TGTfLWPOAMBhfrUnUiFrM5i6oQimWURoo+ZxvAHAx3M4j
   w==;
X-CSE-ConnectionGUID: VGpKU3LkTLWfKKYFS9IjUw==
X-CSE-MsgGUID: qzWC4L45QAuh/AGKGow6rA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4865304"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4865304"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:16:09 -0800
X-CSE-ConnectionGUID: 6P8fz2cpS9ih4xtbHXqD/A==
X-CSE-MsgGUID: TaV4GcnQRcims/SHHFqQ5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12950791"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 30 Nov 2026 04:16:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY0If-000000001MY-1yCC;
	Mon, 30 Nov 2026 12:16:05 +0000
Date: Mon, 30 Nov 2026 13:15:07 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1]
 __kvm_nvhe_hvc.c:undefined reference to `__kvm_nvhe___lshrti3'
Message-ID: <20261130130930.H2BqRmPa-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   45f6cbed6434f03c53fca1a3d549758ca2669616
commit: fe6ee25cfeca3b870954117568623aec6681e851 [1/1] ANDROID: KVM: arm64: Support power domains
config: arm64-randconfig-2002-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130130930.H2BqRmPa-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 7.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130130930.H2BqRmPa-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130130930.H2BqRmPa-lkp@intel.com/

All errors (new ones prefixed by >>):

   aarch64-linux-ld: Unexpected GOT/PLT entries detected!
   aarch64-linux-ld: Unexpected run-time procedure linkages detected!
   aarch64-linux-ld: aarch64-linux-ld: DWARF error: could not find abbrev number 925293
   arch/arm64/kvm/hyp/nvhe/kvm_nvhe.o: in function `__kvm_nvhe_trace_clock':
>> __kvm_nvhe_hvc.c:(.hyp.text+0x16d3c): undefined reference to `__kvm_nvhe___lshrti3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
