Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8A4606A692
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 06:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0juIHjIU;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=V9nuHNjQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pWumDRE7ODl4kEJKPDgf+7zO4Utio6PMhZrxm9LU4xY=; b=0juIHjIUWH8yRlOdMNvcCXmo3l
	+O3UjKcUCE34BeZxOWU7vmhwgaC0ZYZm+tqKzp+WODFjZIh3BhBlqpHqQowYRrSuRHyd9veyG7x/O
	56Qna5U4S2rsyFEfCMl7fa/3gSW/f5EHPoHK01BEyIrJUoCG6fFvYZVjvw11lB4ZtXl5xgiWzO9Or
	lQJTNbomuuOZP0XxJwE0TW1ssOLuP53bigUGXmfcrmziYUzQcHJF7ZglBcimcuzitBPwVhX9IL8Mn
	ufqnftxtlMTIP5RhIScET5PTAucZ7CAe4fvpbSPvif91tCWSLpTQS23B40DJH+AG7J3MTdYQOVYrn
	44Sn1k8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4yi-0000000Fqxp-0rQ4;
	Thu, 17 Dec 2026 06:28:36 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4ye-0000000Fqwv-3BcJ;
	Thu, 17 Dec 2026 06:28:34 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 3853A40E023A;
	Thu, 17 Dec 2026 06:28:29 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id pqsztuo29WZk; Thu, 17 Dec 2026 06:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797488905; bh=pWumDRE7ODl4kEJKPDgf+7zO4Utio6PMhZrxm9LU4xY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=V9nuHNjQ/jCXt6Apj1irMnLjCsE/iK5TXWXiUzw2bCiPTWLhSBufgBb+Gb5/k5blQ
	 dCM4rIthKOneoOfXVtylhbl8BFTFt+0ZQxYdPvZzP2aQvRwPvaDW8mLApybQj0AMkv
	 rp4ZyNPc9C0skHUKHn+TisSYDaWB8kfPcWTdT6o1yxKb7mSFJrRyNnYWME4sTSPdW2
	 grS3JSQzrLpYkj8Od1ZxRWxQDqR6MIl+UXKga40M4YmeDU1C3vQrvTRGD3f4nJnQKv
	 JNolQICNuCCUbQK/xYFrr2mJQiyX4WdJo4HOTjXkJr9DlkApkH1R2K3DIQrE+Ugi1E
	 m/TNQ3Dnr9lnWolZcQSKerBFW65A8AaDkzQ4eNwdDu9aiSmwt6iPyuP3Fwix2l8BSO
	 M3Zz0v+IkGPyVoKQwv0WaVbSYvyXZVypeOZOpz6Ve4Yo9S2Ny/JVFcKXsea41FOiqE
	 jxGxyJcTU7Z3N9ucB2mOzmo8VdPzraWVOeFRGWujP0A9/XoWR4wgkDaE1fCAkI8S0l
	 rgCy7hbFrRZkoG8TjA9UR8v6DGLveDWijlzXk81dxBlP4CjimK48MEvAe7ZFO/i4Nb
	 TzMVnw8NuwgVqgga3kW2aog6YP4Q2jhyCTsW7qu11dKANrEwztz/x/G/YCDIvMUdPg
	 f+KxSo3jCjlAbrV9SW4s1xsA=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 1217140E01B4;
	Thu, 17 Dec 2026 06:27:45 +0000 (UTC)
Date: Wed, 16 Dec 2026 22:27:41 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ian Rogers <irogers@google.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	jremus@linux.ibm.com, rostedt@goodmis.org, jpoimboe@kernel.org,
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org,
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org,
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	linux-riscv@lists.infradead.org, hca@linux.ibm.com,
	gor@linux.ibm.com, agordeev@linux.ibm.com,
	borntraeger@linux.ibm.com, svens@linux.ibm.com,
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com,
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org,
	arnd@arndb.de, linux-arch@vger.kernel.org, shuah@kernel.org,
	linux-kselftest@vger.kernel.org, acme@kernel.org,
	namhyung@kernel.org, linux-perf-users@vger.kernel.org,
	wnliu@google.com, dylanbhatch@google.com
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space
 unwinding
Message-ID: <20261217062741.GFayOA3aCpz4LdI0Jl@fat_crate.local>
References: <20261217054630.1711222-1-irogers@google.com>
 <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_222832_965364_A7813E1A 
X-CRM114-Status: GOOD (  12.08  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:59:52PM -0800, Ian Rogers wrote:
> This follows up on today's SFrame meeting and was requested by those
> attending. I'm happy to drop you from future emails.

Yes, please.

> You are quoting guidance on resubmitting the same series or pinging
> reviewers about the same series. This isn't the same series as made
> clear in the cover letter. Indeed, your quote above shows a differing
> number of patches. Anyway, don't let the content of a series of
> changes get in the way of wanting to shout at somebody on LKML. You
> may want to watch the youtube talks from LPC on AI code review where
> the expectation of slower feedback was called out as being
> unreasonable.

Oh, ofc you would come up with some bullsh*t arguments how the community rules
do not apply to you. Well, IDGF what you think - rules are rules and we all
- including you - get to adhere to them.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

