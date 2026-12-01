Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114821;
	b=nJsdgCDctfCkC1wf4UmtcjzefpF7yDNLmscM+wKGbs8ppN8CcOLzeBN2rqJHJRIaIBn/
	 7+a2+AjRDGFNSfj0cUfDNxD0lPrF8doiyTZ8i/p7Tu91YMKQY/EenJ7MQ9Kg/29eqA0f7
	 C8QiqY3KdQqMMJaCrj9FtpPysO8FKGR1uKXR6TWuypM9H8Fd/CXEOxXFOa77bynDsZMqq
	 tb26AsJOgNR9lcIjo6Ty/3XiAKwYgZdmNtwLOvdGvDZSgZYXub2/BsWrhWc0KisRVfZrj
	 JWfFgQ3CAdggBEqlN5n2Qbu2I3NY1oeLacCy+StZGIZ6ft/0CkC/nS2K5dKRqDeO2+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114821;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=I4QEDpL9AL861VlJWLrV3EHRXuq2KuV0JqRluZzQC5I=;
	b=cpYQ5Kc6O5aXceudVNv3NCTW0vfOTm3I9ix5lZuUAwpwfOn/SBDKkWRWtTdk7mJLVPsL
	 a+EiwT7UgBk7nH34bip8pS1AZ/J/TRuOB/phzanUp/fvyrucU4FYSIS1zW0ubsdEA87PY
	 vP53znVE+Ai8UPZJHaKxWIGwgmwJ2oVX55lg4EayHvBP4TohfynpBo2O/UlFPoF0KhYt4
	 aMHRNadQBLBVCcoJLyP9hURh27MnMfFm+5qD6+46JbTRtvkI4WbyBOIJJaaraYphik+NP
	 NgWJtbJOMW30x94D+IDoe9drVWvRxBLyISprAYQgcJV4kASLbnCuVAm3ov29xRVQBaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QaZRt0rv;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA89F606A325
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 08:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA89F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QaZRt0rv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796114821; x=1827650821;
  h=date:from:to:cc:subject:message-id;
  bh=I4QEDpL9AL861VlJWLrV3EHRXuq2KuV0JqRluZzQC5I=;
  b=QaZRt0rvpij+C13r/s5njWJhqM0vSBFUg6covri9CygWONDgzaBOk0Xe
   MnMW9RlC5cZEt7N37LvldwbADjDF85x/GeW5Ph2m6z0yomSmbEJ/Y0FjU
   GKiu88WMNVVP6qp+oWnnDIDi3q3WaoM/NHw1pka4yfQvDhKUOcZMTyjQu
   P52I5AGCxln5G8WOgOW46MeXTWJwCWWNm6v+LarVGAEaqNrenoveOnZHN
   GHopB6KahopQIqsfDE/5vGH9Wvay1eDQ2Mf95AHqFf1h6SkltXJnlLsCX
   mgcLXGUVVcDXyg08N7KQXzbjUPIZk4+GZYz82Juj9QN9dg0Cz36LvEQlc
   A==;
X-CSE-ConnectionGUID: zxJcLJ3sTiqOV52jyxKwJg==
X-CSE-MsgGUID: X1ym9LxESFOgz3HdgdHxow==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4943644"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4943644"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 00:46:59 -0800
X-CSE-ConnectionGUID: WPGtghmqS2ycOEce24UOdQ==
X-CSE-MsgGUID: e0jZJQW4QoqHW6J86D7nog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4644516"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 01 Dec 2026 00:46:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYJVk-000000001br-3Oq6;
	Tue, 01 Dec 2026 08:46:52 +0000
Date: Tue, 01 Dec 2026 09:46:20 +0100
From: kernel test robot <lkp@intel.com>
To: Wang Yechao <wang.yechao255@zte.com.cn>
Cc: oe-kbuild-all@lists.linux.dev, Paul Walmsley <pjw@kernel.org>,
 Sunil V L <sunilvl@oss.qualcomm.com>
