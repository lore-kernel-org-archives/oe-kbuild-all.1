Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692785;
	b=gI3cpdRKCxW/gMhmu9NwMJetItlfSotRSUOj9WCFufBygTNgaXHKWhRyZwgM3u/tak2V
	 5csJNrlJRYpFNhW3iBFuyku2kT7KLA6pED0RI9eye/0I/yaEs0HvrCepwWa2mMA6hOBMy
	 u04Qpf1UxPhDwWiqj8eH/RN1AtfQS9i3ggcHJNXVVaazwU30oRST4i2Nzmd+Al0BIlsa1
	 KhVaXBZ+XOkZvE8esipDil7pWrmOaz4P6fRwjThuc0osW5iqZzDCi3j3gB+hsqV/O3tnu
	 tCkIV+XhAuGZVEb4zxtCd3nmNZlDzTqpOuBFiXkPMwqGFNMr8Mb1UsPwtmclzcQmGag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=SGWunzKUTUOJtGajaxXaleA+GgKe2ChRpFWsxcUhBO8=;
	b=GLvWP4YdG6jGozNL9OrAauuGBlimelqYGeTvDzb1MRTwg8I+wvrRvtxod6XmFB30TN9W
	 /WJCKsHS1Z3laxXfIjYCNHa332AWH+0BSyX2go6G/94buKlyAPEDd6sTRrENkrdX2myDj
	 6I6bRDpfWf6DZ8A6VCg7FrLwTxO3d1FvVLyJ2KxGSVks41bJT3S7D8v0c0WwJuqKddx5K
	 eloCvQddx13P4lmhrx9N/9k5nMm8h/UdODqPFr2+KLxvvVkXX0VaCKt4SBcpgZqc5gB84
	 thKayE2/7zHmtj7kMAVUVwY11WUaOKzZRgjit9Qy3/b9PdJKutdEr2U+T2yKlKwNdzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=La0eV9Aj;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCE4606A333
	for <oe-kbuild-all@lists.linux.dev>; Sat, 19 Dec 2026 15:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CCE4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=La0eV9Aj
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so28551145e9.1
        for <oe-kbuild-all@lists.linux.dev>; Sat, 19 Dec 2026 07:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797692783; x=1798297583; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SGWunzKUTUOJtGajaxXaleA+GgKe2ChRpFWsxcUhBO8=;
        b=La0eV9AjWL2wLOse6o2VL/JQBqZ3j9bCb3U+O2l008zevVurdAmmuyoVQcwq5L5gWZ
         EcbqIL2DvWkKaTm1Ri5xRWqmcJlBfmybuHWZ7S4Z6VFql/mROkUD1eCZ/57t87dWAcMN
         GDU2goaXop5JoeciVUWz94D6MmPAq4cub6JTqkAIol9wP+ih3AGwipKMqufieVEJAqAE
         C6F+g5Nm4rIGhxfwBqRV2upynAZEtpkxg9YtBPY6viNg2WAE2mE/Mg7qY/6gRH5Gfq+t
         KkiIR9YdNm8aqc0g74WgI7w+oYuB0ejUU1cl0CcmpWvcDvFjTnnAnurHj0U6CtSTeaaT
         zTrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797692783; x=1798297583;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SGWunzKUTUOJtGajaxXaleA+GgKe2ChRpFWsxcUhBO8=;
        b=oOh+pFD104OdfSmirhuH18gnH2fR0rbFDoFK8nhcgnC4jv923BkldMc8MffATJPrcg
         wZcaSbadV+Y229nFQ4i3FgWV237JlylxmY+tIK3+4tG+Yg6GD4UJQFICwRmqsmJcr9s0
         XbGvL5Sh8nc6PFIx9Ln9OcBOMYtG6oKxS91WbyeyRyrbhH3oHUnwE8+9OA/bWa73Ui+W
         I85SM734dRrRXEKxHiHI8cqDG/HOaueQMIuOSk6eZy6nbzZHXGnOGXMf8wgiy59CO6WB
         YXbv4LVBvlc+O3h+1OfWBF752G72M0og28zCeg07PtEFz+z+isammS2rF9HqkWFlZl2/
         OfBg==
X-Forwarded-Encrypted: i=1; AL+hErGpMWqgJjCEIfSlV5opl1QakjFvH68ADQMuORSm8uSj25P3j28R9JEhM3xAFusscd2jKpRDaDng21RAntyf@lists.linux.dev
X-Gm-Message-State: AB4q+uF0fmgpcl5ZR3j2rzPiqHx1rfCPgwsL3FvsyvtgVhu6IZwUbn0e
	gDvteC/QVNm3sJmukMOI3MIFpVPlbYAA1X46KwW/AoJH4bbJUF8k2xqF
