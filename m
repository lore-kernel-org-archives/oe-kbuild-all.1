Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587225;
	b=5Bcu0CoiI6eaQk8t7Y0Q79S/HCJmIThWm3PtwPkBzVQjvenLSFX10SQueTpl6U5cwKsy
	 rq1tT7L36Gwhvh0aCABzOw4dmm2DLrUHXm3+0k3Pv1oyabDHzUZsFgaaqx8DMTS7/PebA
	 yCxBYPTJhUMM0PMCrCM1dpWvTy3wjZpsF1WI8w3gTrdESjEwQzFn6PoVwmLP0XfMRSf2f
	 dCBOKZVPEGT1uZU17weU5Lwz7DPi+c294e3xeIoRl25pSYk5SLTw5VjwEbKWoeTKKjSG5
	 8SUoqagidRwlMPsyb9cIuGbGeIStB6HQArNUOU94kYLoHM0RZPFb53G7eX674Zh7e5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1ZfC9PMtvhZj/uiP7K+WVZfrhUM/CfzC3Mu2n8XAVno=;
	b=ItzO0GOBy+0gqWzD/2u15GbY/N6zKBVbYdSTZqA0YdRpdS/k/IvdlmW+Niqfec3oYioC
	 vf4Gqsa3KoEUgw7uN0H+KjTNT4mlcv27/wFjswM8my6gJlRm1RGpou12oYYOQkr4sSH3F
	 +LVYdbSMmDSfDe81ZPY2GzbGIbuQW7ABxMY3nHw+FUZLbjpvLETKwHHyhRBeo/PqzPJVd
	 BkRz8PWKyD/1EroFgRK4r0ywBe+Dt8jVVazr51SV2kfJpAdCAlIuF3WfpbeROK90qJNXj
	 0w2WJPiixHBszxT9LZEbMFXl7HLPTH2Wy3ms03UdreNcvFGhUC7i2K4wToiq9zsLJdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTRKRZsO;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66198606A32E
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 09:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66198606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTRKRZsO
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so272604f8f.1
        for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 01:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797587224; x=1798192024; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ZfC9PMtvhZj/uiP7K+WVZfrhUM/CfzC3Mu2n8XAVno=;
        b=vTRKRZsOBuB0BMVo7CCFB0zq98KBDgIu48RV0nmGoXD0n3vbKlWE9Rx+6F7aFlBBaN
         zg0Wmj4Owy+I3WlZoT9bhsxGTZkpEMVoyprPk7OsuRQMoS6EHBX2H+5P2SshvfKve7X4
         nt2KM4n8alp7X8yfAODF+Js8ybLvf8XAVoGxREXgzN28XPy4w+qHh6fzE+E4H60pr2Cc
         n+iQ5TJ8VlE5ZpHjJjtvgPwX8GHvw7mVVdHEMUzJgfdwfYleLeXuXEHER+LPtgzuMNvs
         oMEp7y3Xox0wS5hEZpZTlxpSD7pQr6fAaRbKWrZLmhSHFOyXeAojMVM0P+uMURIPtto4
         RiUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587224; x=1798192024;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ZfC9PMtvhZj/uiP7K+WVZfrhUM/CfzC3Mu2n8XAVno=;
        b=IhlPC/NbZ5Af1P/62hdbms6i2wwo79N1Wh0Bq3k82gd6H5NGszZqYPND2AYTy8q3yl
         xo2hrAnP/PjrRd63LyKnp85StVbUR3hv1POCUDEsoUGEFGo8H2CTd+aWhJm8X7Lmi76n
         fUVuUsH1s6WehRFlp2NkbQp2FZdkLjW5Y2ElDBTLYgEhS5p47PsO+OeEPQrDRiKDD/m2
         1hv5Ni0hsznWqsemnQA6dV7QfKJa94j2EghC528DNhjxiEZC2XRKKoxWyJXBpgBeDoVv
         ZeK/gOKRVfBxHhSh9f1tBLPBkds6iu6OlYBArZL3gXtG9QoHdg2yOw+598WhW9030LsU
         gG9g==
