Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556479;
	b=bJUMIZKoHHp3mc4DC1AyMOq3c6low03kJ+Gk11+SumQ6J1Zsshe4t5phqXKIHkgL5Psc
	 GdZ/e/KNpKsPxfgl78sIDNL1FRn8lGtAOen7VNa12VWvoK9qr4eBHxY2yPbXDqOj1YtgW
	 BAHAvdtKifz6yojMFaTzSPhCbuFc37KUu89DZrV0XKNSfBrDSPSFi92IFC6VnksugtCRR
	 00sqlYRGglprsy+dSgKbUasmL2iwGvh970QXyqnjKQ+hiG7/oLLV3n7Z67ObXdHQahhZF
	 fB0Fx6ozm1HrhIrHED7I92MVh+XrvJopInpqTcAdhGh0OLsHbYz5AkBErTZaQu2CByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556479;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9Nd8MNdVOKmCD6KhuUje6UP920crCjTRHRI+8MhykYE=;
	b=y1C5r57AZjJC+QhffvStBAD67P+5vRGudSx4562Zp7rktSA0UCxMMLdkMdNlneo3oVDb
	 qKY36yOQ9RNXZhUiGzEejXShS5oSvT/4/AWFMbClBqIXH0/8GuQ0O8kIrLeQZEl/1C9/W
	 33Z4zlk8pKXfdDiDDC7dmI1wqtcirq3Rz1NB5ESF131Mqv5V0Yps1u/MhlD50qb5yuMji
	 v1b9GCcDBYBZHiArznvcePEERdvT9A8NCVd1ptfkFGNXaRqaB+dafYoxaX6fJS1oBeq9X
	 7w+IxC9dCyVh6Tn/bRo0SmUCii/yqdrGMfMC4olhxmKeYFZamIp40V0af1IzdAtguLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dVAaOGcF;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C708606A6B6
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C708606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dVAaOGcF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556478; x=1828092478;
  h=date:from:to:cc:subject:message-id;
  bh=9Nd8MNdVOKmCD6KhuUje6UP920crCjTRHRI+8MhykYE=;
  b=dVAaOGcFfIoKDRiOFohg+U/WTwqfUTNDtZOcV5EnQWXE9DNiRqKkXkWa
   HcdG7HnFs0eWZQ8X4i+jsE73IU6rlQyT9E0pivhQBSs4j4++0qQZ6TPuW
   qw79NVveawlKqOB55GJV2qniNuQdOfjaHAmRTd/d6aErks6ugtvlJUi4W
   FoqrU/cg51hiA01pa+jzOTd78HdAAAjClx5+PYN1klW/syjG1SUiv3kSW
   rrAsUF9YAvjPIBb3WzsuYwMf7w6xT74K/wZDY4WZlndAIXu3/hpasEu/k
   lTMgoiDNs5+a4Ua5+redMoUFQyHc6A2JMtber/OWHs+jantr+LjQluEKp
   Q==;
X-CSE-ConnectionGUID: mqJHT4ZsTTavoOwDaALFMg==
X-CSE-MsgGUID: ORezIBAzT0qnKilyi/reNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498648"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498648"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: x9S7/WW8QEWL6VxuZUjY4w==
X-CSE-MsgGUID: 1Ed4ZScNSJuvEMovZvmDQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804010"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPH-000000004uD-1vsT;
	Sun, 06 Dec 2026 11:27:51 +0000
Date: Sun, 06 Dec 2026 12:27:37 +0100
From: kernel test robot <lkp@intel.com>
To: Julian Anastasov <ja@ssi.bg>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Florian Westphal <fw@strlen.de>
Subject: net/netfilter/ipvs/ip_vs_core.c:1732:36: sparse: sparse:
 cast truncates bits from constant value (ffff7fff becomes 7fff)
Message-ID: <20261204130833.615cRlog-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: b655388111cf7e43f70e49db64bdaa42bcb8a038 ipvs: add resizable hash tables
date:   9 months ago
config: sparc64-randconfig-r2305-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204130833.615cRlog-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204130833.615cRlog-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b655388111cf ("ipvs: add resizable hash tables")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204130833.615cRlog-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   net/netfilter/ipvs/ip_vs_core.c:179:31: sparse: sparse: Initializer entry defined twice
   net/netfilter/ipvs/ip_vs_core.c:179:31: sparse:   also defined here
   net/netfilter/ipvs/ip_vs_core.c:189:27: sparse: sparse: Initializer entry defined twice
   net/netfilter/ipvs/ip_vs_core.c:189:27: sparse:   also defined here
   net/netfilter/ipvs/ip_vs_core.c:197:35: sparse: sparse: Initializer entry defined twice
   net/netfilter/ipvs/ip_vs_core.c:197:35: sparse:   also defined here
   net/netfilter/ipvs/ip_vs_core.c:206:22: sparse: sparse: Initializer entry defined twice
   net/netfilter/ipvs/ip_vs_core.c:206:22: sparse:   also defined here
