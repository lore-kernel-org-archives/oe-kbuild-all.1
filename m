Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797996881;
	b=Hu/gpGG67QNdVbzm3tRQDNr72t4WmF8gh4GWPGwM1y8u6osj+36GPg0Zuu/jJwdS32S/
	 I0dHujhiOr0Ev4R8d1Uk+IE+7Yzyr3rDLryaGK+GzqqHGGGHOxtgu92Sqka3EV+5GQNAF
	 OBwaVsVn71EwwtrJdOjVz44QssPbhp9X71RAPvtYyrY69JVv65tgdIuThMBFGSBgoPe3z
	 5DUtddBpY0MIm/PKN4iavk8qa4kVqlVWTs4U0jxeYh4+KhHWZbSWJy/WJx7josTkjUMnF
	 C1zsx+oJTS976j4AA/MB4AsZyx1Xk+JEfLyW7HK9pFr/Xj2X2d9qae9aFgWexjI1eLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
	b=V3c83TPU8vYGXXpAWsS7/a3IjRHKif4b9QPscv6RK6tbLyGk0daFxpUh6i6Lt8+ISVuK
	 8QmWHq9FGC18RcxMXfu0a+BXDROvoFIcoWIGzuEkERHZvUra9TplxEzIfa0ZypJoI7Zde
	 jBpFBq1TFRyZnvMaG64tfc64WH6GvLupebQVs445JT4YAmETuqtENMq4e233EBPPoQjFn
	 /gfpYupmXahYwPl4Mhxc4c+iSWEo6hINedVf4Z7dKsuMpZoD/1ZZ7VPbeRPKs8l/v+xgE
	 y9dNsRYZs2/Syx2uf75CoIOS5G1NfZIdBjicaQDiTKL3wkP7YLuvxhd0zL14uEBrKdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e01YDW1X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C76606A682
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 03:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C76606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e01YDW1X
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so1241405a12.3
        for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 19:34:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797996881; cv=none;
        d=google.com; s=arc-20260327;
        b=hFr+mGoGotrs53WPBVEg6w3NmZWDZmjapNiC7uWfft6xtYF0QJp3z0Z1Cw3V0MSokx
         Hd6SY0vHX6UMLwjL/JEaHsG9BQMwis7CiS4/A333CkruWmLsJgZDfy2sx5yJUFE3+uzA
         qJGBoZKRjIKtAKAS950FCrPfo9gSJZBv75VXT1pbtf2ikxRHTNCU0gl9Tv+ldH4nOcIP
         5rOa7cJUJoKFtBDfQv2ADoQCRbfVrjK5dzOGgiqE5yaHPUH/5uvqVnIbgYRfIfWe1iWk
         y6PjgGLzw50aRlSk3SnU9l8J3E4GtOjL3a+uxbJDUABif/YZ4P9Uk/uFzQzJ+jSk9pdl
         M4JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
        fh=gtSJKUUQ17f+NDJgkzmzbYHMDhCJSwVsnkjtirlE/JE=;
        b=QBQb5lzzAVtp2g9EXHAPOuflOT2OWP4OIr2cHkgYfMqnpjTODuw+DDqw+Rzi3rKFL0
         +bTLBJanEndU733UIsEt0HVqRjZH1+KzKK8XwzP/DDVA1QAO5voyyNkJDqER10d7A3bG
         9lRdYgr2De1CUCcJro9B1kjVIiVl2L1EpmFSFVvZPE9cC3lWSK0XCf5Muuvu4vbWUe3A
         mABpkoMwTBnhbNY0GyhROOzaaTh+JmfxsaPF6ElWGaTepmal7LcpvJB8MLqpo4sAAwAP
         63OYaJwOAOccluPAxYJkvmgx9Usg9jWccoQ8RXlwqA/73mhA2nN9XgtohUWFoN0TI2f6
         adDQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996881; x=1798601681; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
        b=e01YDW1X6NbgSQ0QSptr7RBNbKmCIt6GXwHd0iJKR7Xek4Ig3Cu56v3GsyY/YAa+KL
         kV1JLEKX/TuiKWakH04pzyZW+6P43s2Y3Hc77ool6Zyt8IyTJqYXtqKigHtXqBc/htym
         HkwjxaZJImzyUtVWYvoI/52E5mi5N/D29fIFhhAJLhmNbLS+z6w7QkiZZmQAyzWpITh6
         nL/l1Tirir+mFYUycmbDUWes+g81vEAqj6ml9fcdX+yGUAHkfKX8M23n99snWLlKt0Qh
         P2jm5cT25CQ7es8xWozlCv2x+wTeEMA0Jp0xSFR5vhbaGUM2KzXrWeuSdLW02zM6btSP
         v28A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996881; x=1798601681;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
        b=bUcEpCoJ8wX5qf8FPsAAB1bJqo3DjJKodd53J1u8fGTb394F3Bxyw+u3qqANYuRA9+
         FKaoeP4Enp3qNCkrlcKD3XZMW1Se/JJ2hryXaO78pVCFwMERxZVeV+Qs0VRjZ4KvGxuI
         JsIFZVxUCFALDzhG53QtFOCNJPiNthvxc7qJyAU6oKiwyh0iYUCEQD2KWcTB44ucZVG2
         S77NwCbPYhV3yyz+Q8Qb1jEt1JfOE7X7Cs0knWDX7i/j2aLAOvN0v2LTwVSvzSDvrRXx
         oUOiKKZrZdkkdU6a4TFTWQlHm2oIAGUvLh+jja0tHoBsZRW9qn4Tfotq4oLXizQ0ZO9M
         wC6A==
