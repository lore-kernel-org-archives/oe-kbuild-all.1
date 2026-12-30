Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628234;
	b=pt3s4H1AwH/jnLIfXe1AznDpU30ARA0jLQ+LuvBQ6qRTcfZrC13Mj8uAyWYQtxt6nG/z
	 sM0nfTJ3+qyDM8kpmGmGXLZD1kRyXPoqmWp4JxYQNIq/42MdFpvoavYN8IqvVTmgsCBJH
	 chbzwpQZh6kUudM+KaVLB3We1xK/r/AdyHfPT0sxbV4VzviaULkG8/zJYIfKedEcK9e+X
	 KGurB0ZChQR78s28T4k/Tw5J4D7qSZbEX5U4rV6GE4/IQhdU+Kvy107LmfRaJBu3y2nRL
	 QlJBGkt6aqJOpqf+dPwgOXqN/lPvUFwGgy7w61fCYC/H5sOSFtzMPZPYKlV9IpEzOxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628234;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QOjTqA3vhXv6ZLD4bVh4+mvvaCf0UlNj85eWlWRHZug=;
	b=j4d4hta2FVRtDXrAM05OeNWndxT4lVU+7bDk39E7Vdm4TC2sc5PCY6jscGuYg9EMLLyz
	 /XItkeEIdao0fHjr6p5fo9T4PfSzPbnjMTLJi+xFP9+0ruoKV4aUzCqrRI6k/y3y25MLT
	 +5lRfD5RQQY3QsrDeL42nDWKZvrAche3gXxRfaW3wlnUMHKqPc63IfGih+YlbLVPW6xCm
	 3Hrzi4e5nKfwXSQ9uQM6gLLlTQgPkhfFsUjg8tu9cvpe7dgoVERtqX39FZhVJvxbEQIZN
	 oIx/EiyPEpR77T2byDw1YQy7a6GucMsACR3nXN74B8H6zpsmCEHBPTjs4YYEoNi8WXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="c5hn74x/";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82016606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 10:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82016606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c5hn74x/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798628233; x=1830164233;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QOjTqA3vhXv6ZLD4bVh4+mvvaCf0UlNj85eWlWRHZug=;
  b=c5hn74x/lFA3AUQiTdrjtMCtWxK5gH6iuO1ypsZwsSCIOhFRnvOJ+umo
   4n2qtZ7pWkzofsZZHB6PjiYhF+RH7VqmlnVQhUK9ut9w6Ly51VzVmr1TF
   LOhlXVyeML6Wh4+Odc5V1D0y508SZsAlqsAqtP+MIMFoHq7joTJ3hfWOE
   FQXowUvTThxKack8/MzzsnxNoceUyaM/INv1gtnHtHW9uDl0KTXN7jMvt
   /qXOdJTb+gXlkxYYfLWycVr3uCWFurDvV6PgB1K9503jJaqvDdFBRpynK
   xqunF3BD6M0NHkfpj4IOg+DjKpagvQ5nyZkYEFTVN42WMKTOPasEty6dF
   A==;
X-CSE-ConnectionGUID: HJjF4UveQ7S1azJYpP9f7w==
X-CSE-MsgGUID: TPJKS01uQzilKlMsT6LiQw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7567360"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7567360"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 02:57:13 -0800
X-CSE-ConnectionGUID: vBRDTFfzQLCMiiMmTg0YqQ==
X-CSE-MsgGUID: qFSAvvCTQmKGbGpujT5ktg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20330332"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 30 Dec 2026 02:57:12 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xirMj-00000000Jn8-3lwO;
	Wed, 30 Dec 2026 10:57:09 +0000
Date: Wed, 30 Dec 2026 18:56:52 +0800
From: kernel test robot <lkp@intel.com>
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH RFC net-next v2 3/5] net: leave a disabled UDP checksum
 alone under CHECKSUM_PARTIAL
Message-ID: <20261230185300.GFO9TSLp-lkp@intel.com>
References: <20261228024749.1312869-4-lvjunyu@cmss.chinamobile.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228024749.1312869-4-lvjunyu@cmss.chinamobile.com>