>> net/netfilter/ipvs/ip_vs_core.c:1732:36: sparse: sparse: cast truncates bits from constant value (ffff7fff becomes 7fff)

vim +1732 net/netfilter/ipvs/ip_vs_core.c

508f744c0de38f Julian Anastasov  2019-05-05  1712  
6aedd14b25dbcf Julian Anastasov  2019-07-03  1713  /* Check the GRE tunnel and return its header length */
6aedd14b25dbcf Julian Anastasov  2019-07-03  1714  static int ipvs_gre_decap(struct netns_ipvs *ipvs, struct sk_buff *skb,
6aedd14b25dbcf Julian Anastasov  2019-07-03  1715  			  unsigned int offset, __u16 af,
6aedd14b25dbcf Julian Anastasov  2019-07-03  1716  			  const union nf_inet_addr *daddr, __u8 *proto)
6aedd14b25dbcf Julian Anastasov  2019-07-03  1717  {
6aedd14b25dbcf Julian Anastasov  2019-07-03  1718  	struct gre_base_hdr _greh, *greh;
6aedd14b25dbcf Julian Anastasov  2019-07-03  1719  	struct ip_vs_dest *dest;
6aedd14b25dbcf Julian Anastasov  2019-07-03  1720  
6aedd14b25dbcf Julian Anastasov  2019-07-03  1721  	greh = skb_header_pointer(skb, offset, sizeof(_greh), &_greh);
6aedd14b25dbcf Julian Anastasov  2019-07-03  1722  	if (!greh)
6aedd14b25dbcf Julian Anastasov  2019-07-03  1723  		goto unk;
6aedd14b25dbcf Julian Anastasov  2019-07-03  1724  	dest = ip_vs_find_tunnel(ipvs, af, daddr, 0);
6aedd14b25dbcf Julian Anastasov  2019-07-03  1725  	if (!dest)
6aedd14b25dbcf Julian Anastasov  2019-07-03  1726  		goto unk;
6aedd14b25dbcf Julian Anastasov  2019-07-03  1727  	if (dest->tun_type == IP_VS_CONN_F_TUNNEL_TYPE_GRE) {
5832c4a77d6931 Alexander Lobakin 2024-03-27  1728  		IP_TUNNEL_DECLARE_FLAGS(flags);
6aedd14b25dbcf Julian Anastasov  2019-07-03  1729  		__be16 type;
6aedd14b25dbcf Julian Anastasov  2019-07-03  1730  
6aedd14b25dbcf Julian Anastasov  2019-07-03  1731  		/* Only support version 0 and C (csum) */
6aedd14b25dbcf Julian Anastasov  2019-07-03 @1732  		if ((greh->flags & ~GRE_CSUM) != 0)
6aedd14b25dbcf Julian Anastasov  2019-07-03  1733  			goto unk;
6aedd14b25dbcf Julian Anastasov  2019-07-03  1734  		type = greh->protocol;
6aedd14b25dbcf Julian Anastasov  2019-07-03  1735  		/* Later we can support also IPPROTO_IPV6 */
6aedd14b25dbcf Julian Anastasov  2019-07-03  1736  		if (type != htons(ETH_P_IP))
6aedd14b25dbcf Julian Anastasov  2019-07-03  1737  			goto unk;
6aedd14b25dbcf Julian Anastasov  2019-07-03  1738  		*proto = IPPROTO_IPIP;
5832c4a77d6931 Alexander Lobakin 2024-03-27  1739  
5832c4a77d6931 Alexander Lobakin 2024-03-27  1740  		gre_flags_to_tnl_flags(flags, greh->flags);
5832c4a77d6931 Alexander Lobakin 2024-03-27  1741  
5832c4a77d6931 Alexander Lobakin 2024-03-27  1742  		return gre_calc_hlen(flags);
6aedd14b25dbcf Julian Anastasov  2019-07-03  1743  	}
6aedd14b25dbcf Julian Anastasov  2019-07-03  1744  
6aedd14b25dbcf Julian Anastasov  2019-07-03  1745  unk:
6aedd14b25dbcf Julian Anastasov  2019-07-03  1746  	return 0;
6aedd14b25dbcf Julian Anastasov  2019-07-03  1747  }
6aedd14b25dbcf Julian Anastasov  2019-07-03  1748  

:::::: The code at line 1732 was first introduced by commit
:::::: 6aedd14b25dbcf6cfdf2da8569153d45b3e5d9fd ipvs: strip gre tunnel headers from icmp errors

:::::: TO: Julian Anastasov <ja@ssi.bg>
:::::: CC: Pablo Neira Ayuso <pablo@netfilter.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
