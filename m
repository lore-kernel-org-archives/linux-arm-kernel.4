Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E88606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 18:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LOjQJSOX;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fil9y5LB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5OF8Fx2vtaiwMa+e4GW35M4Cgw8vKXOT27CqOHsuibs=; b=LOjQJSOXYd7tnx
	Or7H+n7SkfCvGVtVyx5Mu6S+ZHxob6he5raI9tDcTAGnat8NJQjmWCtZru25MaDzN895Eza/Y2gpf
	OuXsiyhV0XuCPONVP1X6mgD+cZfQCkwbHhhW09m4DSBkMYkPXLW2WiS6kK5qSj/xXtcOMKy+UX1Mt
	uIHjEtzbUhkxC2nMn+z1wmF42WmAyCuRNpzj4LR1IaY4R9UgvvatSNQJTbTyWR9xVfrdjs2EmlD4b
	eGbMFjWEXrowWbhq+Q1Z2kta8n3OvxgtVEsHi41LKc+uOF7oPsiDbZa32dEBo4I0qCuaqgVJ2dFb3
	pFtqyGlmsJsXbi7SuGcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAuT-00000008aap-2OpZ;
	Mon, 14 Dec 2026 18:36:29 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAuQ-00000008aZf-0x22
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 18:36:27 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2222921f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:36:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273383; cv=none;
        d=google.com; s=arc-20260327;
        b=hsMlF85CbRuZMs8NAUwWrCiYA7GPzzpHftCKuJ9jFYW02xjYmDCebBIfdfsATcq4LN
         BzmHwWYb6TaBF4jfdzbZreCCVQjir+KQ+J6w8Lv0s0uw3N2SkPZvZicsn8vfMAKlnPq+
         RrXb4bwi2S2pJdMyNt+ryJugz6WV6/k7VZ81rUd4S1ALsC2L/8JZW5B7TBPGLGny0lsI
         3M3WlvX62ykItnYdoHkUPUIhE1KpIPrDo46rp7RwBab5RYNIi9JbkUbITjORoZVSJ9Uf
         udww82UgheRkMosYDKPhmJGvoOmUql3f2i+Y8xFay8nKNBMsSCwXMUsUp6TrYK7Ck1ay
         MPAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5OF8Fx2vtaiwMa+e4GW35M4Cgw8vKXOT27CqOHsuibs=;
        fh=QZaIFXNuY3WJFin/hCA/QsV8IMSz3fTQNwUSGUA0ICg=;
        b=bcLr72b+GN/MzvISzVDWpuKyNDd/98GrQ/y5nzw6LqL8CZgKdKptr1814z5itkKUDO
         wu3yut9TSMdFybYCMN/8+QuKblFiQLuSD9nVQJNMKNljSIhIMQORgLWZ/jc4xtqa7xxN
         NKjUEGfCYYgNbuM8Q5L4Kn8Yd4Dh2n7AtRFzaiI6gXR590r1qIiE+Rj7myI4xyMMTIUN
         kJsW6Dor6xlsm4Z5ysEIbtYqFzlGqNtIKWrjvJ/8f590OMT1AQYO1VmOh5IBS3byvuzM
         avg5HntJkO+bzKk6AEnDi3wcpx/n2UBuiDR2jk35FH8akd6nbYM6Rx1B/Au9DgFPVfS6
         gL2w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273383; x=1797878183; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5OF8Fx2vtaiwMa+e4GW35M4Cgw8vKXOT27CqOHsuibs=;
        b=fil9y5LBw72B5MTmnTtqn4V4ds6+S7lPzlsW9vNiY8EBCE4B6Fvi6ht3IEeF9qBs1b
         OUGfD+V8DrBW/wXz/GXQXNbRfn+Y1kQtaNutlMvEzyTrh6oCFL5b0xL1Yia3bZqE21pF
         QLUyUWwrbDqgk31eWyDkWY2Qn3ed3QyseS08GR7XZajztOfR3RB/DLuG5YRVTJlPRRdK
         BJtj91zgM+PScUAiKZF5Q8RC3jmhDVFOnw8KB23QeWpKIkgBw4JPGv3wMk5gO/GpgX71
         umnE1eC1gXLDpbMa+V0tmtpE9kN8IUP9bvLjg3ahYQ20ZNN8QhX4wgg7bB1rWCVW/MAX
         U1mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273383; x=1797878183;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5OF8Fx2vtaiwMa+e4GW35M4Cgw8vKXOT27CqOHsuibs=;
        b=QuP7eaKigOI9wB14IKnVqQEYY/o9smOFc/XsuPRQqhxjOYcSZ7aT/EgG9fg5RSkvI1
         B1XlioWfU9rSfNSgf7HYQklDa2MVNWeq2fH4q+XjGwWp43JdfB/XwEn8Ek4qh3/qW24A
         G/GmSRXdFPqheMpKm8cTQGPUp9SHg7ebJ+vYTxEIEnwo1JPmD9hWAEE1m+92xXAXwdag
         zId01LDpiIyfamlaU88ChS4p6bHO02jnUTdbEZw8Q2jKD40Zhzm2df4HQb4Fj0u2fq/F
         3LqA2qlc8ITjTqS/BmNtQc6bCsQ+Da1F5j3fZLPSdr9lzm6ksD6W63K7DEAmXb6aGG+R
         W1sg==