X-Forwarded-Encrypted: i=1; AL+hErGpDHAoVnPKPS5nz943PuOE3vcvAW4cW68DQJ8J4Yn+YPUxUm67//uRmGyRTZDI+RWtcBre8a0UNAFl7mqF@lists.linux.dev
X-Gm-Message-State: AB4q+uG5FM8OWLC0AYZw+EjjFJSAyva/hvRycdyt1+a37PtaELdSB0Xh
	Qj5QByPASmP/Xs6fZI7HVyP83Hb5xIADokM3mlw4LDHf41PGxPGC9luI
X-Gm-Gg: AZFdTZcu9UaIHv9LM6TBNHPp6MK1IjmrjzSIHJKbsRY0zRozutqG84YyLede+6XAbcV
	dMD4YYvPqlcoQgGEf9C8UKKGAD+2oQjo3v3+8grU97bZ8SJxbirwtGxEOe5BvVULloXlq16qiK1
	M47y5uuyTCsx1Z6Ph+x0dQF4xCxPLbB4pKHx4yDJbenZ9Ho9bQWHXVodBVzCp1WnOsooBxGnkby
	//53xLAQaJp9M3q7/PI9lvTHf60Cjai313/u8+RFPePwRr3PHLAUF1+b/LVo1yJpB2Ng+ndSeJw
	9r7JpdjMes7J5yrroJSVt6FCK0z99dIjzajnvp55n9zi77MCJW8n21tsmwYBzNCJHeBQeSgiFHC
	TDLIGtHITpH6BG3sIVCP+ow5U9QKoUzS4aEPc2YU6vkiryqVu1aUZyeMVb9HpJB+1lEitxjnunZ
	+wh4SLfe6ag5CsLhjrz+azxLpQU4vfxwv2vdDE2kMHAzqaHSZdiz/fX4p7sdexVFBvNPAJFLVW/
	MJ9oZ08/cyphJabt2Ys0XAzJ+UMhEYQXiLSm98zV5IdAgq5HfT7jUqPHROoJyVZzbvWjNd23PbR
	veq+lZ9I1AyMEek6TDWRYSIf35qhfLWndy2d5EkB3lt3x6dIaXawiXH6q0u8Z+KCMOaPsWSHHI4
	19X2XWtiuDxc=
X-Received: by 2002:a05:6000:2582:b0:4b7:6dcb:e909 with SMTP id ffacd0b85a97d-4ec1d0dd6bbmr7962922f8f.8.1797587223589;
        Fri, 18 Dec 2026 01:47:03 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm13754491f8f.3.2026.12.18.01.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:47:03 -0800 (PST)
Date: Fri, 18 Dec 2026 09:46:57 +0000
From: David Laight <david.laight.linux@gmail.com>
To: kernel test robot <lkp@intel.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, oe-kbuild-all@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: fs/ext4/namei-test.c:1796:1: warning: the frame size of 1344
 bytes is larger than 1280 bytes
Message-ID: <20261218094657.15a6a86f@pumpkin>
In-Reply-To: <20261218154953.H56q2FIE-lkp@intel.com>
References: <20261218154953.H56q2FIE-lkp@intel.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 15:56:55 +0800
kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   93204efc930bd7e1d6c4ac323e77b7d1bd856023
> commit: b82144c319f92784f3ac2ee8c989cf8e265c64c8 ext4: add KUnit tests for fs/ext4/namei.c
> date:   3 weeks ago
> config: arm-allyesconfig (https://download.01.org/0day-ci/archive/20261218/20261218154953.H56q2FIE-lkp@intel.com/config)
> compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218154953.H56q2FIE-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: b82144c319f9 ("ext4: add KUnit tests for fs/ext4/namei.c")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261218154953.H56q2FIE-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>):
> 
>    fs/ext4/namei-test.c: In function 'test_namei_dx_index_level_growth_and_fallback':
> >> fs/ext4/namei-test.c:1796:1: warning: the frame size of 1344 bytes is larger than 1280 bytes [-Wframe-larger-than=]  
>     1796 | }
>          | ^

It is something to do with stack bloat added by the kxSAN options.
A normal x86-64 has a frame of 576 bytes, allmodconfig 1576.
Marking all the functions noinline makes no difference so it must be
somewhere in the function itself.

David

