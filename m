Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353060;
	b=rv2wx2qsCfeLIajzVeRiCElNjJUcvlp9vgvWhDsl8aSdjMJ9WlPIK5IsYm+yAOfHxkq7
	 1pyJc5etQhp2FmHGHn70gN7sE6EtLHdP2hXxpOxkj1/8Xdo8E2GkeRbSwhRfdi2SAVVSf
	 I2YNSUOniYxZz4gQ/Clb4wrwxQgXRjkb7/+i3QEsM9GdO61SG9MA6XoyQROxYF0hKB5oe
	 HFarH62tY2LoX5JTXHBufea9Q4ZyoR5o03/rxrT+EKx4E1ReeXBrN+HIf4S+0v1SuDwzj
	 yjGNkLrhQzKC9m3VlRWo4haFD/qq+ZYalX+SuUkBHglurkNmNtwU0mA6eX4ib3gdZhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353060;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9pHp1+p3f9VT/HRG0Fk/CzM15+8UFUqXqG7pA8WCwFA=;
	b=w2cMHxz2saVcc/fUSNGk+fw8z4NYZzkHmw4PVImi7me6cQJcFIfXn29tusXQOzJ4Q2M9
	 acg9egU77qCWRqpHvYiZ/4dCwTO3dKHMxRigNfvE2YAva7Eu7lV7xJsj2XjlncYF19cqp
	 E1KsUm81vMH+yw48njyYbpdVfMz8dNmLsFEs27UqQOEJipZpLdVBHNhKZzrjak+8+LfTq
	 RKEBhWIRNcASYN+ZUZ1FCCfkd1A4D3HbScLjcMKIXjC59QIHjF5ZJqlEU2ZnRvgpB1QAt
	 xPGpBbIVVZCXlD9fHwDP1K8pmyB+7zzugDHKL9lkP62gK86dTtwNh7TjnZFhOK1u9Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f3cmQ9fe;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A37E606A32C
	for <oe-kbuild-all@lists.linux.dev>; Fri,  4 Dec 2026 02:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A37E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f3cmQ9fe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796353059; x=1827889059;
  h=date:from:to:cc:subject:message-id;
  bh=9pHp1+p3f9VT/HRG0Fk/CzM15+8UFUqXqG7pA8WCwFA=;
  b=f3cmQ9fe9euDElf3I4uyxGrux6qFCc6RrTFDYAK39AahDCKoGtMPRfm8
   hi9McwOlJGSpHScE+GH6ywXmmMyHe1m8udYL1qOerm9IHfYGOcb2Oo2nv
   OEFqXDP21e3OddFV28i5xYfpiNQPTAAugOOXcrcPJ4nd5m1uaBwQz+sWu
   ImvVMLef82jkivmV76q8WLr9fI7hTu5Jn1mxdwgHGAoZY6RsuFYqIJPIf
   epOKGlgdtPEFjUwkLGdMaBQGq1a5esInDidwqk4WtPri6W7h4TgxkwVVm
   3KQPGXAOkFkzPwUo5BtDSqgEMH9QRVOg22jynDxJWMqSSP0kIVzYYX0Wn
   g==;
X-CSE-ConnectionGUID: iHzWYpxvTEmkbl33vz223A==
X-CSE-MsgGUID: 71g1KUJdQXKuciyjDChpUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5433466"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5433466"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:57:39 -0800
X-CSE-ConnectionGUID: aXJ3CIVwTV+vkxcnH0ZP9A==
X-CSE-MsgGUID: ZUUKEd0tQK21g7K6SQpyrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13874861"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 03 Dec 2026 18:57:38 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZJUN-0000000049G-1ol2;
	Fri, 04 Dec 2026 02:57:35 +0000
Date: Fri, 04 Dec 2026 03:57:04 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-kiwi-6.1 550/550]
 fs/smb/client/connect.c:3004:20: sparse: sparse: incorrect type in assignment
 (different base types)
