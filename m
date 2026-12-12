Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072289;
	b=UDEX+H1w17D4ODbwmzBQ12L6xO5B6RfT08NAf31w8E1ezLBr0SL0vqY9NJNHtlJLIE3Q
	 WSowhM+NycwuArE3phEuOBhoNRLXC0I5lAsVOrMMzM6XinxxENdPHIZKHuDg+NlQqiUp/
	 4/+QS6gWIWwuB0Tp/hpS16HmvnI5H5C8jSM7UB2BV+nxtd82YV0MFMv/5OGEwzRuAQlNQ
	 9QTvdJ3RGSBtpAG2wSlF3uw64jCqx8u2jSQL+rcpV67HQjLlfteI4hrpAfX8fixT9DHSj
	 B6lAnVVpSiNOOzHbJVAikdfnEQXmsM9y1NLpSjKmgr0AxZWCpf0wIMSSdcXDLuI49yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072289;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+S3bwLWdjihXW1OlpGN7QAqXtfvjbNsquiqspJWC1LM=;
	b=lbwlBOzwtUcqJgoNiFj2X1vxsD1Bl7CBhne1MbJDF3H7WGNl6OetSq0blI8iz2dFStkA
	 /tb7+VoSm7zQ2lV5MsZ/5CnZAtIB2xlrQpdhGf7/6LP+4N91pfPBbS8P8M21ZJH3hwT/Q
	 x/rkgEwLoJx6n4sWHMx6IWUwkp1tSJ8clS3lqi+q/qZBYRX+hbSoVBXagleSf4DZWefLY
	 A/Ie0oY+O8J7Tf6s20KRVTu3nVMB01QBnQAtYnc7fub3QnKA/fz3+qLy1OZUo7/qP4jDy
	 Sbh4tG0mDUK84zSs3UAUeLnc8cn4Yi4A/Py5zC+n436izNJYaRRYH5r6xUXgEB3VgCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sa00Ukya;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9865F606A325
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 10:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9865F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sa00Ukya
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797072289; x=1828608289;
  h=date:from:to:cc:subject:message-id;
  bh=+S3bwLWdjihXW1OlpGN7QAqXtfvjbNsquiqspJWC1LM=;
  b=Sa00UkyaBTX/qHsLVabdoVLlWCwRtEriNDxwp212Yuqoxiqspw4rP1Qf
   R4raHCVYMasi0wv7LQwTF0hyLfzHGNkFplnK0QLyhPvwGf/aDqTcpl0yV
   eXGT3gWxbzlVLZOe/5g4kUt1jXCrm8Mu82djWtCTfzVhfqsgq3S6dsN2s
   BIuvA78SlSSrLoCXTpPYX3SdZzNZlTRTVVBtDUp2Azyxz1VMTrr5lJREx
   WQDZhMSUNwfugGv4czSaLPPZoELos4BWnuhEpbOBjhzGlC7rNzQmUE6zb
   2AIVtc1KpTuEUMiKabSqrBfbchXQKc5Uw1NqmdQrAJF4OCixHbF6NS/WS
   w==;
X-CSE-ConnectionGUID: J5/UQ7L8ScO1qkMkxr54wA==
X-CSE-MsgGUID: rvRMQB++ROugH78u+z2B9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6000140"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6000140"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 02:44:48 -0800
X-CSE-ConnectionGUID: KgwmlyueR8+xjvHSYcviPg==
X-CSE-MsgGUID: txsnY/dNS3ycrDSBd6VIFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="15887111"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 12 Dec 2026 02:44:47 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcKaq-0000000029L-3h73;
	Sat, 12 Dec 2026 10:44:44 +0000
Date: Sat, 12 Dec 2026 11:44:38 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:typed-arena 11/16] kernel/bpf/log.c:435:59:
 warning: '%s' directive output may be truncated writing up to 12 bytes into a
 region of size between 3 and 64
Message-ID: <20261212113647.1ho7zmxA-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux typed-arena
head:   a7aca1075e97822abd27306b04bfbfe716aa85be
commit: b4b8823131732de44fa5a0f60431dfefe525e9a6 [11/16] bpf: Check typed pointer fields and sanitize pointers on use
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261212/20261212113647.1ho7zmxA-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212113647.1ho7zmxA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212113647.1ho7zmxA-lkp@intel.com/

All warnings (new ones prefixed by >>):

   kernel/bpf/log.c: In function 'reg_type_str':
