Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217076;
	b=KMrcYN8mUdtiRrahFYOhzQ5wAo1hwrM+zFap3teZkKNI053LEgNOi9Ph9DGi9lm7Njaq
	 EXpm6t5pxAJ9MXgYfG/+IFOCICTjs4sufa698k7uB2ZPZO8t269ayxxm+ZuX9u2tIQHZR
	 QWbbKDJDoeAVtvWpo27rLS9B+C+sF8TGlsoB8oBzjf4aExzJVrySt8+tFUls+7ce9L2Ti
	 JHh/YT2FY7YiERG3qfH+Hx2SKySwEuom2bzsM+IvcNv1ULbkpC7O+9OO+AwMVXy21KbeA
	 kW56nslY9HqQrXpT195YEtaBctUpB/OxzpxeYszbT9cxBkmSx5uwukxLdfVrtS8KWDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217076;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IJbjJEkeAK3BNPillz73un0wMr5XQgRDTFhpzNa64dM=;
	b=VRpIbcH8lwlZA3p08jRXwnH2aBdUBnTrStL7iQIFitNZf5wEtgRMLNVpAgKrrlUza7jZ
	 oniPueH4nfyCfyNHt7MXTz32VblIxoWWVkaPxkBdACK9w9N4xQ1IPIqAlIW45s95RdaP7
	 l0so6/pF1l9SwwMOnNapmI2Dinfcdl5HALzb0TXLRE+valBHaPihYu/oLncHgf6YYrl8+
	 t3zXrqjNAuwcAYH5ZhTljPpy1Yg1zXKyfud9TPZRIDhmUOrLVX2W527KjBrsjIjvnt0hk
	 HFYmx3SU40ifcGO0XI2U4gzd2eoEZEaRBvUMjWtidsCrOCxHTusV97Lqyz55HXHph3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dUkcyjhN;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A1C606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 02:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dUkcyjhN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797217075; x=1828753075;
  h=date:from:to:cc:subject:message-id;
  bh=S4Ghmmrt2PV1Gc8kfuaaQ3HWrwINu+/urI7d65GR7S4=;
  b=dUkcyjhNQ0fLFSBdY6613VcQGy9EUjEDsz1MbCr5hLiLLazz5C2ETfmt
   bKHJ6bA5irshx6UAuPiueOtMjdau7UOys9YhiSKVXAVhDJl0KDl0qnCOk
   rAtY+zfLyj8DqmvezzpaaSokYsxCDk40nAFTZmHZ/tzLLLRbNo4h1vh/W
   ZlaYjdo9y61wP+p1hsvn7+J+aiY6DazU6j5+P8iMc8Yy7V/2vrpNt0J6S
   z+THYCWiZyQDMYH4h4nzbKvDQwbuWLcd2kZ0DM5E/S2qB57MFy7+EJHCP
   6SyTlw6ZGr2/GgHHyHczw5r+eB3xGlivtJuyJNlR32fLG4XX4iajy2kxd
   Q==;
X-CSE-ConnectionGUID: msGir56sTBexAGYjK7DyZQ==
X-CSE-MsgGUID: Jbj+QdW/TvmuNeq0QiF7Sw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="122393"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="122393"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 18:57:55 -0800
X-CSE-ConnectionGUID: w7a7jOxOSn69U7SQLnJBEw==
X-CSE-MsgGUID: iJNh5To9TYq3ZEdDa3Ow/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16418298"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 13 Dec 2026 18:57:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcwG6-000000002lt-34aj;
	Mon, 14 Dec 2026 02:57:50 +0000
Date: Mon, 14 Dec 2026 03:57:20 +0100
From: kernel test robot <lkp@intel.com>
To: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, Paulo Alcantara <pc@manguebit.org>
Subject: [manguebit:cifs-fixes 2/19] fs/smb/client/misc.c:592:6-25:
 WARNING: atomic_dec_and_test variation before object free at line 594.
Message-ID: <20261214035611.YJWfStCt-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.manguebit.org/linux.git cifs-fixes
head:   54313633605a19c22856712e02cd71542c3512f9
commit: bddf678ed1aaf6ade781bc011ccf29155b65e003 [2/19] smb: client: fix busy dentry on unmount from cancelled deferred close
config: i386-randconfig-2105-20261213 (https://download.01.org/0day-ci/archive/20261214/20261214035611.YJWfStCt-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214035611.YJWfStCt-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/smb/client/misc.c:592:6-25: WARNING: atomic_dec_and_test variation before object free at line 594.
   fs/smb/client/misc.c:544:6-25: WARNING: atomic_dec_and_test variation before object free at line 546.
   fs/smb/client/misc.c:673:6-25: WARNING: atomic_dec_and_test variation before object free at line 675.

vim +592 fs/smb/client/misc.c

   550	
   551	void
   552	cifs_close_all_deferred_files(struct cifs_tcon *tcon)
   553	{
   554		struct cifsFileInfo *cfile, *failed_cfile = NULL;
   555		struct file_list *tmp_list, *tmp_next_list;
   556		struct cifs_sb_info *cifs_sb;
   557		LIST_HEAD(file_head);
   558	
   559		spin_lock(&tcon->open_file_lock);
   560		list_for_each_entry(cfile, &tcon->openFileList, tlist) {
   561			if (delayed_work_pending(&cfile->deferred)) {
   562				if (cancel_delayed_work(&cfile->deferred)) {
   563					cifs_sb = CIFS_SB(cfile->dentry);
   564					atomic_inc(&cifs_sb->outstanding_rreq);
   565					spin_lock(&CIFS_I(d_inode(cfile->dentry))->deferred_lock);
   566					cifs_del_deferred_close(cfile);
   567					spin_unlock(&CIFS_I(d_inode(cfile->dentry))->deferred_lock);
   568	
   569					tmp_list = kmalloc_obj(struct file_list,
   570							       GFP_ATOMIC);
   571					if (tmp_list == NULL) {
   572						failed_cfile = cfile;
   573						break;
   574					}
   575					tmp_list->cfile = cfile;
   576					list_add_tail(&tmp_list->list, &file_head);
   577				}
   578			}
   579		}
   580		spin_unlock(&tcon->open_file_lock);
   581	
   582		if (failed_cfile) {
   583			cifs_sb = CIFS_SB(d_inode(failed_cfile->dentry)->i_sb);
   584			_cifsFileInfo_put(failed_cfile, true, false);
   585			if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
   586				wake_up_var(&cifs_sb->outstanding_rreq);
   587		}
   588	
   589		list_for_each_entry_safe(tmp_list, tmp_next_list, &file_head, list) {
   590			cifs_sb = CIFS_SB(d_inode(tmp_list->cfile->dentry)->i_sb);
   591			_cifsFileInfo_put(tmp_list->cfile, true, false);
 > 592			if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
   593				wake_up_var(&cifs_sb->outstanding_rreq);
 > 594			list_del(&tmp_list->list);
   595			kfree(tmp_list);
   596		}
   597	}
   598	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
