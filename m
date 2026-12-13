Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187083;
	b=BHFhKYt3Tp85c3RT39cx3qNTJRzYOwwDAnzm10liE0p4sdmfr+gfmWYvJRVUVhUdDswE
	 P+yOyDKtZ708tG19X1pbpA1L9+pVF2IIriBBy8bdJKTuswHu3Lk/4EZs5TsESLVQryms8
	 RsoB2KNioD7ye2tLCp1kQIcmru+otVUt17s26zFPM9mK2bZNCLZo9mexrM4CbJB5qdzbG
	 Bt2guNnuYOvx6FnmNLAjFg7zPjvhYOpvxux0YTvRTx9gQo6khjHFeQnD2bfNOIwaQCwKL
	 /7fbanuZ5xYyecltN6Tb4W8dg4jNVmpmfKHUAJGUC0AWTPRO4gVdkmFPorr7SxHkCTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dnGhpF3SpOPfailfGnz7SUu1duVhXSSdyIJ4FoOuw/c=;
	b=tortXmnvBRDNsxYg8E34maQGgiuiABfy0FAgrjv0YDJ9qYvoWuL2IC5dLPc/ID8jO+cl
	 qt/v57nyMxeTv2tJzB3hmiHaD4oYf+AdQmX5LTbEJ/lv+cYkC3COuzq3I7qI7Tu+WTJyq
	 teMx8R2HdUZIqVX7p3eIUIfFRXOHc7yUVGNXadCj0swiwCRJiJNxKvLic03zCikz5XOed
	 VQ6zD3PPXTzK/+RNbhU3YFBTo3eA8LJMKiDR+ABmD221ccG3gPT8i5X0hW6aw6/fUgxTW
	 LVdhu6XTipv60lhYbFS3GEmaoMrEauNa8pXncbRln3sQfXB57Ed39PL/wUtGwanPEVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFgSYd5U;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5A2606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 18:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFgSYd5U
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc28257948so23251215e9.3
        for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 10:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797187081; x=1797791881; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dnGhpF3SpOPfailfGnz7SUu1duVhXSSdyIJ4FoOuw/c=;
        b=OFgSYd5UpQrP0biyH7k++kY4xQ8qflAjhtj3sZ0Pj+3YcSEqSAvNfyZ2LDRtGB4Zfg
         oP+AH4xlE02PzDD+kimbPsCXvhUVe+/snEmFllqlH89GVF9Inz3r5FD3vJks7YF+VF3J
         tXR7nWjJOhQBkB7w6WfPzz8c0fK08p8YmWS5t0iJV1gs0uTjBf6lx4Knh4gelyj7AU5C
         Fc7IzVZXM3SvMp0E1fCWtuDxZ8+kIqi5cegANJ1W7az2QEfJ3Eg3jJ9PyZ6P4oPmPGCd
         xSG/W0O9oHAUtgGBLvwy4GYdIqyYnknAFNkPZcMpPi7Ns7fYOO6hp+3PbDjQmOWAmqMM
         WLVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797187081; x=1797791881;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dnGhpF3SpOPfailfGnz7SUu1duVhXSSdyIJ4FoOuw/c=;
        b=CNJyGapZEj1ThbhFSPhOuyeXsKMF8GT5aFwgFAXeN99UIaGdxqoD6cqocAP9dkoMcM
         PYbqqP06416cJh+faSBpJdduEqF2832Wq4tgt7/nyy9lDGVsjsbuV1k8c7R0hrBPLrJJ
         EOgAw8v1Tlyt2Q7vhlbR2MMwSZEaHslGTGtfE0pSnEAwSwBU9cnZxi/q+QNhmxF9BNBH
         xBSCpNYZR0074sS7VcLJrefpGg/jcDJMKB4VqQ9PJ6NSgVMkMXEdcGZdE5N8LF2mVTFC
         HRroDQAuJmiOoHeOg6b+y+h8pbwNi+ELMHTe6aoS1Y24zqbQ+4NsWDbO06L8XMetX/Ic
         njXA==