X-Gm-Message-State: AB4q+uGewjIr7Fq5e038XgkcAjx8sj4PZGDqgETMvErw4Snp+PlNL1Km
	uL9ZTLGg89LX+GieQcB5YsmWfAGewT+PqpOCKBp2xwU8sDgzpAliKMD/eStWbmCgb1NHjebHI5Q
	xy22lSSyPv+VsauhXuc3mmWoz1G9HZlmCc4sRcKtD
X-Gm-Gg: AZFdTZei/iwvjIL3QMoJu/QiU51y810tXTyFxD/ZpstiUdOJfdP546Ie+lgZJB5mLxe
	yfkSYLWV9OeXXkhnU8qvmOA9yQPlklwAMIKsPbAKaP2JbyST5wqozK1ofEbgBbsBi+Km5mp0hH1
	EtVX8KS7xRy18plxgIWOpUtwgy9cfLNcm7YKSCtYZWfzLWZ5TB35ytvrw2/IIpKzRx/c6rA54Eo
	E8VPwoUNjyEf8b9nncNXLNvm9yv1B/odpFv88bI4/bW6OknGgQEa8+IwMrQDpS87mNSmQNK3BJV
	c3fv+bqd7r3TvlDzp1Zlydoh+FuOZewfONs+u5IKBtDYwiTMqRJIVHIQvSin3iaMRpNF65rJ9d6
	Paz6Kn4MnzRS4pv4cKjC1GWqTvDAbm/nFdE4mp9BDX6xpPUIK5GYtt9ZFKOaBnAsR1ep4+jyeSy
	gmMHqheb9V8rqmvUCunxsFUxNz2zUa87j32om1bqTIyEe34XiBSg5panOwRzNWigD3olZmD7V23
	8OnmtQ1NMJ6UmSBDBHOyiyH+y20fQks7DAdK8ICw+Bz5bayCuzEN9FL5wNVrGTVwy+uXkjr11Ir
	FiQEhyE=
X-Received: by 2002:a05:6000:178d:b0:4a9:b6e8:7c6 with SMTP id
 ffacd0b85a97d-4e4e37d7f04mr12863690f8f.8.1797273382665; Mon, 14 Dec 2026
 10:36:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119165825.1793558-5-ardb+git@google.com> <179717124097.1154171.9527270251860732445.b4-ty@kernel.org>
In-Reply-To: <179717124097.1154171.9527270251860732445.b4-ty@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Mon, 14 Dec 2026 10:36:09 -0800
X-Gm-Features: Aa3M54rt3Iz17GTHkpI6cTADU2TMaVgMQXnRkLNh4jP4DlnWx37mSSeBUV_0iM0
Message-ID: <CAKwvOdmOj9Z4mnhctDTAMpWfqxRa0B_60mgSeAvoscq8h+OXKQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] arm64: Combine module .init.text with .text
To: Will Deacon <will@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, Ard Biesheuvel <ardb+git@google.com>, 
	catalin.marinas@arm.com, mark.rutland@arm.com, kernel-team@android.com, 
	Ard Biesheuvel <ardb@kernel.org>, Mark Brown <broonie@kernel.org>, 
	Josh Poimboeuf <jpoimboe@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_103626_279887_B440E7D1 
X-CRM114-Status: GOOD (  17.29  )
X-Spam-Score: -17.2 (-----------------)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 12:16=E2=80=AFPM Will Deacon <will@kernel.org> wrot=
e:
>
> On Thu, 19 Nov 2026 17:58:26 +0100, Ard Biesheuvel wrote:
> > This is a follow-up to "arm64: Implement support for BTI veneers" [0]
> > which adds support to the module loader for indirect calls to functions
> > that were emitted by the compiler without a BTI landing pad.
> >
> > This series takes the ppc approach, and simply combines .init.text with
> > .text when loading modules, so that cross-section calls in the same
> > module (which may originate in the same compilation unit) can never go
> > out of direct branching range.
> >
> > [...]
>
> Applied to arm64 (for-next/cpufeature), thanks!
>
> [1/3] arm64: module: Keep executable init sections in the core text regio=
n
>       https://git.kernel.org/arm64/c/3f657d9ca96a
> [2/3] arm64: Re-enable kernel BTI for compatible linkers
>       https://git.kernel.org/arm64/c/be280b69579f

> If you'd like to join Nick on his "rock fetching quest" to figure out
which linkers are usable, you can start with the links below. Godspeed!

Cheeky, though I did point out that ld.bfd 2.41 probably has the fix;
https://lore.kernel.org/linux-arm-kernel/CAKwvOd=3DTE0kseZoJRaJwc8wrzxpjJkM=
MKZH=3DoFz_ugHS4O6-vg@mail.gmail.com/

> [3/3] arm64: module: Revert separate init PLT and init ftrace trampoline
>       https://git.kernel.org/arm64/c/81364f31db69
>
> Cheers,
> --
> Will
>
> https://fixes.arm64.dev
> https://next.arm64.dev
> https://will.arm64.dev



--=20
Thanks,
~Nick Desaulniers

