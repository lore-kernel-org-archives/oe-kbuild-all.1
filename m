Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818832;
	b=j4uk/RVvMHnD1lnc58spbmyAZJzbFB/LkuSJ4ZGWq23pAiX3hYKHHK6NmhiXgt481DVZ
	 io8jcXbOCVglkJyL/zJ/tKdUr5A/MAebtmbHM4nk5eaC/Arvnpahz/oGoHiRSCWHq0Spz
	 +EhGECFdTHH36/LwYPjdG5oh2wKtvmUaFnhq7MNKMOcs2T/q+/UL8Gd0jZGVP02E2QndQ
	 xSmzLCsuRMLnxlkBOaOGiYN7bA/0Mwp+dfU6yWlzvbPLgrt/rwfxA3qwAhzVRp7H4F4YV
	 xVwhngQCODeM/RfSAFPR4ubKMnW8m32704YXiBdiS7kfUUEq6Djr8YipdRXmkBdS8bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818832;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8Zfv1D6mFCE2ISMr438whe0uZkygzZK/MWFPEzoMfTU=;
	b=Fx4gpM4jglQCkp2CByV6JroTTIiTk+E/8/75TYCBE7ZjVaWrB9MgLyLWhjQRQOYejhmo
	 dJhts95QVngRxcq8235x/CSKhUtM611SEv8XPty8423j/AbDKIABhDkAgE0dwHr6ygi7F
	 MyiSXz4YgqD7W1G90KRSvcR7omE+XoAh4OLgfF0y0RDhiSj7KBk5xD0yUn/Qg/fOv/+n6
	 UiSgQ9E5O4iBhECwoRQFkanM6Q/LqAtZa/GdXIxIdOTD4dovLjr2WezMBSp9riswjtol1
	 xVaQAlhjAGt8K78+/kLyQ71W83bJz3/9E5KxQn38xlDWy+hvrc2WjgT24WupcCjh7bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ngo91wUK;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46D1606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 15:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ngo91wUK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798818832; x=1830354832;
  h=date:from:to:cc:subject:message-id;
  bh=8Zfv1D6mFCE2ISMr438whe0uZkygzZK/MWFPEzoMfTU=;
  b=ngo91wUKqRevU2u51jg/FDM9Fpd8CYS5LtU3NJskFyjxVNrWbeo+jzyB
   0DZ+XjYhjycybeumws5HVvFynkSLcEGfiWGpW5+anXeOdO7qj36nxOH9l
   tW/vvgmcEwruewE2bZwNc6EHlJV8d4iq6pAbcSxvgCeCXIE3OnwczSXiE
   9CHzlAtgoOvLStN1+efInCbCLylsXjUwNREoYtbuZ5pUzSLSS+5RVOhAx
   617OcOZr2wucetDjc6pOi1IFaC7Ryf4d+iHmPTcZ5q2xYvnza/IH+rKNO
   dwnG9cmbFYoc45FubbLH+606SlBCmice7oMUNES6goaG9qaCK3ebjFAiM
   A==;
X-CSE-ConnectionGUID: T4DCMpr/QPy+5A+FrBD5CQ==
X-CSE-MsgGUID: yDqMXc5wQJufi9qiLY4pKg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7680954"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7680954"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 07:53:51 -0800
X-CSE-ConnectionGUID: rZBSzlK5RiO7q3vA34RwNw==
X-CSE-MsgGUID: RgCVbe46SRi8G1NJgRToZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21003687"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 01 Jan 2027 07:53:50 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjewt-000000000yB-47Dc;
	Fri, 01 Jan 2027 15:53:47 +0000
Date: Fri, 01 Jan 2027 16:53:25 +0100
From: kernel test robot <lkp@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [ardb:x86-pie-v4a 4/18] vmlinux.o: warning: objtool:
 ___bpf_prog_run+0x6: ignoring unreachables due to jump table quirk
Message-ID: <20270101164729.z8LBbGUy-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git x86-pie-v4a
head:   b1d23f86c27d538e6a1d866372aada2faee0f9b8
commit: 4a47c9d8dbd7ba80f2ed33ecb13f825db97164f6 [4/18] x86: Use PIE codegen for the 64-bit KASLR kernel
config: x86_64-defconfig (https://download.01.org/0day-ci/archive/20270101/20270101164729.z8LBbGUy-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101164729.z8LBbGUy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101164729.z8LBbGUy-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> vmlinux.o: warning: objtool: ___bpf_prog_run+0x6: ignoring unreachables due to jump table quirk

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