X-Forwarded-Encrypted: i=1; AL+hErFN07m5MO4Fc0clv7hBTD7q4h6MMdskeiaTzqRYzFZ3Ok3JZDFbC7czpGdw8SY76VrvLWWs834Om3pHF4Em@lists.linux.dev
X-Gm-Message-State: APuU4Z86q2Kxj+6XR7DXyoID4oChj0FSy+iUAF9zfjvPnQOvsrE//gI8
	Pz2JbOx0tPy9BHTghG9g7zFlIciJBLx4GsGhr+LQ2p+4IGxFlc8LPQ5S
X-Gm-Gg: AZFdTZdj4DzeJaJChLy5qze/UI8HlS9yc6QdIEVbNCsMrSXY8KgmgNURJc62X8T1omH
	VhpTiqdWYmFTs+srKNBKlCUVZuFh+9uf5mXDMh5ofnrN9pXdFMHxJ2r08h3r9B2UxBhJ69ykHgP
	pjWhvFncElcaj3oUAUl7orq0oMEMgec3jlYipKnVsnk8tvB09l8evzaztI7jtweZOT2eDca2PPe
	QbuIs+c+SezeLXeZ+YyCyKOJR0Kn9EJsvWG1Koef81aN1G8DESWkDjw6ILWu2QrMxwvh4d5KLID
	2RmCmTcn/4O5mEpiAqQa+2hjPEPqxrDI6xx48on4AXJ/jIr+FPEyvou4lF4GEbSqh9fLJpbPppH
	n3c4BHmlzrN4OKZ/N9uJUVj1hSV8B1QTD8H2sqLw3drlTpBVIHh+ifwnylX7TwDhcfKeqGfMRuk
	RtqtU+Vgofwn/ZA0NpYOtWN+f+uBM2w5BpGr3D7+SyupaANLz8Y4919Uv+iueQLPe+yBJzTziTi
	7lltsTngcuoCvuL0lsLs/K3mOpzbmeRHYEIpSQgDgF4OSQGu1VUQG4cYzf0a7Tc/NXPaUaEKl3z
	1sulv2DrmMaM3TpLa0ERtUh1aHY4eynofGMtApgdS5C6Kv4Kb7VdoP2z/6wmBUVPdg==
X-Received: by 2002:a05:600c:34cf:b0:4bc:2f60:29e3 with SMTP id 5b1f17b1804b1-4bc34d7b383mr84250305e9.21.1797187081139;
        Sun, 13 Dec 2026 10:38:01 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7824d4sm188858665e9.7.2026.12.13.10.38.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:38:00 -0800 (PST)
Date: Sun, 13 Dec 2026 18:37:55 +0000
From: David Laight <david.laight.linux@gmail.com>
To: kernel test robot <lkp@intel.com>
Cc: Florian Fuchs <fuchsfl@gmail.com>, oe-kbuild-all@lists.linux.dev,
 linux-kernel@vger.kernel.org, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>
Subject: Re: arch/sh/include/asm/uaccess_32.h:204:1: error: impossible
 constraint in 'asm'
Message-ID: <20261213183755.6dfcaf50@pumpkin>
In-Reply-To: <20261213143449.48b91d53@pumpkin>
References: <20261213142050.7oFDbKNU-lkp@intel.com>
	<20261213143449.48b91d53@pumpkin>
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

