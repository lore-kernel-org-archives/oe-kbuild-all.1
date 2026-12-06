Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556600;
	b=45zl415R5n6C8NJSL4jSw6g3WLKmlST56HRN8kuY8/H9yGeqn2JkER6wPpl4iNdSGs4u
	 Wev+pUa6xmUGGQleh/sPaWVp2K/CEHXUArxoxr+RGLmSQo7NL36ov0kmrD7jGoUUPtbE7
	 At2gglXICs1owI4XSEh/ekRgYMs56lhzpCtUjjjxa4k/LJN1usoLFT3H2SPpILek7Cv2f
	 fP5+i9sidu0RhcBuQ+/QrLtr9TuqhMfgKn5xLFOC7EszGQ4oAwLbfomoMgRMYS3oNEMBN
	 JrKnvDwTBPm6iF+JgTK1BCD54Z7O6ChpVdeI95zG8p5eGrGHzDMSQnMo+TJi6ih0yDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556600;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kxgbKgn2YCzqxBunJB7E+qdkCP45SgW703sj+hfoBGY=;
	b=eg4NiOevcgz7BCoymXeehWPVImdb5w52GDDbNjeZwcCQxc3LHcNsUHuKO8mT98k1qv0+
	 0e4hdWYq7CJIR+BH8iBWto/fMSEfJmE/u17ftca/wlc6oqJQWUNIq83Z6HnNPwGyDJDaJ
	 d6clPngHfudfLDa7Y5Ubw1ivxVteYb1KLp8hMsJBVb6CwoSLfRA1GUBRsKq4tyqphh152
	 DWhx0Jhp1jJXG9luXbCeUfDY/CCosvOWZVICK5RoERlGPXRwISsfyJfC1UohOxTOn8Awk
	 Pwkz2PvAxDiqDaLlcZvZqS4yRSxV4bxengEIBGCjgjTj+1vXeYmCGMb04KklDPQbeSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F2Q4bqXF;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BA0606A682
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BA0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F2Q4bqXF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556600; x=1828092600;
  h=date:from:to:cc:subject:message-id;
  bh=kxgbKgn2YCzqxBunJB7E+qdkCP45SgW703sj+hfoBGY=;
  b=F2Q4bqXFc+9D+Ng6KQvRB8BB/NB2gXDR6ggh33SvnAQQg/BJoZzqWKMb
   hqqB/2U70pydEljPlOzdSyR1Gr7/XT9nQA+0fCILAYvzpli3eeJQ5gw+1
   AbdXPm+Hkpvh2n+GpJadOJwdFCtAeaVrn4MfUukA4SBJYnRhWd+5cuRj/
   hG17Bw3ZiIZIp2k+LmybMFwfmDvR6PLZhXfiC9uXA6v9XQ3e6PlRK5c+w
   ljMgukTN/vi/3Bh/GlEZwc5mgG5WJz7nix1Zib+mvmY5i+XLeo0QhV06b
   xjs4pbkGscM5XhvpjqV8sBwhLDV1wmwe6vDRLfozv4sAp0I7vN4DB04qA
   A==;
X-CSE-ConnectionGUID: njjic98rQOK1nmkpndGugw==
X-CSE-MsgGUID: GGK5/qK6QlCa2B/ppC3Dtw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455595"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455595"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: b2aR6JV4QNipBFIGMLnxQw==
X-CSE-MsgGUID: YFgbwwcTQSyWUWrZQYToQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693643"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004yh-1C41;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:43 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:fermata 104/583] net/ipv4/tcp_xdp.c:506:28:
 warning: 'fake' is used uninitialized
Message-ID: <20261206062012.fQswlhT6-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux fermata
head:   3030a1fbc882804adf2ac90a5915795cc2890453
commit: b49d3449c239011cef7e59bea5fe5584b53c34c4 [104/583] net: Let a sender skip the egress hooks for one transmission
config: i386-randconfig-2105-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206062012.fQswlhT6-lkp@intel.com/config)
compiler: gcc-12 (Debian 12.4.0-5) 12.4.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206062012.fQswlhT6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206062012.fQswlhT6-lkp@intel.com/

