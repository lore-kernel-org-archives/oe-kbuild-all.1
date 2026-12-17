Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488149;
	b=Z8swauNDLWgzBNK2EGXLmjxuxulHt9xcg9LEfPap5s75QnORIETTQAG8VHw2jATM4Bkp
	 JIxQ/U7S5Xzg9WvJ+YtD35qGjlWaBT6HVSYfgSUUOaWJU7KWC/tM/LQTJL8Otir4a4r4n
	 pfCcDfRcVE9lic9z5lnM2L5hDZ/9tYgGd9xQ55LVB18QTd6QdcsSjnsGz0aaabb+s+2vz
	 3xP3Xp2kGEr8sK5fqe+c9mg9LNzop60ZUcO3KVjBYOL9CtAIdvdt/Su0Hfvw8MkQCGu8W
	 NXOjtKTJktnGDn/2OhIDYdRT5OQhinSwKA1annk+mJiTbiIegIoJzCf5slxTgU+3NJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488149;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BdMVuASQsfkNKf+VSzEgs1PeGdWLG5S8knp1nBgGhzM=;
	b=fw98h6V2BpVRK8JPW+R0MzZWQRLaMrxkwzzvCpsM1Ix2JUwEKvoJVPnMVC15iapTL714
	 5XPJL2ZORWePoihKXGQuUT1rl0+ePcopYkweX9uTBCujLchSth3YeHVFTIhLxuS3NSAxV
	 JIO0CSsp+fQboD3DvccKfMGQBx6eg0ovLbBgTzG5mxllBdLtK3+ERJLzGmL7hZFmsDISb
	 n3iKJiJICBvMBU4yF763Ufil65Y9L+yKY1vRBnTa4P3g41xCyyz5BEOa2m2FLrpTUqPX0
	 wfueGU1pGwuX8MnwuoLld6hoKmIqpXyPq+nw8H85/eZGBVeYbCxloaX3GqYNVzkHOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jNKz9KrC;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2C4606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 06:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A2C4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jNKz9KrC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797488150; x=1829024150;
  h=date:from:to:cc:subject:message-id;
  bh=BdMVuASQsfkNKf+VSzEgs1PeGdWLG5S8knp1nBgGhzM=;
  b=jNKz9KrC2waw157+oRTRjSBM+ak8B75gvs0v3vH3q4udn52oiHz0eNh6
   azQTuMgZAZ9OEP2YsYiOSkzSK5kQq6VaLOsF6d5HRUz34zzjIhYfkflqz
   qJYEGXJT33o/2B4qxJ3WAWDyN/aK/Olh2o3iAGOQOK0/h6Fwu+N5Z2bly
   JnXdT5ZhZH4AevtDr2pA/3Ce2vzdhABfyqT3Glpgx720FJwlM+jQY2rvI
   fiGe8eTkI6NnyrGfYJIvN568lNTcSyrnlHj8vHK0RO3Jpap2xjEUzlWv6
   ESy0/rA8B1EbmgqE4wwHmzh6lktA1+12ncfpVM6tvDQ2VcR+s451j5MA6
   g==;
X-CSE-ConnectionGUID: TDNTTr3vTR6rHaWFZWwxxQ==
X-CSE-MsgGUID: vq/OZShPQWGtmirBBQLTew==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6504386"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6504386"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 22:15:49 -0800
X-CSE-ConnectionGUID: 5kFEhegeSgerjygP6/f8cw==
X-CSE-MsgGUID: v4BBC9O0QeabX5o0YGfidQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19217191"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 16 Dec 2026 22:15:47 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe4mH-0000000043l-1Q3V;
	Thu, 17 Dec 2026 06:15:45 +0000
Date: Thu, 17 Dec 2026 07:14:47 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android12-kiwi-5.10 369/369]
 arch/x86/kernel/alternative.c:1541:2-3: Unneeded semicolon
Message-ID: <20261217070434.AErW44O2-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android12-kiwi-5.10
head:   fb04b6f9fc0938dcda887fe905e2b0137bcaa144
commit: 1f6e6683c46612baf01555e214d863aaa03c399b [369/369] x86/alternative: Relax text_poke_bp() constraint
config: i386-randconfig-2100-20261216 (https://download.01.org/0day-ci/archive/20261217/20261217070434.AErW44O2-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 5ec41f9f06dad3bd5aeb40ea6e27f572c89f4afb)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217070434.AErW44O2-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/x86/kernel/alternative.c:1541:2-3: Unneeded semicolon

vim +1541 arch/x86/kernel/alternative.c

  1509	
  1510	static void text_poke_loc_init(struct text_poke_loc *tp, void *addr,
  1511				       const void *opcode, size_t len, const void *emulate)
  1512	{
  1513		struct insn insn;
  1514		int ret, i;
  1515	
  1516		memcpy((void *)tp->text, opcode, len);
  1517		if (!emulate)
  1518			emulate = opcode;
  1519	
  1520		ret = insn_decode_kernel(&insn, emulate);
  1521		BUG_ON(ret < 0);
  1522	
  1523		tp->rel_addr = addr - (void *)_stext;
  1524		tp->len = len;
  1525		tp->opcode = insn.opcode.bytes[0];
  1526	
  1527		switch (tp->opcode) {
  1528		case RET_INSN_OPCODE:
  1529		case JMP32_INSN_OPCODE:
  1530		case JMP8_INSN_OPCODE:
  1531			/*
  1532			 * Control flow instructions without implied execution of the
  1533			 * next instruction can be padded with INT3.
  1534			 */
  1535			for (i = insn.length; i < len; i++)
  1536				BUG_ON(tp->text[i] != INT3_INSN_OPCODE);
  1537			break;
  1538	
  1539		default:
  1540			BUG_ON(len != insn.length);
> 1541		};
  1542	
  1543	
  1544		switch (tp->opcode) {
  1545		case INT3_INSN_OPCODE:
  1546		case RET_INSN_OPCODE:
  1547			break;
  1548	
  1549		case CALL_INSN_OPCODE:
  1550		case JMP32_INSN_OPCODE:
  1551		case JMP8_INSN_OPCODE:
  1552			tp->disp = insn.immediate.value;
  1553			break;
  1554	
  1555		default: /* assume NOP */
  1556			switch (len) {
  1557			case 2: /* NOP2 -- emulate as JMP8+0 */
  1558				BUG_ON(memcmp(emulate, ideal_nops[len], len));
  1559				tp->opcode = JMP8_INSN_OPCODE;
  1560				tp->disp = 0;
  1561				break;
  1562	
  1563			case 5: /* NOP5 -- emulate as JMP32+0 */
  1564				BUG_ON(memcmp(emulate, ideal_nops[NOP_ATOMIC5], len));
  1565				tp->opcode = JMP32_INSN_OPCODE;
  1566				tp->disp = 0;
  1567				break;
  1568	
  1569			default: /* unknown instruction */
  1570				BUG();
  1571			}
  1572			break;
  1573		}
  1574	}
  1575	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
