Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77867606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 12:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LiYLkuH4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BawBXYbi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U8dYOvmvEHBjQcZTKUWeRNuSYwkFUcbjwKoib+qiDTs=; b=LiYLkuH4b9iDJ5
	eWecrG1M0h16X71+tTtRVpmXnzFwZ4s+g1V3cE3dVJAtH06ctF3r1HSJCxLP5okTa3c8sC4r2YZe/
	ukJePeumg35uAYHH9rbUFCIm/j8wo1vEe7cOQQv94uX7KCDOxIOWTORl+6+rbsue6sR7WBBH6w1Oz
	qVG8OwkUMlm3JbMvgerwwxx14QCswZgihG/mGj3+yRb5CzM/zKtrOUWaLlnu/ovNy48/Plbca0Zxi
	Lj12M/c04OKOiUzP2U78SSuYsUtgkdOvsTtm63ONJfO7IMoa4FqoU/iFKMwZ8E9BPxtaPmX381lP3
	42BwXTywon1E9Fu5MhNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc5w-00000007w1D-1lFV;
	Mon, 21 Dec 2026 12:02:24 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc5p-00000007vzw-3xnR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 12:02:23 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c566eb60272so685533366b.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 04:02:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854536; cv=none;
        d=google.com; s=arc-20260327;
        b=EBIVJtKlzeHdMDTqvUdM9yBAfkFK8PtCvq3uoPoOr1wiI0zZUYpos1NqjBS6DPMZo4
         5yuj2Kru5vV8u0eCFx2/Vay8qs3kCHWjJXNWB9oQKdTzJ8xMmj8/WXpuWsUIehkBKae7
         B/qKh3NYUh/qaL2S6xeVSchYtQKRsbJUwcd5WxRQDZhfDZCJ0etPAbL53mx5WKh+VJd/
         sXxCz8WlvQMi+w8CtPfz0IXq0MtP2ldE+5UxVD7gf5Uo0wYy3iHdv346o+D5HIismo3g
         FPCxwblbZGugrRJMmW8HiD8gf8+5HdtRC3gRhLvwFxRA25NUMhgyz7v1eaIeM0l1GEOl
         qSIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U8dYOvmvEHBjQcZTKUWeRNuSYwkFUcbjwKoib+qiDTs=;
        fh=jh1zrBT21W/PWvIWpSQF1/np0iAbC7jg27o9HsR4QBM=;
        b=oefQNxtBDyCNHjx2ozmHDezbD666tBQr/Qb5zBRYWDkbHXBMK8uZAnY+fT0qIitPrC
         8QWjMDRtsn2AMYAAsXH7lgTwDWPqVl8YCqYKVozmY3GAdgFjrj51tk0FPS4tOTq36V0u
         X4bOKSIza2n3HUFETuxIq73jh3BxTtzDDYkxaNGSt3t7XFMc6LKmLDr+zkpVaE+dNkIF
         022YyxDN+aiVEIcyXRj/1jpUG4ooc3GLV3+XTr2uo1y4lvNhnczoXCom98RgCMDPbiIc
         k+mVC1/RjnLbzGPr7tV8EaRkxiEM7B4+D2ozgo7ljkUdcKCsNmolygez3OE9htxzAGWX
         o+7w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854536; x=1798459336; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U8dYOvmvEHBjQcZTKUWeRNuSYwkFUcbjwKoib+qiDTs=;
        b=BawBXYbidG1XtT2i3OlEylkjyHfbso6eZbFA+bEFbcIwn1W5DbbLwNnY24+SP5Eu0Q
         nPKSkjbj8P98MovqqQ00IXX8w4TgWC8mc8q03CN/R+5es8wbfFLNdLmsGJESvlF0GCe+
         xyiSwM7VUrkRmobDzakn/+Xtd2zxHAzUIidnfCLncFILbd5a0KlLgjdS/xCXAOfwSB8C
         xlTea0HEmSgI7oq+fINslZSbUowAkSmENiV3w7nVXISpZSQkmZIjbPtitHNP808JrLGK
         64FwQtJtvurZc1U8T7WJWX7rsBXYO9lM03qAUWAzHdKAUydT/cBeOS4KHs8aZ4C8CF56
         Mnmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854536; x=1798459336;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U8dYOvmvEHBjQcZTKUWeRNuSYwkFUcbjwKoib+qiDTs=;
        b=WJ7HO4ZpwIxu7uTkovwUsg8jGpV4BBoIXu+cjatFN2oK57Uhr7y3SZ3wGVD0tEP9mI
         wwUjgb+F+lXmuJd1L4B10ZyNFyTILMnavZhlAC/qilSB7Eb18FXs2tUOOoOrKCGZrRZb
         sAnE4U2YOxEf3DfmRhaXriBTrzmM0DUqSI/WQTNcPEwCWwEEWoyRM4A65Ugz7Iqfi/hi
         9meUtvX+Vdv7rqWGX4j06ykt3rbWygzc5GDExy1EYDu6z72RFUiSeLrHe+xHi2S8Rxu8
         kPe7ohOBDuYkoBqmftAsIO6QFgV2eROkP8yo3IIGEEmBAZHxHejexxb9IBNBYQIES6t+
         PO3g==
