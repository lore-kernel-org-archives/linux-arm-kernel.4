Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC9F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=smeI7LhD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XiJGpl49
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=; b=smeI7LhD4K3t6e
	xxaKztRAaugpGkCYL4UxRjSKvNYJHXBTrmEfSX2SlYN+b5x1RFIrLkCUq6PTZvkMGUTsXAUeWPi1z
	b3PYVCoLPneVEr/l1cZN2znaRtVeCVQRqrPwMhs3ek8B7tYcX7hrk9Fg++YcHdZERG/qHewOdBLD4
	VNVNF3XcDW0+t/AKVDvdnUBB0Y6SUrAjyWXJ44o7sOo+0BLav9B0TZLXBwQMX7OVEZpfq4oo6mBM+
	CAPyVQYPe7QjPS1g1jIl/2eyUXaCtaZw/5T6O5Qpy/ANBtyzeL8/R97Y69VreMaEIxMryOLnihXT/
	/Qx8GfEyOvQ7W95+qBbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQTf-00000008fo4-0HWs;
	Tue, 01 Dec 2026 16:13:11 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQTc-00000008fnR-1b31
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 16:13:09 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b402824d07so7620269a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 08:13:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796141587; cv=none;
        d=google.com; s=arc-20260327;
        b=eFgoaX9yoxwBStKVpR5JZW5D+abfAcj0TFMWEXxZz2Q+pQzOtAHdbHvJd9wGcRpL6v
         Lsc1vLLXC1yyIzOsrV7pkPNtvHZ0u47Owjj0yypFQQtHZQOA5t1r85GUdS51sGaSQPL/
         4SqlC46yzrkf5SFpgD9TrdzNiAuLvHUXbPkYhGTvmN6U5oBRzziX9mYZjMzbXTOerBBn
         klHyFI2JQr0Qh4cqHX88Pk7NR6ckPnrzGKPI43hFRUXQ3tKmNodvoV6R5YsL0k1ZRuKy
         NmB2Ya5Ck066tW5MBmwRl3a9MUG+z/UxeKUsnCD09Jh+lJdpnxDx6i43yNohsu657YFZ
         HBjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        fh=Thw8aQK6zrhM2nbV90h8fOHJqeUwQ3Ygy3ccrirY7bE=;
        b=OY22KuyIDeDovpx4HFd8ONy2vtiDK4ahqOJycbjRSn7axXy+0i0UcMVl34Hgs9K3YS
         pp5BGua8kyH6IQSIj59ZXp+jXRchq0lgVeHvzpXjzeERUPv9c4hdGMWgOB1I3LjgojJU
         4xX/XcvxLi/3zzFQiwpI2lInANCQ2Lpp/JYDU9VOX67XXagfmVTyuIJVaKxLnvvZC84m
         rDKq/vAFWMMJyy6ZK0AZhEoUXoxk3yNw5JbkoSknfw+wubf7YkzBIVT+kee3R03pq16z
         thn6HBKyF6B7PZICw3gpGzpwIJG2M+/91LEenY1u1MNqeXA6j9VUxUrlNJAgnznzodKN
         wNwg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141587; x=1796746387; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        b=XiJGpl49cz9VRy6t4U853njgrZh+s+md5GrNz7hWKCe7766Fb0MAF+4zbCM96mVhNJ
         JxIl7BL30xRmEbYlzZWa4uwQbC2NHmOZs7VD0/4s5SRGA5uLPOdDv/uOrE1vnkLydfNK
         e9/y1plzM7cIp/KPEly0VisLvZ9C2jM51j42nkUxQ9Bf/P7AMVzU5gD9LOyDRkQkY768
         IDHa5WauSw8vSpTUiYEyQe9QX+UMwfWdVXKKuSxNQOR1sZaowSW0EK9eFQEknjTIgKwP
         wlAHnCS4vfCpDAabD0vpx8RresIL9Ayc42DXChedhV6XClGALsF/EpmWlTiQFpoBUexZ
         QjzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141587; x=1796746387;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        b=q6yLpJU46U/HmZUH+yfvnArsNcE4SrMiD/tyJ2p/sO3xSQ5XlNodRwuHCEgDYe0K6C
         Oi+tptrpsLHihe7PqM3v2L4mlne0t31ksvQR0Pr/hTqXS58odCEUrgSBi8YMEgi8GyC6
         aIPtmFnlX0OCW/OxvIirZb9koXUK+uQb2CX5CyMaMlaiUBTejoTWFXO+aUYCJ0fRtMxv
         DxoT6uXguV4LxuOcRCvGYkG0z4nkElDM7kvDfcoLZx54O97J9ea9MxQ5NqooHBfGoCy2
         uN7thcr6vFa2+GFYo2mtZX4bMNmLQFkrSzbLtNrCYCPm343wPt9YDDw3ddqRQMecbMTq
         6YGw==
