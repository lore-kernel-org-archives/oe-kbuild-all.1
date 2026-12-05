Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796468164;
	b=IGYdL4evU28FCysEuXDK+y8A/JFBs4agWeqeWcHcaD2YQO5RObHufB6A/S7zsR8DdB/Q
	 Fx67avllJcvLgYvTsiEQZ2d9NQZzjtbKZJLUMYEwNmM5IDn3FHLkYa4fWNh039y19nvcN
	 2nu42fSafmXDVhpliBwHD9nty+8RRKObEb+AEil/VyUFlu9TRlfXM1k+0UjphkUfelPLD
	 SnuEPDiXU+fr6WNgg9kK2z6adNG6FdcyeZEuBVBAP6sJUSLmHLy0domQjbLoCFWfuLyhe
	 Nf/nvp6lG4eGaWMflW7EU0wUq3/yUbf9wYCTYi9pXdGMGawEJPAGiuUahh2Gmd/bhiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tVlr+5A7aW1jtgfuky9E3ZViYF8IeZ45YH5wI7XCE4Y=;
	b=pjkgMWyVFzAuz96wzUgMOfbdB4dHICk4a+8/MO3BIQZ/Mqt0mXkQeFv7cDNQTwdwv0OI
	 iHZreIJHRwbTWtSL3ZhqzpuVT4XjHpsMZBKm4QHa9o8ZnU6tYfKuXH2fmgTtLck+EK4Wz
	 PUogopsqfKfD4JVnrUMcBspilMA3OF/7TMUN/gWmPSDOCVruj7REIeXkaeXjoknpTn7mP
	 T90HqeVAmOMeC5QbW+iMb0y+NMP5fmQB1h0Q9y9jdPFDyEBdmt4Fsy7Zv+0gnvZ4+7yt5
	 WQ19MOareAO1cy2aSAivB1io7UIYiPGp25x+SjZUCPjzYuaVWEwUK4o7rq7TWk3oTJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=O55Erz1E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2105606A32F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  5 Dec 2026 10:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2105606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=O55Erz1E
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so2186955a12.2
        for <oe-kbuild-all@lists.linux.dev>; Sat, 05 Dec 2026 02:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796468161; cv=none;
        d=google.com; s=arc-20260327;
        b=ldfEJqh4ybLJBEaB8Kg/FyTOy5f4HzmM9ff+mfCHerO1ZP4c+vUd8xXC+RqljScSWd
         UXAeEzk3DeyY2DBKH73NcLWY5fzUFj1qDFMQyy0JORxSr/Ab+zU0XPia7UP3uHO8ixXX
         OBIZ0PeBkx2iZ40AconJ14S6J9bHgk316LgAOEdBodWGWK6hOivdANKCd+sbON8Bvv3w
         eZWgWmoqHLB6oTYADlCr8OS5nSrkGq28vZVbS3M5Bag0ZUzws4brUI7z5t4JEkYI/Fug
         cZA1bZLkgElgKBMssrNIiBGyBek6H9jjCigDJgy5qX2iSifS4WwNDw+Ma0nMjdQ6KThF
         QEAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tVlr+5A7aW1jtgfuky9E3ZViYF8IeZ45YH5wI7XCE4Y=;
        fh=juI15JAzd12mMe6ji55pWlBdHJ7odjyLApS0wfug8Bk=;
        b=ZL3ncf6kmYO7FAS4DGcnuRZlV6Dz+6OrRPtJ2Sv9Ro5DNpEWd2SocUij/vvPEJMXqJ
         W0P7DeeyPPvrmlDmigqQOCEXDZm7kdDhCwTY8jW+2aopljkqJZ+oc4tBR8hdPE0BPUFV
         FBK3s1IMZllaUMOUYYdNvdFOGrebfS12prS1ERWJr+0wxX5VioMMUHoKIuYUgs3fk8cT
         k+a2dLXNc1ijeDppyrQ7Anmht3A0qKR7LyLocIm9zunYYLwcDbXf8q8MT/whYP5NfBBm
         64WZKGsfNLuxIh9IPOQ2lwgTWETMvBuKTpktkp0Cy6qzuhJzWLnS5nH1ZAyzOzPcLtEg
         eV9g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796468161; x=1797072961; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tVlr+5A7aW1jtgfuky9E3ZViYF8IeZ45YH5wI7XCE4Y=;
        b=O55Erz1EUGy9z/97xyWpIFs8ifHfQxkSoioWYwXh9vUoqmrGCVYbSbjzFt0J+XRr3d
         6H8Fu+dVuUH0OX7nYkQ0rr/PGSYYNAobinEEidWr6Ghz1DRCIzLQvJKG8R8DvlVdKj3Y
         7V4t6kFOzn1xCsAUM4zc6cHOG5kHwHCNlFUkQqkVlbopdAz9lxyR9CbZ/gJKg+tL5cGT
         b6tN8b+KGkbr0ktJ7s0EAnKiy/ZyWu2Ia4yXJWLCNb66GqAjv4lWQ6v7G5kteGR1t8Iv
         omvxV9ULAaB5asZD3wx4NP60YZySloaKv7BBsT/3LQqUI11u3n0Yfcndee+fM640iE5a
         31jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468161; x=1797072961;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tVlr+5A7aW1jtgfuky9E3ZViYF8IeZ45YH5wI7XCE4Y=;
        b=lVVItd/bTxGPVbpRm8htHJSx8U/wa1xVzKwdJLr2OyKMEyuepDqSDQh1jlosbsDud+
         pWEizCmVo2znomMEgakZYDX6TmdBpq88HE2CxoLYRQx+6abizGgyhvD2AiY3TfcY+Dcd
         DLqm+M5sBfUg71g8LXZpP9QZaMe/+UpCm8rjeCBVn40Gn5EIKPmVwagCbwn1GCTTBzHn
         UaZnHqiafgNhM2NxJSYiiZu2MJHa6R1lTp4EG3Xkxe54SDnHjikZuvcFpCDLWm1XqtjW
         cE21tQswZuRjSng7iG9TUa5VvK8HA5z/NZNWGBIpTywOtP1ni7ByanDkLMJT4a2Ml9fq
         evXQ==
