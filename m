Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BCE606A681
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pg1GkmfI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpeknrrB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=; b=pg1GkmfIi/T2fM
	wjBpM4MksURep6jU5nK2Gst2bP3P0x02P23sOKDuHvvfb3r0AG37SN9w85/FtDGG05OLCBqavkwa1
	7JGNPCphDvFX6/W4NqgE26rtnGGo/Aa+howYlWkzJrtrpaT5LgMazokNII/Pja8Whq+lSn9tFzIsv
	jVNABfCM82NLuIXjjOA2XVJMbyCLstM/2HPOeFCSh7j43w3Y2Ts41UbuzqTuHy0+qsYnqcvdjOb+Z
	EVVymf8HfauNgA0gBjfMsv5hlwjIxHCkU4c+mXLmTB2rBBOFMmqOy9fGbP1WHlNMXDNWHaGug1zA2
	Ub8/s+b04+G8XQchhDQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLdX-00000007Ubt-1vIt;
	Tue, 01 Dec 2026 11:03:03 +0000
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLdU-00000007UaH-20F8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 11:03:02 +0000
Received: by mail-yx1-xb135.google.com with SMTP id 956f58d0204a3-677d35fd1d2so11990365d50.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 03:02:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122978; cv=none;
        d=google.com; s=arc-20260327;
        b=krHwsxkpJsqzR/BgQTbHhv2VOZ91eohHBrQSazHoIiIpY7soYSd4q/zeFCLsoO0KzU
         qlpq9/avxjzc2b2EZLeMQ58dQdc6YhIwmVJmK98NU9GY/otYaB7L7nLnY3M7SUW4Ol2N
         9STVDbnp1XWRk+MlojGxyS+7fzqToBCuE8PMJikix77Q3Q3ZiDRUju+fwWHtAZBY3uLn
         7ZPP7xwo5S86cFQf7yeSXnAmTOdYgkg959m9fqffFL0TS1kK8HY8CjIX51h0+tpItkeQ
         nbn0rjqtmVW0olVlILPVYuabPsYFfVZTTe+jasbicfkrBXhToTuRW7wxcro5A6NXQaoa
         iSug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=;
        fh=srM4XFRrHGrbDC+AG0LD3FT9RDuTKcyjBgDqa4Y3zfA=;
        b=gX9OHG7ZSzUk0Xr3IUl16oa3fybTy0/c7N+KkKZF4CKI53FIIgNkNHyaZDvFD9Kgtx
         D3pZKrwJU6qpFI7r88odTFZ5PRcv+Zn+upqMATEZDVpoYAW3fBECH2T63TZstafxXS5n
         USKZl9dqZCckY0GIMay8oGv/1kHD0hpFkSJQ8hNRcwZwO2gs9SvYQQ0AKhuV3DiYN2hI
         HDTi1H2/tzYlVkhaTONVvrgrsriTurZGmSgy3+5VgbVoXs/oV/qn7P0DjP1h644csYCn
         wSjFWZp3VNysfIygltnCKLQL8+hXabgKHispMYLTFzym/CKzAXzZR+WGW+T0SmNryDXm
         1dAA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122978; x=1796727778; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=;
        b=SpeknrrB/bhiQnVX4VCUmlLVqjjkzkzCYQzZYr7t7uTBD1kfsRxKUzzWzWMpKu6bSO
         RZiJAXudTsema2joEWIEFGmTxhlHYf+Cx09OfjyiN928lb++aAx/iZgH38sk7FLJLVRQ
         +d28Bz2zbz8SobDxriV6cWUZ7+YGMaWFtv3B4WfifFhMjB5Q7c6dQcipsoDSVJpQsmyS
         aO/otRRQegePJRWh2Q+Ramg6IJZOwEvTWLPb+NZkiBHEDFwzZyk+MGUQTvcPJQGSfrsw
         5zPhNYx9f7HtgWRLRUrOXV4nmLa/+uqt39RAdBc3snrX0xysfWWbFMC5SwfU0QlKZizR
         027w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122978; x=1796727778;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=;
        b=Cx6JO9Ot2ibDMg8xEZ0Cr+7vKlaVp3D4m7lisqAEcDxgqdH1UE/F16jMd1hejzd1hH
         +LcwVp5NCY6VUWeJy97iquGXhAdrWXPElVQ7cMzey0QY9K+PsMnhRz0ioIUpIBxfel7E
         HiEEiO0ONHdg5AATXGUBXmGw1f6J2ObinzbQ/Qj9TTeefsPoTQo6qCz1msKdx8YwG+BG
         bv5tlm652s0JuQzLO53d3wfN16vkycJ6on/syXPwh+lDnVEDCzaHtLquK6AniQwwTonf
         AIfXsPcPEEYoQexDtaxqBh7RW02QWRXBBwayD/7c6+nbPVBEa8oktVvbbgZCVku53MK1
         xmfQ==
X-Forwarded-Encrypted: i=1; AL+hErEtq4paKP+/9R69NrHG/h6a7WGL8jzk70DJ/IFCoLoTJajdH4Mo31OD9WdBVOCPpSJW3/Fa/wB/cZ+cXkOof0Kb@lists.infradead.org
X-Gm-Message-State: APuU4Z/C9lEoI+S5kxpOqbKYGhiwO+Rx9yn4XAeNBOKmW+oNWMuLSQf3
	b6FFO5SpyUOl0zh8N7m0xyOWHIvTOj4Qd5g5L/exxtdE7+axCQ8PykEKDi5t8pk4HmlIbTkwIJD
	Z3ByCOVgTeZAaUFkJOTmqJzFUnumEQlSLziMm
