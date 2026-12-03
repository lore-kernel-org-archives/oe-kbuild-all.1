Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297458;
	b=JSD3G925YeFR88f71p03Z5R7NH69INvBiLgrFCRHzUySJ6nHlhLMh1FhVtWsm+epF1Nh
	 e1UdoCElcc5A3+aKe7cF0qN3zoRNsnYWeNj/DDKAxEx5wlR4FfpBg/Zz214eRSZU3LCS/
	 qM2hsrv0L298PxPhGJbwUXcs5vQC3AMrbG8NLL9EYnY16QPIa8PBvPn3YKT5qaoaUFEIm
	 X3jDuvEWEOavUpx0DCnqvpH/+UGa6VcZLjlGwa42iZzVf2cwghk0LASYfEOEsxd8jcJRX
	 BmX/YZMS+uXWh78iS7OVs8CGB+sz4mf1+KfMqeA3ligCNoOd9Ey79ZIYE/2ALzmBB1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=OVotsQlEDJcGzDfsZ/T+w3/ib/Qu58RhKMDL/kvpJVw=;
	b=IcIgFumBK16bTW21c3d/puS2eHm90iyp3eU8EciKH8GzC+bD87d7Yv5I5DqxbYBbKKO2
	 VYlbrZW7ZT4v/FQ2aHwn8lOgraZg3oZKMQgiGoezPhpysTIhjytk5instG49FVKig//yo
	 TCZtR+8wBoUxPVnO3pYfdB73p+rcYX6nrTOTWJCQvsRa1aZZ+MHs/PkKVHJiJjQmheq8a
	 Q7jKYAbw4ZUu85ViY5ovY3bkzOea+R8atqoee/eMCpwuk+lpwEFrvPAXQnPi9se557hOp
	 +vtouT+AMB1naonGPXZPOSlScHr9MT6f3qI29hSrKqSjZwGC+O6AFqFkTR9iEN6c11g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFBcIkh1;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8325A606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 11:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8325A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFBcIkh1
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so147955355e9.0
        for <oe-kbuild-all@lists.linux.dev>; Thu, 03 Dec 2026 03:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297457; x=1796902257; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OVotsQlEDJcGzDfsZ/T+w3/ib/Qu58RhKMDL/kvpJVw=;
        b=eFBcIkh1Et56ScSECVHRnR1qGnmEtt6rhrnxzAMa+goLNFmHbun+AFCjR7VNMxD/FG
         xZGL2vheZmqpf4gDhS1E2Gfq6+Z9xQRQ/uemgB5WRWE1xipC/P1kX+VB60jBpeIIR/rg
         l/mviiT/UchpyVOX8Aqam0YnY+H7l011o1ep3Zv5GxYBlFLwgiD4iImlfLOaIveaWnBO
         DK62lt9h/Kh6rkeRMwF/G//6fQvN8c4xZ+xSkgAs0skNsxSPCKPAO9W8DsvQaeLDi+VK
         LGoxOaNn6XvgwJliHGY2i5u6Ojpblrbnorp6K0UmSO1LmUgEPouMx7QobWLSgYcuRrV0
         Bt6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297457; x=1796902257;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVotsQlEDJcGzDfsZ/T+w3/ib/Qu58RhKMDL/kvpJVw=;
        b=f8MVPVDVbtg/1bXOpeSkdEFp3/n3mNVBqxYJFmfG2ftIs1/dDGlbi9uhSKLSwQeNu0
         JEUUBD/9t6qFby0qn2SPEb8nS7uO2LYSwy4RxXxKQbft43S7Yjra7MZOEgNMKswfpvtw
         FeHNaqciRqwdIswBpzSFDXy2GALIU82RzFbQT+mHP41hP0ouCptzOw1O50RfVBMZkvbW
         Q/A6tlMtYyCEbQvJjQdz3sOvTmCMh6bdGZaPYpXk2iRGp+tsNEozfot9m0VAzNgthzfO
         cWdM4oLLRUu+6Rdl5m2oL+jD3UD11gwHePk8Z1mG8Q2sYuCdtSd+f3CcyDPZV/2l6VQ4
         cEjQ==
X-Forwarded-Encrypted: i=1; AL+hErEdYrJZug2cKXQtE7O09KHTNl+jP+wK5q0iTtSrn1VVyHnSfa89J09UiWN9I721y8FP+7wb82zQMZCkSUo1@lists.linux.dev
X-Gm-Message-State: APuU4Z8HJw6BivjJh0sOm+YDzZLYFhw5RfP/+JaWr7tU9p9QV8GOpCv0
	0wevaLExuOmH4S6cpb4PiCayhcIZvSoRaCc6f8UHqt+6lMwhH2x/gdd7
