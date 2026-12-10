Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910390;
	b=CDK3nwGb6frnPXsCDMCWcUFq4BqO5F+TNNjTM1PP7egSGE0/EU2syvMmPIax4YIxUydq
	 J4IbJXjpyATlstHBJF2LZHxUWyLC2JmwVVNKNtOiBCBySlsP1L3oY7l4Aa0IAvHoq8glc
	 Yx5aKnddHSS1bbF4PxKVdNd2jyEWpcCqueL/Y9JzOIC3HaHUQSx/3WOSyc7ikZZNZXA+r
	 rp0uV8fk8iPI/L5ckXJhvuoXt6PwReZYBc3pSH/xLKXnfevOZLaZnJqRLJSnHLjYDsKUO
	 LsKqLuKNq4N5AsN8o8pn8dSubmhJwAIMEiTBrbxwqlCRVCoIto1ySY4Fy7nBMjR0vug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910390;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=ZY8C9A9bsyZ3SCRTlWi0miKTXT9wljJJ2va2ANsTaAU=;
	b=hj01U7GTdj6OoEdhaGO1TL5bOyahWoTAo0WggJ/qKKwVruKN0FPLy/phabe8HkDk1YwJ
	 m8O845sO3UB6Qc0lSmaMsdxGXXlH/x9IgwjIVa5Ws0ePfvMB+mLDFRVHva9WTi+nYjsWm
	 A8EyS+Xu+1QoVlPEqowg1NLWDG52IT54yjbW910lXFCkILrqkQsE7Z1/4OWGT6T7lquVR
	 Lb+czHeT1urcKElXciSSYWFI3aX3eSsJBBnbUbsmJFFjm39jbYP54MIRmCy2PLo+dQYxu
	 C4X1dS4UQ/X8xnDNOC7HHZjwFKfbVzh90e/IBiljmQPfyZpBORZGArLP+w0H2Q2/ZsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ET4iFz6M;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5D8606A327
	for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 13:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5D8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ET4iFz6M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796910389; x=1828446389;
  h=date:from:cc:subject:message-id:mime-version;
  bh=ZY8C9A9bsyZ3SCRTlWi0miKTXT9wljJJ2va2ANsTaAU=;
  b=ET4iFz6MWjsHzU/C3xsct1bIBS4bIbJqqkm3f+K+FqsQxwrcKB9tUT/+
   BzudxE31WgSDhyvPuHLvhOmdK80XOZ/Mz2AGtn7vd+U1oK090ViWO1c8z
   zxTuXAiub9YnkrhIQcVHMO8p3mySR5PAwhfE+nxqE6yBOgl7fmMeuWlK/
   L3slR6Lf8W0tbJBF0fPJo+VThzhB+LxJKtXfB59qyZxqwPfXAMs7+/OzB
   rjyQhKiLQoRLbP4L/SHo1yQNktkSk47GB4HgVmubEaeA+9FMuYqRDm7yk
   lECsZoNxFet225zTQoVJ2eAMxV6g/hGFfx0N0HByGuTe32V+F5UfKAhHI
   g==;
X-CSE-ConnectionGUID: xX50YjVYRsipoiGwLU01Kw==
X-CSE-MsgGUID: fEnBANfAQyueujv/vTvDdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6017264"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="6017264"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:46:28 -0800
X-CSE-ConnectionGUID: LkKHC1F6RMOMhjFV2fQ62w==
X-CSE-MsgGUID: p4zfHQwsRNiyn0ZWaZx0Tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15617379"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 10 Dec 2026 05:46:27 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbeTY-000000001YZ-3M2U;
	Thu, 10 Dec 2026 13:46:24 +0000
Date: Thu, 10 Dec 2026 14:46:24 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Guennadi Liakhovetski <guennadi.liakhovetski@linux.intel.com>,
 =?utf-8?Q?"P=C3=A9ter?= Ujfalusi" <peter.ujfalusi@linux.intel.com>,
 Liam Girdwood <liam.r.girdwood@intel.com>
Subject: [thesofproject:topic/sof-dev-rebase 28/72]
 sound/soc/sof/sof-client-fw-gdb.c:179: undefined reference to
 `sof_client_ipc4_find_debug_slot_offset_by_type'
Message-ID: <20261210143806.HoWBQMAt-lkp@intel.com>
User-Agent: s-nail v14.9.25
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

tree:   https://github.com/thesofproject/linux topic/sof-dev-rebase
head:   c0f2786aec38cb86e15f3c8dfa642f4eaa02cf1b
commit: a06d2d415c8d6ca67bc220a2179a5d8e088c70b4 [28/72] ASoC: SOF: sof-client: expose Zephyr GDB stub
config: nios2-randconfig-r2302-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210143806.HoWBQMAt-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210143806.HoWBQMAt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210143806.HoWBQMAt-lkp@intel.com/

All errors (new ones prefixed by >>):

   nios2-linux-ld: sound/soc/sof/sof-client-fw-gdb.o: in function `sof_fw_gdb_get_ptrs':