X-Gm-Gg: AZFdTZcax0OTUbDn79xSJeiF0F6oTPy2iMwuqJMsG0qmaOnSl3ujrziPXcbFiJwGBz4
	SOQyrHJqbmTB1NLffAYqENKtiKi/zdlRz92DcnQMzUJ+cGnoE9pTl960piM7/uLSzuX6Fj7XTON
	u+nj7jyqk2IP4x4E58PIGJqzrCYRFK2ygjxtQjFTjQMeCT3iM1hqT2v4F2XBQ8z/m1QNnvkf8gr
	vW/yWZPpI78KE0q2UQrY0TEbAB5yA5bXUyQ2oFaMtmTe/s2YoKqWfWphdQNYHrAv4sCA21sKmGC
	X9PoOCcYxRHUsDiCZSPJ5Ll2Ukl9VXlcqkbqdg6bKr37b6BVGDIjn5frD/57oanS4D3nE8pT29O
	7ZFTpKI0AmXd4W3KkRrN/VekKYRvnD1Hp4vxo0Gf+Ub/o3EILh4/KGCzd8zx/nKADFevh5dSISc
	thO/NYONxS+p0CHsuYjwRRmTF5Wulxt4VAtseYMtuXwD0CxXa4QMpS1mxFanix0jtc7Z9/77pHH
	Gk9pQ5CCRo593q8nTkrDjterTyLsfG4k8yRu2t7L8wihXjWSZ2dS5v9+2pn0A==
X-Received: by 2002:a05:690e:47c8:10b0:67c:3a93:628d with SMTP id
 956f58d0204a3-67df442315fmr8213298d50.26.1796122977886; Tue, 01 Dec 2026
 03:02:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120165908.3204369-1-shubham.paralikar@mediatek.com>
 <CAD++jLn2znz5gRT9DENbzrnwD9ZaB6QaKAH0Zeao7Oe_uSrrJQ@mail.gmail.com> <20261201104214.GX953667@black.igk.intel.com>
In-Reply-To: <20261201104214.GX953667@black.igk.intel.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Tue, 1 Dec 2026 13:02:20 +0200
X-Gm-Features: Aa3M54rxH9-yr4vow5s0f03sKz-EcMdlpr6lbnWpUZKs-GT-7K5lK-ZANPwwmF0
Message-ID: <CAHp75VcuZwh9_VGbX5vaDDARPS+Uwuy3C79PtN9qtW2J5mTYXg@mail.gmail.com>
Subject: Re: [PATCH v4 0/1] pinctrl: mediatek: Add MT8901/MT8971 ACPI driver
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Shubham Paralikar <shubham.paralikar@mediatek.com>, 
	Andy Shevchenko <andy@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Sean Wang <sean.wang@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Arnab.Layek@mediatek.com, 
	Fred-WY.Chen@mediatek.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_030300_844621_891A9B61 
X-CRM114-Status: GOOD (  30.60  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 12:42=E2=80=AFPM Mika Westerberg
<mika.westerberg@linux.intel.com> wrote:
> On Mon, Nov 30, 2026 at 10:52:11PM +0100, Linus Walleij wrote:
> > On Fri, Nov 20, 2026 at 5:59=E2=80=AFPM Shubham Paralikar
> > <shubham.paralikar@mediatek.com> wrote:
> >
> > > MT8901 and MT8971 boot with ACPI firmware and both describe their
> > > GPIO/pinctrl controller with the same _HID, NVDA9221. The existing
> > > MediaTek Paris pinctrl drivers only probe from devicetree, so neither
> > > SoC gets pin control, GPIOs or EINT interrupts.
> > >
> > > This patch adds pinctrl-mtk-acpi, a small ACPI probe helper for Paris
> > > pin controllers, and two SoC drivers on top of it, pinctrl-mt8901 and
> > > pinctrl-mt8971. Each driver matches NVDA9221 and passes its own SoC
> > > data to the helper, which reads the "ChipId" from the controller's
> > > vendor _DSD and returns -ENODEV when the device belongs to the other
> > > SoC, so the matching driver binds.
> > >
> > > It also extends the shared Paris, common-v2 and EINT code for ACPI an=
d
> > > for these SoCs: resources mapped by index, ACPI _AEI event interrupts=
,
> > > fixed-stride pin register layouts (MT8971), skip-listed EINTs (MT8971
> > > PROCHOT), wake-event EINTs, EINT-only virtual GPIOs and bus-hold bias=
.
> > >
> > > v4 reworks the driver structure following AngeloGioacchino's review o=
f
> > > v3 and fixes the problems reported by the Sashiko AI review of v3. Th=
e
> > > full changelog is in the patch.
> > >
> > > Known issue: MT8971 suspend behaviour of EINT215 (PROCHOT, owned by
> > > firmware) is still under investigation.
> >
> > Interesting. It would be great if the ACPI experts (Andy, Mika) could
> > have a quick look at it at least.
>
> I looked at the pinctrl-mtk-acpi.c parts and one thing that stands out is
> the custom _DSD parsing. MediaTek really should be using the device
> property UUID but if that's not possible (e.g the systems are shipped out
> there already to customers) then you should add them to
> drivers/acpi/property.c::prp_guids[] table (as a separate patch) and then
> use the regular device property functions to parse it. Then you may
> possibly get rid of the pinctrl-mtk-acpi.c completely.

Thanks, Mika!
I would urge MediaTek to admit that they made a mistake with that and
they have to fix it in the next version of firmware / platform.


--=20
With Best Regards,
Andy Shevchenko

