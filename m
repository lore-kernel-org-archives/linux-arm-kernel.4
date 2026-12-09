Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0453606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zyLwkd1A;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UcRdMVzq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=; b=zyLwkd1AZEatyH
	6nHQAXJIFsqrw/23XpWah1g/J+wLh2QXTQSjeIfX/f76Z8zTYwi95mOlIbs0Os2N8LR9mzO/GuOwc
	bMX8z4oKN0Wg329Em2v6wnm/KCOXIiKHSTQEbMw5oIWC8aar4ZnLWeKXWoETsOEQ3QJ+SF6FTFpiO
	x783Rr1P9wjI0muKWpZrcDYK/TMt6wS06OMj8yBLrKeEVaI8CFyQs6Y5cSV140v+wqDWpiK91x3Iu
	ztYHbGCTkQrRTA8Ah3UOxzQuosnvTHtvOKYVwhOCy6xO451cTyktFv8GANbxUOE4FGXYqcywYg48P
	sfaR8PTeaC5BN7P9DLOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGfB-0000000ByjI-38aS;
	Wed, 09 Dec 2026 12:20:49 +0000
Received: from mail-oa1-f48.google.com ([209.85.160.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGf7-0000000Bye0-2NOT
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:20:48 +0000
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-48e9476e26aso318743fac.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:20:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818843; cv=none;
        d=google.com; s=arc-20260327;
        b=hgL3RWJNbiqEfYHOggyBMlvoN/WtHSAKid7bKf25RpZgVs0QMhScyTMsKPCJ/KeRFH
         /G6zkW+P/T8SUISibqHWeEnfa/pdaCMgRSExYl519reHOcZVSZIM59mZsqMYRL3Uc5mZ
         CtdEH3Zs/dTP3jokAktFvCTzu31+7AXc5wcSGRZflblHzGeU2T4OGyvQCkuxIger/64C
         BbZN9f7C8Oveb9KMZBiKd1B70L4U/wf2fX+huN+TgQ7rlb6YHHDdTEzVWjMUloXeF2IB
         J9iiZhteWsC9SIVQP0Bm2UrPZbIb6uc89kbrCHbv2Fa1XywBVfnhCm9x1+z773Bxv0eE
         3G1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        fh=nGq9muJPFMd2xI3Gz6AFbQCBQ9jarzx/UveplRZecSc=;
        b=iSpm7NNCDjGzZUMKdVdgqX5Wq03Ine96LE3yScc/lY9uZiU9RNhIe2mmgkJewzPrVY
         MsxNRlpsMVraNmgBOY/DAC9EhB7iGmE5/icTUu1GmOKHioHwOIDqMNcfNn/c0r37BCcy
         NnQ4RU38Lty8X4Gy4YaPXvrIxed1nd2gIPCxAUdtPW58HXwUbk9Z6gJcUtcMgpZ781Kh
         BEFUQE7RqSksubjYjoF7OAhsnX8j8Y32TXdxcpiNttN/3BVAH02asXtjAflsmKZnRyNZ
         2+GYuQlTtsUJkVGRflWL3H2zXGRhc/KIABy7ogtU+pAAGsYhSYSokDDzXwl/NJPsZMEy
         t5RA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796818843; x=1797423643; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        b=UcRdMVzq1jlc3lmcEibvCBMSb5O07BwS2bM0B/GFC9a9pbAY4HKer/0P7DIV8XmP8L
         FKtN2OI/kZj/3Sy1F/f3aMd6YuOpCwCtxbOvRZBAChxLrfP5NTabdPq/rX8Dr9qIGz61
         PvyMykKYDCl1NJKR9afkgxoJq6M1idPHvkVV6kbVoUvHZQhx05+bBsK/aB5GDkmlDe0S
         wXz8ctMU+JgpLqR9PcUXeaM0egGrd3jJyYCLrvCOuiblG29FHsrI5XdCMxYtPBbfPM+I
         rXsHFdEoEf+HnHcIZlDgCZOkLBzvSt1LLcpkTZ/NPD6w/bvQojkzyhUj1cxUVjd8zusl
         PKaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818843; x=1797423643;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        b=RbvoOAd06erTt6AH+DNUlJhV+LmyerG/5IJktcBCa+NgkeX0YSodBdhrjg9PtCZSIL
         GsO6KDmgd0j1hRsgbZpWXw5Gv2ENtLRlH3xBu9gzVc7KLt82AMPA9mDZSqEJEVj5go7w
         O5M+x49KAvb0NxLjyzO9N5J85URfn4q4quuM67fSAk9r+3OjvL5TwxeC5dQ4AYkF9VRv
         eIIyeVNxbr0Xol5shmaihMsZGufNvCh92xT9npDlX8CrfRT5gjxY89m1p/rjLvsi8KK/
         F+cwJ2hX2Xotfps22uRS/FSMmaDPFWjfZMSweaOjJAo9Nc6LQHQQZzsqzbLl0XzwGGDy
         RMHw==
X-Forwarded-Encrypted: i=1; AL+hErEFRj5uPSMadC/EZwrL3dr/qmIT3o3apf8UbtyfjqYXQbyFo26HZ3sPEaCMaha/HCJzwxsPxsBY7qpyk8oNKqVz@lists.infradead.org
X-Gm-Message-State: APuU4Z93iumu2ZN/N56a/HnYlRZCmxxAd1dglyoMJyFo7XCwlDDYqaTD
	Ihmf7aK7C5QpLaobW0vCiNAwDimzT0sWtyPRSpbqV2NoZoVPcW+KTmhtzyDoTZt57OfGFtPZp3q
	/O0v/lDD17UDq8Lc+X0pGgY7iWWRFYlQGI6PqfXNQlQ==
X-Gm-Gg: AZFdTZeEbVeFQ/PeXzq4IYtCVpefDK6TuoIIYSSYQEVhMGPhBNNaSncwnfAooS0CxMh
	+DAa8IkiVv4j518VuQ2zmqn5n1KZXYIZcWRWtUYaoVoWxs/X0gDX3aO5cvRHkyP+OxPTUVT1sxV
	GMhDvZxnIC4ClZhl7X5Y59+NdvnIe9IRN2Q1fHc4/G/kFgc4H3BA6IQ3ZXJwVUL41BDEdxiShBc
	2Z6e16ftd17uJxobiKPRjAINR5edWlRRZa+DeoPNnGFGLIxY6Vd+8e8L73Wm6qQRe3Q+eYIRI7T
	XnNbqxVix1k54nxGRHqdhpAj/c1pozYPkZ6VzyxevYUGXRr1+2eCiKLQIqAemUm9nGFFV14cUlo
	WU8CFt5G/dOHcBsRpjw72Hlk4+SRRs6XH5dGm4EQ=
X-Received: by 2002:a05:6808:660f:b0:55c:8ee:a9c4 with SMTP id
 5614622812f47-57f93df7931mr2067554b6e.43.1796818842720; Wed, 09 Dec 2026
 04:20:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
In-Reply-To: <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 9 Dec 2026 20:20:31 +0800
X-Gm-Features: Aa3M54o8QWKYq_DyZaaizIpwxKTmoukjFMJvPfNI3nXoJfYYBC-CL0JHUxrT01E
Message-ID: <CAEEQ3wmS6Lg5HiEcPMYBpRigS5dMTUiAhDWBa72eV2XHSjkhYg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: patchwork-bot+linux-riscv@kernel.org
Cc: Atish Patra <atish.patra@linux.dev>, linux-riscv@lists.infradead.org, will@kernel.org, 
	acme@kernel.org, anup@brainfault.org, irogers@google.com, robh@kernel.org, 
	pjw@kernel.org, mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org, 
	james.clark@linaro.org, namhyung@kernel.org, 
	linux-arm-kernel@lists.infradead.org, conor@kernel.org, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_042045_978614_4F5FDB98 
X-CRM114-Status: GOOD (  20.22  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Paul,

On Wed, Dec 9, 2026 at 4:30=E2=80=AFPM <patchwork-bot+linux-riscv@kernel.or=
g> wrote:
>
> Hello:
>
> This series was applied to riscv/linux.git (for-next)
> by Paul Walmsley <pjw@kernel.org>:
>
> On Fri, 07 Aug 2026 01:08:55 -0700 you wrote:
> > This series adds the counter delegation extension support. It is based =
on
> > very early PoC work done by Kevin Xue and mostly rewritten after that.
> > The counter delegation ISA extension(Smcdeleg/Ssccfg) actually depends
> > on multiple ISA extensions.
> >
> > 1. S[m|s]csrind : The indirect CSR extension[1] which defines additiona=
l
> >    5 ([M|S|VS]IREG2-[M|S|VS]IREG6) register to address size limitation =
of
> >    RISC-V CSR address space.
> > 2. Smstateen: The stateen bit[60] controls the access to the registers
> >    indirectly via the above indirect registers.
> > 3. Smcdeleg/Ssccfg: The counter delegation extensions[2]
> >
> > [...]
>
> Here is the summary with links:
>   - [v9,01/20] RISC-V: perf: fix resource cleanup on driver probe failure
>     (no matching commit)
>   - [v9,02/20] RISC-V: Add Smcsrind and Sscsrind ISA extension CSR defini=
tions
>     (no matching commit)
>   - [v9,03/20] RISC-V: Add Smcsrind and Sscsrind ISA extension definition=
 and parsing
>     (no matching commit)
>   - [v9,04/20] dt-bindings: riscv: add Smcsrind and Sscsrind ISA extensio=
n descriptions
>     (no matching commit)
>   - [v9,05/20] RISC-V: Define indirect CSR access helpers
>     (no matching commit)
>   - [v9,06/20] RISC-V: Add Smcntrpmf extension parsing
>     (no matching commit)
>   - [v9,07/20] dt-bindings: riscv: add Smcntrpmf ISA extension descriptio=
n
>     (no matching commit)
>   - [v9,08/20] RISC-V: Add Ssccfg extension CSR definition
>     (no matching commit)
>   - [v9,09/20] RISC-V: Add Ssccfg/Smcdeleg ISA extension definition and p=
arsing
>     (no matching commit)
>   - [v9,10/20] dt-bindings: riscv: add Counter delegation ISA extensions =
description
>     (no matching commit)
>   - [v9,11/20] RISC-V: perf: Restructure the SBI PMU code
>     https://git.kernel.org/riscv/c/2d54bac9e935
>   - [v9,12/20] RISC-V: perf: Modify the counter discovery mechanism
>     https://git.kernel.org/riscv/c/d03059d2681d
>   - [v9,13/20] RISC-V: perf: Add a mechanism to defined legacy event enco=
ding
>     https://git.kernel.org/riscv/c/e0cbd78868fe
>   - [v9,14/20] RISC-V: perf: Implement supervisor counter delegation supp=
ort
>     https://git.kernel.org/riscv/c/14e7a76e9638
>   - [v9,15/20] RISC-V: perf: Skip PMU SBI extension when not implemented
>     https://git.kernel.org/riscv/c/0a44572cfe1f
>   - [v9,16/20] RISC-V: perf: Use config2/vendor table for event to counte=
r mapping
>     https://git.kernel.org/riscv/c/9ef0496c5dfe
>   - [v9,17/20] RISC-V: perf: Add legacy event encodings via sysfs
>     https://git.kernel.org/riscv/c/b2fb86c9da47
>   - [v9,18/20] RISC-V: perf: Add Qemu virt machine events
>     https://git.kernel.org/riscv/c/8aed2e9fc76e
>   - [v9,19/20] tools/perf: Support event code for arch standard events
>     https://git.kernel.org/riscv/c/13c07cf38645
>   - [v9,20/20] tools/perf: Add RISC-V CounterIDMask event field
>     https://git.kernel.org/riscv/c/b06114f8e746
>
> You are awesome, thank you!
> --
> Deet-doot-dot, I am a bot.
> https://korg.docs.kernel.org/patchwork/pwbot.html

One issue in the applied 14/20 (14e7a76e9638): the firmware-counter
branch from the v9 patch is missing.

    } else if (pmu_sbi_is_fw_event(event)) {
            ctr_mask =3D firmware_cmask;
    }

Without it, rvpmu_sbi_ctr_get_idx() only searches *rvpmu->cmask, so a
firmware event can never match a counter. Together with the
uninitialized cinfo in 12/20 (d03059d268), firmware perf events are
unusable.

Since the applied patches differ from the v9 posting, Sashiko only saw
the v9 code. If the applied versions were posted, Sashiko could review
what actually goes into v7.5.

Sashiko still lists a number of findings on the v9 posting:
https://sashiko.dev/#/patchset/20260807-counter_delegation-v9-0-58658104e48=
7%40meta.com

Thanks,
Yunhui

>
>
>

