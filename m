Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60AB606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2r3dva+G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWE28ibx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=; b=2r3dva+G7rC0OE
	IxumJB+W0sNVEdbKJ7xUdYaKa7PBcIBygkwh4ez7zmt+YzoEg0qSOqLqq3NpjZ6oULsmqf1aeDJM6
	EucdYWRZym5crhxXToPHWh8resgm5I6SVHkIfbAnEpis22/WKPibp4X/PD0smqncdwQoehsDssBY4
	GWplKiE3ue2+0KNZjm50qY6f3Q/L0OGf4twTgTtu/SCgwgVvQNA3IOwoe8zWn+h1tKL1B8R6vyo3a
	qHyxRhaaNcK8ZhfL9vsEfuhKumWbp1MnMSC8bbMLpnYEUJ3VaVMybBxUtKzPAnOabrCrT68BDMtky
	+IqF8XGzxg9+oDM4vwQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc26y-000000014dw-2bAO;
	Fri, 11 Dec 2026 15:00:40 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc26v-000000014cC-1y0x
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:00:38 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f0213202fdso6256735ad.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:00:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001237; cv=none;
        d=google.com; s=arc-20260327;
        b=Q5k77R4ckBgeskCAbxGSVCtBBG0bkd7oC+cTekjNBzIt3VWJhTS5/49ICpviLAdRjw
         bawnEQ/9yM4KRQpmu0pdl4f711kw3M8AOQIL/RMiqg9IHXa/0l3H2Hzkgv0/up+Nr3rf
         katd0x0GnMnPeld84PA8vX9O68ymRYnA9O9Yc7ywta4OvqHtvvMm4hS33214vRp1KIrW
         672ftT/WoONF1AoGnaLhqCGVFkh2uVgmYFw+gUEaowNI3Osw9wKSzn0MjGGgyAPMgFjH
         p4/LFyH7bXgmzrMz3mEBExjQyxBWDb0qBYZ8of5htGANmP2zGqjO8TK9hlZihl7ktsU/
         9q1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        fh=R2GIYpD4Y2WVUqPkkc1Pt6zgPvIGC964ZD1OFy/bHHc=;
        b=WyIYvxPipILPv/XUutgQhOvstDDcdkQAZZV06oWMA25vAD4bDxkNhTo9boqIfugg/L
         2tfgPD2KT94mqYLReckrAFNN4gBLr7T3SjjDdjDSLqVR+4AC9UvR35x/oR5SenZJAxAL
         A8c93wyM7nZTNfSVJrLx7guNCS6C3tuHzX6JeuXHpmmZABzLM2tBqdKGUnuUOHmGd5lx
         vFf/xJb/x1jjS2DnaGOiYbAJ1srUDaYeSDZl6tjFH5FtVS4Oa0KyKD8G9N3t2xHJ0Xzm
         LASW9zbuo5ejOrroedSo11ceEeihjFxXETdlANHIRD5uqhDGrc2f58xRRorLFroM4kYl
         umDw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001237; x=1797606037; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        b=NWE28ibx7V7pMnNoqiWkIQpYxUKAmmOoJn1J12dYuoDhSEX+EqJ0NxZRCn+6MA1UAj
         0XA0ZlSCaICq1pBDaFJYDnX8DN+5it0NU5WUGNM4WMC1Y8ULKN1CdVlUccthFyfIkIib
         QcmYKxhu06XY1i6tZXnJGMpJ0t4SN8WJDaooiCAm8D0PGe4SAGt2iTfCt4ahuFerDbCq
         BsRbiLznmh0/wp5jEoHxsvlzcgM0lO5g9Npv2fsDl1gwQYE/OkfpxDWm7kt86RYz3p3h
         SexX8DmUR1zusYNArv6+PM4IP5bnRIx4VnJ+uOoggc6EVFse0yEyKB4i8XRt0uP5aXYV
         qdjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001237; x=1797606037;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        b=bixv1zvgIWkVoA2O5tclCvxxvimJzmC5/F9knpX3lysBlgiQYcI92J7aRSrPaeLzfh
         +z9Zx8/hHYReRokq9oWsLimcF+WZoM3nJXuVfwuOikf96kXWj+dsyAyJojT+hU/Baip5
         htvYpC0/SQ/I0S6r3ciKkblQnKnUIfcyOscgUq/MK8ekb++rTiWB77sk407zZU2BkA15
         ohymSK9JrtAnDaRm412AMSBF3JHsbxqvuRf9hUfUnOC6vUrf+He5hi9P7CLjw9b68BNm
         WZxuzX9aHFoaQ7OE6Hi4sUeS4ruYhwJS0Dy7lGMnAT9hR1pjVPqOP63bhITNCVPAwoVt
         UwUQ==