Hi lvjunyu,

[This is a private test report for your RFC patch.]
kernel test robot noticed the following build errors:

[auto build test ERROR on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/lvjunyu/net-update-complete-checksums-in-inet_proto_csum_replace/20261222-172046
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261228024749.1312869-4-lvjunyu%40cmss.chinamobile.com
patch subject: [PATCH RFC net-next v2 3/5] net: leave a disabled UDP checksum alone under CHECKSUM_PARTIAL
config: nios2-allmodconfig (https://download.01.org/0day-ci/archive/20261230/20261230185300.GFO9TSLp-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230185300.GFO9TSLp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230185300.GFO9TSLp-lkp@intel.com/

All errors (new ones prefixed by >>):

   net/netfilter/nf_flow_table_core.c: In function 'nf_flow_nat_port_udp':
>> net/netfilter/nf_flow_table_core.c:647:28: error: implicit declaration of function 'skb_csum_is_seed'; did you mean 'skb_csum_is_sctp'? [-Werror=implicit-function-declaration]
     647 |         if (udph->check || skb_csum_is_seed(&udph->check, skb)) {
         |                            ^~~~~~~~~~~~~~~~
         |                            skb_csum_is_sctp
   cc1: some warnings being treated as errors
--
   net/netfilter/nf_flow_table_ip.c: In function 'nf_flow_nat_ip_udp':
>> net/netfilter/nf_flow_table_ip.c:61:28: error: implicit declaration of function 'skb_csum_is_seed'; did you mean 'skb_csum_is_sctp'? [-Werror=implicit-function-declaration]
      61 |         if (udph->check || skb_csum_is_seed(&udph->check, skb)) {
         |                            ^~~~~~~~~~~~~~~~
         |                            skb_csum_is_sctp
   cc1: some warnings being treated as errors
--
   net/openvswitch/actions.c: In function 'update_ip_l4_checksum':
>> net/openvswitch/actions.c:340:42: error: implicit declaration of function 'skb_csum_is_seed'; did you mean 'skb_csum_is_sctp'? [-Werror=implicit-function-declaration]
     340 |                         if (uh->check || skb_csum_is_seed(&uh->check, skb)) {
         |                                          ^~~~~~~~~~~~~~~~
         |                                          skb_csum_is_sctp
   cc1: some warnings being treated as errors
--
   net/sched/act_nat.c: In function 'tcf_nat_act':
>> net/sched/act_nat.c:201:36: error: implicit declaration of function 'skb_csum_is_seed'; did you mean 'skb_csum_is_sctp'? [-Werror=implicit-function-declaration]
     201 |                 if (udph->check || skb_csum_is_seed(&udph->check, skb)) {
         |                                    ^~~~~~~~~~~~~~~~
         |                                    skb_csum_is_sctp
   cc1: some warnings being treated as errors
--
   net/ipv6/ila/ila_common.c: In function 'ila_csum_adjust_transport':
>> net/ipv6/ila/ila_common.c:99:42: error: implicit declaration of function 'skb_csum_is_seed'; did you mean 'skb_csum_is_sctp'? [-Werror=implicit-function-declaration]
      99 |                         if (uh->check || skb_csum_is_seed(&uh->check, skb)) {
         |                                          ^~~~~~~~~~~~~~~~
         |                                          skb_csum_is_sctp
   cc1: some warnings being treated as errors


vim +647 net/netfilter/nf_flow_table_core.c

   640	
   641	static void nf_flow_nat_port_udp(struct sk_buff *skb, unsigned int thoff,
   642					 __be16 port, __be16 new_port)
   643	{
   644		struct udphdr *udph;
   645	
   646		udph = (void *)(skb_network_header(skb) + thoff);
 > 647		if (udph->check || skb_csum_is_seed(&udph->check, skb)) {
   648			inet_proto_csum_replace2(&udph->check, skb, port,
   649						 new_port, false);
   650			if (!udph->check)
   651				udph->check = CSUM_MANGLED_0;
   652		}
   653	}
   654	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