>> sound/soc/sof/sof-client-fw-gdb.c:179: undefined reference to `sof_client_ipc4_find_debug_slot_offset_by_type'
>> sound/soc/sof/sof-client-fw-gdb.c:179:(.text+0xbc): relocation truncated to fit: R_NIOS2_CALL26 against `sof_client_ipc4_find_debug_slot_offset_by_type'

sparse warnings: (new ones prefixed by >>)
>> sound/soc/sof/sof-client-fw-gdb.c:365:22: sparse: sparse: invalid assignment: |=
   sound/soc/sof/sof-client-fw-gdb.c:365:22: sparse:    left side has type restricted __poll_t
   sound/soc/sof/sof-client-fw-gdb.c:365:22: sparse:    right side has type int
   sound/soc/sof/sof-client-fw-gdb.c:369:22: sparse: sparse: invalid assignment: |=
   sound/soc/sof/sof-client-fw-gdb.c:369:22: sparse:    left side has type restricted __poll_t
   sound/soc/sof/sof-client-fw-gdb.c:369:22: sparse:    right side has type int
   sound/soc/sof/sof-client-fw-gdb.c:239:23: sparse: sparse: Initializer entry defined twice
   sound/soc/sof/sof-client-fw-gdb.c:239:23: sparse:   also defined here
   sound/soc/sof/sof-client-fw-gdb.c:314:23: sparse: sparse: Initializer entry defined twice
   sound/soc/sof/sof-client-fw-gdb.c:314:23: sparse:   also defined here

