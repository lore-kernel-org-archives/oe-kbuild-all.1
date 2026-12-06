Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556599;
	b=QXjaRCEzJTyMbTZ6+f7J/3M0kVkLqZ1Cpqjl4LDl0pV6ip324tSaIc2lIBycxsQDVlsN
	 h63uSkyfOPq7Ew3FJSQ15JvI6ahOjvusrWmlG9za8cAuziHuSZokzmslu+BQt6zrB76AV
	 0DT04vbu6tXh5VYuAoFopVdX5EUZq7hs4QDeTKepRsCR6oEXC+pUgxqQxGdIJgB6TTEB1
	 pRLqdDF5TVHhOrU5RNRePfINiIhiSD7CZ5ch1lwU0IkLyYWYDu6MfUs8B40QG8nXWwK1l
	 Mjd0dclEQl4PUxIY9lJgUek6EpGVDwHYbkIC3xW8kMjOKBzNZ1Rg+8jltIvjU5ZfS3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=A9v+E6S4pnpWAsRIvtHMIIx5EklEdGWFKIWiyaED36k=;
	b=tkKsRRWFyewH9OGhckHehNd5shi58rEbgagUM1y4JQV86sL6FNnsMCY/QaIMGstwZR3W
	 wKqgOFj4RvtskwwSbJ8O8lp0IGt2RI6c1WspRRwNBlwc/55sUDP8xaQnlU14vn7AFf9Ha
	 Gbg6kI3QuECHMvZFuWdVoX9t1EtBfpDreov038j3BAQDu4Owdd8/ViwfVdsnXPSikJN4f
	 xpJWV/B/d7LqrWAGWP6QkpziqYMQuEmi3yMESk96EM/6ZD57sQ+EARCuBna5CXAW259CU
	 PB7Tam31W5rtndzFNF772J1JlSjZGiMIfvI472sYvSmikZKgiSivVovH6bksJf7EmfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZVYHryUm;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E49D606A334
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E49D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZVYHryUm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556600; x=1828092600;
  h=date:from:to:cc:subject:message-id;
  bh=A9v+E6S4pnpWAsRIvtHMIIx5EklEdGWFKIWiyaED36k=;
  b=ZVYHryUmQIKdhzDTMbm024BqPqwiLkKf03pKxGctuZKEAZrH5eVWtDKA
   UMX72eXXg++fvUb7h7fjegxoU9PvHiBWxwupc2eZTMSLvz/CclFfhv166
   5g1yExq+LTr7TmynGdGXWLQ0FKg1Ak433tGNEsjuffmNQ0qMHnXqGgDDh
   xUhkZ9IgmIvgKo+LRCiz79lbAJRdhgZV/jLKyK3ww2ERaTM2W0dqja74Y
   fmbzzSqjQ0b0mTp3CIFfl3oSt9vwV+dctM9rYDFcxdzzMcC3gQl9sJaim
   Ko/YuX9YSEJOYkqHFI28idIJmW+/eO0NzNR9lUgLrubpklksnkRPbJO7P
   A==;
X-CSE-ConnectionGUID: KlqGRamRT0StA6N7l1I6ag==
X-CSE-MsgGUID: 4s1BVH3jQmODlef1J0/k6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393358"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393358"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:58 -0800
X-CSE-ConnectionGUID: NbSm9jwWQ/S4Lh6fEVQGhg==
X-CSE-MsgGUID: F7MzxUtaSo6+Bn0bT0N9Sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14266612"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004zB-2zG6;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:47 +0100
From: kernel test robot <lkp@intel.com>
To: Nayeon Kim <nayeoni.kim@samsung.com>
Cc: oe-kbuild-all@lists.linux.dev,
 "Martin K. Petersen (Oracle)" <mkp@kernel.org>,
 Bean Huo <beanhuo@micron.com>
Subject: [mkp-scsi:for-next 40/61] include/scsi/scsi_dbg.h:34:7:
 error: use of undeclared identifier 'VARIABLE_LENGTH_CMD'
Message-ID: <20261206085558.h34VLUgJ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mkp/scsi.git for-next
head:   60a37fefc2cf68f68b03a02f3e49d0b4a08e5e8e
commit: 8bcfd8f647348963f8fe5259a1a3d70e5671b997 [40/61] scsi: ufs: rpmb: Return -EIO instead of SCSI result on failure
config: mips-randconfig-2200-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206085558.h34VLUgJ-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206085558.h34VLUgJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206085558.h34VLUgJ-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/ufs/core/ufs-rpmb.c:22:
>> include/scsi/scsi_dbg.h:34:7: error: use of undeclared identifier 'VARIABLE_LENGTH_CMD'
      34 |         case VARIABLE_LENGTH_CMD:
         |              ^~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:35:7: error: use of undeclared identifier 'MAINTENANCE_IN'
      35 |         case MAINTENANCE_IN:
         |              ^~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:36:7: error: use of undeclared identifier 'MAINTENANCE_OUT'
      36 |         case MAINTENANCE_OUT:
         |              ^~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:37:7: error: use of undeclared identifier 'PERSISTENT_RESERVE_IN'
      37 |         case PERSISTENT_RESERVE_IN:
         |              ^~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:38:7: error: use of undeclared identifier 'PERSISTENT_RESERVE_OUT'
      38 |         case PERSISTENT_RESERVE_OUT:
         |              ^~~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:39:7: error: use of undeclared identifier 'SERVICE_ACTION_IN_12'
      39 |         case SERVICE_ACTION_IN_12:
         |              ^~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:40:7: error: use of undeclared identifier 'SERVICE_ACTION_OUT_12'
      40 |         case SERVICE_ACTION_OUT_12:
         |              ^~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:41:7: error: use of undeclared identifier 'SERVICE_ACTION_BIDIRECTIONAL'
      41 |         case SERVICE_ACTION_BIDIRECTIONAL:
         |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:42:7: error: use of undeclared identifier 'SERVICE_ACTION_IN_16'
      42 |         case SERVICE_ACTION_IN_16:
         |              ^~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:43:7: error: use of undeclared identifier 'SERVICE_ACTION_OUT_16'
      43 |         case SERVICE_ACTION_OUT_16:
         |              ^~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:44:7: error: use of undeclared identifier 'EXTENDED_COPY'
      44 |         case EXTENDED_COPY:
         |              ^~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:45:7: error: use of undeclared identifier 'RECEIVE_COPY_RESULTS'
      45 |         case RECEIVE_COPY_RESULTS:
         |              ^~~~~~~~~~~~~~~~~~~~
   12 errors generated.


