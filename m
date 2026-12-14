Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287595;
	b=Q7C/yA4sSEth4I/Z8rSTb3G4hzeVOBY6V98wf/DwqbP9i2YN+orIniwrrmDOSWxJqo57
	 bVSt1kwVIZjOGma4Peqqp/x5zjQ/bFRlWp1gFDTX9Id1IJe5x3pkzuRmeYRnkjPy7lANx
	 9z8Zm8HdhZEQRoFPiOk/oT3lsSfGMfW4LPPlpjatFwcKANmPK0H2MVQPmLBLs0Uq0o68s
	 jEVqjebNxt4oJxS2lqagDWxeIq2gvfYYWrHAFx7my9ZISQtNUE0v7DHrHypTjj5frEgs8
	 eRVrrUL8rLwkFb1Yjo5e8v5LbDlh3pfwwcpx0F+gPMCfrBudSFTnF7Oym3mhGxl6xpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287595;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pNEAHnCuThhuwatj3MyqU1PvjPUwzx7CP9nlgVajuZw=;
	b=L7h60C9kULX79ql8XlXse7wG2OSBblvF8xHLDYV/+zwxtrL4EkDm5UadNNjh2bCajWu5
	 QVcSRejnCXv0MXYVXqBgfNgy67G6VhHu/ScT3jE6hrRWIcKJIpM7YlXNhisydSt9vg7d1
	 0VG1ANI7MCGJffNGtwKR5+/ZZ4tXDZNxPdbIxF6kp/GR9TydUiYgcC8ZJV8+W2HWg50mJ
	 mYIB8CBLFUzYRgo3iu06dTjVog/nODMGRRMZ5FudSQm8NJXPVrfRkMBFO9RH0i74BkS/k
	 kxpQz19Xgcmk9iIUfHZgWbijuD2TrkmP72FZNwEHRVhHacpkEnRmB4FzRDFS5lFRaPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DSw5KMFp;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B761A606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 22:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B761A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DSw5KMFp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797287595; x=1828823595;
  h=date:from:to:cc:subject:message-id;
  bh=pNEAHnCuThhuwatj3MyqU1PvjPUwzx7CP9nlgVajuZw=;
  b=DSw5KMFp3L3FN02G68cG5iGqkuZW6yFiv4ertUQWCX0cboaXtx+UyqWe
   uytidK3/z2nE73mXopO8d6V2ow9wI0bxvlVnA9OvsGfLuKE+R3qLh22ny
   egKSqkcgKQ+JG2jkkBAqEOTU1Djufq8DtrLQiVqLOAsQFPGpMwhDK9GWK
   IPEfLIhPuxrh+vwmXCIy0IHxDJ7DsTGt9/D4Ra5RR3BQtEfRixeVjGLdt
   JLvpsBCJtANgu+pp2D3W4zBWfvjT+dUfto3L6EigGxyN5U4G0ppSWRs9T
   qN3UjeIfSYM3ixqq3vhhZ7UAxekYor59WU3EhA248J6tQnXR/nlm6ifZ0
   g==;
X-CSE-ConnectionGUID: +LZxPbGeQKOaXhiWQNBkyw==
X-CSE-MsgGUID: FTN9dj6AQpyiq5YpBZJscw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6203289"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6203289"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 14:33:15 -0800
X-CSE-ConnectionGUID: H6bZyZh5SPqM2wh0qftfgA==
X-CSE-MsgGUID: YvmIyIXvRk6x3dhpo5ngpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="18778520"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 14 Dec 2026 14:33:13 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdEbX-000000002yb-0qNc;
	Mon, 14 Dec 2026 22:33:11 +0000
Date: Mon, 14 Dec 2026 23:32:21 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-5.15 1/1]
 fs/ksmbd/connection.c:33: warning: Function parameter or member 'conn' not
 described in 'ksmbd_conn_get'
Message-ID: <20261214232149.I0IM14Je-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi DaeMyung,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android14-5.15
head:   adb86c31c502bfadffb7ed402fd53da0a7c4b67e
commit: 1ecf3dab1fff0ea2a088f79e713faf9d4abd5b86 [1/1] ksmbd: centralize ksmbd_conn final release to plug transport leak
config: arm-randconfig-2006-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214232149.I0IM14Je-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214232149.I0IM14Je-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214232149.I0IM14Je-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> fs/ksmbd/connection.c:33: warning: Function parameter or member 'conn' not described in 'ksmbd_conn_get'
>> fs/ksmbd/connection.c:52: warning: Function parameter or member 'conn' not described in 'ksmbd_conn_put'


vim +33 fs/ksmbd/connection.c

    24	
    25	/**
    26	 * ksmbd_conn_get() - take a reference on @conn and return it.
    27	 *
    28	 * Returns @conn unchanged so callers can write
    29	 * "fp->conn = ksmbd_conn_get(work->conn);" in one expression.  Returns NULL
    30	 * if @conn is NULL.
    31	 */
    32	struct ksmbd_conn *ksmbd_conn_get(struct ksmbd_conn *conn)
  > 33	{
    34		if (!conn)
    35			return NULL;
    36	
    37		atomic_inc(&conn->refcnt);
    38		return conn;
    39	}
    40	
    41	/**
    42	 * ksmbd_conn_put() - drop a reference and, if it was the last, perform the
    43	 * final, once-per-struct release of a ksmbd_conn.
    44	 *
    45	 * The transport is not released here: free_transport() releases it after
    46	 * calling ksmbd_conn_free().  The final release therefore only pairs
    47	 * ida_destroy() with kfree(), reaches no sleeping teardown and is safe
    48	 * from any context, including the RCU callback that frees an opinfo
    49	 * holding a connection reference.
    50	 */
    51	void ksmbd_conn_put(struct ksmbd_conn *conn)
  > 52	{
    53		if (!conn)
    54			return;
    55	
    56		if (atomic_dec_and_test(&conn->refcnt)) {
    57			ida_destroy(&conn->async_ida);
    58			kfree(conn);
    59		}
    60	}
    61	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