Subject: [riscv:fixes 1/2] drivers/acpi/riscv/cppc.c:112:8: warning:
 variable 'ret' is used uninitialized whenever 'if' condition is false
Message-ID: <20261201094318.r9bR0fJz-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux.git fixes
head:   cce616da733eb5e103a1dadb549da186bd2467e1
commit: eb33350104f75cdd0831c0f8be4d5722540b2fcd [1/2] ACPI: RISC-V: Fix false warning in cppc_read_ffh() for same-CPU reads
config: riscv-allmodconfig (https://download.01.org/0day-ci/archive/20261201/20261201094318.r9bR0fJz-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 31d2179357f4fa69013af12b6480307c9ce750d4)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201094318.r9bR0fJz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201094318.r9bR0fJz-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/acpi/riscv/cppc.c:112:8: warning: variable 'ret' is used uninitialized whenever 'if' condition is false [-Wsometimes-uninitialized]
     112 |                         if (WARN_ON_ONCE(cpu != smp_processor_id()))
         |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/asm-generic/bug.h:119:33: note: expanded from macro 'WARN_ON_ONCE'
     119 | #define WARN_ON_ONCE(condition) ({                                      \
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     120 |         int __ret_warn_on = !!(condition);                              \
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     121 |         if (unlikely(__ret_warn_on))                                    \
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     122 |                 __WARN_FLAGS(#condition,                                \
         |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     123 |                              BUGFLAG_ONCE |                             \
         |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     124 |                              BUGFLAG_TAINT(TAINT_WARN));                \
         |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     125 |         unlikely(__ret_warn_on);                                        \
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     126 | })
         | ~~
   drivers/acpi/riscv/cppc.c:120:7: note: uninitialized use occurs here
     120 |                 if (ret)
         |                     ^~~
   drivers/acpi/riscv/cppc.c:112:4: note: remove the 'if' if its condition is always true
     112 |                         if (WARN_ON_ONCE(cpu != smp_processor_id()))
         |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     113 |                                 return -EPERM;
   drivers/acpi/riscv/cppc.c:100:9: note: initialize the variable 'ret' to silence this warning
     100 |         int ret;
         |                ^
         |                 = 0
   1 warning generated.


vim +112 drivers/acpi/riscv/cppc.c

    96	
    97	int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
    98	{
    99		struct sbi_cppc_data data;
   100		int ret;
   101	
   102		if (WARN_ON_ONCE(irqs_disabled()))
   103			return -EPERM;
   104	
   105		if (FFH_CPPC_TYPE(reg->address) == FFH_CPPC_SBI) {
   106			if (!cppc_ext_present)
   107				return -EINVAL;
   108	
   109			data.reg = FFH_CPPC_SBI_REG(reg->address);
   110	
   111			if (irqs_disabled()) {
 > 112				if (WARN_ON_ONCE(cpu != smp_processor_id()))
   113					return -EPERM;
   114	
   115				sbi_cppc_read(&data);
   116			} else {
   117				ret = smp_call_function_single(cpu, sbi_cppc_read, &data, 1);
   118			}
   119	
   120			if (ret)
   121				return ret;
   122			if (data.ret.error)
   123				return sbi_err_map_linux_errno(data.ret.error);
   124	
   125			*val = data.ret.value;
   126	
   127			return 0;
   128		} else if (FFH_CPPC_TYPE(reg->address) == FFH_CPPC_CSR) {
   129			data.reg = FFH_CPPC_CSR_NUM(reg->address);
   130	
   131			if (irqs_disabled()) {
   132				if (WARN_ON_ONCE(cpu != smp_processor_id()))
   133					return -EPERM;
   134	
   135				cppc_ffh_csr_read(&data);
   136			} else {
   137				ret = smp_call_function_single(cpu, cppc_ffh_csr_read, &data, 1);
   138			}
   139	
   140			if (ret)
   141				return ret;
   142			if (data.ret.error)
   143				return data.ret.error;
   144	
   145			*val = data.ret.value;
   146	
   147			return 0;
   148		}
   149	
   150		return -EINVAL;
   151	}
   152	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
