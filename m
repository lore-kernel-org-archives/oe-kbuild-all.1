Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047578;
	b=ThKpNeYz5rjQWwMhsjlc/1G+TEKClEL38u+eL7WlHfMOm43W/id7ZZCPkfj8uP5NKnNF
	 Rq5pJ2JtEFe4S1VMIsTKNKvJkm7QvGY3VpjXBbSN4BGwHJdY89G+q9a1+hwZpxPWa6GZN
	 TOo1E8Yl1a3VEARvNckdJEPOIzVKU0lrudaMvcJLtQ7CNG7xq9eBJlYbcJ754uFpvFVQq
	 MKNCJUWBbNRi4Nfg+0Zc1WpF39Ex+En5ru7E6KLnHYy909XeCnO4TOfPdgKUym5N+1SmE
	 FuMoX5ipFfGSAknfhQ+2e870XtOzr/Y0Bik/2mHizych5fm1l7dxQ5DcNOQ7fwV/+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047578;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=faQ4ZbJmQC/d9iegm5NjSI42zdsOc+wiOVdjDpXaF4k=;
	b=yz0ZlTgkqofndko+2yfafsed4JMWFkuxzDjl62XWbiSGtcQEq+dtORiGQSR8aGvW4egx
	 11imX/GI/0c0YekGeiws4ou/9yIsTdWku+QdOZa42QeyrqxdbXYRZ9CL9k1EgJTJHNem6
	 P6+VYHsZDV0BeHjFfbN2M+xtiQjyltMzcFUZoIWpwfdFd7RZw1LnnenvSDqLLU5jYcue3
	 n6KE+Sbfn8MNDK/yD3t9oo4ypTHoxV6YqD67sp9vzKlFs1hH7ADQV+mxnklweVjleqfMB
	 FX8hIBw/IfVwcChb3htUI0OSTCEF3urAM1RIwynbXzR5MkQkijwIMUzrPvuedoYMhiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B+h0mTpD;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FDB606A334
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 17:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72FDB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B+h0mTpD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798047577; x=1829583577;
  h=date:from:to:cc:subject:message-id;
  bh=faQ4ZbJmQC/d9iegm5NjSI42zdsOc+wiOVdjDpXaF4k=;
  b=B+h0mTpDBkdaSI0hmmjyvf5LAZ8eFdC8VVneN1nCRZaI8OE8MqSFlZl4
   nrfN3A7KhlplEa/hDUrEiI1+uLbqKECCAD3qK5UgvXZiHgNj7tRI8j9Mg
   FeQuvVveaP8RI6vHO4iy5D6qrM20BI2zMmUlWAvlm360TQe1vVB0xI37t
   pXxfihOh/F/rVgDQk++PcJm+Zz8YS+UrcJUDnUBdxUdFhDFD+KkcQKQGI
   3qUdM2/jw9UWVKhmhz/n9iZ5Oss5wXKP62midxaBnlv/qp0be4vl8oyox
   z7bthI/vnq2i14lZUjZ1WWQbdOxO/iEQYYiR7Sqq6NgKmhyEi5zGcUDpx
   g==;
X-CSE-ConnectionGUID: /Rmahcs3TPiCBhVrQzoRGw==
X-CSE-MsgGUID: HY02csKbRGub1QhXc5qJCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7305840"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7305840"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 09:39:37 -0800
X-CSE-ConnectionGUID: 6DvhSKWGQDGdSXDXbpUjPg==
X-CSE-MsgGUID: wCmI3OixSJugo5rqvBqn5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="16496458"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 23 Dec 2026 09:39:35 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgQJI-000000001Pf-2lU3;
	Wed, 23 Dec 2026 17:39:32 +0000
Date: Wed, 23 Dec 2026 18:39:22 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 18/18]
 drivers/virt/gunyah/rsc_mgr_rpc.c:222:24: sparse: sparse: incorrect type in
 assignment (different base types)
Message-ID: <20261223182930.LVIyCFzO-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   24ed9ed6cd5a870ca1d9053c5df39830c31aa767
commit: ee334bab464b2d240f3144c29e9cfcd256ea7afb [18/18] FROMLIST: gunyah: rsc_mgr: Add memory parcel RPC
config: arm64-randconfig-r2311-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223182930.LVIyCFzO-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223182930.LVIyCFzO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223182930.LVIyCFzO-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/virt/gunyah/rsc_mgr_rpc.c:222:24: sparse: sparse: incorrect type in assignment (different base types) @@     expected restricted __le16 [usertype] n_entries @@     got restricted __le32 [usertype] @@
   drivers/virt/gunyah/rsc_mgr_rpc.c:222:24: sparse:     expected restricted __le16 [usertype] n_entries
   drivers/virt/gunyah/rsc_mgr_rpc.c:222:24: sparse:     got restricted __le32 [usertype]