X-Forwarded-Encrypted: i=1; AL+hErFAtURLVw+YHnUnAO/VUPmIl6mdjx/AUSLeFUaGcF0AXdLxAvi5lc0Gld/I9JWF/O8bVcVbxeFSxVr3Isw2iwF/@lists.infradead.org
X-Gm-Message-State: APuU4Z8buAJ7LkgLYLyg0YwMQ6MQlQvkXx+X+Y78kBBaMk9niOvFdw4G
	mpXOp5pCI8HRCF5fMu1z2qrcrCRiR0JuSxkUIGCDKvkQw9zE7d542fBKudS2oaRbfCRlNVibO6y
	+6MwNwX8k4NALhRoQICDc6C9l2C5MYW0=
X-Gm-Gg: AZFdTZecUbYTl/ItxZIth+ytuqqBUf/mvi5O2uq8Qp1qZyTmTBzb7EiatvffoQxWjKD
	x+vpR/NR/FcS4YCjsdc3Ty0yL5K9baFdj3OjHDjGbq7FRwAUP6KKsDahGU25KWvaDqGg89oFjoS
	NtUspV+h+V5tRiOGBMw+YIiUG1vNvxjLKF4JtIDfR2VACbMDpB+bbZf3dztpjsNggEDEuL1+xPa
	rkWIuRVLhV5KmvZgZMA/t3ybVjjByf4JVa2tSyYQ5u8xrQAF8lHqDaTOpnCoeIEfpT4EtOT+BIQ
	QaPKXGkGvVXqNZVducfZz42+/AexgnqOjTg/RYr5hTpwiPOkkKuvvqhuepF2/n2CtJ4rNa7/I00
	c4j4+dZAaqKPATiUdNB2gPasAm4s1uo02KMNQez4MQttHVvsRCqiU
X-Received: by 2002:a17:90b:2e49:b0:3a4:b0f3:6597 with SMTP id
 98e67ed59e1d1-3b41c58ae4dmr37000270a91.0.1796141586951; Tue, 01 Dec 2026
 08:13:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
 <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
 <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com> <afa809f9-d849-405e-9fd2-e017a82a374b@arm.com>
In-Reply-To: <afa809f9-d849-405e-9fd2-e017a82a374b@arm.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Tue, 1 Dec 2026 16:12:04 +0000
X-Gm-Features: Aa3M54oT3EovQpZvmtdyZrPzQ1ALDQXXvkjnnND1_4RNDXRJm-z-ODW-nCpXl94
Message-ID: <CAAxh=jsuxaUG7yx2sk66Z5cr8D_Le862tSGJG=-BcEqrgU1iRA@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Andre Przywara <andre.przywara@arm.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_081308_443742_2BB0AAEF 
X-CRM114-Status: GOOD (  20.29  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 14:42, Andre Przywara wrote:
> Pablo, can you wait for a bit with the rebase? I have some comment on
> the IRQ banking patch, I will reply there shortly.

Sure, no problem. Let me know when I'm good to go, and I'll send a v4
on top of the fixes branch.

Thanks,
Pablo

On Tue, Dec 1, 2026 at 2:43=E2=80=AFPM Andre Przywara <andre.przywara@arm.c=
om> wrote:
>
> Hi,
>
> On 12/1/26 14:25, Linus Walleij wrote:
> > On Tue, Dec 1, 2026 at 11:48=E2=80=AFAM Linus Walleij <linusw@kernel.or=
g> wrote:
> >> On Tue, Dec 1, 2026 at 11:47=E2=80=AFAM Linus Walleij <linusw@kernel.o=
rg> wrote:
> >>> On Tue, Nov 24, 2026 at 10:51=E2=80=AFPM Pablo Mazzini <pmazzini@gmai=
l.com> wrote:
> >>>
> >>>> The DT pinctrl helper numbers the IRQ banks from PA, even when PA ha=
s
> >>>> none. The A523 got a DT interrupt for its unimplemented PA bank to w=
ork
> >>>> around that, the A733 would need the same, and on both PK is written
> >>>> past the end of irq_array.
> >>>>
> >>>> Number the IRQ banks like the static drivers do, with irq_bank_map f=
or
> >>>> the A523 and A733, and drop the PA interrupt from the binding and th=
e
> >>>> A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
> >>>> made-up interrupt.
> >>>
> >>> Patches 1+2 applied for pinctrl fixes.
> >>
> >> Uh rather this goes for-next because it doesn't apply for fixes.
> >> I guess depends on stuff merged for -next.
> >
> > Andr=C3=A9 tells me these need to go into fixes so I'm awaiting a serie=
s
> > based on my "fixes" branch:
> > https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.gi=
t/log/?h=3Dfixes
>
> Ah yeah, that one irq_read_needs_mux patch trivially conflicts, I think.
>
> Pablo, can you wait for a bit with the rebase? I have some comment on
> the IRQ banking patch, I will reply there shortly.
>
> Cheers,
> Andre
>