vim +179 sound/soc/sof/sof-client-fw-gdb.c

   175	
   176	static ssize_t sof_fw_gdb_get_ptrs(struct sof_client_dev *cdev,
   177					   u32 *head, u32 *tail, size_t offset)
   178	{
 > 179		ssize_t slot_offset = sof_client_ipc4_find_debug_slot_offset_by_type(cdev,
   180									SOF_IPC4_DEBUG_SLOT_GDB_STUB);
   181	
   182		if (!slot_offset)
   183			return -ENODEV;
   184	
   185		slot_offset += offset;
   186	
   187		sof_client_mailbox_read(cdev, slot_offset, head, sizeof(*head));
   188		sof_client_mailbox_read(cdev, slot_offset + offsetof(struct ring, tail),
   189					tail, sizeof(*tail));
   190	
   191		return slot_offset;
   192	}
   193	
   194	static ssize_t sof_fw_gdb_get_rx_ptrs(struct sof_client_dev *cdev,
   195					      u32 *head, u32 *tail)
   196	{
   197		return sof_fw_gdb_get_ptrs(cdev, head, tail, RING_RX_OFFSET);
   198	}
   199	
   200	static ssize_t sof_debug_read(struct sof_client_dev *cdev, char *buff, size_t bytes)
   201	{
   202		size_t count = 0;
   203		u32 head, tail;
   204		ssize_t rx_ring_offset = sof_fw_gdb_get_rx_ptrs(cdev, &head, &tail);
   205		unsigned int i;
   206	
   207		if (rx_ring_offset < 0)
   208			return rx_ring_offset;
   209	
   210		if (tail >= RING_SIZE) {
   211			dev_err(&cdev->auxdev.dev, "%s: %#zx head %x beyond buffer limit!\n",
   212				__func__, rx_ring_offset, head);
   213			return -EIO;
   214		}
   215	
   216		for (i = 0; i < bytes; i++) {
   217			if (tail == head) {
   218				/* No Data */
   219				break;
   220			}
   221			sof_client_mailbox_read(cdev, rx_ring_offset + offsetof(struct ring, data) + tail,
   222						buff + i, sizeof(buff[i]));
   223			tail = (tail + 1) % RING_SIZE;
   224			count++;
   225		}
   226	
   227		/* Read out up to "bytes" bytes from "tail." Update "tail" to the new location */
   228		sof_client_mailbox_write(cdev, rx_ring_offset + offsetof(struct ring, tail), &tail,
   229					 sizeof(tail));
   230	
   231		return count;
   232	}
   233	
   234	static ssize_t sof_fw_gdb_dfs_read(struct file *file, char __user *buffer,
   235					   size_t count, loff_t *ppos)
   236	{
   237		struct sof_client_dev *cdev = file->private_data;
   238		struct sof_fw_gdb_priv *priv = cdev->data;
   239		char *kbuff = kzalloc(count, GFP_KERNEL);
   240	
   241		if (!kbuff)
   242			return -ENOMEM;
   243	
   244		mutex_lock(&priv->mutex);
   245	
   246		ssize_t count_read = sof_debug_read(cdev, kbuff, count);
   247	
   248		mutex_unlock(&priv->mutex);
   249	
   250		unsigned long remain = copy_to_user(buffer, kbuff, count_read);
   251	
   252		kfree(kbuff);
   253	
   254		if (remain)
   255			return -EFAULT;
   256	
   257		/*
   258		 * Since the DSP runs asynchronously to the kernel, we have to wait a
   259		 * while for a response. If we return no data, gdb will exit. This keeps
   260		 * it listening for future data.
   261		 */
   262		if (count_read == 0) {
   263			if (copy_to_user(buffer, "\0", 1))
   264				return -EFAULT;
   265	
   266			return 1;
   267		}
   268	
   269		return count_read;
   270	}
   271	
   272	static ssize_t sof_fw_gdb_get_tx_ptrs(struct sof_client_dev *cdev,
   273					      u32 *head, u32 *tail)
   274	{
   275		return sof_fw_gdb_get_ptrs(cdev, head, tail, RING_TX_OFFSET);
   276	}
   277	
   278	static ssize_t sof_debug_write(struct sof_client_dev *cdev, char *message, size_t bytes)
   279	{
   280		size_t count = 0;
   281		u32 head, tail;
   282		ssize_t tx_ring_offset = sof_fw_gdb_get_tx_ptrs(cdev, &head, &tail);
   283		unsigned int i;
   284	
   285		if (tx_ring_offset < 0)
   286			return tx_ring_offset;
   287	
   288		if (head >= RING_SIZE) {
   289			dev_err(&cdev->auxdev.dev, "%s: %#zx head %x beyond buffer limit!\n",
   290				__func__, tx_ring_offset, head);
   291			return -EIO;
   292		}
   293	
   294		for (i = 0; i < bytes; i++) {
   295			if ((head + 1) % RING_SIZE == tail)
   296				break;
   297	
   298			sof_client_mailbox_write(cdev, tx_ring_offset + offsetof(struct ring, data) + head,
   299						 message + i, sizeof(message[i]));
   300			head = (head + 1) % RING_SIZE;
   301			count++;
   302		}
   303	
   304		sof_client_mailbox_write(cdev, tx_ring_offset, &head, sizeof(head));
   305	
   306		return count;
   307	}
   308	
   309	static ssize_t sof_fw_gdb_dfs_write(struct file *file, const char __user *buffer,
   310					    size_t count, loff_t *ppos)
   311	{
   312		struct sof_client_dev *cdev = file->private_data;
   313		struct sof_fw_gdb_priv *priv = cdev->data;
   314		char *kbuff = kzalloc(count + 1, GFP_KERNEL);
   315	
   316		if (!kbuff)
   317			return -ENOMEM;
   318	
   319		unsigned long num_failed = copy_from_user(kbuff, buffer, count);
   320	
   321		if (num_failed == count) {
   322			kfree(kbuff);
   323			return -EFAULT;
   324		}
   325	
   326		mutex_lock(&priv->mutex);
   327	
   328		ssize_t num_written = sof_debug_write(cdev, kbuff, count - num_failed);
   329	
   330		mutex_unlock(&priv->mutex);
   331	
   332		kfree(kbuff);
   333	
   334		return num_written;
   335	};
   336	
   337	static int sof_fw_gdb_dfs_release(struct inode *inode, struct file *file)
   338	{
   339		struct sof_client_dev *cdev = inode->i_private;
   340		struct device *dev = &cdev->auxdev.dev;
   341		struct sof_fw_gdb_priv *priv = cdev->data;
   342	
   343		cancel_delayed_work_sync(&priv->poll_work);
   344		pm_runtime_mark_last_busy(dev);
   345		pm_runtime_put_autosuspend(dev);
   346		debugfs_file_put(file->f_path.dentry);
   347		gdb_is_open = false;
   348	
   349		return 0;
   350	}
   351	
   352	static __poll_t sof_fw_gdb_dfs_poll(struct file *file, struct poll_table_struct *wait)
   353	{
   354		struct sof_client_dev *cdev = file->private_data;
   355		struct sof_fw_gdb_priv *priv = cdev->data;
   356		__poll_t mask = 0;
   357	
   358		mutex_lock(&priv->mutex);
   359		u32 head, tail;
   360	
   361		poll_wait(file, &priv->rxq, wait);
   362		poll_wait(file, &priv->txq, wait);
   363	
   364		if (sof_fw_gdb_get_rx_ptrs(cdev, &head, &tail) >= 0 && tail != head)
 > 365			mask |= POLLIN | POLLRDNORM;
   366		/* readable */
   367	
   368		if (sof_fw_gdb_get_tx_ptrs(cdev, &head, &tail) >= 0 && (head + 1) % RING_SIZE != tail)
   369			mask |= POLLOUT | POLLWRNORM;
   370		/* writable */
   371	
   372		mutex_unlock(&priv->mutex);
   373	
   374		return mask;
   375	}
   376	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