> 
> 
> vim +1796 fs/ext4/namei-test.c
> 
>   1583	
>   1584	/*
>   1585	 * Test 10: HTree index level growth (splitting full dx_root into a 2-level
>   1586	 * tree with indirect_levels == 1), max htree level -ENOSPC enforcement, and
>   1587	 * corrupted dx_root fallback in __ext4_find_entry and __ext4_add_entry.
>   1588	 */
>   1589	static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
>   1590	{
>   1591		struct namei_test_ctx *ctx = test->priv;
>   1592		struct inode *root_dir = get_mock_inode(ctx, TEST_ROOT_INO);
>   1593		struct inode *dir = get_mock_inode(ctx, TEST_DIR_INO);
>   1594		struct inode *file1 = get_mock_inode(ctx, TEST_FILE1_INO);
>   1595		struct dentry parent_dentry, child_dentry;
>   1596		struct buffer_head *bh0, *bh1, *found_bh;
>   1597		struct dx_root *root;
>   1598		struct ext4_dir_entry_2 *de = NULL;
>   1599		unsigned int root_limit;
>   1600		int i, err;
>   1601	
>   1602		ctx->es.s_feature_ro_compat |=
>   1603			cpu_to_le32(EXT4_FEATURE_RO_COMPAT_METADATA_CSUM);
>   1604	
>   1605		KUNIT_ASSERT_EQ(test, ext4_init_new_dir(NULL, root_dir, dir), 0);
>   1606		init_mock_dentry(&parent_dentry, NULL, "dir", dir, &ctx->sb);
>   1607	
>   1608		/* Set up a 1-level HTree where root->entries is completely full */
>   1609		ext4_set_inode_flag(dir, EXT4_INODE_INDEX);
>   1610		dir->i_size = 2 * TEST_BLK_SIZE;
>   1611		bh0 = map_and_get_dir_bh(ctx, dir, 0);
>   1612		bh1 = map_and_get_dir_bh(ctx, dir, 1);
>   1613		KUNIT_ASSERT_NOT_NULL(test, bh0);
>   1614		KUNIT_ASSERT_NOT_NULL(test, bh1);
>   1615	
>   1616		setup_valid_dx_root(dir, bh0);
>   1617		root = (struct dx_root *)bh0->b_data;
>   1618		root_limit = dx_root_limit(dir, sizeof(struct dx_root_info));
>   1619		dx_set_limit(root->entries, root_limit);
>   1620		dx_set_count(root->entries, root_limit);
>   1621		/* Point every index entry at leaf block 1 in ascending hash order */
>   1622		for (i = 0; i < root_limit; i++) {
>   1623			if (i > 0)
>   1624				dx_set_hash(root->entries + i, (u32)i * 0x02000000U);
>   1625			dx_set_block(root->entries + i, 1);
>   1626		}
>   1627		ext4_dx_csum_set_test(dir, (struct ext4_dir_entry *)bh0->b_data);
>   1628	
>   1629		/* Fill leaf block 1 completely so adding one more entry splits it */
>   1630		KUNIT_ASSERT_EQ(test,
>   1631			ext4_init_dirblock(NULL, dir, bh1, TEST_ROOT_INO, NULL, 0), 0);
>   1632		for (i = 0; i < 60; i++) {
>   1633			char name[16];
>   1634			struct qstr q;
>   1635			struct ext4_filename fname;
>   1636	
>   1637			snprintf(name, sizeof(name), "leaf_%05d", i);
>   1638			q.name = (const unsigned char *)name;
>   1639			q.len = strlen(name);
>   1640			KUNIT_ASSERT_EQ(test,
>   1641				ext4_fname_setup_filename(dir, &q, 0, &fname), 0);
>   1642			err = ext4_find_dest_de(dir, bh1, bh1->b_data,
>   1643						TEST_BLK_SIZE -
>   1644						sizeof(struct ext4_dir_entry_tail),
>   1645						&fname, &de);
>   1646			if (err == 0)
>   1647				ext4_insert_dentry(dir, file1, de, TEST_BLK_SIZE,
>   1648						   &fname);
>   1649			ext4_fname_free_filename(&fname);
>   1650			if (err == -ENOSPC)
>   1651				break;
>   1652		}
>   1653		KUNIT_ASSERT_EQ(test, ext4_handle_dirty_dirblock(NULL, dir, bh1), 0);
>   1654	
>   1655		/*
>   1656		 * Adding "trigger_split_entry" finds leaf block 1 full and root index
>   1657		 * full (count == limit), triggering the add_level branch in
>   1658		 * ext4_dx_add_entry (indirect_levels: 0 -> 1).
>   1659		 */
>   1660		init_mock_dentry(&child_dentry, &parent_dentry, "trigger_split_entry",
>   1661				 file1, &ctx->sb);
>   1662		err = ext4_add_entry_test(NULL, &child_dentry, file1);
>   1663		KUNIT_ASSERT_EQ(test, err, 0);
>   1664		KUNIT_EXPECT_EQ(test, root->info.indirect_levels, 1);
>   1665		KUNIT_EXPECT_EQ(test, dx_get_count(root->entries), 1U);
>   1666	
>   1667		/* Verify the newly inserted entry can be found in the 2-level tree */
>   1668		found_bh = ext4_find_entry_test(dir, &child_dentry.d_name, &de, NULL);
>   1669		KUNIT_ASSERT_FALSE(test, IS_ERR_OR_NULL(found_bh));
>   1670		brelse(found_bh);
>   1671	
>   1672		/*
>   1673		 * Test interior dx_node split (!add_level in ext4_dx_add_entry) and
>   1674		 * max htree level (-ENOSPC when levels == ext4_dir_htree_level(sb)):
>   1675		 * Block 2 is the new interior dx_node created by the root split above.
>   1676		 * Point all node_limit entries in block 2 to leaf block 1 and refill
>   1677		 * leaf block 1 so the next insertion splits the interior dx_node.
>   1678		 */
>   1679		{
>   1680			struct buffer_head *bh2 = map_and_get_dir_bh(ctx, dir, 2);
>   1681			struct dx_node *node;
>   1682			unsigned int node_limit = dx_node_limit(dir);
>   1683	
>   1684			KUNIT_ASSERT_NOT_NULL(test, bh2);
>   1685			node = (struct dx_node *)bh2->b_data;
>   1686			dx_set_limit(node->entries, node_limit);
>   1687			dx_set_count(node->entries, node_limit);
>   1688			for (i = 0; i < node_limit; i++) {
>   1689				if (i > 0)
>   1690					dx_set_hash(node->entries + i,
>   1691						    (u32)i * 0x01000000U);
>   1692				dx_set_block(node->entries + i, 1);
>   1693			}
>   1694			ext4_dx_csum_set_test(dir,
>   1695					      (struct ext4_dir_entry *)bh2->b_data);
>   1696	
>   1697			/* Refill leaf block 1 to capacity */
>   1698			for (i = 60; i < 120; i++) {
>   1699				char name[16];
>   1700				struct qstr q;
>   1701				struct ext4_filename fname;
>   1702	
>   1703				snprintf(name, sizeof(name), "leaf_%05d", i);
>   1704				q.name = (const unsigned char *)name;
>   1705				q.len = strlen(name);
>   1706				KUNIT_ASSERT_EQ(test,
>   1707					ext4_fname_setup_filename(dir, &q, 0, &fname),
>   1708					0);
>   1709				err = ext4_find_dest_de(dir, bh1, bh1->b_data,
>   1710							TEST_BLK_SIZE -
>   1711							sizeof(struct ext4_dir_entry_tail),
>   1712							&fname, &de);
>   1713				if (err == 0)
>   1714					ext4_insert_dentry(dir, file1, de,
>   1715							   TEST_BLK_SIZE, &fname);
>   1716				ext4_fname_free_filename(&fname);
>   1717				if (err == -ENOSPC)
>   1718					break;
>   1719			}
>   1720			KUNIT_ASSERT_EQ(test,
>   1721					ext4_handle_dirty_dirblock(NULL, dir, bh1), 0);
>   1722	
>   1723			/*
>   1724			 * First test max htree level check: if both root (level 0) and
>   1725			 * interior node (level 1) are full when LARGEDIR is disabled
>   1726			 * (max level 2), ext4_dx_add_entry returns -ENOSPC.
>   1727			 */
>   1728			dx_set_count(root->entries, root_limit);
>   1729			for (i = 0; i < root_limit; i++) {
>   1730				if (i > 0)
>   1731					dx_set_hash(root->entries + i,
>   1732						    (u32)i * 0x02000000U);
>   1733				dx_set_block(root->entries + i, 2);
>   1734			}
>   1735			ext4_dx_csum_set_test(dir,
>   1736					      (struct ext4_dir_entry *)bh0->b_data);
>   1737			init_mock_dentry(&child_dentry, &parent_dentry,
>   1738					 "max_level_enospc", file1, &ctx->sb);
>   1739			KUNIT_EXPECT_EQ(test,
>   1740					ext4_add_entry_test(NULL, &child_dentry, file1),
>   1741					-ENOSPC);
>   1742	
>   1743			/*
>   1744			 * Restore root count to 1 and insert again: now root has room
>   1745			 * while interior node at block 2 is full, exercising the
>   1746			 * !add_level interior node split in ext4_dx_add_entry.
>   1747			 */
>   1748			dx_set_count(root->entries, 1);
>   1749			dx_set_block(root->entries + 0, 2);
>   1750			ext4_dx_csum_set_test(dir,
>   1751					      (struct ext4_dir_entry *)bh0->b_data);
>   1752			init_mock_dentry(&child_dentry, &parent_dentry,
>   1753					 "interior_node_split", file1, &ctx->sb);
>   1754			KUNIT_ASSERT_EQ(test,
>   1755					ext4_add_entry_test(NULL, &child_dentry, file1),
>   1756					0);
>   1757			KUNIT_EXPECT_EQ(test, root->info.indirect_levels, 1);
>   1758			KUNIT_EXPECT_EQ(test, dx_get_count(root->entries), 2U);
>   1759		}
>   1760	
>   1761		/*
>   1762		 * Now test corrupted dx_root handling:
>   1763		 * 1) With METADATA_CSUM enabled, __ext4_add_entry refuses to clear
>   1764		 *    EXT4_INODE_INDEX and returns -EFSCORRUPTED.
>   1765		 */
>   1766		root->info.hash_version = 99;
>   1767		ext4_dx_csum_set_test(dir, (struct ext4_dir_entry *)bh0->b_data);
>   1768		init_mock_dentry(&child_dentry, &parent_dentry, "after_corrupt",
>   1769				 file1, &ctx->sb);
>   1770		KUNIT_EXPECT_EQ(test,
>   1771				ext4_add_entry_test(NULL, &child_dentry, file1),
>   1772				-EFSCORRUPTED);
>   1773	
>   1774		/*
>   1775		 * 2) __ext4_find_entry falls back to linear block scan on
>   1776		 *    ERR_BAD_DX_DIR and still finds "leaf_00000" in block 1!
>   1777		 */
>   1778		init_mock_dentry(&child_dentry, &parent_dentry, "leaf_00000",
>   1779				 file1, &ctx->sb);
>   1780		found_bh = ext4_find_entry_test(dir, &child_dentry.d_name, &de, NULL);
>   1781		KUNIT_ASSERT_FALSE(test, IS_ERR_OR_NULL(found_bh));
>   1782		KUNIT_EXPECT_EQ(test, le32_to_cpu(de->inode), TEST_FILE1_INO);
>   1783		brelse(found_bh);
>   1784	
>   1785		/*
>   1786		 * 3) Without METADATA_CSUM, __ext4_add_entry clears EXT4_INODE_INDEX
>   1787		 *    on ERR_BAD_DX_DIR and falls back to linear append.
>   1788		 */
>   1789		ctx->es.s_feature_ro_compat &=
>   1790			~cpu_to_le32(EXT4_FEATURE_RO_COMPAT_METADATA_CSUM);
>   1791		init_mock_dentry(&child_dentry, &parent_dentry, "fallback_new_entry",
>   1792				 file1, &ctx->sb);
>   1793		KUNIT_EXPECT_EQ(test,
>   1794				ext4_add_entry_test(NULL, &child_dentry, file1), 0);
>   1795		KUNIT_EXPECT_FALSE(test, ext4_test_inode_flag(dir, EXT4_INODE_INDEX));
> > 1796	}  
>   1797	
> 