vim +/VARIABLE_LENGTH_CMD +34 include/scsi/scsi_dbg.h

2dd951ecd51175 Hannes Reinecke 2015-01-08  19  
2dd951ecd51175 Hannes Reinecke 2015-01-08  20  #ifdef CONFIG_SCSI_CONSTANTS
2dd951ecd51175 Hannes Reinecke 2015-01-08  21  extern bool scsi_opcode_sa_name(int, int, const char **, const char **);
^1da177e4c3f41 Linus Torvalds  2005-04-16  22  extern const char *scsi_sense_key_string(unsigned char);
319c440e4e4599 Damien Le Moal  2026-09-08  23  extern const char *scsi_extd_sense_format(const struct scsi_sense_hdr *sshdr,
319c440e4e4599 Damien Le Moal  2026-09-08  24  					  const char **fmt);
2dd951ecd51175 Hannes Reinecke 2015-01-08  25  extern const char *scsi_mlreturn_string(int);
2dd951ecd51175 Hannes Reinecke 2015-01-08  26  extern const char *scsi_hostbyte_string(int);
2dd951ecd51175 Hannes Reinecke 2015-01-08  27  #else
2dd951ecd51175 Hannes Reinecke 2015-01-08  28  static inline bool
2dd951ecd51175 Hannes Reinecke 2015-01-08  29  scsi_opcode_sa_name(int cmd, int sa,
2dd951ecd51175 Hannes Reinecke 2015-01-08  30  		    const char **cdb_name, const char **sa_name)
2dd951ecd51175 Hannes Reinecke 2015-01-08  31  {
2dd951ecd51175 Hannes Reinecke 2015-01-08  32  	*cdb_name = NULL;
2dd951ecd51175 Hannes Reinecke 2015-01-08  33  	switch (cmd) {
2dd951ecd51175 Hannes Reinecke 2015-01-08 @34  	case VARIABLE_LENGTH_CMD:
2dd951ecd51175 Hannes Reinecke 2015-01-08 @35  	case MAINTENANCE_IN:
2dd951ecd51175 Hannes Reinecke 2015-01-08 @36  	case MAINTENANCE_OUT:
2dd951ecd51175 Hannes Reinecke 2015-01-08 @37  	case PERSISTENT_RESERVE_IN:
2dd951ecd51175 Hannes Reinecke 2015-01-08 @38  	case PERSISTENT_RESERVE_OUT:
2dd951ecd51175 Hannes Reinecke 2015-01-08 @39  	case SERVICE_ACTION_IN_12:
2dd951ecd51175 Hannes Reinecke 2015-01-08 @40  	case SERVICE_ACTION_OUT_12:
2dd951ecd51175 Hannes Reinecke 2015-01-08 @41  	case SERVICE_ACTION_BIDIRECTIONAL:
2dd951ecd51175 Hannes Reinecke 2015-01-08 @42  	case SERVICE_ACTION_IN_16:
2dd951ecd51175 Hannes Reinecke 2015-01-08 @43  	case SERVICE_ACTION_OUT_16:
2dd951ecd51175 Hannes Reinecke 2015-01-08 @44  	case EXTENDED_COPY:
2dd951ecd51175 Hannes Reinecke 2015-01-08 @45  	case RECEIVE_COPY_RESULTS:
2dd951ecd51175 Hannes Reinecke 2015-01-08  46  		*sa_name = NULL;
2dd951ecd51175 Hannes Reinecke 2015-01-08  47  		return true;
2dd951ecd51175 Hannes Reinecke 2015-01-08  48  	default:
2dd951ecd51175 Hannes Reinecke 2015-01-08  49  		return false;
2dd951ecd51175 Hannes Reinecke 2015-01-08  50  	}
2dd951ecd51175 Hannes Reinecke 2015-01-08  51  }
2dd951ecd51175 Hannes Reinecke 2015-01-08  52  

:::::: The code at line 34 was first introduced by commit
:::::: 2dd951ecd511756f405ae9324db87bb0159f6225 scsi: Conditionally compile in constants.c

:::::: TO: Hannes Reinecke <hare@suse.de>
:::::: CC: Christoph Hellwig <hch@lst.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
