Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE798606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 19:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WjW8A0gj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFK86RNW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gxine4qGHh8lAzQcZOvFF5N0BoOuqGp5A5ndP5PFi7c=; b=WjW8A0gjA+kwid
	wAjQ5SoOWoTsAOeNQ934oqr1bRpwg9+oWw9KU/FChDEfNgz7yQ8G53pMDAo8pBzV38Daow0cMUDxu
	bl6sy3maOLLTtN0hdzUVuZeSfdaRDrP75Emel3Jr/uVXUl+yNyeG+6LWsLshyU0Va8Zo28Vetkem5
	vGKL8hM1rqq/woNvwPlWudDW3GUWzNQKyu4G3DZjeCNNY8H+vddmas3iW4SApUrSwAH4pMGqYdg6J
	bA9RCbr5ZMhJ2S6QRYEwfZXyasGmBO3MEp6lVCsxWZMz+hYvsLpz2L/JVqauXYf4YAnewkKaHky64
	yFrDet4dmkQUufmASXPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg57L-0000000BKLY-3kEr;
	Tue, 22 Dec 2026 19:01:47 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg57J-0000000BKL5-075x
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 19:01:46 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso7848485e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 11:01:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797966103; cv=none;
        d=google.com; s=arc-20260327;
        b=Mfk993+Ay8Ah5rnAlQRVr/5/GrowXoFDjYjd2669A8+NCMwdykjsfX+JxvGz5RgLcD
         wr8vpWoAW0Fu2Rkz6KYmUCqLwnJk+IuXhWeKzsfzvYlTVOS0k3YNXv9FmZJEx0yT4Zzv
         yi+BlEjkux0K3PddZ1Feh64m78zN0GpfOA2LBRClhxsoRscoRnEGpRTBFz4tZuam4z8e
         tyX/1eybAKzj7cMqV6vVSYPZdfCFgq5vNmi4zMU7GRnUkueXrTFlmH3VyMJxGEp6XIYl
         lIH/WF7VnpJ8Wr20IG4wZGjT7PC/FBeUmMGZrx5Se4lmvOsIQGxHQH1x7cdBpQx69d+B
         1vwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gxine4qGHh8lAzQcZOvFF5N0BoOuqGp5A5ndP5PFi7c=;
        fh=OfpfRC4sDl/rWzFQRmV8Bw4+Dyw2qAcpt2+CJbTIdKQ=;
        b=Dqi3PN42uOMWu4Lvqg5Tpi78N0e2W/aURgDFqrZDXzV4xxVTkv0kyoeaI/7c7ww8M7
         iSGunffS5a24iKs9+SREphqEX0k9kXxPqa8LCB/d7710nbPtXRDcviKQmnbL9q5dvUdC
         GR1tEvKU+Ctlrov2O2yutIqOeDDgBL0vjFZkmaFVyCGJlbB6VgI5fqMssapwMzsZB1jy
         uWqbtYm4/GyysVg1HAorUzT1zAcsCIn+7Q4yCDDSxzr9PltUICXEAt+0l5TXNpT3bl00
         eEhDf3G+e9YHcQSTlNoLVr37RXactmsH8MwoyUVMKr9Pwc66AKAxUedRz+YZN00l2aKb
         rMSw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966103; x=1798570903; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gxine4qGHh8lAzQcZOvFF5N0BoOuqGp5A5ndP5PFi7c=;
        b=OFK86RNWWG7hhHaMMUNksSrFVjrbQO6FmsYWAj3q5PLLK09SMzaI5oaN+6Ccnw2291
         knGyAaYK85rbr5UnP3Gyz3NW2EbveWMsvV48Nd3HTH3Ms3w1ED7g6UtP9q5ckr4pVxXE
         acwUHWP/miOjmYvx4zbdIL+m760cgOW2SrD4bksfj5r4+eS13SwY4wuVeGZMLCk/rkXr
         BVf5wmbR+fejqja0/unFC9iFVMPBHtuEf8ZNkyH2jXsXS2t4rJsNe8O+V+mUN5vzAM4o
         +o1BUJabcpZk4rl/2EnfW8pap8mgDpd6glJM90gwELMkUqoP4QOEi0ah38OrG6LzKC8m
         WfeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966103; x=1798570903;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gxine4qGHh8lAzQcZOvFF5N0BoOuqGp5A5ndP5PFi7c=;
        b=Oxp5sE/eRQPOFDbmg9u1EuUqdWqDklY+qxqOg6S8hkeqnbmWBQ/Sm2vYy/EHFsqKue
         TNy0R0cM7DyCeePCH5yhjEq7H3xYAZE1SAnhqVi2i0xg+mZFAaQyAWSqCpNl5Q+HER5m
         9Y+Fyh9k7jm0rmdHPTB637584wJwHAzCa2pqFOuUig461oe3h//SHr4jTIr2OYXt57y8
         DioUymeDc8HYbmEIqR6C/6W8xj+QzX+w2mBwZKllc4CjuNIrLHUSKm3dewLi7vLoY8Ed
         nn/qENGEVWctTiXEF1aBUHTZ0bz8QszbyPw1QJMix3oo+AhHJcQKdUuedXmqH9RrBY49
         0CTw==
