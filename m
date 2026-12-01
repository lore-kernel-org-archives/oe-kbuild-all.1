Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121302;
	b=ovRUYqWV7NRKo8/RdMXRR5Lsym8wUvGt+/avxC5Q5VkDJ//xw5N6VxPG2QCA7pkAANKR
	 lqMfMM+7okQ8kykqEhhU/d4a9XvrJ7Njr5fStr4YawHVT9sHdSxHeSTWryRDtQUOvoQnl
	 Lk0oOSlznUJ4Bk9+i7oNaJl7LBT6GORv0ZoJSs7taWGFX0nkI1MkvOVIYjpLVumJvkYEk
	 NW9UfhLMer1eKNIsWR3igotrIINXoHlOBZ9mYWE7TVrYbUDIcRYb0xFeKuOHZ5VUOTmX2
	 p0ayZKnTgjJ0kdBk0ZpLGE9zz/51pjwkmTvKJaBeuIxzR746hb/5NWd2tbTrfgN0NnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lhlbP4cIpIFU0za4WxkMdGWs4+EqySDkecOOoXQ66Pg=;
	b=OeoIyiKvtdRLmVGN6fECHGxKz/qNB1BP+T08cuIYPc/ii9ps7eYuECSijnkzQTAdNePc
	 lpKtbB9ThTeLaYZ5d7Y4oQvLz4yQBWMlUhQXWUmXLgCwV2TXRHuY71Or77I3VlAM0G9w6
	 g3EGAjIEP/baqtsA6AUTljIi2e8Nou7xjyiTh/hBORzdy6UK+N0/Z0u9gEkYwaIFg77VE
	 l3UW/KD19gjd2I+D1ZOhHlpTHkY5t9KXb0RB5G6QDUQ6Q/DYzuGQ5Z08+g6Iju0SeA0k9
	 3hgsPjbTR2dRmP82iSK5ZQkLKps2jXHql6ZSpKn8SFyw3JjEsuEgCEbEeBOcmkvi23g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=rXu5+tYH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58C3606A688
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 10:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D58C3606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=rXu5+tYH
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7d2e14babc8so6755167137.2
        for <oe-kbuild-all@lists.linux.dev>; Tue, 01 Dec 2026 02:35:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796121300; cv=none;
        d=google.com; s=arc-20260327;
        b=lvz0j9zlyyNptiOhzxGHcNTCMJl66PNrSy5qCgi7SNIK1kVPCqPBTeyAeQ3S/WFN8F
         c5L7B6xqsnVlqD1NFaMTSPooopS/BblcoqfOm1JD8n09WB8oblsdDF2CtZrGGpAmVuUV
         qPCVwKPeQNfmUBlQexOUgmFdsd53Jra+pfvKOi2au9BWsW7FsMqoinQAmATsJzaiAnq5
         JnR7B+YICrL15X0CFd8+gng4fb/vFs/hyCNEtP2DXxhqUDfmgwyiRTFQwMt79lrNZkdt
         0rg2lGvx5kOpcgTNtOrTqjRw0eFARwQWrLHysgQMRSzWK3uAwZyVWy8EmEsnQ8/8E0gp
         cDeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lhlbP4cIpIFU0za4WxkMdGWs4+EqySDkecOOoXQ66Pg=;
        fh=fvmxOx1NbO7Ip5bUp/i1O6Rd86G2VNncuUlvlfPOq8E=;
        b=oW3Rv2mDKWWa98yAr5SgfwSPOLYTglgQeDSALFPNoMAnEzjaq8aO+u8XJTajQNezQu
         dkBDa8gH+7+Igy2Ixjkyf/hbr47e+GPlsXdE9YlnX7pWRw/I8ctt6o4/9dmu5oTCQ3OJ
         woOCfL5Mv4lWfJrXJb0MWdKIIHfnCJtjjwClZd2YkIvYB6eH7b6K1CWhveaz1jeiWYtD
         WZOK3iuKdJchpqJn+X9pyiEQNBt3k3LJKX6BI/aW1VZgNubmJqmEHS8NLUQB31OjiGfq
         +vEnFcD9UOVKrXrHXekjp48MSBy47EWSAUKMZK1rHkX+JPz/mA4Yyw+G64UBmvgCQhNN
         ck0Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796121300; x=1796726100; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lhlbP4cIpIFU0za4WxkMdGWs4+EqySDkecOOoXQ66Pg=;
        b=rXu5+tYHjNkuITT/4p+U3KLwSH8xs0ss13jOU7tJqCwCE3ZNtJz36RnORi4oaIbL6b
         hqk1gqaxhyuKvMklOZTR6LdJqaLI6XLbryFv2CtlVzIqoB6FW0f0hFSZ/6GQzRzRS5BR
         GVyK8b5YxVhFZsbbi83dLVnRENZqo30u7fDKnNiEHbgivOLxvSzLNHm+A3hP75u1Qsh2
         H2q3xcSok8ZTzaschbzQG5HEdkeSRV4srRgyMKRG6pvtf+pjBujvJmsMEhKGu92fBBPf
         M66o1BLDtTpdvk54/w/MuZFCWazE+GLGZaw1wW0tZ1DqpAlSt9K5FcsokTrFjIzcPFZl
         phSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121300; x=1796726100;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lhlbP4cIpIFU0za4WxkMdGWs4+EqySDkecOOoXQ66Pg=;
        b=rP8XgYvaNfqb2GO8PBA7t2Ep7GdzvzoEP2VogX2MMvZ9Hx37r811Xqr0U8WeLvG9v3
         JNS/C0Auk1wkp/Eb0nhKt2tw9xqCSeuXg+qOAzqqZuN5OK7uLdM4BKFpUnkj6m8+PwJR
         EbmLFhbiCnUbCXjpo7gIGfrv+yAqJFaRvbjumhvO4+4TLRNNVTIVg9StItebyEQa4pZ9
         W/qEA5xbZE/ukOwfTaBsRpMCFGyEuYZhk15MaETrB5oYX4bb5sYKX3Xn5CBRME3th2HE
         dQPRbY9P0BngfCtS4Y9rlrx/lk+1T/7D4Vkq4FDNnwEOvKyLaXVfVvQQsaNMqhbFhJzs
         mPdQ==