On Sun, 13 Dec 2026 14:34:49 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> On Sun, 13 Dec 2026 14:31:36 +0100
> kernel test robot <lkp@intel.com> wrote:
> 
> > Hi Florian,
> > 
> > FYI, the error/warning still remains.
> > 
> > tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> > head:   09a36f3815fa2b8b490d085bd52abe1817fe9b25
> > commit: 8b5dba9ea4a3f5ed994f03d6ca7686c49491b426 sh: uaccess: Require offsettable operands for 64-bit user access
> > date:   10 weeks ago
> > config: sh-randconfig-2002-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213142050.7oFDbKNU-lkp@intel.com/config)
> > compiler: sh4-linux-gcc (GCC) 16.2.0
> > reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213142050.7oFDbKNU-lkp@intel.com/reproduce)
> > 
> > If you fix the issue in a separate patch/commit (i.e. not just a new version of
> > the same patch/commit), kindly add following tags
> > | Fixes: 8b5dba9ea4a3 ("sh: uaccess: Require offsettable operands for 64-bit user access")
> > | Reported-by: kernel test robot <lkp@intel.com>
> > | Closes: https://lore.kernel.org/oe-kbuild-all/20261213142050.7oFDbKNU-lkp@intel.com/
> > 
> > All errors (new ones prefixed by >>):
> > 
> >    In file included from arch/sh/include/asm/uaccess.h:77,
> >                     from include/linux/uaccess.h:13,
> >                     from drivers/gpu/drm/drm_property.c:24:
> >    drivers/gpu/drm/drm_property.c: In function 'drm_mode_getproperty_ioctl':  
> > >> arch/sh/include/asm/uaccess_32.h:204:1: error: impossible constraint in 'asm'    
> >      203 | ({ \
> >          | ~~~~
> >      204 | __asm__ __volatile__( \
> >          | ^~~~~~~~~~~~~~~~~~~~~~~
> >      205 |         "1:\n\t" \
> >          |         ~~~~~~~~~~
> >      206 |         "mov.l  %S1,%2\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~~~~
> >      207 |         "mov.l  %R1,%T2\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~~~~~
> >      208 |         "2:\n" \
> >          |         ~~~~~~~~
> >      209 |         ".section       .fixup,\"ax\"\n" \
> >          |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >      210 |         "3:\n\t" \
> >          |         ~~~~~~~~~~
> >      211 |         "mov.l  4f,%0\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~~~
> >      212 |         "jmp    @%0\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~
> >      213 |         " mov   %3,%0\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~~~
> >      214 |         ".balign        4\n" \
> >          |         ~~~~~~~~~~~~~~~~~~~~~~
> >      215 |         "4:     .long   2b\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~~~~~~~~
> >      216 |         ".previous\n" \
> >          |         ~~~~~~~~~~~~~~~
> >      217 |         ".section       __ex_table,\"a\"\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >      218 |         ".long  1b, 3b\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~~~~
> >      219 |         ".previous" \
> >          |         ~~~~~~~~~~~~~
> >      220 |         : "=r" (retval) \
> >          |         ~~~~~~~~~~~~~~~~~
> >      221 |         : "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
> >          |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >      222 |         : "memory"); })
> >          |         ~~~~~~~~~~~~~~~
> >    arch/sh/include/asm/uaccess_32.h:136:17: note: in expansion of macro '__put_user_u64'
> >      136 |                 __put_user_u64(x, ptr, retval);         \
> >          |                 ^~~~~~~~~~~~~~
> >    arch/sh/include/asm/uaccess.h:72:17: note: in expansion of macro '__put_user_size'
> >       72 |                 __put_user_size(__pu_val, __pu_addr, (size),    \
> >          |                 ^~~~~~~~~~~~~~~
> >    arch/sh/include/asm/uaccess.h:20:33: note: in expansion of macro '__put_user_check'
> >       20 | #define put_user(x,ptr)         __put_user_check((x), (ptr), sizeof(*(ptr)))
> >          |                                 ^~~~~~~~~~~~~~~~
> >    drivers/gpu/drm/drm_property.c:485:21: note: in expansion of macro 'put_user'
> >      485 |                     put_user(property->values[i], values_ptr + i)) {
> >          |                     ^~~~~~~~
> > 
> > 
> > vim +/asm +204 arch/sh/include/asm/uaccess_32.h
> > 
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  178  
> > 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  179  #if defined(CONFIG_CPU_LITTLE_ENDIAN)
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  180  #define __put_user_u64(val,addr,retval) \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  181  ({ \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  182  __asm__ __volatile__( \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  183  	"1:\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  184  	"mov.l	%R1,%2\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  185  	"mov.l	%S1,%T2\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  186  	"2:\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  187  	".section	.fixup,\"ax\"\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  188  	"3:\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  189  	"mov.l	4f,%0\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  190  	"jmp	@%0\n\t" \
> > 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  191  	" mov	%3,%0\n\t" \
> > 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  192  	".balign	4\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  193  	"4:	.long	2b\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  194  	".previous\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  195  	".section	__ex_table,\"a\"\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  196  	".long	1b, 3b\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  197  	".previous" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  198  	: "=r" (retval) \
> > 8b5dba9ea4a3f5e arch/sh/include/asm/uaccess_32.h Florian Fuchs 2026-07-16  199  	: "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \  
> 
> That 'retval' is a label, badly named and I don't understand why it is both an
> output and input parameter.
> I'd guess it is historic.
> 
> It might be enough to assign the pointer to a local.
> 
> But I also think that the second user access can fault - the address might be
> n*PAGE_SIZE - 4 and the second page not mapped.
> 
> You are also likely to get better code if you don't force the 64bit value
> into a register pair. Pass the high and low 32bit as separate arguments.

I'll also point out that the get_user() code is likely broken
(and in a lot of other architectures as well).

gcc can copy the value of a variable to stack in order match a "m" constraint.
You can force it by 'stealing' the register that contains the pointer.

So for x86-64:
long f(long *p)
{
    register long v asm("rdi");
    asm ("mov %[p],%[v]" : [v] "=&r" (v) : [p] "m" (*p));
    return v;
}
generates:
f:
        movq    (%rdi), %rax
        movq    %rax, -8(%rsp)
        mov -8(%rsp),%rdi
        movq    %rdi, %rax
        ret
(see https://www.godbolt.org/z/9f9f7eo8h)

This is definitely not what the kernel wants for anything that might fault
or where some kind of atomic operation is being done.
I've not managed to get the equivalent done for an output parameter - but
that doesn't mean it can't happen.

The above isn't architecture specific, I found it in some s390 code that
needed to use explicit registers (an even/odd pair).

Without knowing the exact conditions under which gcc will generate that
code, I suspect you/we have to assume that it might do it at any time.

David

> 
> David
> 
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  200          : "memory"); })
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  201  #else
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  202  #define __put_user_u64(val,addr,retval) \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  203  ({ \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10 @204  __asm__ __volatile__( \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  205  	"1:\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  206  	"mov.l	%S1,%2\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  207  	"mov.l	%R1,%T2\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  208  	"2:\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  209  	".section	.fixup,\"ax\"\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  210  	"3:\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  211  	"mov.l	4f,%0\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  212  	"jmp	@%0\n\t" \
> > 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  213  	" mov	%3,%0\n\t" \
> > 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  214  	".balign	4\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  215  	"4:	.long	2b\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  216  	".previous\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  217  	".section	__ex_table,\"a\"\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  218  	".long	1b, 3b\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  219  	".previous" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  220  	: "=r" (retval) \
> > 8b5dba9ea4a3f5e arch/sh/include/asm/uaccess_32.h Florian Fuchs 2026-07-16  221  	: "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  222          : "memory"); })
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  223  #endif
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  224  
> > 
> > :::::: The code at line 204 was first introduced by commit
> > :::::: 9b01bd9ee6408846c0553c03fb4b864353a845c9 sh: Split out uaccess.h in to _32 and _64 variants.
> > 
> > :::::: TO: Paul Mundt <lethal@linux-sh.org>
> > :::::: CC: Paul Mundt <lethal@linux-sh.org>
> >   
> 
> 