X-Forwarded-Encrypted: i=1; AL+hErGEwSvYGEErOc4Bef/2KPYugeuNBLAe1m5rJsw9P6XxFN0gHwtgwuVtd6smrkdk215NGOE3E2D0IOg1HDrTQ+dy@lists.infradead.org
X-Gm-Message-State: AB4q+uH3DeuYbrqZu/9M/yk4aCQUf80i2czRdZVFfaqfWoTU6SF7vyC8
	4j3vmLv1pTqY/3aUZhP+kgpc2ZV2ir/GDhwKo8zAjb334qF1Ft8ZqohyHd+hYNVCUuI2Wc0UOZg
	Pi0U8mD4njkkaDIjmab3dz/pFcm9dSJA=
X-Gm-Gg: AZFdTZcCCpaGHL62Xcd+8u6XUKN76uy/i+LWtZwMpBN+rSk7L39i2KzyBetROtjTVGX
	PUBhK/KMunjF2yqKC2prBpWktjbFoV4XK1ykjGrvE2Rt8Nj0hf0LSJA9SuciGZc9a1A40Vd6XCp
	EjYBYV5dfRF6kIrarfMEbQFObRYMLXx9YWz2WZrkyDtMwtXzwPPi913sSLctEuVXZi3415ZME7N
	znMFaiyQ7jbCq4ubggVniBaXDOcRyn3TgwQZgUdq3dJuCLsqy3WzyVcSNw+5scc+oJ134FkNMR5
	MCOmAuLEDE2R6giVu0mif2yIb4abxuUJa8HCrMe1Ln0hPOiUsICZUQE8rDlSzEccreJWofsSmXN
	yGuqPsIGUjZAAeMp6GJRD24Y0Uj6Ymy72w22M3HxNwp1xQ92YkdvHcGCK/Utk67T6ML0RydRSvP
	SCnkYLyVTSb1oB+xqxidVB1WpCmaNExNo7Mm85sEQ=
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id
 5b1f17b1804b1-4bdcf8ecfb2mr51058375e9.33.1797966102372; Tue, 22 Dec 2026
 11:01:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214202049.2647021-1-andrii@kernel.org> <20261214202049.2647021-2-andrii@kernel.org>
 <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com> <20261218171414.GN7232@e132581.arm.com>
In-Reply-To: <20261218171414.GN7232@e132581.arm.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Tue, 22 Dec 2026 11:01:30 -0800
X-Gm-Features: Aa3M54pMBYsJKNi5-e6NFqkcV6nZpsC8C7RPdB0zymvUqBbDFsatvRHty7hgqCc
Message-ID: <CAEf4BzZmk5q+ww=sya8rH9mXPfm7YQRMYZKQgso_7BmYy8q-4w@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
To: Leo Yan <leo.yan@arm.com>
Cc: Mark Rutland <mark.rutland@arm.com>, Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com, 
	will@kernel.org, linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jolsa@kernel.org, rostedt@goodmis.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_110145_108244_C6C7551D 
X-CRM114-Status: GOOD (  19.08  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 9:14=E2=80=AFAM Leo Yan <leo.yan@arm.com> wrote:
>
> On Thu, Dec 17, 2026 at 10:00:01AM +0000, Mark Rutland wrote:
>
> [...]
>
> > > +static bool kernel_callchain_trace(void *data, unsigned long pc)
> > > +{
> > > +   struct kernel_callchain *kc =3D data;
> > > +
> > > +   if (kc->nr++ =3D=3D 1 && pc =3D=3D kc->leaf)
> > > +           return true;
> > > +   return callchain_trace(kc->entry, pc);
> > > +}
> >
> > NAK. This is bodging over a bodge.
> >
> > Either we can make perf_arch_fetch_caller_regs() use __builtin_frame_ad=
dress(1)
> > for now, or we need to fix this properly and stop creating a synthetic =
pt_regs.
>
> Just a small observation. In v1, __builtin_frame_address(1) was
> proposed, but Will was concerned about the compiler perform the first
> unwind step [1].
>
> In commit c607ab4f916d ("arm64: stacktrace: don't trace
> arch_stack_walk()"), I saw Mark noted that GCC developers had confirmed
> that __builtin_frame_address(1) is safe on arm64.
>
> Perhaps it would be worth revisiting the v1?

yeah, that's what I'm going to do, I'll send v6 as v1 +
__always_inline just to be on the safe side. Hopefully both Mark and
Will will be ok with that version.

>
> Thanks,
> Leo
>
> [1] https://lore.kernel.org/bpf/avxJjTWOp250aDYC@willie-the-truck/
>