X-Forwarded-Encrypted: i=1; AL+hErHOvxtXI+L44jRqR1DOTZRdE5xsxcpgpbzt8rAXFiGu2OEa88rAxqRx3jT8xUWNKK8l+6g6owJk3LpfeEEE@lists.linux.dev
X-Gm-Message-State: AB4q+uFJTuVj4/LSb+9Ej+I1wH0BDmCTNSc5FDDsKzlm5SU1+pATh2N9
	J99dxWP51PUT7FcN2s/azMD06nUvkSuR64GZnVgFMLiOOv+a1Quy+H6fdW2SEjLCcwEHbKrGNLK
	n/vrl/Hzv3ExQW4BXyerOJ8NzberjePk=
X-Gm-Gg: AZFdTZeyaoZF5jlZnlZzFX7PquPwA2mnuoarkaY5bkddDHZPbgPgR9LJvhAfgBKTWVG
	Oj2njM0Cx0foGdkFTfrMzTwjRVNQguVY8bTRlz2piq2mSvjYLa6sFe24bMQDThmK2qdLOnm9Tyk
	3NUQMAGH/E9+JdD4zY6yANMagV5nFZ6D64CMxeQ+0bXmFuhs/aL9+kQzejKzteTO/wDSkAizJ06
	wzPB+wCI0rXF9nun/+NmSexjjQtfCog8jSb7zGAQT8QF/7WccQnGMidAnEdNQ6mVa83EAS0euou
	pQuGwJmj2THAVbQVgAZCQlLRiPO1nQceaplDPLU9K4+1HplnnWT5URNCfXK/jWC+jvVRMW5IBa2
	OczJSY7ZiB1ffq6UmP9crroy1D62bdCL7dbMelWJRR9cKThKOJzOP2VhpmYiltx3rlfoQA1l2Xw
	glshzTpBcnLa0O9tmCkKIJ1EhENgv1TJ8zfanRS0eNV1PAouNw0QBrU+x1a8U/
X-Received: by 2002:a05:6a20:3c8d:b0:42a:1a1e:7ca0 with SMTP id
 adf61e73a8af0-430de8e4591mr3831480637.74.1797996880581; Tue, 22 Dec 2026
 19:34:40 -0800 (PST)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222145312.54636-1-soovwv@gmail.com> <20261223102019.SUy93zSk-lkp@intel.com>
In-Reply-To: <20261223102019.SUy93zSk-lkp@intel.com>
From: soovwv <soovwv@gmail.com>
Date: Wed, 23 Dec 2026 12:34:31 +0900
X-Gm-Features: Aa3M54pFOE28nImt-aAro0VzLlTNEPKprsme7ru9jLWkx9rOkOI7xDccMvEyeLY
Message-ID: <CAHt6fQOM3Cawq5eVL1wNdO-OQ3M4oc4a-HMW1HySQdD=URvTTg@mail.gmail.com>
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid namespace
To: kernel test robot <lkp@intel.com>
Cc: Christian Brauner <brauner@kernel.org>, oe-kbuild-all@lists.linux.dev, 
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Wed, Dec 23, 2026, kernel test robot wrote:
> kernel/nsproxy.c:413:14: error: implicit declaration of function
> 'pid_in_current_pidns'

This is a base mismatch rather than a problem in the patch. The robot
applied it on top of its linux-review branch for the pidfd_getfd() patch
from November. In that tree pid_in_current_pidns() is still a static
inline in fs/pidfs.c.

The patch is against mainline at c912c0c963de. Commit 4348bb983c0c
("pid: move pid_in_current_pidns() into kernel/pid.c") is in that tree,
so the helper is declared in include/linux/pid.h. With the patch applied
there, kernel/nsproxy.o builds with nios2 allmodconfig, W=1 and gcc
11.5.0.

4348bb983c0c is not in v7.4, so a stable backport needs it or an
equivalent first.

I did not add a base-commit line, sorry for the noise.

Thanks,
soovwv
