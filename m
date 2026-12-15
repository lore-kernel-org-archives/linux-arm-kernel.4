Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07AD3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 16:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NWvMVBSk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnc4XLBq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0hTqIwYb0szt7nEkiRT5jGGlFYn23HNskbScPBZrXOU=; b=NWvMVBSk/37IHF
	vZ+rpgv7WW+wFvBdvpaf9itRk9THF7Sd028dALKXbhnVe8KPUxL3Xblkw8oUNaUK6LgjyMCMJwMH7
	08eRpAOzv4z8xrSHCeAwhfwFNal3I7v1CMzO6FFfpFcOX4HWjR13wpwiQgTvE//XeBw0vJFEU4NTq
	4IWntdA5RygoGjoUOoTTT1xNRVq3/s0BdFHiyAJo1XoDej53trp7Sijvlr9cCXVMYzz/kSIa+asYV
	ZLA+NHdJS2fJB66TjTdYqD8eHhEleyGxf8zCw4aBwWDhreHyLoChxl0eXxQW20CMRLSHAThhAS/Yk
	9HzV3/QNwwWHdK5eV++w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVTe-0000000BBFZ-2dKU;
	Tue, 15 Dec 2026 16:34:10 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVTc-0000000BBF8-1KTQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 16:34:09 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f1a4443407so5446365ad.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 08:34:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797352447; cv=none;
        d=google.com; s=arc-20260327;
        b=H/PbTxKzPv5RGnkTYDovMuocs2z6Y2OHKoJuLd2w//dRSGQ13xKAp767+tgIdgeU7d
         gE0LvXfaIFOBOt1STPyJnoNgGAD4lry9Bp9x8niLpNxBXyq2JLNjtTovi5sOE3DgqxIS
         DXgajUkrLbMHMU1I5mRuisGzFxf3ZxytTwzysqCBmRkRfUiWrCHrcXQP71qnIzbqvKH9
         eokdj/gjUzARXLLlxN4dUDpKsYa6fyVV0Gf01EEm0GuLQ8tjy5YqVQOBTg8JkMr92QpB
         6KLddgRMSJP9KsmtejroQvx5LLZr/WEeYbj+sUUWvW/8hZUvwrh56kofLn5uzpkzwNau
         eWGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0hTqIwYb0szt7nEkiRT5jGGlFYn23HNskbScPBZrXOU=;
        fh=R/xtzCmARXXmRPK9wJHAl4fdt3xnj8HS8wCVrWYH5wI=;
        b=p3voWB6w77gggEPIREmY1YN6mXrpcZxmzKijLnOa/5BWxhtUF69SYPc7zPZPK2ls/p
         UHH4NZ4aTWKcZnmH1KQY06jLE8pzO28BnmJchR/Oov6csRIximtyt/inR6UO16tIysah
         iMIkAIZmDN6CyD1DG/hvZqZfyJCt0Vy9m7f6lccPKsPY+AzC2Wd2HlWTMC5hDlxk6aPz
         VCGyiSfChalXQYiK5+D7g/IsZPby6cq2wYhsi9lniKEX4+7ZWA3oX0sHp1/Sa+uJedtL
         d/PGiVTPU+cQp8EUyAGsMQqEIvxBoRvX6dILiZtduVl60nDz9HJiuDd6flZdaw5tUbj+
         6C7A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352447; x=1797957247; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0hTqIwYb0szt7nEkiRT5jGGlFYn23HNskbScPBZrXOU=;
        b=mnc4XLBqovrlNr5z67Xr6CyI3ZTuKbALpM/iiUPOZlKhwa1ylyZeaei1qoF0FVoPOm
         MQLyUINTVqP9E4PItYKvTOuDeMd0KTk2Tlh+g5WyW8WlxKkwRQFkykfDRbt3VKc+E6F8
         63veJCE5LCTcx4GKJ3RzlIQPVVBj6d4dc7StW+QsdzWEA7Gz5niXNhi5TzHZi6cVd1vF
         rHSaCnT2RxdhQQQuVRTdY7n4qF4e5jFeqjKZj/kyN5XeQ6ASdJV8JlXyPg2Fnz+e/wdt
         YEas3uSfWyX7Is4kowV7xf650pkKe7kMjQO3UHJ9gBDLRlRm7y4jvaA0HP2xICYuryyc
         t+jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352447; x=1797957247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0hTqIwYb0szt7nEkiRT5jGGlFYn23HNskbScPBZrXOU=;
        b=emipPS2UdCwEwBV/xAdRKspWydADhXCFIUO5b8B8Vmdd9Ze0Z9F4dBtX2i5TIdrS5K
         gsqrz6BTzO77Uyu/NSBpVYX3IyCzrq12ey4azDCewLIBhUKoxjPgCxrqX/qDCvITH7oF
         GPxVJxxjhfnxVJMZFkkXTmv2mJ/ZItmYcjygMp05kgLMOhgWSMEsst4X+9rKRYqtn9k9
         LaYuX4XVmjSfWVb2WlTIXq6zKg3bUobuUSQLVbUGz1znSL2Dm8txUXyoSWkDiAFyyO5C
         AEaWJ4Ey8FFYqwAKOH3Jly+OH8eN3LbuR2r4DY9S7yyAukhA4zmOFt2oQVPLR5Qh1+Tt
         Y7Rg==
