Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957988;
	b=yDlr3zcFYEoS70dgaIaRsG/uOH6pLRK8HNA876QJh5SxN+yIjRiuT7raBfkoyrL0O3/U
	 99c62/K8bUQ3boKS2IS7B5VUZYbSPJz83d68+e4JjImp3/gLZSgDOVcFpYUFru1wmTKs8
	 DCtFVCjM9S3Wll3yajJ0owTEZhcCFd6e7v/VnxMchqlQEqzOfpLDysOzuAF0Ctcl0bQ8V
	 C2hDaj0pglLCsqsDCbse4Lwnd/pjwbCFc8Av+jRsMx/Y2zD9uAzBQuRYL/sp+nmeMWSqD
	 fB+A9HBaLVOlSAZotXHVlARKBXsQM8NHvLjkc4D1pa0T+Zb4CRJTxxTluuK7fbKQs9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957988;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=I+Yddxn09K2qlH2aM7UrgsHrpE7V0VHLhbE7n0rCais=;
	b=I+5HmTYFyQQQnEPLQ2tU9aBRbdY8Q1/AKcrOL4Qg7Ojvs97tS2A4E4ni7JjaOw65KVr4
	 y+sZ2r4d8NI8DW1fyxx4tOUZAhub8XoZ3qNg5trZq7l8Kkqtknr+eu2HsJ40xZDoeIdT3
	 fAXs/sHfVSSu+aOvuQpEyFUsN423ujN12WY2y2aho29zEVpk53ATLg6EhY9fyOXhqA6rm
	 ePIV4HpQRL/epldN1qaQ1kL9n978nfu6K3WsapbSUbCr56BRo2r2XrjmIvwRk0JrsLk6V
	 Zrrdc3mX7mlBlexENd/FhHFvY0I5bpP30G1+oHLkHLdWTQ4ZUFRjlmN2MvrfNjxWq8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WTq5mzoj;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026A760A2633
	for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 02:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 026A760A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WTq5mzoj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796957988; x=1828493988;
  h=date:from:to:cc:subject:message-id;
  bh=I+Yddxn09K2qlH2aM7UrgsHrpE7V0VHLhbE7n0rCais=;
  b=WTq5mzojAq/fbmJW9ZbcmWDKWDMhEwew9HjvEhRByhMbfxwBnELttpvm
   NsBP2yBvR+HUraTuVe/l28sE1NQbxPTBDZpKjaWWbVH106zgJUCt8qoH5
   zITUBVUZh3Yoc5qWA7e/aVU/HQ8kJJeHphOJkZYm6dzOYtas82mK+bxSh
   SSrCyeMxo6H0pcejcYwDpeDw4cD3bsCX8iILP6rSvkVnQ7ZvtG8wCPTVC
   v1ovJDquhMjw2KKnhtdC09+IYfnlPJj3gDemJ4lc5I1F5iHuwUVkK41gR
   20+8UNZWt9FO8pTzDGRY+3yQCSNPx9CvAgLI17C79/Re4wmxA/BbWalNp
   Q==;
X-CSE-ConnectionGUID: Sj0eSY5NSGyFBb8lD0TDKA==
X-CSE-MsgGUID: 5FrExfj+QCODYsfQ0U+xdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5961684"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5961684"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:59:48 -0800
X-CSE-ConnectionGUID: paZBIC6gThi5Tn7Sfk61zQ==
X-CSE-MsgGUID: sgELt4k/Te+bEwbcoaqMpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17705695"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 10 Dec 2026 18:59:46 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbqrH-000000001i7-35Df;
	Fri, 11 Dec 2026 02:59:43 +0000
Date: Fri, 11 Dec 2026 03:59:15 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [chrome-os:chromeos-5.4 45/45] aarch64-linux-ld:
 ip_link.c:undefined reference to `kernel_sock_shutdown'
Message-ID: <20261211035343.TRjK1VT8-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://chromium.googlesource.com/chromiumos/third_party/kernel chromeos-5.4
head:   2bc2b9a9412000fcc2644cd0618b99957626da16
commit: b903ed3d21a36bf0cbeaeb5b80148dd05d5010d1 [45/45] CHROMIUM: mausb_host: publish socket only after connect
config: arm64-randconfig-2006-20261211 (https://download.01.org/0day-ci/archive/20261211/20261211035343.TRjK1VT8-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211035343.TRjK1VT8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211035343.TRjK1VT8-lkp@intel.com/

All errors (new ones prefixed by >>):

   aarch64-linux-ld: drivers/usb/host/mausb/ip_link.o: in function `__mausb_ip_set_options':
   ip_link.c:(.text+0x58): undefined reference to `kernel_setsockopt'
   aarch64-linux-ld: ip_link.c:(.text+0x78): undefined reference to `kernel_setsockopt'
   aarch64-linux-ld: ip_link.c:(.text+0xa0): undefined reference to `kernel_setsockopt'
   aarch64-linux-ld: ip_link.c:(.text+0xc8): undefined reference to `kernel_setsockopt'
   aarch64-linux-ld: ip_link.c:(.text+0xf0): undefined reference to `kernel_setsockopt'
   aarch64-linux-ld: drivers/usb/host/mausb/ip_link.o:ip_link.c:(.text+0x128): more undefined references to `kernel_setsockopt' follow
   aarch64-linux-ld: drivers/usb/host/mausb/ip_link.o: in function `__mausb_ip_connect':
   ip_link.c:(.text+0x298): undefined reference to `sock_create_kern'
   aarch64-linux-ld: ip_link.c:(.text+0x2e0): undefined reference to `sock_release'
   aarch64-linux-ld: ip_link.c:(.text+0x300): undefined reference to `sock_create_kern'
   aarch64-linux-ld: ip_link.c:(.text+0x3ac): undefined reference to `kernel_connect'
   aarch64-linux-ld: ip_link.c:(.text+0x3fc): undefined reference to `sock_release'
   aarch64-linux-ld: drivers/usb/host/mausb/ip_link.o: in function `__mausb_ip_recv':
   ip_link.c:(.text+0x588): undefined reference to `kernel_recvmsg'
   aarch64-linux-ld: ip_link.c:(.text+0x66c): undefined reference to `kernel_setsockopt'
   aarch64-linux-ld: drivers/usb/host/mausb/ip_link.o: in function `mausb_init_ip_ctx':
   ip_link.c:(.text+0x938): undefined reference to `in4_pton'
   aarch64-linux-ld: drivers/usb/host/mausb/ip_link.o: in function `mausb_destroy_ip_ctx':
   ip_link.c:(.text+0xb90): undefined reference to `sock_release'
>> aarch64-linux-ld: ip_link.c:(.text+0xbcc): undefined reference to `kernel_sock_shutdown'
   aarch64-linux-ld: drivers/usb/host/mausb/ip_link.o: in function `mausb_ip_disconnect':
   ip_link.c:(.text+0xca0): undefined reference to `kernel_sock_shutdown'
   aarch64-linux-ld: drivers/usb/host/mausb/ip_link.o: in function `mausb_ip_send':
   ip_link.c:(.text+0xd44): undefined reference to `kernel_sendmsg'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
