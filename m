Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535570;
	b=MQOUQsR3IvJWDmbnJO3oZWObX6ym64jjkC+lNEEHY1lx2Z6cJMBGSVDEqemBLB8Vh9GJ
	 zsMxvSFh5xyk8fJdLtUEDxHlSzqUWlxQbhw+EDGBNNZDYi+vTbB7fmv61l2+5raVMxVs0
	 3R4uwpj8IDIdfLbFiZs2685kxxSboe0myNKUUBJi/7YoxRDPZ9NUha6jeoDzwiQelh4WK
	 kdznqv4UtabuGw6+WbmkmVn+u/tw2W3/9UK10DYhzqLK8oEPlQ/Nz3SmVsiiYJPYy7WsN
	 0FP5a5EUHJhJAz+3LXkUrMeDPVEPbYSWxlO2eGHPHuUkBR6PC8s4MnTeN0jRtn8yybw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535570;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uU0WtdnRgszeIZh46bTHYPW+gQY2uCRoH9//Qf++yy4=;
	b=GhvPnMrc/W0us4ZuS1+VCxem6zE4JN8Tl6lbgVLPaiLzjsDdXy52Q7ghB5qJRc1ALb/P
	 iL7Z9kwX6cbkvNXFMLE7fur5e0UHTQwZjAB2esh9pa+tJeg/gtF48Ay/CoBnG9UVpSvEe
	 rBPTVCAHwP9NxyRq92l82wrBeJEdGUJW9d8rZTN6M27T7GoxWZ7RaN+yUWsXGaUZQJimT
	 fsLNYz3JOHSOFP7UU/fxEIbEdAQFYlTRfis5zfdZUQaEkR+B44dPvgBjse0IZFhkPRM6I
	 8jS1rXg6z5edYgz8AFXP45eU+Va6VhQBy4LqzxN8iK2LFbt0VqlEefmTkoNy78gCMcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jI7dhb2T;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 400FC60A2609
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 19:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 400FC60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jI7dhb2T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797535569; x=1829071569;
  h=date:from:to:cc:subject:message-id;
  bh=uU0WtdnRgszeIZh46bTHYPW+gQY2uCRoH9//Qf++yy4=;
  b=jI7dhb2Ty67ag7UfmulGHjNFIX3ug1aui2fXwcY8aHtjYNFLQ2g5zMgq
   O+xR58QK+URXfytelZmNp+GDpKfQVHDiaQA8AnfXRLfEGLuYoOPe3aepb
   fq7n11OWbhFxEdut4NR/5V3TE9JGUxfNvPVPypsrDpMf7X7km6oLSLRiy
   0Y5WT08tQf0qmcpjfY8JnspZvi9kNQ9kejEshjB32vTynnpa0nMllcFAc
   F8rjpizAY9FMevmRrbg9d27L3zfuoQz5LixtuLKHsG5VI9Nu9TciVNEjM
   B3TgUPaY3P2xg6uEyYVcBpQaKOIco42YXySuu95FW5d8oK3k50TLKty1A
   A==;
X-CSE-ConnectionGUID: y45dDn3YTWKEn8vlbOsxgw==
X-CSE-MsgGUID: xCuDNq5nQsSwGQoDLuZClg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6649936"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6649936"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 11:26:09 -0800
X-CSE-ConnectionGUID: TUJakolzSlW264wO6XbyaA==
X-CSE-MsgGUID: oUsF11+5QD+RBA14pEEQrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18294705"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 17 Dec 2026 11:26:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeH77-000000004En-1daq;
	Thu, 17 Dec 2026 19:26:05 +0000
Date: Thu, 17 Dec 2026 20:25:57 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev, linux-doc@vger.kernel.org
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 43/65]
 htmldocs: Documentation/admin-guide/cpuhp-owner-launch.rst:4: WARNING: Title
 underline too short.
Message-ID: <20261217202335.VuhwaekX-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/srivatsabhat/linux.git prototype/cascaded-cpu-bring-up
head:   b8786df5bb431e2f25debfae6c82e0864550202f
commit: b158cecd120c5d8743d992cb715c9e2e6f27e48e [43/65] x86/cacheinfo: measure the delayed owner-boot cache rendezvous
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.1, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261217/20261217202335.VuhwaekX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217202335.VuhwaekX-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Using alabaster theme
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:364; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:234
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:373; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:243
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
>> Documentation/admin-guide/cpuhp-owner-launch.rst:4: WARNING: Title underline too short.
--
   Ownership and lifetime
   --------------------- [docutils]
>> Documentation/admin-guide/cpuhp-owner-shared.rst:151: WARNING: Title underline too short.


vim +4 Documentation/admin-guide/cpuhp-owner-launch.rst

     2	
     3	Boot-only CPU owners
   > 4	===================
     5	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