X-Forwarded-Encrypted: i=1; AL+hErHI642+KUy2JAbR0e3EAYASGHgbMN2vnYBbp+YAYIqeHbpTDyOQcKXz8tJTOzD+9f35vj4NOGIgLPmF64CbHSfN@lists.infradead.org
X-Gm-Message-State: AB4q+uH7et08ntEFpKa9fIX2IYkEBmfbKRyfcBDW8XZ0rnBZQ+ft5PWY
	sqbSUmEmkykPPfZgBhajO4JqJzEGB3ITGVPhR6Y/R5Q1wT5TFwp34FTLPU0uKqPLuDXCMZQbjfp
	vkzvBxjXfSWCiW973s0I5+JOaQxDnVds=
X-Gm-Gg: AZFdTZfJ0/PJ67BHD6tufGCCcGvl2kNeVvcMRfIShhayXBXTo/jNleI1YhiM7Fwf6/d
	N6WgtPfMNJUfOsIVppjgxFJlsQIqUOd5m7bYfhPdJimqwy/M0WdRIvLp+9jXWthj5q/1ZwDioD+
	UCdDa0agLToTPbMKm0fX+aWR9IJC7V0ECSDERAClMWhtid6pl07o5mRe64E33pT3vhtLHvsBOLT
	RJEGBR+tpBnE8UxCNY0HulRFz44EmkqkkYdG3w4yzELG5mx/54MxYBZCYWrs1/DcuVNjTym9ctu
	B4AYY5pwPiEEk++uqMDFlOGKhQCMJUm9tkg7KbhHvht1NwBefqURvY4JDLdZzJd1lDObwVKNfof
	P8jk3O40RcarYQDw32Lpt+YULrvoPL+GS9GNcdiJMqTwMkmkbzPKC
X-Received: by 2002:a17:903:378b:b0:2ed:29a5:7828 with SMTP id
 d9443c01a7336-2f4a92b41demr87325005ad.11.1797352446937; Tue, 15 Dec 2026
 08:34:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214143216.238361-1-puranjay@kernel.org> <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
In-Reply-To: <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
From: Puranjay Mohan <puranjay12@gmail.com>
Date: Tue, 15 Dec 2026 16:33:53 +0000
X-Gm-Features: Aa3M54r2cuk96o9SIpI9YovTjJfr-lITVlDoowhb5wpYHr2k6VekZ1J5bSsk6YE
Message-ID: <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
To: James Clark <james.clark@linaro.org>
Cc: Leo Yan <leo.yan@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Kunal Pathak <kupathak@meta.com>, 
	Andrii Nakryiko <andrii@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_083408_361463_B5F067FA 
