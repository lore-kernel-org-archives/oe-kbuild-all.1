Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032211;
	b=GTAPxnmgdmeOOZ/00UtFe9/N+cL9UD4YDylIkGEA1MXNySWdnShcN/A6R+XlCUg9R8UB
	 hZZn6g1NEaJRD9dhCp5BWUtu+YOeh7dwxEdrD6dsBRioZbOX/s6tWT4bPDUy0lp4pKwDE
	 vzAL5rgbeAIVxs2y8OTHzh0kaX2gImTpdWTibs1sYBPuA7/k4TpUyuopTtxp2H0+hjYxL
	 d8iATf6etGvd+ApldNJp9wgxsSzcTJF7G349/0Mul3g3qFEly50GrxgU+MdPxbVJfVn0b
	 lYYDmxB4eCzAVj4etjHxfYMjVBcOLHsE42PfINJLwObprhXlrVPYSpv+8bEnPIxh9Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032211;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jTwvoIbA9bIN5dgb8blqkxwujL0DBlwnzcJDZPBnv7I=;
	b=gbJMQbN08efC7qYOkzisUjsi23HAxMrgPi8kLXORd+weh7Z+wrS9lHXT1O5GtAxp6OJd
	 5q3lFX+lL9Cqx7VRv/M26yLxbvnzmH61rv4KjzUNgZSbzQmhW/mL4Bb5N5Znv3V2YfwF/
	 sjMyIJq7bm/imcknf/pMZ13fkU0KUCOyKpsNESRTq+zxHuXHsPskQ9SunVidHt/m2ntLZ
	 dV1ZjRt1c6Lw4JPxg6L2FF9sVYXJTVezNOx5vBwGcw4FiViGkOOCys+Wk5NoYGzILgugR
	 2CUY7n/xZzBq4gyPiIVR6BK9bOWJqRe4cNFvOCBMoDr+W7CUoDFfGjkQt31t/VVgQUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RWOzABFk;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BAE606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 13:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RWOzABFk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798032211; x=1829568211;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=jTwvoIbA9bIN5dgb8blqkxwujL0DBlwnzcJDZPBnv7I=;
  b=RWOzABFkRmiULZfMSsqshnWJAjNg4GfuNXC4rgyY04INrG+VcIQW/PHg
   //++69PCpEK5XL86ebsJBJFEUrWs0S9MT92/v+HfbFSL1ZDOz7f/J0lrB
   +ZthW75WK2Km9AasqEUD/vFco064ChaRmYt8vaiZeSkCEuAppEhQt5jNE
   x3jwhBfVb4Dhg2uasSHZQ+AbB/WJ7OxROkZ5Qv8ks74fPq6cCfe6+rR4l
   w7CfqJUa6lEs24T3gUsHqhSfevrgt6IHF6DGb/ubjY6T3awKikkKRM/2C
   54Ol4IyTxqVDhfN0zXDtfPrwn+8dcfeJrVeub2u8gS6CmBAjn6sU+QouJ
   w==;
X-CSE-ConnectionGUID: 6691VJWySkaSVVX3PAZQ7Q==
X-CSE-MsgGUID: xGXTsF5CQX21Pw+QxzmWhA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7121053"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7121053"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 05:23:30 -0800
X-CSE-ConnectionGUID: qCEpdyZeRhKXgqxQBQtfCg==
X-CSE-MsgGUID: l2di3yxyQVWds4U3qP9bdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19620859"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 23 Dec 2026 05:23:28 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgMJS-000000001Jr-2yKd;
	Wed, 23 Dec 2026 13:23:26 +0000
Date: Wed, 23 Dec 2026 14:22:38 +0100
From: kernel test robot <lkp@intel.com>
To: Mike Snitzer <snitzer@kernel.org>, Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-nfs@vger.kernel.org
Subject: Re: [PATCH] NFS: Commit O_DIRECT writes to the DS when the layout
 came late
Message-ID: <20261223141334.mZ3zeGKT-lkp@intel.com>
References: <20261223025404.99246-1-snitzer@kernel.org>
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
In-Reply-To: <20261223025404.99246-1-snitzer@kernel.org>