X-Gm-Gg: AZFdTZdFiTlw61WLfCo4mqb9G+d4dRAZrEkqIdmqB3y1MprM4pxfjVBhq8VNNkoFGdO
	89W315Fsy7U4Vxo+u/QefVUmWZGplpcZg9Wcb6urNpeAF/CE1DCXcGNmbxM4JCBCMGLvrVT6LHA
	yQhEJSAttekk/iL+RT6r/CIJeG+lsQfvyR3/j2ojN7xJtV8Cmy4fsDoXWyKEGYRmFbqibeCxTOJ
	TwFovKCYRLKz7LvIP8wc4PVDamBh7n8namFWJJ4MyxyvgoKQfW56hZg2Hc29CBixA3v7ICUxNPJ
	vwQgNVjiwFQhruQzfDBZ1uHMFNENH+LBB7T7yonI0hL59Pp1yDrI8doit5+UnjLuG5/HqA/TIOS
	7+iw9Af0yFXbDFP1y47ICrPUjOWId+yzO2oYEDEbX6lHNV+Iq4LA57g59o9EmwzF042DoaWh9ia
	egtx6xif7DtLJPXD8+do1zW3EeGqLgctJdcS+j1gpca3AvOhnVqp7sUDQxyYymALGaVUVwPD71l
	Ib9863yaG30ELjLKblo4RlVng7ZpjaxGME9WU+F0US5TfgplK+e6oyp0GB7rbe67/5+/kXaShZV
	+GFakJFkXgH70CgzIHnG6GPzosdGKtd2lyB4fZ5SIW8Jhk2dZJmS1O6KKa0CPd3I2f01CVmGt4N
	tcBzrGbh0Y/s8IUL/hp/kjoJreSwsovifJQZdkw3pGkY2nb1gC1ZGCLlIj1whMW8Zrw==
X-Received: by 2002:a05:600c:5395:b0:4a3:5a98:c279 with SMTP id 5b1f17b1804b1-4bb8880e599mr836952745e9.8.1796297456733;
        Thu, 03 Dec 2026 03:30:56 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc184d8dcsm286600015e9.1.2026.12.03.03.30.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:30:56 -0800 (PST)
Date: Thu, 3 Dec 2026 14:30:52 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Tejas Upadhyay <tejas.upadhyay@intel.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
	intel-xe@lists.freedesktop.org,
	Arvind Yadav <arvind.yadav@intel.com>
Subject: [drm-xe:drm-xe-next 2/3] drivers/gpu/drm/xe/xe_debugfs.c:124
 inject_mempage_offline_trigger() warn: curly braces intended?
Message-ID: <20261203121636.kCEpxQcM-lkp@intel.com>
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

tree:   https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
head:   9aebc8e322508d912451d9904b124bad09fa8dae
commit: b2d368d1b266e6a4d0e0b400106847e8b4100c1f [2/3] drm/xe/vram: don't let firmware-confirmed permanent bad pages decay back in
config: csky-randconfig-2200-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203121636.kCEpxQcM-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261203121636.kCEpxQcM-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/xe/xe_debugfs.c:124 inject_mempage_offline_trigger() warn: curly braces intended?

vim +124 drivers/gpu/drm/xe/xe_debugfs.c

6ef3eb10aea4260 Tejas Upadhyay 2026-09-03   99  static ssize_t inject_mempage_offline_trigger(struct file *f,
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  100  					      const char __user *ubuf,
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  101  					      size_t size, loff_t *pos)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  102  {
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  103  	struct xe_device *xe = file_inode(f)->i_private;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  104  	struct xe_tile *tile = xe_device_get_root_tile(xe);
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  105  	struct xe_vram_region *vr = tile->mem.vram;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  106  	u64 pfn;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  107  	int ret;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  108  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  109  	if (!vr)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  110  		return -ENODEV;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  111  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  112  	ret = kstrtou64_from_user(ubuf, size, 0, &pfn);
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  113  	if (ret)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  114  		return ret;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  115  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  116  	if (!xe_fault_mempage_offline())
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  117  		return size;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  118  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  119  	xe_warn(xe, "Page offlining test interface accessed. Notice: Offlined or reserved memory pages cannot be reclaimed dynamically. A driver rebind (unbind and bind loop) is required post-test to clean up.\n");
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  120  	if (pfn == 0)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  121  		return xe_ttm_vram_inject_fault(xe) ?: size;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  122  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  123  	/* User provided PFN - convert to DPA and inject */
b2d368d1b266e6a Tejas Upadhyay 2026-12-02 @124  		return xe_ttm_vram_handle_addr_fault(xe, pfn << PAGE_SHIFT, false) ?: size;

Delete the extra tab.

6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  125  }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

