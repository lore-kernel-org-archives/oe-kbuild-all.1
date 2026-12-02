Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223193;
	b=4kU7yorhJugx8PrU/QYzIZxbGu8iYt6gJuhAgomr9TY1rKmshb4F71kCbon4wWY7F+RM
	 42kDLFXfnXKdkqhCu0lv/djjuL8Z1HFWeY8ag2G+wXqKjPHOFzAVQxqCKOhdO/LB5gldd
	 wL42FttrmkgA1EaOJYGGifZQvwGpCNPtd31MGgdKFjo73axIry5iVGWAtr290Y6l0vqgY
	 brj+JLnn8Ws8DAqvHaNeXfZB7Me15QMsOMtAFNqNEZ8m6wlPc+oXBOHacQhg8PScop+hE
	 BEPRIHVIkM/BVeKVxD7an3Prk+2TJHcod6RsVDYZHr492uIIiSi33kCVGYZ7IdRfaCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223193;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rNesseRYXgW38qePQSa3yzLsAAjoqr6fInFhhWg/PPc=;
	b=S9eTb+i4viKikDzIIS+4H1MmUa+l9Y9tfMqlLijdssF4qMzDc7KIgW1WpmNGSg+Iz6Jb
	 f6Tnaz8avoKwTsqj4m6cXU9Fgiu5eB6OEkid/DzjcanoxgkovIH6c7sL9RVt9zyfyHUCY
	 FCZBbHeGrwcqxYUrXRSJl5bvBxMqvJHgPjh6hCE2JDWEvPYCsI7BLO5TK2SN3t9duSii3
	 0jpmwzUIIQzrnEOTd04CsjzIv8GoktKMCpbR2LKMFrIhhzbRKnzjFCCLiodhL2U/KP3mL
	 1PJ4nU8sIN9r3DAoNlmqbjzfjCbjHxIT3y9AUsfHhJ0SRdqTkeKYSOr60jFCcioLuEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fkO7LxSc;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F13606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 14:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fkO7LxSc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796223193; x=1827759193;
  h=date:from:to:cc:subject:message-id;
  bh=rNesseRYXgW38qePQSa3yzLsAAjoqr6fInFhhWg/PPc=;
  b=fkO7LxScVNe2NfkNqP3U9fpll4143EqE87YkpSsR8CIvMo0H0AcDPREj
   /jWuie45ALMOIWjcbtuIut/87FkguNMZ8J+aZOxVlwNs/xEwULDsUrCl6
   BDG4LDK9gIHT1wLhZd+NydGjntlPXmu82raSBqWNwMOUpT1JQpFrkxnSg
   JITyHvHITPMspQYvOaUfU7FYkZJUsgqWdzyM6+o4AuHqH8boz2mK220CU
   4zRv4f2gYUq/UuWOKLAPmZA8AqQ81zXxlTHR7lleD/lUO33cfkbJyf0ND
   wbpkYStwHCtBq+TXOymeWC9FvCM3yGp/Yy1aE+NT2xQgAnBndMaYF5W6u
   A==;
X-CSE-ConnectionGUID: f02HSiLPQaeAptyEp0lG9Q==
X-CSE-MsgGUID: CEneBkMPSa+VAeZPhlohhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5166184"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5166184"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 06:53:12 -0800
X-CSE-ConnectionGUID: ZAQto/g1SNetcOKZEGxhvA==
X-CSE-MsgGUID: uriH3GtbTPC4pgryo5UmPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13562443"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 02 Dec 2026 06:53:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYlhk-0000000032I-2YsD;
	Wed, 02 Dec 2026 14:53:08 +0000
Date: Wed, 02 Dec 2026 15:52:11 +0100
From: kernel test robot <lkp@intel.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-doc@vger.kernel.org
Subject: [bcain:hexagon 96/102] htmldocs:
 Documentation/arch/hexagon/bpf.rst:32: WARNING: Title underline too short.
Message-ID: <20261202154814.0Kp12IWn-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bcain/linux.git hexagon
head:   82b1d711952768ad0734c46b4ade218fa43ad0bd
commit: 66cc69ac5c2dc85ed07850aad283d40dd1857668 [96/102] hexagon/bpf: Support kfunc calls, private stacks and struct_ops
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
docutils: docutils (Docutils 0.23, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261202/20261202154814.0Kp12IWn-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202154814.0Kp12IWn-lkp@intel.com/

All warnings (new ones prefixed by >>):

   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:373; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:243
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
   Documentation/ABI/testing/sysfs-class-power-rt9467:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/ABI/testing/sysfs-class-power-rt9471:1: WARNING: Inline emphasis start-string without end-string. [docutils]
>> Documentation/arch/hexagon/bpf.rst:32: WARNING: Title underline too short.


vim +32 Documentation/arch/hexagon/bpf.rst

    30	
    31	BTF and sched_ext
  > 32	----------------
    33	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