All warnings (new ones prefixed by >>):

   net/ipv4/tcp_xdp.c: In function 'bpf_xdp_tcp_recv':
>> net/ipv4/tcp_xdp.c:506:28: warning: 'fake' is used uninitialized [-Wuninitialized]
     506 |         struct xdp_tcp_skb fake;
         |                            ^~~~
   net/ipv4/tcp_xdp.c:506:28: note: 'fake' declared here
     506 |         struct xdp_tcp_skb fake;
         |                            ^~~~
   net/ipv4/tcp_xdp.c: In function 'bpf_xdp_tcp_consume':
   net/ipv4/tcp_xdp.c:577:28: warning: 'fake' is used uninitialized [-Wuninitialized]
     577 |         struct xdp_tcp_skb fake;
         |                            ^~~~
   net/ipv4/tcp_xdp.c:577:28: note: 'fake' declared here
     577 |         struct xdp_tcp_skb fake;
         |                            ^~~~


vim +/fake +506 net/ipv4/tcp_xdp.c

8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  471  
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  472  /**
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  473   * bpf_xdp_tcp_recv - receive a data segment on its connection, if it is next
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  474   * @ctx: the frame
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  475   * @info: what happened, and where the payload is
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  476   * @info__sz: the size of @info
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  477   *
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  478   * Returns the socket, with a reference, when the frame is an IPv4 or IPv6 TCP
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  479   * data segment for an established socket of the receiving netns; NULL
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  480   * otherwise, with nothing done. info->status then says what became of the
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  481   * segment under the socket lock:
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  482   *
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  483   * BPF_XDP_TCP_RECEIVED: the new part of the segment was taken, as
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  484   * tcp_rcv_established()'s fast path takes a segment, except that the data is
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  485   * counted as received and read rather than queued. The payload range in @info
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  486   * is the program's to read; a FIN is flagged. The program answers the segment,
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  487   * or redirects the frame, and returns anything but XDP_PASS.
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  488   *
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  489   * BPF_XDP_TCP_OUT_OF_ORDER: the segment is within the window but beyond the
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  490   * receive cursor. BPF_XDP_TCP_BUSY: the segment is next, but the socket is
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  491   * owned by its user or the stack holds unread data. In both cases nothing was
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  492   * done, and the program passes the frame to the stack.
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  493   *
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  494   * BPF_XDP_TCP_DUPLICATE: nothing new in it; it was D-SACKed and acknowledged,
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  495   * drop it. BPF_XDP_TCP_PASS: outside the window, or something handled here
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  496   * cannot be, pass it to the stack.
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  497   *
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  498   * Segments of one connection are received in sequence whichever CPUs they
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  499   * arrive on, and never twice; what the program does with the payload it
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  500   * serializes itself if it has to.
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  501   */
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  502  __bpf_kfunc struct sock *bpf_xdp_tcp_recv(struct xdp_md *ctx, struct bpf_xdp_tcp_info *info,
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  503  					  u32 info__sz)
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  504  {
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  505  	struct xdp_buff *xdp = (struct xdp_buff *)ctx;
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06 @506  	struct xdp_tcp_skb fake;
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  507  	struct xdp_tcp_hdrs h;
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  508  	struct sock *sk;
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  509  
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  510  	if (info__sz != sizeof(*info))
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  511  		return NULL;
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  512  	sk = xdp_tcp_find(xdp, &h);
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  513  	if (!sk)
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  514  		return NULL;
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  515  	xdp_tcp_info(xdp, &h, sk, info);
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  516  	xdp_tcp_build_skb(&fake, &h);
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  517  	bh_lock_sock_nested(sk);
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  518  	info->status = xdp_tcp_rcv(sk, &h, &fake, true, info);
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  519  	bh_unlock_sock(sk);
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  520  	return sk;
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  521  }
8084ac46db1f97 Kumar Kartikeya Dwivedi 2026-10-06  522  

:::::: The code at line 506 was first introduced by commit
:::::: 8084ac46db1f9761ddeeb2206733cb9bb7762630 tcp: Add kfuncs that receive in-order TCP segments from XDP

:::::: TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>
:::::: CC: Kumar Kartikeya Dwivedi <memxor@gmail.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