X-Forwarded-Encrypted: i=1; AL+hErHboftMwE/HJQXJRxF8HBtj9YwyKnHpv7L1oc0CC2/Ud2EroAjWDGHBz9Qyq1oUR/HhaQ+3FOAAJ+fgRFRa@lists.linux.dev
X-Gm-Message-State: AB4q+uHn/ei8Q46h7kFYbnl8oVgupDI+onn7jqcDjt4ayED8Qrt/An47
	PHwAZDG9/2XH3lLhu+27dqTcZfdx1XeMjUbOUvpgcKgaTIIGnLKIMQzkjIUeiaNswJN1DVv24Vu
	Z6UKSPWXWmqVz+vqjqlRsWznQm7LgBqSJ8FD+tYWaPA==
X-Gm-Gg: AZFdTZflNfx/RFJ6hdAuPWwBhy68BIstmJ+89dDdZirX/Lo49CGo9NUpOUeTJxTyC0W
	9MG2KfDjBz4icHMBSONvoYO/Vkj3KkrMu1w3g/8bCE7cs8ckh+kNkB0M81O09RvwsRllguGuGZm
	R8Xj4aRDRHbe/5s4UC7/wgE6+HeiZrJRjSI3dDKSm1auXRYhfRdiTHXncCZK8B6AKhdTmad6YiO
	wgnBRbsv7VHXWQuSMA5rYDl4U5OLP2kyQO59uCQuWtxZE2q21wuNJDrtfLOvCDYCjmHmOyY3WcJ
	dlXHJnxp/d7vmIeUsC7meFI8yA09dI3XTV3H4h7ovNWAouMOl/QVaTMV76i/5eifH6mcJ6tkvwN
	sOjPN/2Qv6XkNAQzvvJTtbbCFXKeIXKBOQY2xqikqDzX2denVJ+GzebAPZ9eOuBAqsljOhQC0tl
	Uy7MyfgxU/NO4LhYWQqOj0nFe8Aos=
