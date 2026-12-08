Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728516;
	b=QVdbZhjoTV7ziDvo3uusZ/fuQKhaBzE3aCJkL3aKNfYIYpNcZ38aIHrWXNpVIDkBLS6S
	 mPwUr50dTmCD57pugndVMIXe1gbbMNdcKNFE3zpktYUHcAb1N65mJETNxClAte0gw6TnS
	 /VlXd3Lb8lyO9GKpoOvyDgkKlyrBDdy0qF9bb7YH6A9QJvssiXHQKTtpjuaDivn1CSF2C
	 xBNWzKmx49KCRyVABgQUR9G7utz6yUi1QZnJyvGOSWd9qxK+K2bAbhpu2OKmomGWWPJXI
	 Orvp0bFCrUBZ+Soo3K8asyD5Vb8JieEedZvSjCGH0f6OOomFo5P+GOuFB/PReZp09pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728516;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2TCrNSkL+8cziuZSOFuE6pN5c3FsVS8J7zKcnuguEb4=;
	b=sgBEKES1dg9dfjPYII2iu5yDuIgFaZRFTC4VZYXpB6akcdlR6iBjV8UIdjKvFIeKg3J7
	 TaKMmAmGJxouetmOZKBN/67yc/aCo0LWHuHjseBIrLuSX4sx1QS1edoD9HwOJ/FJzAFFE
	 Hl9PGrgch0bg/GK3ZOruPuHZOYIgg4JqgTFnIR7cXuNAEo1WVVWBmueMfSrx2QBzivJxb
	 2N/8wvEHHOuQwlA3kRKXF3uAAC5+NoAYDg9QwzY5Y9nXxGBisakmjNqjQHlDleF6SQyVK
	 DQ1rcZlIIw79p0E3zmQrf8EUtCc9gtlb3UpS9wy9dGx9CXoMIr3PP34WL81lfy/n5aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dBiVoHiA;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2232B606A333
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 11:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2232B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dBiVoHiA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796728517; x=1828264517;
  h=date:from:to:cc:subject:message-id;
  bh=2TCrNSkL+8cziuZSOFuE6pN5c3FsVS8J7zKcnuguEb4=;
  b=dBiVoHiAGsuEpIXldq1bP6wQMw9LTZeMRrA3pvgfjWFSezheQv+vI3Or
   sEr38l2U4n5MS3VsFNkOrOb/mvp5P9ep2muTiuyTRY1TRq+JMeZPQ7h89
   ceWXnX+WBiC5EmvfFUdZNHPxs2lq2U1ADoqrExMX4upujaw7I1FaBw9HL
   noOesMrZeqbBEo93FFE0f6U3oQ5Ap8Eae17EgYIzLDRiPpLpjEVMnTXO+
   z9HMHr5nAv0nLUggJ9eVRoiitZ9Hnl9OIbhlcbK+7Suef8yPdVITkl//E
   QZ/LvLh2E+Q7JccoMRdvwttDVbJj4qtSKGjPuf94Un9XRsHgnqMwOwUMD
   g==;
X-CSE-ConnectionGUID: IkzF/IWhTJWUxi59DM6QVQ==
X-CSE-MsgGUID: yTQak5hrQBWAbzsEZTlXqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5673296"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5673296"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 03:15:16 -0800
X-CSE-ConnectionGUID: 8kedxVl6Ss6Pa0GPLEhv0w==
X-CSE-MsgGUID: yoLPICFrSSCyzzNQlOuHTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14830129"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 08 Dec 2026 03:15:14 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xatA7-0000000001L-3sih;
	Tue, 08 Dec 2026 11:15:11 +0000
Date: Tue, 08 Dec 2026 12:14:24 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-5.15 21/21]
 fs/cifs/cifsacl.c:835:26: warning: variable 'end_of_dacl' set but not used
Message-ID: <20261208120840.7lC2MEzv-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Michael,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android14-5.15
head:   67740355caa6461ae9632a831d4416cef351dd12
commit: b8603d9ae6c9087662b098619996bc4a8064319d [21/21] smb: client: validate the whole DACL before rewriting it in cifsacl
config: i386-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261208/20261208120840.7lC2MEzv-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208120840.7lC2MEzv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208120840.7lC2MEzv-lkp@intel.com/

