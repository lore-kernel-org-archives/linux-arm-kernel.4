Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83542606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BsU9jvdp;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KTZUzSYX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0b67bnPUsDR4HtZd0Eoiyncbg6f3ZPtM1NvEtuPBicI=; b=BsU9jvdpsyNLBfzcmz5Q1V4dc1
	2h+6yHwPVT+GDifNTBAfrFoN/8X+TA23aUpsCpa9ur4CmQgSpZLfZ7zdlxJSb07lNX68tiDwUYVYR
	VwtcnfLwkFCKHCb6kjCztgkefnI0xR5ivhjBmXMEjFffJIpmN3OiGhkPM/JDjy4aT2BCufiDVMx0H
	n9MLQvDxo7JelTHx95x+UZ9zbfp0D9lVsohBSDvlcUMw08Ti+63ZTW+J7wCLkje0lzcWMRw/YAloY
	Fcr9qr9wSyDvIwKwufXcog10aMV48fXqPIiiiYFitK3cMZOXp+vTBuvkGTs5Sj7gK6stPdhbn8q+s
	hwXjT1Sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xar93-00000008ZlP-02zh;
	Tue, 08 Dec 2026 09:05:57 +0000
Received: from out-118.mta1.migadu.com ([2001:41d0:203:375::76] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xar8x-00000008Zl2-01kn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:05:55 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=7tgYNRdwTx17dIOJJ0peaAojbiqMsrSbW5UJ7M5fo+4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796720748; v=1; x=1797325548;
 b=KTZUzSYX/JBeiMZavU6kbjgygKwLOgW4U+lxvd3nXWZklsgGmwT9tZUhIWCPqwRpfgsCdfgQ
 dlf+YWtWd7wHOt4Lnu7EPgOwGVHj2OEdEepD/5eV/cXAFjaY7gFO53OKrguhsJlD6UiNo3AH/EB
 N4bmxYy7hihTmhhlW5hsIxmE=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 6059fec005d7f65d;
	Tue, 08 Dec 2026 09:05:45 +0000
X-Mizu-Trace-ID: 6059fec005d7f65d
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso4142e87.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 01:05:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGCzjq/FIB6KVNZzANKPPRLkT8B4BrFHQjykjxbzh6fvPQchCNIJjzpd/lg8/Yp6dUqEuEigZ4XAD5TIvU5x9/9@lists.infradead.org
X-Gm-Message-State: AB4q+uGPO8TGzdYjfxujH09S0kqhNQB08+gaJ5YY1iP5EgCZpF9Y3YCV
	XEyBXB2AZzq9ULj3eSvdDNFWA3GiQRsfKKrQmIOZ+i7XwtRFk/WeJL5KpTpZs07EHHP963EFfHU
	b3KIa7bsE8fF3mNRKRPpHI0MoAoU8nqeUOhUJxE/C
X-Received: by 2002:a05:6512:3e11:b0:5c3:858a:6fcc with SMTP id
 2adb3069b0e04-5c3ab6c98dfmr66927e87.29.1796720744809; Tue, 08 Dec 2026
 01:05:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203132517.428942-1-fuad.tabba@linux.dev> <20261203132517.428942-2-fuad.tabba@linux.dev>
 <ml5zhp7s6ilqx47bpyzo65jirqdc5rfhpnhl7anaukew2eomiy@ljsro7fmwitd>
In-Reply-To: <ml5zhp7s6ilqx47bpyzo65jirqdc5rfhpnhl7anaukew2eomiy@ljsro7fmwitd>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 8 Dec 2026 09:05:08 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxse7tBjk-_S9uvaPpufZY5VwGzzzwzgHHSCmpCpM9p9Q@mail.gmail.com>
X-Gm-Features: Aa3M54rACt3-NwJyvwg4Zj2p1d-ZBXNJ3hwka4MNewn1RYXRa3yCHyXtKTkkZr0
Message-ID: <CA+EHjTxse7tBjk-_S9uvaPpufZY5VwGzzzwzgHHSCmpCpM9p9Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] arm64: mm: Mask the TLBI operand in kpti_map_pgtbl()
To: Anshuman Khandual <anshuman.khandual@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Ard Biesheuvel <ardb@kernel.org>, 
	Ryan Roberts <ryan.roberts@arm.com>, Kevin Brodsky <kevin.brodsky@arm.com>, 
	Vladimir Murzin <vladimir.murzin@arm.com>, Carl Worth <carl@os.amperecomputing.com>, 
	Linu Cherian <linu.cherian@arm.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_010551_461603_BD9531DA 
X-CRM114-Status: GOOD (  12.68  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anshuman,

On Tue, 8 Dec 2026 at 04:43, Anshuman Khandual
<anshuman.khandual@arm.com> wrote:
[...]
> > diff --git a/arch/arm64/mm/proc.S b/arch/arm64/mm/proc.S
> > index 12aacc74f7647..e122622838ff3 100644
> > --- a/arch/arm64/mm/proc.S
> > +++ b/arch/arm64/mm/proc.S
> > @@ -252,7 +252,7 @@ SYM_FUNC_ALIAS(__pi_idmap_cpu_replace_ttbr1, idmap_cpu_replace_ttbr1)
> >       str     xzr, [temp_pte, #8 * (\level + 2)]      // break before make
> >       dsb     nshst
> >       add     pte, temp_pte, #PAGE_SIZE * (\level + 2)
> > -     lsr     pte, pte, #12
> > +     ubfx    pte, pte, #12, #44
>
> Might be better to add an inline comment here explaining how
> the VA bits get extracted for TLBI operation in non-TTL mode.
> Because significance of these magic numbers 12 and 44 might
> not be obvious to someone reading these assembly code later.
>
>         ubfx    pte, pte, #12, #44       // VA[55:12], TTL = 0

Agree, I'll add it if I respin.

> >       tlbi    vaae1, pte
> >       dsb     nsh
> >       isb
> > --
> > 2.47.3
> >
>
> Otherwise LGTM.
>
> Reviewed-by: Anshuman Khandual <anshuman.khandual@arm.com>

As always, thanks for the reviews!
/fuad