X-Forwarded-Encrypted: i=1; AL+hErHeM8XvqVwuO1xNAegENKERUj+ikTZBmnzhYQ3tmz47hsGSvcowKP+iWlCZOr7xiY7AWP9e1Ab4/jwZKkMFalOk@lists.infradead.org
X-Gm-Message-State: AB4q+uH5AkJFqeDczESB4DztDuG/sQIKDaSo9vWmh0dw2oC2z3CIgBfe
	dlEDPwH6bep01YG8Y5ygZ7E0YUg6IXk2I91DAWQ8qbW0vridl0MlisN3bs1L+USpKSBlnJ7t4Gg
	uSftZbEXd3mp4Up9ARtPnqqECAWEkjLw=
X-Gm-Gg: AZFdTZcotIChpuf5M6x0P3Gf1jx6n1ZcMXRCrDWK3NsR6ON6qlTxXh9jOZdc1/REs17
	M9sNOTuWipIfZeOBlwOKtseZWCrkedaoRQJTl2pEHwhU0zXjKPzTF7MVI5ZZt3JPDQ18JgWgR4e
	LcHoGQTp8vgOyF0GCC7tiFGgWQDV/Puv4koFr2FPh0chGwiIaeME53khCAvWW/QRiHEtjDKB5Gz
	qTNlSngGNW72iC3zF1X5TJy0uDqDRkr4NbSSNx9Ro9cMTKfTO36qQhZS9nF37LQu0QT3AaMHT7X
	jhoQa7zFYop5SHuM/MkkhPP/PaUBH5GUlawAMW6gpqnLeDnwXbvd4iSLBILZd4zyqDdEylkfCBo
	YErP0hpMT5CnAEcLDdvGD14AOIm5nClH6m0uvZjFqzZsTPJLBvu5h3vewB17eQMDodvnlxbHvBo
	Iu86+t31hoTOqWId9uixI=
X-Received: by 2002:a17:907:d405:b0:c50:f0fe:438a with SMTP id
 a640c23a62f3a-c599c55b413mr437573366b.8.1797854535430; Mon, 21 Dec 2026
 04:02:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214143216.238361-1-puranjay@kernel.org> <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org> <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
 <20261215184917.GJ7232@e132581.arm.com> <22c51e28-9ed4-4465-9afb-09f1918148e7@linaro.org>
 <20261218104648.GM7232@e132581.arm.com> <0d194756-8d9c-4e1c-9f3c-34c505431ec5@linaro.org>
In-Reply-To: <0d194756-8d9c-4e1c-9f3c-34c505431ec5@linaro.org>
From: Puranjay Mohan <puranjay12@gmail.com>
Date: Mon, 21 Dec 2026 12:02:03 +0000
X-Gm-Features: Aa3M54osWahDokCHW9D4pO89l6MiMLUWoFRJT5hqivW2xIipV2k7-c6-Rhrx0OI
Message-ID: <CANk7y0gLKvQRy4BXiYSG-SsVk1JBbecmesXHYC4VqO+Qn39+yw@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261221_040222_429832_2EA660F8 
X-CRM114-Status: GOOD (  24.88  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 1:53=E2=80=AFPM James Clark <james.clark@linaro.org=
> wrote:
>
>
>
> On 18/12/2026 10:46, Leo Yan wrote:
> > On Wed, Dec 16, 2026 at 10:26:38AM +0000, James Clark wrote:
> >
> > [...]
> >
> >>>> For v2 I can add an opt-in format bit that leaves FZP clear. Asking =
for
> >>>> it together with kernel branches would fail at event init, since the
> >>>> handler's own branches would then be recorded. An event with the bit
> >>>> would not be scheduled together with branch events without it, the s=
ame
> >>>> way as differing LBR filters on Intel, and a group mixing the two
> >>>> would be rejected at open. Without the bit nothing changes. Does tha=
t
> >>>> sound right?
> >>>
> >>> My take is this patch effectively reduces the rejected samples for us=
er
> >>
> >> Only for this specific use case though.
> >>
> >>> only recording. When both user and kernel branches are recorded on th=
e
> >>> same CPU, this patch keeps FZP set as it is today. Would it be a
> >>> reasonable trade-off to avoid adding a new ABI?
> >>>
> >>> Another reason is that CPUs with FEAT_EBEP could mitigate skid on CPU=
s
> >>> that support it, potentially reducing the mismatch cases.
> >>>
> >>
> >> It's hard to tell. I'm 50/50 whether it makes sense to make this chang=
e or
> >> add a new flag.
> >
> > The PMU driver leaves PMCR_EL0.FZO clear, so counting can continue
>
> Yep clearing FZP makes BRBE consistent with the PMU counters, so I'm
> also leaning towards V1 of the patch now.
>
> > after overflow. When BRBE records only userspace branches on a CPU,
> > the kernel is a prohibited region for BRBE. With both FZO and FZP
> > clear, user-only counting and branch recording can continue up to
> > IRQ entry from EL0, consistent with the sampled IP and FP callchain.
> >
> > I'd also consider whether llvm-profgen could safely recover rejected
> > samples by checking callers. We'd need similar support for kernel
> > profiling anyway, and it might help us avoid adding a new ABI.
> >
> > I lean to this patch, but I'll leave the call to the maintainers.

Thanks James, Leo. I'll keep the v1 approach then, and send a v2 with
the expanded comment and the Fixes tag.

Thanks,
Puranjay