vim +222 drivers/virt/gunyah/rsc_mgr_rpc.c

   162	
   163	/**
   164	 * gunyah_rm_mem_share() - Share memory with other virtual machines.
   165	 * @rm: Handle to a Gunyah resource manager
   166	 * @p: Information about the memory to be shared.
   167	 *
   168	 * Sharing keeps Linux's access to the memory while the memory parcel is shared.
   169	 */
   170	int gunyah_rm_mem_share(struct gunyah_rm *rm, struct gunyah_rm_mem_parcel *p)
   171	{
   172		u32 message_id = p->n_acl_entries == 1 ? GUNYAH_RM_RPC_MEM_LEND :
   173							 GUNYAH_RM_RPC_MEM_SHARE;
   174		size_t msg_size, initial_mem_entries = p->n_mem_entries, resp_size;
   175		struct gunyah_rm_mem_share_req_acl_section *acl;
   176		struct gunyah_rm_mem_share_req_mem_section *mem;
   177		struct gunyah_rm_mem_share_req_header *req_header;
   178		size_t acl_size, mem_size;
   179		u32 *attr_section;
   180		bool need_append = false;
   181		__le32 *resp;
   182		void *msg;
   183		int ret;
   184	
   185		if (!p->acl_entries || !p->n_acl_entries || !p->mem_entries ||
   186		    !p->n_mem_entries || p->n_acl_entries > U8_MAX ||
   187		    p->mem_handle != GUNYAH_MEM_HANDLE_INVAL)
   188			return -EINVAL;
   189	
   190		if (initial_mem_entries > GUNYAH_RM_MAX_MEM_ENTRIES) {
   191			initial_mem_entries = GUNYAH_RM_MAX_MEM_ENTRIES;
   192			need_append = true;
   193		}
   194	
   195		acl_size = struct_size(acl, entries, p->n_acl_entries);
   196		mem_size = struct_size(mem, entries, initial_mem_entries);
   197	
   198		/* The format of the message goes:
   199		 * request header
   200		 * ACL entries (which VMs get what kind of access to this memory parcel)
   201		 * Memory entries (list of memory regions to share)
   202		 * Memory attributes (currently unused, we'll hard-code the size to 0)
   203		 */
   204		msg_size = sizeof(struct gunyah_rm_mem_share_req_header) + acl_size +
   205			   mem_size +
   206			   sizeof(u32); /* for memory attributes, currently unused */
   207	
   208		msg = kzalloc(msg_size, GFP_KERNEL);
   209		if (!msg)
   210			return -ENOMEM;
   211	
   212		req_header = msg;
   213		acl = (void *)req_header + sizeof(*req_header);
   214		mem = (void *)acl + acl_size;
   215		attr_section = (void *)mem + mem_size;
   216	
   217		req_header->mem_type = p->mem_type;
   218		if (need_append)
   219			req_header->flags |= GUNYAH_MEM_SHARE_REQ_FLAGS_APPEND;
   220		req_header->label = cpu_to_le32(p->label);
   221	
 > 222		acl->n_entries = cpu_to_le32(p->n_acl_entries);
   223		memcpy(acl->entries, p->acl_entries,
   224		       flex_array_size(acl, entries, p->n_acl_entries));
   225	
   226		mem->n_entries = cpu_to_le16(initial_mem_entries);
   227		memcpy(mem->entries, p->mem_entries,
   228		       flex_array_size(mem, entries, initial_mem_entries));
   229	
   230		/* Set n_entries for memory attribute section to 0 */
   231		*attr_section = 0;
   232	
   233		ret = gunyah_rm_call(rm, message_id, msg, msg_size, (void **)&resp,
   234				     &resp_size);
   235		kfree(msg);
   236	
   237		if (ret)
   238			return ret;
   239	
   240		p->mem_handle = le32_to_cpu(*resp);
   241		kfree(resp);
   242	
   243		if (need_append) {
   244			ret = gunyah_rm_mem_append(
   245				rm, p->mem_handle, &p->mem_entries[initial_mem_entries],
   246				p->n_mem_entries - initial_mem_entries);
   247			if (ret) {
   248				gunyah_rm_mem_reclaim(rm, p);
   249				p->mem_handle = GUNYAH_MEM_HANDLE_INVAL;
   250			}
   251		}
   252	
   253		return ret;
   254	}
   255	ALLOW_ERROR_INJECTION(gunyah_rm_mem_share, ERRNO);
   256	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