Message-ID: <20261204035036.16L2Naor-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android14-kiwi-6.1
head:   2dc8243e8005bf421458dfa77f5004eb833478a3
commit: 8e93857d8d5957136e070b2e1680c44bfafdd8dd [550/550] cifs: Fix establishing NetBIOS session for SMB2+ connection
config: i386-randconfig-2300-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204035036.16L2Naor-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204035036.16L2Naor-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204035036.16L2Naor-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> fs/smb/client/connect.c:3004:20: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned short [usertype] length @@     got restricted __be16 [usertype] @@
   fs/smb/client/connect.c:3004:20: sparse:     expected unsigned short [usertype] length
   fs/smb/client/connect.c:3004:20: sparse:     got restricted __be16 [usertype]

vim +3004 fs/smb/client/connect.c

  2958	
  2959	static int
  2960	ip_rfc1001_connect(struct TCP_Server_Info *server)
  2961	{
  2962		int rc = 0;
  2963		/*
  2964		 * some servers require RFC1001 sessinit before sending
  2965		 * negprot - BB check reconnection in case where second
  2966		 * sessinit is sent but no second negprot
  2967		 */
  2968		struct rfc1002_session_packet req = {};
  2969		struct msghdr msg = {};
  2970		struct kvec iov = {};
  2971		unsigned int len;
  2972		size_t sent;
  2973	
  2974		req.trailer.session_req.called_len = sizeof(req.trailer.session_req.called_name);
  2975	
  2976		if (server->server_RFC1001_name[0] != 0)
  2977			rfc1002mangle(req.trailer.session_req.called_name,
  2978				      server->server_RFC1001_name,
  2979				      RFC1001_NAME_LEN_WITH_NULL);
  2980		else
  2981			rfc1002mangle(req.trailer.session_req.called_name,
  2982				      DEFAULT_CIFS_CALLED_NAME,
  2983				      RFC1001_NAME_LEN_WITH_NULL);
  2984	
  2985		req.trailer.session_req.calling_len = sizeof(req.trailer.session_req.calling_name);
  2986	
  2987		/* calling name ends in null (byte 16) from old smb convention */
  2988		if (server->workstation_RFC1001_name[0] != 0)
  2989			rfc1002mangle(req.trailer.session_req.calling_name,
  2990				      server->workstation_RFC1001_name,
  2991				      RFC1001_NAME_LEN_WITH_NULL);
  2992		else
  2993			rfc1002mangle(req.trailer.session_req.calling_name,
  2994				      "LINUX_CIFS_CLNT",
  2995				      RFC1001_NAME_LEN_WITH_NULL);
  2996	
  2997		/*
  2998		 * As per rfc1002, @len must be the number of bytes that follows the
  2999		 * length field of a rfc1002 session request payload.
  3000		 */
  3001		len = sizeof(req.trailer.session_req);
  3002		req.type = RFC1002_SESSION_REQUEST;
  3003		req.flags = 0;
> 3004		req.length = cpu_to_be16(len);
  3005		len += offsetof(typeof(req), trailer.session_req);
  3006		iov.iov_base = &req;
  3007		iov.iov_len = len;
  3008		iov_iter_kvec(&msg.msg_iter, ITER_SOURCE, &iov, 1, len);
  3009		rc = smb_send_kvec(server, &msg, &sent);
  3010		if (rc < 0 || len != sent)
  3011			return (rc == -EINTR || rc == -EAGAIN) ? rc : -ECONNABORTED;
  3012	
  3013		/*
  3014		 * RFC1001 layer in at least one server requires very short break before
  3015		 * negprot presumably because not expecting negprot to follow so fast.
  3016		 * This is a simple solution that works without complicating the code
  3017		 * and causes no significant slowing down on mount for everyone else
  3018		 */
  3019		usleep_range(1000, 2000);
  3020	
  3021		return 0;
  3022	}
  3023	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
