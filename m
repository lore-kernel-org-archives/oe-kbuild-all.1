Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556539;
	b=QTbf43s7uhvQT/3lBawMyOrrfIETO2mms4y+yOauYrZzYMxE4/NkSeonwJnrJvKMoZKf
	 ou7aLyIMvkzDIwxjaU92uBS2IGbWpbGFNzRjPDWd/T51LOMsX/SxScot0Tk3msGf521CI
	 07NrDrGllgLlb3S/SxxQuBqGQyrHKNeu9oehxRzuV8cO4X0HJ5a8u6O86WjmGnhmIJSVw
	 Tn4ZkeE8453/RBIQz8U1P1OiTgRM+tLSnOPkuUMWNMbKcG6jSEvfOxmJPd2JTat6Thb9U
	 QOeTYnaGNpXW/NAsUYkLkPgNVMamSYtvKM/n1YSxAgB0YMdYLsS9Znsqh/zPvC8YxYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556539;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Ip2If9jUqzdF6xaap319fjJ6Oq3/H44/ykYRDOk/F6Q=;
	b=JJp0+9Iue6w5dQv9nt2W9H+M/tnnswpeqivsLrG+dbU2E+BBs9bq3c1l8n1PwEWq7AMZ
	 AE0y6g+QsalIrBt0q+m/qsw2uQyC/MBgRhYdngiqpIJU/iHJ3eyW6BADh8+7Rg5mVCAgj
	 EMukjLMytw0VymKuARAYa1senet/lpIiFFrbuOADLwfcifJqURpNYzJPZXVhqpCJp6Pew
	 VLk7TYO5FFjTgSM89jMdwiZqa9iKFsVmw3IU4bIgElEeald7bSZrusX8rrvIyU1g6/+2g
	 6hmBbel6uFh0smdYtBDGzdTe/W4cIoNTc+CNwbVlQNS0+WCuyJoei/cq66ZrCkcgWFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Spx1DPOI;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21034606A699
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21034606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Spx1DPOI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556539; x=1828092539;
  h=date:from:to:cc:subject:message-id;
  bh=Ip2If9jUqzdF6xaap319fjJ6Oq3/H44/ykYRDOk/F6Q=;
  b=Spx1DPOIU1EFfpgmxKzA6yn6+4LHaHEHncN/T0AnqPGH062WtASdGeIL
   xIpDbQkkC1Z1G9C6H/uMoDvUva/NYA2EPDY+5l8EMVeOOQ79Ytv+5Msib
   K0tUX6IltEzUFKtj5W9ttN3rb//faXnyKTSFUAUyfiIeISSTQBOsH25Pi
   Ay8CnAaXbxlYjODcEInDrNA+sJ+9F5g/tiJI6X/M2pPPnbnASpkjN15++
   Lr6YCa5QQ1rQbBs3rcEumnNkzfa9gYqI91jaqMHnR9/9QQzwsZu06s/vG
   vWRHX2wzh9/wNOJV7+64qv53UsUTQlHkjOyoCrD6arsCFgXK0nxAF5quJ
   g==;
X-CSE-ConnectionGUID: yNXAvVLGTDmEQ/ClWV3atA==
X-CSE-MsgGUID: L/mj53STSBKX3xsPsZ662w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393304"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393304"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:56 -0800
X-CSE-ConnectionGUID: NvSRddBsQKeRdDz/TkJe4g==
X-CSE-MsgGUID: IkCWZYCjS5KIeOYL7KvA1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930814"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004w9-2qnr;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:27:51 +0100
From: kernel test robot <lkp@intel.com>
To: Ajay KV <ajay.k.v@intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [linux-next:master 14609/15362]
 drivers/bluetooth/btintel_pcie.c:981:2: warning: mutex 'data->hdev->req_lock'
 is not held on every path through here