X-Received: by 2002:a05:6402:13c8:b0:6b6:f5b0:889a with SMTP id
 4fb4d7f45d1cf-6bcc173c569mr3092124a12.35.1796468160984; Sat, 05 Dec 2026
 02:56:00 -0800 (PST)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204-ceph-mmap-no-overwrite-v1-2-323689b39a29@clyso.com> <20261204215859.a5U1Zloy-lkp@intel.com>
In-Reply-To: <20261204215859.a5U1Zloy-lkp@intel.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Sat, 5 Dec 2026 11:55:48 +0100
X-Gm-Features: Aa3M54rzYorqGuxek4n7gLx7ATg8ASxUJCbDyaSSWhM71KnaCILrbOXLxmEDaT8
Message-ID: <CAOJNxRJpn9ZrQU0n3TeNtFh8XaPHj+n2iodWOV1UwYAvvjai=Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] ceph: don't let a mapped write overwrite other
 clients' writes
To: kernel test robot <lkp@intel.com>
Cc: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>, 
	Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, oe-kbuild-all@lists.linux.dev, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi

Thanks reporting this and will send the V2 to fix it.

BRs
- Xiubo

On Sat, 5 Dec 2026 at 10:56, kernel test robot <lkp@intel.com> wrote:
>
> Hi Xiubo,
>
> kernel test robot noticed the following build warnings:
>
> [auto build test WARNING on 3f90412e989cb381d4bf96260468f5c7b2d08655]
>
> url:    https://github.com/intel-lab-lkp/linux/commits/Xiubo-Li-via-B4-Relay/libceph-add-the-CMPEXT-OSD-op/20261204-012211
> base:   3f90412e989cb381d4bf96260468f5c7b2d08655
> patch link:    https://lore.kernel.org/r/20261204-ceph-mmap-no-overwrite-v1-2-323689b39a29%40clyso.com
> patch subject: [PATCH 2/2] ceph: don't let a mapped write overwrite other clients' writes
> config: arm-allyesconfig (https://download.01.org/0day-ci/archive/20261204/20261204215859.a5U1Zloy-lkp@intel.com/config)
> compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204215859.a5U1Zloy-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261204215859.a5U1Zloy-lkp@intel.com/
>
> All warnings (new ones prefixed by >>):
>
>    fs/ceph/addr.c: In function 'ceph_write_kept':
> >> fs/ceph/addr.c:1517:1: warning: the frame size of 1352 bytes is larger than 1280 bytes [-Wframe-larger-than=]
>     1517 | }
>          | ^
>
>
> vim +1517 fs/ceph/addr.c
>
>   1339
>   1340  /*
>   1341   * Write back the runs @ext[0..@n) of the locked @folios, which
>   1342   * ceph_folio_keep_base() kept a copy of when they got dirty.  See there.
>   1343   * The runs are all in one object.
>   1344   *
>   1345   * Send the folios whole, each run after a compare of the object's bytes
>   1346   * against the copy, in the same request: the OSD writes a request only
>   1347   * if no other client wrote there since.  The requests are all in flight
>   1348   * at once.
>   1349   *
>   1350   * A request that lost its compare goes again with only the bytes this
>   1351   * client changed: the bytes it did not change are left as other clients
>   1352   * wrote them meanwhile.  That is what a merge of the folio with what is
>   1353   * there now would write, in one more round trip, and without a read.
>   1354   * Whole folios go out when nobody else writes, though: writes that do
>   1355   * not cover whole blocks are more work for the OSD.  For a while after a
>   1356   * lost compare, the changed bytes are sent right away.
>   1357   *
>   1358   * A byte this client set to the value it had in the copy, after another
>   1359   * client changed it, is taken as not changed: that store is ordered
>   1360   * before the other client's write.
>   1361   *
>   1362   * Returns 0 or a negative error.
>   1363   */
>   1364  static int ceph_write_kept(struct inode *inode, struct folio **folios,
>   1365                             struct ceph_merge_ext *ext, int n,
>   1366                             struct page **pgbuf,
>   1367                             struct ceph_snap_context *snapc,
>   1368                             struct ceph_writeback_ctl *ceph_wbc)
>   1369  {
>   1370          struct ceph_inode_info *ci = ceph_inode(inode);
>   1371          struct ceph_fs_client *fsc = ceph_inode_to_fs_client(inode);
>   1372          struct ceph_client *cl = fsc->client;
>   1373          struct ceph_osd_client *osdc = &fsc->client->osdc;
>   1374          int nreq = DIV_ROUND_UP(n, CEPH_MERGE_EXTS_PER_REQ);
>   1375          struct ceph_osd_request *reqs[DIV_ROUND_UP(CEPH_MERGE_MAX_EXTS,
>   1376                                                     CEPH_MERGE_EXTS_PER_REQ)];
>   1377          struct page **pages, **bpages;
>   1378          unsigned long conflict = READ_ONCE(ci->i_kept_conflict);
>   1379          int i, q, f, npages = 0, nlost = 0, err = 0, err2;
>   1380
>   1381          for (i = 0; i < n; i++)
>   1382                  for (f = ext[i].first; f < ext[i].first + ext[i].nr; f++)
>   1383                          npages += folio_nr_pages(folios[f]);
>   1384          if (pgbuf && npages <= CEPH_MERGE_MAX_FOLIOS) {
>   1385                  /* no allocation for order-0 folios gathered in a batch */
>   1386                  pages = pgbuf;
>   1387                  bpages = pgbuf + npages;
>   1388          } else {
>   1389                  pgbuf = NULL;
>   1390                  pages = kmalloc_array(npages, sizeof(*pages), GFP_NOFS);
>   1391                  bpages = kmalloc_array(npages, sizeof(*bpages), GFP_NOFS);
>   1392                  if (!pages || !bpages) {
>   1393                          kfree(bpages);
>   1394                          kfree(pages);
>   1395                          return -ENOMEM;
>   1396                  }
>   1397          }
>   1398          npages = 0;
>   1399          for (i = 0; i < n; i++) {
>   1400                  ext[i].pg = npages;
>   1401                  for (f = ext[i].first; f < ext[i].first + ext[i].nr; f++) {
>   1402                          struct folio *base = ceph_folio_base(folios[f]);
>   1403                          int pg;
>   1404
>   1405                          for (pg = 0; pg < folio_nr_pages(folios[f]); pg++) {
>   1406                                  pages[npages] = folio_page(folios[f], pg);
>   1407                                  bpages[npages++] = folio_page(base, pg);
>   1408                          }
>   1409                  }
>   1410          }
>   1411
>   1412          if (!time_in_range(jiffies, conflict,
>   1413                             conflict + CEPH_KEPT_CONFLICT_HOLD)) {
>   1414                  struct ceph_diff_run runs[2 * CEPH_MERGE_MAX_EXTS];
>   1415                  int ext_of[2 * CEPH_MERGE_MAX_EXTS];
>   1416                  int total = ceph_diff_runs(ext, n, folios, runs, ext_of,
>   1417                                             2 * n);
>   1418
>   1419                  if (total <= 2 * n) {
>   1420                          err = total ? ceph_send_diff(inode, pages, ext, runs,
>   1421                                                       ext_of, total, snapc,
>   1422                                                       ceph_wbc) : 0;
>   1423                          goto out;
>   1424                  }
>   1425          }
>   1426          if (time_in_range(jiffies, conflict,
>   1427                            conflict + CEPH_KEPT_CONFLICT_HOLD)) {
>   1428                  err = ceph_write_diff(inode, folios, pages, ext, n, snapc,
>   1429                                        ceph_wbc);
>   1430                  goto out;
>   1431          }
>   1432
>   1433          for (q = 0; q < nreq; q++) {
>   1434                  struct ceph_merge_ext *qe = &ext[q * CEPH_MERGE_EXTS_PER_REQ];
>   1435                  int m = min(n - q * CEPH_MERGE_EXTS_PER_REQ,
>   1436                              CEPH_MERGE_EXTS_PER_REQ);
>   1437                  struct ceph_osd_request *req;
>   1438                  u64 wlen = qe[0].len, tsize;
>   1439                  u32 tseq;
>   1440
>   1441                  req = ceph_osdc_new_request(osdc, &ci->i_layout,
>   1442                                              ceph_vino(inode), qe[0].off, &wlen,
>   1443                                              1, 2 * m, CEPH_OSD_OP_WRITE,
>   1444                                              CEPH_OSD_FLAG_WRITE, snapc,
>   1445                                              ceph_wbc->truncate_seq,
>   1446                                              ceph_wbc->truncate_size, false);
>   1447                  if (IS_ERR(req)) {
>   1448                          reqs[q] = NULL;
>   1449                          err = PTR_ERR(req);
>   1450                          continue;
>   1451                  }
>   1452                  if (WARN_ON_ONCE(wlen != qe[0].len)) {
>   1453                          /* a folio crosses an object boundary */
>   1454                          ceph_osdc_put_request(req);
>   1455                          reqs[q] = NULL;
>   1456                          err = -EIO;
>   1457                          continue;
>   1458                  }
>   1459                  tsize = req->r_ops[1].extent.truncate_size;
>   1460                  tseq = req->r_ops[1].extent.truncate_seq;
>   1461                  for (i = 0; i < m; i++) {
>   1462                          const struct ceph_merge_ext *e = &qe[i];
>   1463
>   1464                          osd_req_op_extent_init(req, 2 * i, CEPH_OSD_OP_CMPEXT,
>   1465                                                 e->objoff, e->len, tsize, tseq);
>   1466                          osd_req_op_extent_osd_data_pages(req, 2 * i,
>   1467                                                           bpages + e->pg, e->len,
>   1468                                                           0, false, false);
>   1469                          if (i)
>   1470                                  osd_req_op_extent_init(req, 2 * i + 1,
>   1471                                                         CEPH_OSD_OP_WRITE,
>   1472                                                         e->objoff, e->len,
>   1473                                                         tsize, tseq);
>   1474                          osd_req_op_extent_osd_data_pages(req, 2 * i + 1,
>   1475                                                           pages + e->pg, e->len,
>   1476                                                           0, false, false);
>   1477                  }
>   1478                  req->r_mtime = inode_get_mtime(inode);
>   1479                  ceph_osdc_start_request(osdc, req);
>   1480                  reqs[q] = req;
>   1481          }
>   1482
>   1483          for (q = 0; q < nreq; q++) {
>   1484                  struct ceph_merge_ext *qe = &ext[q * CEPH_MERGE_EXTS_PER_REQ];
>   1485                  int m = min(n - q * CEPH_MERGE_EXTS_PER_REQ,
>   1486                              CEPH_MERGE_EXTS_PER_REQ);
>   1487                  size_t bytes = 0;
>   1488
>   1489                  if (!reqs[q])
>   1490                          continue;
>   1491                  err2 = ceph_osdc_wait_request(osdc, reqs[q]);
>   1492                  for (i = 0; i < m; i++)
>   1493                          bytes += qe[i].len;
>   1494                  ceph_update_write_metrics(&fsc->mdsc->metric,
>   1495                                            reqs[q]->r_start_latency,
>   1496                                            reqs[q]->r_end_latency, bytes,
>   1497                                            CEPH_CMPEXT_MISMATCH(err2) ? 0 : err2);
>   1498                  ceph_osdc_put_request(reqs[q]);
>   1499                  if (CEPH_CMPEXT_MISMATCH(err2)) {
>   1500                          /* lost the compare: send what this client changed */
>   1501                          nlost++;
>   1502                          WRITE_ONCE(ci->i_kept_conflict, jiffies);
>   1503                          err2 = ceph_write_diff(inode, folios, pages, qe, m,
>   1504                                                 snapc, ceph_wbc);
>   1505                  }
>   1506                  if (!err)
>   1507                          err = err2;
>   1508          }
>   1509          doutc(cl, "%llx.%llx %llu~%zu %d runs of folios, %d requests lost the compare\n",
>   1510                ceph_vinop(inode), ext[0].off, ext[0].len, n, nlost);
>   1511  out:
>   1512          if (!pgbuf) {
>   1513                  kfree(bpages);
>   1514                  kfree(pages);
>   1515          }
>   1516          return err;
> > 1517  }
>   1518
>
> --
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki
