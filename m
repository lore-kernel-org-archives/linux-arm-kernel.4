Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABE7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JWXI2Znp;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=flE190QU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=; b=JWXI2Znp0wi1fe
	CCb2a6nGdNKkQtu+cBMYaHSm2nzHhk0r8v7WwiWXC1AzgXvtWgoCmgWljY1NYGKj/1ZIXuPSza2fb
	wRWpCoaCc3dnKY0hCuwzVtNnN3dieJ0cteKnIACnRxUqqr6xY9OHsCSkU5p3E4is77MX7Kd9+5Iq4
	Xtl4VIIDQdbXy021K39sSXkRNuApTJIc+avxS0m0mq5jMhFMUUEt4SUm2Y+MGL3Lo4/g75ZBtzwzU
	GoKjcrgpMHU6aYRhpsSGR5PzltZMOrXHZ+Kk9XtipV3Z1Rwy7o1qTA2GEXFc96k7X1COCn6djtdq8
	jwBl1Fk0OlY93KbbrJTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxGg-0000000AQB8-3Wip;
	Tue, 22 Dec 2026 10:38:54 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxGe-0000000AQAH-0oSu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:38:53 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-8665dbe1d36so427420a34.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 02:38:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797935928; cv=none;
        d=google.com; s=arc-20260327;
        b=Chjqqi65FGpOexPM0Hvzf7dCv8EG2UuAVJ43rB7i4KERIijD5cskpE/9Wb1hYNGF8Q
         yN0kH7AI6NzGCZTYOdfMvtPtu7aBJe3DOy2zqliI9cdz7N4IdXo9kAPTBYf/musK+KOk
         G6oM88MjA+ioK30TBTARAzT/O7TzipZuOudUS6TW6QEnHoWWFW8LerQBkbg1laMCS3Cm
         ElcCWuyjNkUq8LkNwRc7XrK7k6FJUuZtIIbUKkdh8V1ZPfqBbZ124vtaPHMVTivQV1J7
         aYSsdZFXo3n8WD5LFNJ6LXcJ5nxeBaE8HoyC9c4pCcOXZT4/mVpISrCPdoTzBO5D/TTn
         qQXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=;
        fh=FAy/54ofQc6W+Dx2dR1IFtZwWdtyF2ghKa67HmVFDbU=;
        b=BBZBTrhzveSq1vc9E6uE0jvNaff27xa/Z99Qd8mkKncitq6TY5WbcSzJ6qF3tYpAgN
         NVTmkr9EicOdo+N/Re5iiWxKkmnk7YNteGukQWrTUnBRBDHuCDif0DSwB5Oa/hG2KhzX
         qMEqjOZP41SIbUZMRjCO/4KMGwhyxM0GO/6WTlw8vjAU+rUJlVRdwq7YMNisiAKL/Yqh
         o/OxX2Aqj2bmW8hmf7dTPSm48JVaVfr1fVNoEKXVx4hBPb2DiiuXZc6J5FTOlQQWOCzB
         wi7AcS8EwOoUlS+E/A/Vf//S8E63+aGLqFPCcyeb5lSQ7tLTNL8JecROslgolcR/iw5u
         l/Zw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797935928; x=1798540728; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=;
        b=flE190QU6Y4t4ohs4fIN5wqfKx/85KmfDW1pAzdIaatTIJbc0XZijG2qgAwpq/mQOw
         Mi2Mq91ODAUbOVcxKAtuJy6vmYrKkmBhVYU+h5GUKZnw+rYuBtidRlsR6lUoITXbOhPu
         oM7rW2QMb80rWwHMBHrmZmORLEFutrJTIxz5AWU/3hbXP4p+loWA1u0LGANFP/Jf0W+6
         YAWJI7PHod9YP3/KBI0tAmfRsKrHbiEIZMTCmcS3prGRKZKzmgaq/+MZhsKYcEP36ier
         AbocL27/+Bjw3F2R38S2+9/ZqOt9eLq3Y2TyRksDWb9pwVh1oQ//oTaK325mfU1J7yaq
         Oa/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935928; x=1798540728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=;
        b=tKDm0KfFvEiuNgqgmjEjsArLl0nAy4t+lDpvUxhAtVcsy3DSk4XBYKh+SbikhbR+iE
         57G3ocQNHRXky7gt8ODoEBOr5qjityD13EHQQW0gDWYea2xRmfxRcjAdRe98VJbZ8Xo3
         Bl5yGiM9zu3yyls0hLDZeIf7uO1/87EyKTwLIwAlL4jhCA4z3A9NHfXvkTJDWjS2EaEa
         OQmxRuTJDGwtOUR6Cx4C436iGWHgJ550hYpX49QP61Lcuqtg7juCK9glWbIIN5WYgLlm
         oIyIa0HYQyLdXW0yXXXPkiA6b4iiPB06TTbMi6prwj58Oy+Km2XqEs5mwmbfWNH8TaT5
         9x6A==
X-Forwarded-Encrypted: i=1; AL+hErF0D4kZRxMSjuua5oRcBbufxrs6W+0mEd/gO1FKLOdB5oqmRvrhPCZxEOJQ9VUFRvJDXw38Ye4WQ5FWocTziKOg@lists.infradead.org
X-Gm-Message-State: AB4q+uHhOUj5ysFFYhKHYI38ejLBlOpvVXXToj5cAcnKBSLPkb5irZf0
	r5kC2n1StlkCyiIbaEyLotWlBmccoH9bCcoMqjPz7mMbAGXnT5Igc33qyLHY18w6W7MRo11ZTaH
	GhihuoLsoCQ3PonBZY+qpZrSAe40dHXgFaB0HsdM0wA==
X-Gm-Gg: AZFdTZePyddecDyq8xyg6XJxBinSuDO8d8Hu32OqzmB9UYqpcZUHSxYPAEueUGm1hLN
	ti1K9aGdmY7c6oqjv+kNRGw/rmrNPEWZDggQpE67zov5x71enAuvY7aCrkGKkvXJ0PtFlbff/Vo
	z2rRfebJy6tWydQpEi6h6QWxtQSM4f2/Q1RNsdjz/6x1gwUBJv9lwgpqom3k1OicpdHaxaUggRl
	u949uLqqowJjvS1j33gQwvnWXf3PR0vko5NSDm+GROMuQTO8d4wVWWqOfs4YezypkTuxvSwXFDs
	NYAaZ8qdntQE7kH/vR6vDBPSJasR0EKdSAXK+Rg4giIzbMRoF92D0HOs6Cg+EVI1OykX9RQxN4G
	zWgQO32btwRJOqsl1gM28WF2JzmhAxVRr8qp9u+ai6aCh5SMFkiL29EICQnqRDuZa
X-Received: by 2002:a05:6830:44a7:b0:866:7155:7067 with SMTP id
 46e09a7af769-86684064246mr1073443a34.30.1797935928252; Tue, 22 Dec 2026
 02:38:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Tue, 22 Dec 2026 18:38:35 +0800
X-Gm-Features: Aa3M54qrwTBL_i1e5_E6eoiZBTg859_kGhGwrpUp6MV8tjRZkuEJuZ8O8Iroe2Q
Message-ID: <CAEEQ3wnfO97pc5tTCjrw0H7aWEw9uCgEtvV2WhneHCC0nSE8EQ@mail.gmail.com>
Subject: Re: [External] [PATCH 0/7] drivers/perf: riscv: Fix various issues
 reported by sashiko in counter delegation
To: Atish Patra <atish.patra@linux.dev>
Cc: Anup Patel <anup@brainfault.org>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Charlie Jenkins <thecharlesjenkins@gmail.com>, 
	linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_023852_256526_CF2389F3 
X-CRM114-Status: GOOD (  20.66  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Atish,

On Tue, Dec 22, 2026 at 5:33=E2=80=AFPM Atish Patra <atish.patra@linux.dev>=
 wrote:
>
> Address the issues reported by Sashiko's AI review [2-5] against the v10
> counter delegation series [1] currently in riscv/for-next, as noted in
> [6]. Most of the issues do not affect any regular functionality but are n=
eeded
> for correctness and to avoid unintended side effects of misconfiguration.
>

The seven Fixes tags point to v10 commits in riscv/for-next.
If v10 is reworked, those commit IDs could change. Is the idea
for the maintainer to fold the fixes into the corresponding v10
commits, or to send them upstream as separate commits alongside
v10? My understanding is the former.

Since v10 can still be updated, could you send a v11 directly,
with these seven fixes and the earlier patch
"drivers/perf: riscv: Restore SBI PMU fixes lost in a rebase"
folded into the corresponding v10 patches? That would give the
maintainer a complete series to pick up and let us review and
test the version intended for upstream.

Thanks,
Yunhui

> This series applies on top of riscv/for-next independently of [7].
> Pre-existing SBI PMU bugs (such as the unprivileged exclude_kernel
> bypass via config1) are left out intentionally and will be a part of
> a follow up series.
>
> The patches end up in a bit larger cleanup that I expected so I will
> squash these to v10 and send a v11 in case Paul prefer that approach
> as well.
>
> Tested in QEMU with OpenSBI across SBI and counter delegation modes
> (non-retentive idle, kdump, KVM with/without SBI PMU, and SBI v2.0).
> RV32 changes are compile-tested only.
>
> [1] https://lore.kernel.org/r/20261211-counter_delegation-v10-0-f1cf3eba8=
3ab@meta.com
> [2] https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
> [3] https://lore.kernel.org/r/sashiko-outbox-263247@kernel.org
> [4] https://lore.kernel.org/r/sashiko-outbox-263282@kernel.org
> [5] https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
> [6] https://lore.kernel.org/r/4ea46c9f-8b54-4d53-925a-ca541548366d@linux.=
dev
> [7] https://lore.kernel.org/r/20261215-riscv-pmu-restore-sbi-fixes-v1-1-c=
4fb790358e7@meta.com
>
> ---
> Atish Patra (7):
>       drivers/perf: riscv: Fix cyclecfg and instretcfg writes for counter=
 delegation
>       drivers/perf: riscv: Fix legacy user access with counter delegation
>       drivers/perf: riscv: Reject raw event codes wider than hpmevent
>       drivers/perf: riscv: Fix counter state inherited across kexec/kdump
>       drivers/perf: riscv: Reprogram delegated counters after suspend
>       drivers/perf: riscv: Handle missing or pre-v3.0 SBI PMU with delega=
tion
>       drivers/perf: riscv: Unify counter mask lookup and fixed-counter se=
lection
>
>  drivers/perf/riscv_pmu_sbi.c | 279 ++++++++++++++++++++++---------------=
------
>  1 file changed, 144 insertions(+), 135 deletions(-)
> ---
> base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
> change-id: 20261216-riscv-pmu-cdeleg-fixes-52a4d8d03a32
>
> Best regards,
> --
> Atish Patra <atishp@meta.com>
>
>