Message-ID: <20261204161436.vzWHrHAx-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 738af1958d2e7205008ca818352199ae8e454509 [14609/15362] Bluetooth: btintel_pcie: Dispatch yoyo triggers at timepoints
config: riscv-allmodconfig (https://download.01.org/0day-ci/archive/20261204/20261204161436.vzWHrHAx-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c81a35549c5c976f799dc394e6eaf41da1ff2f64)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204161436.vzWHrHAx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204161436.vzWHrHAx-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/bluetooth/btintel_pcie.c:981:2: warning: mutex 'data->hdev->req_lock' is not held on every path through here [-Wthread-safety-analysis]
     981 |         mutex_lock(&data->yoyo.lock);
         |         ^
   include/linux/mutex.h:193:26: note: expanded from macro 'mutex_lock'
     193 | #define mutex_lock(lock) mutex_lock_nested(lock, 0)
         |                          ^
   drivers/bluetooth/btintel_pcie.c:965:3: note: mutex acquired here
     965 |                 hci_req_sync_lock(hdev);
         |                 ^
   include/net/bluetooth/hci_sync.h:15:35: note: expanded from macro 'hci_req_sync_lock'
      15 | #define hci_req_sync_lock(hdev)   mutex_lock(&hdev->req_lock)
         |                                   ^
   include/linux/mutex.h:193:26: note: expanded from macro 'mutex_lock'
     193 | #define mutex_lock(lock) mutex_lock_nested(lock, 0)
         |                          ^
>> drivers/bluetooth/btintel_pcie.c:1049:3: warning: releasing mutex 'data->hdev->req_lock' that was not held [-Wthread-safety-analysis]
    1049 |                 hci_req_sync_unlock(hdev);
         |                 ^
   include/net/bluetooth/hci_sync.h:16:35: note: expanded from macro 'hci_req_sync_unlock'
      16 | #define hci_req_sync_unlock(hdev) mutex_unlock(&hdev->req_lock)
         |                                   ^
   drivers/bluetooth/btintel_pcie.c:1104:12: warning: mutex 'data->mac_access_lock' is not held on every path through here [-Wthread-safety-analysis]
    1104 |                 for (i = 0; i < config_set->num_pairs; i++) {
         |                          ^
   drivers/bluetooth/btintel_pcie.c:1089:4: note: mutex acquired here
    1089 |                         mutex_lock(&data->mac_access_lock);
         |                         ^
   include/linux/mutex.h:193:26: note: expanded from macro 'mutex_lock'
     193 | #define mutex_lock(lock) mutex_lock_nested(lock, 0)
         |                          ^
   drivers/bluetooth/btintel_pcie.c:1162:4: warning: releasing mutex 'data->mac_access_lock' that was not held [-Wthread-safety-analysis]
    1162 |                         mutex_unlock(&data->mac_access_lock);
         |                         ^
   4 warnings generated.


vim +981 drivers/bluetooth/btintel_pcie.c

   925	
   926	/* btintel_pcie_yoyo_send_hcmds - Send all HCI commands configured for a timepoint */
   927	static void btintel_pcie_yoyo_send_hcmds(struct btintel_pcie_data *data,
   928						 enum btintel_pcie_dbg_timepoint tp,
   929						 bool req_locked)
   930	{
   931		struct btintel_pcie_yoyo_hcmd *hcmd;
   932		struct hci_dev *hdev;
   933		struct sk_buff *skb;
   934		u8 plen;
   935		u16 opcode;
   936	
   937		if (!data)
   938			return;
   939	
   940		hdev = data->hdev;
   941		if (!hdev)
   942			return;
   943	
   944		/* __hci_cmd_sync() requires req_lock, taken before yoyo.lock to match
   945		 * the order setup established. Suspend and resume do not hold it, so
   946		 * take it only when the timepoint has commands to send.
   947		 */
   948		if (!req_locked) {
   949			bool found = false;
   950	
   951			mutex_lock(&data->yoyo.lock);
   952			if (data->yoyo.enabled) {
   953				list_for_each_entry(hcmd, &data->yoyo.hcmd_list, list) {
   954					if (hcmd->time_point == tp) {
   955						found = true;
   956						break;
   957					}
   958				}
   959			}
   960			mutex_unlock(&data->yoyo.lock);
   961	
   962			if (!found)
   963				return;
   964	
   965			hci_req_sync_lock(hdev);
   966	
   967			/* A closed device rejects the commands and a user channel
   968			 * consumes their completion, so __hci_cmd_sync() would only
   969			 * fail or time out into a controller reset.
   970			 */
   971			if (!test_bit(HCI_UP, &hdev->flags) ||
   972			    hci_dev_test_flag(hdev, HCI_USER_CHANNEL)) {
   973				bt_dev_dbg(hdev, "YoYo: hdev down or user channel, tp %u commands skipped",
   974					   tp);
   975				hci_req_sync_unlock(hdev);
   976				return;
   977			}
   978		}
   979	
   980		/* Held across __hci_cmd_sync() so cleanup cannot free entries in use */
 > 981		mutex_lock(&data->yoyo.lock);
   982		if (!data->yoyo.enabled) {
   983			mutex_unlock(&data->yoyo.lock);
   984			goto unlock;
   985		}
   986	
   987		list_for_each_entry(hcmd, &data->yoyo.hcmd_list, list) {
   988			long err;
   989	
   990			if (hcmd->time_point != tp)
   991				continue;
   992	
   993			/* Stop if device state changed or driver is shutting down */
   994			if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
   995			    test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags) ||
   996			    btintel_pcie_in_d3(data) ||
   997			    hci_dev_test_flag(data->hdev, HCI_UNREGISTER))
   998				break;
   999	
  1000			if (hcmd->cmd_len < 3) {
  1001				bt_dev_warn(data->hdev, "YoYo: hci command too short (%u bytes)",
  1002					    hcmd->cmd_len);
  1003				continue;
  1004			}
  1005	
  1006			opcode = get_unaligned_le16(hcmd->cmd_data);
  1007			plen = hcmd->cmd_data[2];
  1008	
  1009			if (plen != hcmd->cmd_len - 3) {
  1010				bt_dev_warn(data->hdev,
  1011					    "YoYo: hci command 0x%04x plen %u does not match tlv payload %u",
  1012					    opcode, plen, hcmd->cmd_len - 3);
  1013				continue;
  1014			}
  1015	
  1016			bt_dev_dbg(data->hdev, "YoYo: sending hci command, opcode=0x%04x len=%u at tp=%u",
  1017				   opcode, plen, tp);
  1018	
  1019			skb = __hci_cmd_sync(data->hdev, opcode, plen,
  1020					     hcmd->cmd_data + 3,
  1021					     HCI_CMD_TIMEOUT);
  1022			/* HCI Err 0x11 corresponds to errno -95 (UNSUPPORTED)
  1023			 * HCI Err 0x12 corresponds to errno -22 (INVAL)
  1024			 * HCI Err 0x0C corresponds to errno -16 (EBUSY/CMD DISALLOWED)
  1025			 */
  1026			if (IS_ERR(skb)) {
  1027				err = PTR_ERR(skb);
  1028	
  1029				/* Command completed with Command Status (0x0F) */
  1030				if (err == -ENODATA)
  1031					continue;
  1032	
  1033				bt_dev_warn(data->hdev, "YoYo: hci command 0x%04x failed: %ld",
  1034					    opcode, err);
  1035				/* Stop on timeout or device loss instead of stacking more timeouts */
  1036				if (err == -ETIMEDOUT || err == -ETIME ||
  1037				    err == -ENODEV || err == -EHOSTDOWN || err == -EINTR)
  1038					break;
  1039			} else {
  1040				bt_dev_dbg(data->hdev, "YoYo: hci command 0x%04x completed successfully",
  1041					   opcode);
  1042				kfree_skb(skb);
  1043			}
  1044		}
  1045	
  1046		mutex_unlock(&data->yoyo.lock);
  1047	unlock:
  1048		if (!req_locked)
> 1049			hci_req_sync_unlock(hdev);
  1050	}
  1051	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