>> kernel/bpf/log.c:435:59: warning: '%s' directive output may be truncated writing up to 12 bytes into a region of size between 3 and 64 [-Wformat-truncation=]
     435 |         snprintf(prefix, sizeof(prefix), "%s%s%s%s%s%s%s%s%s",
         |                                                           ^~
   kernel/bpf/log.c:435:9: note: 'snprintf' output between 1 and 74 bytes into a destination of size 64
     435 |         snprintf(prefix, sizeof(prefix), "%s%s%s%s%s%s%s%s%s",
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     436 |                  type & MEM_RDONLY ? "rdonly_" : "",
         |                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     437 |                  type & MEM_RINGBUF ? "ringbuf_" : "",
         |                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     438 |                  type & MEM_USER ? "user_" : "",
         |                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     439 |                  type & MEM_PERCPU ? "percpu_" : "",
         |                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     440 |                  type & MEM_RCU ? "rcu_" : "",
         |                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     441 |                  type & PTR_UNTRUSTED ? "untrusted_" : "",
         |                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     442 |                  type & PTR_TRUSTED ? "trusted_" : "",
         |                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     443 |                  type & PTR_UNSANITIZED ? "unsanitized_" : "",
         |                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     444 |                  type & MEM_ARENA ? "typed_arena_" : ""
         |                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     445 |         );
         |         ~


vim +435 kernel/bpf/log.c

   393	
   394	/* string representation of 'enum bpf_reg_type'
   395	 *
   396	 * Note that reg_type_str() can not appear more than once in a single verbose()
   397	 * statement.
   398	 */
   399	const char *reg_type_str(struct bpf_verifier_env *env, enum bpf_reg_type type)
   400	{
   401		char postfix[16] = {0}, prefix[64] = {0};
   402		static const char * const str[] = {
   403			[NOT_INIT]		= "?",
   404			[SCALAR_VALUE]		= "scalar",
   405			[PTR_TO_CTX]		= "ctx",
   406			[CONST_PTR_TO_MAP]	= "map_ptr",
   407			[PTR_TO_MAP_VALUE]	= "map_value",
   408			[PTR_TO_STACK]		= "fp",
   409			[PTR_TO_PACKET]		= "pkt",
   410			[PTR_TO_PACKET_META]	= "pkt_meta",
   411			[PTR_TO_PACKET_END]	= "pkt_end",
   412			[PTR_TO_FLOW_KEYS]	= "flow_keys",
   413			[PTR_TO_SOCKET]		= "sock",
   414			[PTR_TO_SOCK_COMMON]	= "sock_common",
   415			[PTR_TO_TCP_SOCK]	= "tcp_sock",
   416			[PTR_TO_TP_BUFFER]	= "tp_buffer",
   417			[PTR_TO_XDP_SOCK]	= "xdp_sock",
   418			[PTR_TO_BTF_ID]		= "ptr_",
   419			[PTR_TO_MEM]		= "mem",
   420			[PTR_TO_ARENA]		= "arena",
   421			[PTR_TO_BUF]		= "buf",
   422			[PTR_TO_FUNC]		= "func",
   423			[PTR_TO_INSN]		= "insn",
   424			[PTR_TO_MAP_KEY]	= "map_key",
   425			[CONST_PTR_TO_DYNPTR]	= "dynptr_ptr",
   426		};
   427	
   428		if (type & PTR_MAYBE_NULL) {
   429			if (base_type(type) == PTR_TO_BTF_ID)
   430				strscpy(postfix, "or_null_");
   431			else
   432				strscpy(postfix, "_or_null");
   433		}
   434	
 > 435		snprintf(prefix, sizeof(prefix), "%s%s%s%s%s%s%s%s%s",
   436			 type & MEM_RDONLY ? "rdonly_" : "",
   437			 type & MEM_RINGBUF ? "ringbuf_" : "",
   438			 type & MEM_USER ? "user_" : "",
   439			 type & MEM_PERCPU ? "percpu_" : "",
   440			 type & MEM_RCU ? "rcu_" : "",
   441			 type & PTR_UNTRUSTED ? "untrusted_" : "",
   442			 type & PTR_TRUSTED ? "trusted_" : "",
   443			 type & PTR_UNSANITIZED ? "unsanitized_" : "",
   444			 type & MEM_ARENA ? "typed_arena_" : ""
   445		);
   446	
   447		snprintf(env->tmp_str_buf, TMP_STR_BUF_LEN, "%s%s%s",
   448			 prefix, str[base_type(type)], postfix);
   449		return env->tmp_str_buf;
   450	}
   451	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