Hi Mike,

kernel test robot noticed the following build errors:

[auto build test ERROR on 089be476fb959ce5a348be492fbb8b707e976f7e]

url:    https://github.com/intel-lab-lkp/linux/commits/Mike-Snitzer/NFS-Commit-O_DIRECT-writes-to-the-DS-when-the-layout-came-late/20261222-215403
base:   089be476fb959ce5a348be492fbb8b707e976f7e
patch link:    https://lore.kernel.org/r/20261223025404.99246-1-snitzer%40kernel.org
patch subject: [PATCH] NFS: Commit O_DIRECT writes to the DS when the layout came late
config: openrisc-defconfig (https://download.01.org/0day-ci/archive/20261223/20261223141334.mZ3zeGKT-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223141334.mZ3zeGKT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223141334.mZ3zeGKT-lkp@intel.com/

All errors (new ones prefixed by >>):

   fs/nfs/direct.c: In function 'nfs_direct_write_completion':
>> fs/nfs/direct.c:790:41: error: 'struct pnfs_ds_commit_info' has no member named 'ops'
     790 |         if (hdr->lseg && !dreq->ds_cinfo.ops)
         |                                         ^


vim +790 fs/nfs/direct.c

   765	
   766	static void nfs_direct_write_completion(struct nfs_pgio_header *hdr)
   767	{
   768		struct nfs_direct_req *dreq = hdr->dreq;
   769		struct nfs_commit_info cinfo;
   770		struct inode *inode = dreq->inode;
   771		int flags = NFS_ODIRECT_DONE;
   772	
   773		trace_nfs_direct_write_completion(dreq);
   774	
   775		nfs_init_cinfo_from_dreq(&cinfo, dreq);
   776	
   777		spin_lock(&dreq->lock);
   778		if (test_bit(NFS_IOHDR_REDO, &hdr->flags)) {
   779			spin_unlock(&dreq->lock);
   780			goto out_put;
   781		}
   782	
   783		nfs_direct_count_bytes(dreq, hdr);
   784		if (test_bit(NFS_IOHDR_UNSTABLE_WRITES, &hdr->flags) &&
   785		    !test_bit(NFS_IOHDR_ERROR, &hdr->flags)) {
   786			if (!dreq->flags)
   787				dreq->flags = NFS_ODIRECT_DO_COMMIT;
   788			flags = dreq->flags;
   789		}
 > 790		if (hdr->lseg && !dreq->ds_cinfo.ops)
   791			pnfs_init_ds_commit_info_ops(&dreq->ds_cinfo, inode);
   792		spin_unlock(&dreq->lock);
   793	
   794		spin_lock(&inode->i_lock);
   795		nfs_direct_file_adjust_size_locked(inode, dreq->io_start, dreq->count);
   796		nfs_update_delegated_mtime_locked(dreq->inode);
   797		spin_unlock(&inode->i_lock);
   798	
   799		while (!list_empty(&hdr->pages)) {
   800			struct nfs_page *req;
   801	
   802			req = nfs_list_entry(hdr->pages.next);
   803			nfs_list_remove_request(req);
   804			if (flags == NFS_ODIRECT_DO_COMMIT) {
   805				kref_get(&req->wb_kref);
   806				memcpy(&req->wb_verf, &hdr->verf.verifier,
   807				       sizeof(req->wb_verf));
   808				nfs_mark_request_commit(req, hdr->lseg, &cinfo,
   809					hdr->ds_commit_idx);
   810			} else if (flags == NFS_ODIRECT_RESCHED_WRITES) {
   811				kref_get(&req->wb_kref);
   812				nfs_mark_request_commit(req, NULL, &cinfo, 0);
   813			}
   814			nfs_unlock_and_release_request(req);
   815		}
   816	
   817	out_put:
   818		if (put_dreq(dreq))
   819			nfs_direct_write_complete(dreq);
   820		hdr->release(hdr);
   821	}
   822	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
