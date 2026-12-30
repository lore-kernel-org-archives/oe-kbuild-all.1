Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618412;
	b=MSuMM8EgsFtbP0gFJ+gwCFps19QA4esP/qYXnB/nwWHlhPPx1cLSndsHadaIOtFpIijL
	 A6Z5NLa19283RiJE4M1s7oSJSwWIFsR6+0uz5cGS+MrDwbGWIFZFXbYagJRxCcxU9bivW
	 AXf5i//usgcRZVGcCAX1GQ3Omm9fsoVMDzu/HM6/qtXDiC90LwbvVrwpVB6FawWLN5cBO
	 vqPtLyv+4g/rPcle7gVWgf8kaHdszKh9gE5ie2jSQVeVrtHylH95F4puD7gvJPfFWbh8S
	 HnuUPPQJbiaD/MZVQlQkmSQm5CGlLuyM9AA3Z3bwL0sT2W7fT7wU46hWZDcGjihaxZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618412;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=jI8EFIjSHpnmYoLYn5RzW693WMhaB/4R94h1rgKFQ/4=;
	b=uvsqUMzBox+f+Xgvau7JhlHJnzndlo2ufl0aOXlBTgHR/vBh1SOXIB96aciC4O22IdDk
	 SVSOt/TPpgX4FAy/QEtb8LbJOt1rEQ4yMMGEIzuFR6ndCtbCtzEw0Dl4JTi1Q/8VKEzTg
	 aVNnL0nYzEMv2CGBfyfhQxTRHpJZU32CeIGmyYavFfsvDB71vkMJ/oE1+OANpaxPCA0tg
	 QNVTkGwOU/c5w846Ksk7ypzTgyZT2PXkMrej95kbnc46kAaCTPct/y7zBKRY8ClmLTTpI
	 UUBcq/vsocYHa96sYQSrCPN8grcPpbGIs57XVoaLMYJcgPK5IZn+1K93eUzb18T87xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B30C606A6A2
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 08:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B30C606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.10.130.252])
	by gateway (Coremail) with SMTP id _____8BxbdAovTRrEX4tAA--.16220S3;
	Wed, 30 Dec 2026 16:13:28 +0800 (CST)
Received: from slurm-master.loongson.cn (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCx4OAmvTRrTbkAAA--.1677S2;
	Wed, 30 Dec 2026 16:13:26 +0800 (CST)
From: zhaozhou <zhaozhou@loongson.cn>
To: akpm@linux-foundation.org
Cc: binutils@sourceware.org,
	xuchenghua@loongson.cn,
	liuzhensong@loongson.cn,
	lkp@intel.com,
	hca@linux.ibm.com,
	oe-kbuild-all@lists.linux.dev,
	david@kernel.org,
	linux-mm@kvack.org,
	mm-commits@vger.kernel.org,
	rppt@kernel.org,
	mengqinggang@loongson.cn,
	xry111@aosc.io,
	zhaozhou@loongson.cn
Subject: Re: [akpm-mm:mm-unstable 174/211] WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x3c (section: .text) -> hung_task_init (section: .init.text)
Date: Wed, 30 Dec 2026 16:13:18 +0800
Message-Id: <20261230081318.33173-1-zhaozhou@loongson.cn>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261215175413.ae14a4603e9e36f62eae2265@linux-foundation.org>
References: <20261215194853.JJ9WajCp-lkp@intel.com> <20261215175413.ae14a4603e9e36f62eae2265@linux-foundation.org>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCx4OAmvTRrTbkAAA--.1677S2
X-CM-SenderInfo: p2kd06hkrxqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29K
	BjDU0xBIdaVrnRJUUUPjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26c
	xKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vE
	j48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxV
	AFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x02
	67AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6x
	ACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMcIj6I8E
	87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82
	IYc2Ij64vIr41l4c8EcI0En4kS14v26r126r1DMxAqzxv26xkF7I0En4kS14v26r126r1D
	MxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r126r1DMI8I3I0E5I8CrVAFwI
	0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y
	0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxV
	WUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1l
	IxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxU2nYFDUUUU

On Tue, 15 Dec 2026 17:54:13 -0800, Andrew Morton wrote:
> LoongArch GAS keeps a local symbol for each referenced DWARF string.

Hi Andrew,

Thanks for the report. I posted a patch to the binutils list to reduce
the number of local symbols that LoongArch GAS retains:

  https://sourceware.org/pipermail/binutils/2026-December/153622.html

I reworked your original patch and extended it to cover eligible
relocations against local symbols in other non-code sections in
addition to .debug_str.

Do you have any feedback or suggestions on this? I look forward to
your reply.

Thanks,
zhaozhou