X-CRM114-Status: GOOD (  42.45  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 4:13=E2=80=AFPM James Clark <james.clark@linaro.org=
> wrote:
>
>
>
> On 15/12/2026 16:02, Leo Yan wrote:
> > On Mon, Dec 14, 2026 at 06:32:14AM -0800, Puranjay Mohan wrote:
> >> BRBCR_ELx.FZP is set for every branch stack event, so the branch recor=
ds
> >> stop at the counter overflow, while the sampled IP and callchain are
> >> taken when the interrupt is taken. Branches in between make the newest
> >> branch record disagree with the callchain leaf.
> >
> >> The freeze keeps the overflow handler's branches out of the records,
> >> which only matters when EL1/EL2 branches are recorded. With only EL0
> >> recording enabled, neither the handler's branches nor the exception in=
to
> >> it and the return from it are recorded, since exception and exception
> >> return records are only enabled together with kernel branches.
> >>
> >> Set FZP only when the merged BRBCR value, which is shared by all event=
s
> >> on the CPU, enables EL1/EL2 recording.
> >
> > I agree this improves user-only profiling. The kernel is a prohibited
> > region for BRBE, and the PMUv3 driver already leaves PMCR_EL0.FZO clear=
,
> > so counting can continue after overflow. Leaving FZP clear as well lets
> > BRBE record branches up to IRQ entry from EL0, consistent with the
> > sampled IP and the FP callchain.
> >
>
> Aren't there use cases where you do want it to stop exactly when the
> overflow happens though? I thought the whole point of FZP was that there
> was less skid, unlike taking the IP from the interrupt handler.

Right, with FZP the branch records stop at the overflow, so the branch
stack has less skid than the IP. But the IP and the callchain are still
taken at the interrupt, so the sample describes two different points,
which is what llvm-profgen rejects.

>
> I'm not sure if we can remove this unconditionally. It also makes the
> results inconsistent because sometimes its set if someone else is
> running a kernel event, and sometimes not, but with no transparency
> about which version you are getting.
>
> Should we not have some kind of opt in option, which then causes other
> incompatible events to be rejected?
>

That makes sense. Intel has something similar: it clears
FREEZE_LBRS_ON_PMI in call-stack mode (to avoid LBR_TOS corruption
rather than for consistency), and events with different LBR filters
can't be scheduled together.

For v2 I can add an opt-in format bit that leaves FZP clear. Asking for
it together with kernel branches would fail at event init, since the
handler's own branches would then be recorded. An event with the bit
would not be scheduled together with branch events without it, the same
way as differing LBR filters on Intel, and a group mixing the two
would be rejected at open. Without the bit nothing changes. Does that
sound right?

> >> With FZP clear, BRBE is no longer
> >> already paused when the interrupt handler calls brbe_disable(), but th=
e
> >> ISB in the PMCR write that follows it still orders the pause before th=
e
> >> records are read, so only the comment needs updating.
> >>
> >> On a Neoverse V3AE system, with system-wide perf record -e br_retired:=
u
> >> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
> >> bogus traces with the freeze, and none without it.
> >
> > A side topic, could llvm-profgen also check the callers if the leaf
> > doesn't match? This might help with kernel profiling, where FZP
> > stays set.

I think walking the callers would recover the samples where the program
made calls after the overflow, but not the ones where it returned from
the function the branch stack ends in. Kunal can say more about the
llvm-profgen side.

> >
> >> Suggested-by: Kunal Pathak <kupathak@meta.com>
> >> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
> >
> > Seems it is good to add a Fixed tag, as Sashiko suggested.
> >
> >> @@ -511,6 +511,10 @@ void brbe_enable(const struct arm_pmu *arm_pmu)
> >>              }
> >>      }
> >>
> >> +    /* Freeze only if the overflow handler's branches can be recorded=
 */
> >> +    if (brbcr & BRBCR_ELx_ExBRE)
> >> +            brbcr |=3D BRBCR_ELx_FZP;
> >
> > Could we spell out why leave FZP clear for EL0-only recording?
> >
> >          /*
> >           * Set FZP when recording kernel branches to keep the overflow
> >           * handler's branches out of the buffer.
> >           *
> >           * For userspace only recording, leave FZP clear. The kernel i=
s
> >           * a prohibited region for BRBE, so recording stops on IRQ ent=
ry
> >           * from EL0. This keeps the branch history consistent with the
> >           * sampled IP.
>
> I think this doesn't get to the end conclusion:
>
> "... consistent with the sampled IP, which is taken later when the
> interrupt is handled, not when the overflow happened".
>

Will do in v2. The comment will tie FZP being clear to the new bit and
include the point that the IP is taken later, when the interrupt is
handled.