X-Forwarded-Encrypted: i=1; AL+hErH8q0tmHOdLro7WO9fqFtcNd8DgQJSh5sR6N4B02tlLteWAboqnDCYEq43UjEGT9pVhOuokmG4k5+hj4BPF@lists.linux.dev
X-Gm-Message-State: APuU4Z88xWhwhuMD1zNWQXj4HTb+OelswVj2ySF3k0AY/wT9XCUgdq6i
	+L45V6R2S8B+9bgbSQOIBWOddHOZNiiF7ZAS7UBjyny3hNt468tBIjts1d5BVNybVoErfZ5I+pf
	5uy9ixdRXZ9O7ej9unaZFQBuUD6gFn6aYYxRYt+3PdA==
X-Gm-Gg: AZFdTZfHJysBsf7W77xDcVpP/EOpVEY8K+TQ/sOpkk0woOIpev7Px6Z5Ayf+e/psLC4
	Tm0RsYigA6eUcAZR9HFMYNldFQUaRqmvLdpEl/8enkWh961w1DANATftj4BxxmRybE9se4Enpsq
	1pfpbTGnL/VmHj02R+pf0+BtnaY0QKJZmqBSNG6qtVhsaRtUKDubx4ZM6BFlA2fzrOBk4S5rPKf
	JoAjU0FKA9rslvqWDYC5FWvvX4S7XAGausBle5UBkUXt8Wo+d00Wqg/GnFVAuDmU1BGJjPiwVi3
	0HQHO5vuVuI8pnWO4X6EwCHOP4/o5yXBTC/IwYqtQ8Lk1R6og8s9Z+XafxowRA5n/kSwx9aZP7r
	w4WjxarTHThI2bdSBR2FUjJeyHja9AB1GDgAZb532NvoKDLmlJV53/lBn30bjEiNx/tyF0gr+7m
	Y8sYB/3kqZm2+7
X-Received: by 2002:a05:6102:3911:b0:7cc:3eb0:6ece with SMTP id
 ada2fe7eead31-7d739688228mr24247497137.33.1796121300510; Tue, 01 Dec 2026
 02:35:00 -0800 (PST)
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130161103.1972677-3-avi@lists.scylladb.com> <20261201162835.FD9ZTWyI-lkp@intel.com>
In-Reply-To: <20261201162835.FD9ZTWyI-lkp@intel.com>
From: Avi Kivity <avi@scylladb.com>
Date: Tue, 1 Dec 2026 12:34:49 +0200
X-Gm-Features: Aa3M54rnTOenPgaQBQBiT4vdWf_24c3fgxBdRB6ERu9POCjPQke4qykglNGkSKc
Message-ID: <CAF950WKQmdhmrsbMuCn6TTCfryHGtVC8ajjAS6HnNJkspx+ijQ@mail.gmail.com>
Subject: Re: [PATCH v1 2/5] nfs: run the direct write completion tail from task_work
To: kernel test robot <lkp@intel.com>
Cc: linux-nfs@vger.kernel.org, io-uring@vger.kernel.org, 
	oe-kbuild-all@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:41=E2=80=AFAM kernel test robot <lkp@intel.com> w=
rote:
>
> >> ERROR: modpost: fs/nfs/nfs.ko: symbol 'task_work_add' undefined!
>


Thanks bot. Will send v2 with a new patch exporting this symbol.