All warnings (new ones prefixed by >>):

   fs/cifs/cifsacl.c: In function 'parse_dacl':
>> fs/cifs/cifsacl.c:835:26: warning: variable 'end_of_dacl' set but not used [-Wunused-but-set-variable]
     835 |         char *acl_base, *end_of_dacl;
         |                          ^~~~~~~~~~~


vim +/end_of_dacl +835 fs/cifs/cifsacl.c

   827	
   828	static void parse_dacl(struct cifs_acl *pdacl, char *end_of_acl,
   829			       struct cifs_sid *pownersid, struct cifs_sid *pgrpsid,
   830			       struct cifs_fattr *fattr, bool mode_from_special_sid)
   831	{
   832		int i;
   833		int num_aces = 0;
   834		int acl_size;
 > 835		char *acl_base, *end_of_dacl;
   836		struct cifs_ace **ppace;
   837	
   838		/* BB need to add parm so we can store the SID BB */
   839	
   840		if (!pdacl) {
   841			/* no DACL in the security descriptor, set
   842			   all the permissions for user/group/other */
   843			fattr->cf_mode |= 0777;
   844			return;
   845		}
   846	
   847		if (validate_dacl(pdacl, end_of_acl))
   848			return;
   849	
   850		cifs_dbg(NOISY, "DACL revision %d size %d num aces %d\n",
   851			 le16_to_cpu(pdacl->revision), le16_to_cpu(pdacl->size),
   852			 le32_to_cpu(pdacl->num_aces));
   853	
   854		/* reset rwx permissions for user/group/other.
   855		   Also, if num_aces is 0 i.e. DACL has no ACEs,
   856		   user/group/other have no permissions */
   857		fattr->cf_mode &= ~(0777);
   858	
   859		end_of_dacl = (char *)pdacl + le16_to_cpu(pdacl->size);
   860		acl_base = (char *)pdacl;
   861		acl_size = sizeof(struct cifs_acl);
   862	
   863		num_aces = le32_to_cpu(pdacl->num_aces);
   864		if (num_aces > 0) {
   865			umode_t denied_mode = 0;
   866	
   867			if (num_aces > ULONG_MAX / sizeof(struct cifs_ace *))
   868				return;
   869			ppace = kmalloc_array(num_aces, sizeof(struct cifs_ace *),
   870					      GFP_KERNEL);
   871			if (!ppace)
   872				return;
   873	
   874			for (i = 0; i < num_aces; ++i) {
   875				ppace[i] = (struct cifs_ace *) (acl_base + acl_size);
   876	#ifdef CONFIG_CIFS_DEBUG2
   877				dump_ace(ppace[i], end_of_dacl);
   878	#endif
   879				if (mode_from_special_sid &&
   880				    ppace[i]->sid.num_subauth >= 3 &&
   881				    (compare_sids(&(ppace[i]->sid),
   882						  &sid_unix_NFS_mode) == 0)) {
   883					/*
   884					 * Full permissions are:
   885					 * 07777 = S_ISUID | S_ISGID | S_ISVTX |
   886					 *         S_IRWXU | S_IRWXG | S_IRWXO
   887					 */
   888					fattr->cf_mode &= ~07777;
   889					fattr->cf_mode |=
   890						le32_to_cpu(ppace[i]->sid.sub_auth[2]);
   891					break;
   892				} else {
   893					if (compare_sids(&(ppace[i]->sid), pownersid) == 0) {
   894						access_flags_to_mode(ppace[i]->access_req,
   895								ppace[i]->type,
   896								&fattr->cf_mode,
   897								&denied_mode,
   898								ACL_OWNER_MASK);
   899					} else if (compare_sids(&(ppace[i]->sid), pgrpsid) == 0) {
   900						access_flags_to_mode(ppace[i]->access_req,
   901								ppace[i]->type,
   902								&fattr->cf_mode,
   903								&denied_mode,
   904								ACL_GROUP_MASK);
   905					} else if ((compare_sids(&(ppace[i]->sid), &sid_everyone) == 0) ||
   906							(compare_sids(&(ppace[i]->sid), &sid_authusers) == 0)) {
   907						access_flags_to_mode(ppace[i]->access_req,
   908								ppace[i]->type,
   909								&fattr->cf_mode,
   910								&denied_mode,
   911								ACL_EVERYONE_MASK);
   912					}
   913				}
   914	
   915	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