X-Forwarded-Encrypted: i=1; AL+hErGG+/dzMkYAm6C/LhfJ7u+dM3TlBq4UHHXyH0HBMyf4cq3fTAeCvx3tDueFsFLgO+wc+jYdTM907mIa3c7nEKv8@lists.infradead.org
X-Gm-Message-State: AB4q+uHsXwiByJZT3u7MfpDuQeAd1jS6Knerkw6v91e4Y5o2jEuO+cuu
	Y3hcjAgjJtmvKyRxAtzqDfH42BhlkFDxNADPjU6zsM6DuckIuvFoyPJPDf1V3UNV3E/cJMUwWDn
	sqTRuw/JKe5S/csL038jRHog9VhxuUkU=
X-Gm-Gg: AZFdTZcqWhvAUTcKJOMJ5kND2EFFxYMwW3zDxS/H2zvvgDM1VtaBI5Az6jSAwTWyEMb
	OLHXcjtuHeln+nduObNvilDWUy16HBcGgXCvP0Q73mIbfDyDN5RhytJIpUYEOE5jtKTSnCd+8+v
	++jPvgdIc9jiA1i0jDJBe/qJLUm8iytDWsgQlzb4fhAvhBmf93037ZfRaZkjw6PBL90TnZ8QN41
	JsKbij9LFN7N6MnoCEKqMxyf+XpBRz6OPGY+uKQIiV6tWhNEvO0BupxYMjbzBA4bDKGQSkqvBOW
	soy5XaJxfQ8na1WnW1Tqa5zH4RkkxFEZzzSao0WGvQUXdnr3B1L/MSCTx3R18XzwyA/FOwK56Lk
	qkE9+td+DE0m4fOKOfmLkJ6CpsuqE2EnQg6939hvqmT6aoo48CJJESGq9JLNqmSR8OmNKl1YSjC
	QENk9EytkLLFTO
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id
 d9443c01a7336-2f47b59a41amr33430595ad.4.1797001236353; Fri, 11 Dec 2026
 07:00:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
 <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
In-Reply-To: <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Fri, 11 Dec 2026 15:00:26 +0000
X-Gm-Features: Aa3M54qDVwpvd2aI_FGf3sqMFvgVwRFqIFo64t6d5RKl9c2VUfEniEPkBsndBtY
Message-ID: <CAAxh=ju7vNgcDOCcNF6fr0bOUyy8TFfuEcH8-qKm3MBzJVerEg@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_070037_517425_E39F537F 
X-CRM114-Status: GOOD (  16.79  )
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

On Fri, Dec 11, 2026 at 2:05 PM Linus Walleij <linusw@kernel.org> wrote:
> BTW I queued patch 3/3 with the DTS fix as well, I suppose this is what
> you want

Yes, thanks.

Pablo

On Fri, Dec 11, 2026 at 1:05=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Dec 11, 2026 at 2:03=E2=80=AFPM Linus Walleij <linusw@kernel.org>=
 wrote:
> > On Thu, Dec 10, 2026 at 7:26=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.c=
om> wrote:
> >
> > > The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> > > PortA. The A523 got a DT interrupt for its unimplemented PA bank to w=
ork
> > > around that, the A733 would need the same, and on both PK is written
> > > past the end of irq_array.
> > >
> > > Number the IRQ banks from the first one that has IRQs, map them to th=
e
> > > hardware with irq_bank_map on the A523 and A733, and drop the PA
> > > interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB=
,
> > > PD, PF and PG) then needs no made-up interrupt.
> > >
> > > v5 RESEND:
> > > - rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no long=
er
> > >   carry the V861 context
> > > - add Chen-Yu's ack on 3/3
> >
> > This v5 version applied for fixes!
>
> BTW I queued patch 3/3 with the DTS fix as well, I suppose this is what
> you want and means less trouble for anyone as well as long as there
> are no conflicts.
>
> Yours,
> Linus Walleij