X-Gm-Gg: AZFdTZcRADRM99YO+y6W2xmMO3wp9zTG28cmPK5JoR13jUYnrKyEBQU0UX0Jbcqs1M7
	GmbhTdNiPGlTZJ37g14ug4J8pz+Q/y/tKhBSGXrHlFNGIfhKEsbP9mwFRFt1mJcILEodYEJWZmD
	KO3KbVMjMHu51XKahx4qCp9oJ7a/icW1fzHAt3JZI+6GwQ7IonRUhxtOWCZ5q0Cq9tpoNXkPDop
	fNwldgxL5ps6N1DRfcGzU/zimHSKgVv+RcDlAyJ0HXSpc+ZBCVWyIziKTa1BSg/yeS+0D0JNstm
	egPpOjvkJzTROIBi158qJTfFR25qFjuMnp/kuJ8oksGikNXacTZnnZIO+DpTDSKCl2ReiXf3043
	rZeTHIJp7pgiqdgXs08vMLoAfT01nsyYykzMgI3n70bLnKXYfQ2ABhA4NybBfxUXt73A2f6iZ5p
	8AYGY2RmZ+QZOFTG7RGoldRMbk7bNw1h52bpR+bWs4F390Sm19rGJbamWHxg3QlRH8cAxu3eJGv
	7I+ti9D7CmHfNLMOe50Q6qXC/iIvhBuJZRgakIMpFTyaAbqIDxO4OOfAs3r/Zx1F+UWVLj5mMqa
	CazIYjqShvrDxmPyB6qNcGvpF5t6QrpCiL4kV7VZqSgKdEPUdkICWD2dGkKTiuxJg0x+JZYH7pu
	0iReDHxFYXMzghTYWhr4H5eq+Di89HeQbeu7+q4+wyJCh6kC40b3KBBEpYPglorCMNXbRyUneD2
	3heBGguuQ92PMbIQ==
X-Received: by 2002:a05:600c:8b47:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdb28e34admr31623785e9.35.1797692783230;
        Sat, 19 Dec 2026 07:06:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm15047015e9.5.2026.12.19.07.06.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:06:22 -0800 (PST)
Date: Sat, 19 Dec 2026 18:06:18 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Weiming Shi <bestswngs@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	co+bba0c6b49150bef3@bugs.sh, Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>
Subject: Re: [PATCH v7] ftrace: Finish removing subops after a hash update
 failure
Message-ID: <20261219154204.BLuWZhdD-lkp@intel.com>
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
In-Reply-To: <20261218191904.1532531-2-bestswngs@gmail.com>

Hi Weiming,

kernel test robot noticed the following build warnings:

https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Weiming-Shi/ftrace-Finish-removing-subops-after-a-hash-update-failure/20261218-111905
base:   https://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace for-next
patch link:    https://lore.kernel.org/r/20261218191904.1532531-2-bestswngs%40gmail.com
patch subject: [PATCH v7] ftrace: Finish removing subops after a hash update failure
config: loongarch-randconfig-2200-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219154204.BLuWZhdD-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261219154204.BLuWZhdD-lkp@intel.com/

smatch warnings:
kernel/trace/fprobe.c:1031 register_fprobe_ips() error: we previously assumed 'fp' could be null (see line 1021)

vim +/fp +1031 kernel/trace/fprobe.c

cad9931f64dc7f Masami Hiramatsu          2022-03-15  1013  int register_fprobe_ips(struct fprobe *fp, unsigned long *addrs, int num)
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1014  {
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1015) 	struct fprobe_hlist *hlist_array;
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1016) 	int ret, i;
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1017  
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1018) 	guard(mutex)(&fprobe_mutex);
944240317711bc Weiming Shi               2026-12-18  1019  
944240317711bc Weiming Shi               2026-12-18  1020  	/* fprobe_graph_wait_cleanup() may release fprobe_mutex. */
944240317711bc Weiming Shi               2026-12-18 @1021  	if (fp && !fprobe_is_ftrace(fp) && !fprobe_registered(fp))

I don't think "fp" can be NULL.  Delete this check.

944240317711bc Weiming Shi               2026-12-18  1022  		fprobe_graph_wait_cleanup();
944240317711bc Weiming Shi               2026-12-18  1023  
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1024) 	if (fprobe_registered(fp))
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1025) 		return -EEXIST;
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1026) 
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1027) 	ret = fprobe_init(fp, addrs, num);
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1028  	if (ret)
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1029  		return ret;
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1030  
2c67dc457bc673 Menglong Dong             2025-10-15 @1031  	if (fprobe_is_ftrace(fp))

If it is NULL, we're in trouble.

2c67dc457bc673 Menglong Dong             2025-10-15  1032  		ret = fprobe_ftrace_add_ips(addrs, num);
2c67dc457bc673 Menglong Dong             2025-10-15  1033  	else
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1034) 		ret = fprobe_graph_add_ips(addrs, num);
0de4c70d04a46a Menglong Dong             2025-09-25  1035  	if (ret) {
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1036) 		fprobe_fail_cleanup(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1037) 		return ret;
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1038) 	}
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1039  
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1040) 	hlist_array = fp->hlist_array;
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1041) 	ret = add_fprobe_hash(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1042) 	for (i = 0; i < hlist_array->size && !ret; i++)
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1043) 		ret = insert_fprobe_node(&hlist_array->array[i], fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1044) 
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1045) 	if (ret) {
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1046) 		unregister_fprobe_nolock(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1047) 		/* In error case, wait for clean up safely. */
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1048) 		synchronize_rcu();
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1049) 	}
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1050) 
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1051  	return ret;
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1052  }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

