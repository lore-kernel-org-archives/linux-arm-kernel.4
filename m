Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1E5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 20:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y2gfyPKS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cmo6ZlmM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=; b=y2gfyPKSN1r6MA
	8NyFUu6S2pj5WpMda9vflE3bujsNpfPE5JrFnQf9ulkgVnpn83PWmGEKjVCyGd+TpqQYY6dHZeaNO
	j9ZJ1/QJjWE8ujjk/GAMpz+YKhUocX0anC9ISGs5SwH6f4sEQhTkpj20oy5JO/WRxTox19Kn29UGA
	pKKfsDgahyXWQ+2SFlWxpoed8jhu/s49t1HHsqzYspWMbEDaVnGS2GQZlV14zlWGIaJcjKftaShlP
	0ZfGW4Khgi9UuzQmmNwdoyZsRLD1jXayG8kVk/+C1x2IzKHtJYlleUoM4quQnE3hvHLQ+Rf7AIMdX
	5MeAxY1SkKCKE94QEY8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8H7-00000005pNz-1t9M;
	Mon, 30 Nov 2026 20:47:01 +0000
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8H3-00000005pNM-3aGu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 20:47:00 +0000
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b315dd057bso67635567b3.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 12:46:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796071616; cv=none;
        d=google.com; s=arc-20260327;
        b=S4eujhNiIgtWxOpV+/j1GE/7ZiyEJ7/hBJuMIPHOtDx1HZPtvJYka/hTZnB1JSvTpH
         EbrQMwjwJ8fZVq4GpUwfS6L4SbxHvaOVTM7ivK+QHojB08rLbxqEyWmPrVs+AP4g27x2
         WIXKJrdnOl9RL8BJWszoL7uw9IcPlCaKHsV/dMKYodzqYVj2y1LlxIEqvNoSI/QRkTr7
         ye+NQl//vNCp/YM4NcKJ4tmN/cgLVxGkYe3aF12fTNPpPpZ3wZErfeUdET89MK54VkSm
         B/cKSryD4QemHgDKX0kM/bq4+hDyqmZdQbtblm8nulAFmVxlWGLGVqH03jCoqQGQtsgm
         KM7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
        fh=Kgve0bV7hrOdhOiqz3g5TlkKwWZbk+yzbJuXddaqOJg=;
        b=fvnlSxIQ55zUhdiywLqJIE4SfhOZzN253m7T6/EZOJvJPXqGDh2PJj9mYrR7WOSThD
         tLcitFm7HZvBJz0UOTH3RJ8P+lFBSCOQ6JI5dt1KEjSKgcVguWbxnTEgqfh+N02F+nqS
         +PqTW4ih6lM09Ika/KBTxOAE2X0LXf6MzbVn707koPrDHcTx208WqMUujhkvHaF3UIfB
         UFT59SU5qtavPZxAbL8Z4PxYe4CBxntvN4Orl16WA4bBXoehtQifcAeaBckD0Ve/cER0
         VrOlHZ2UGyIpuRdYcPAwSw59t/6cMht8jCcgb7RROd5c9dNtNtruu8187PV/NaAgo+9p
         /M5g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796071616; x=1796676416; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
        b=Cmo6ZlmMJfCUxycpObbpqIDfJU3rzRPmN9OrAb5q7N/v08+xud20sjpvL6igBD0Xbb
         apOk7Ts2n8yXyz7R6RsqYkqkUGipdPg/7187DP0dZz55qWc5TXhXVMvcg8e3BZXtt3NZ
         BneuIm0D0yYXZ+jUsllXz1ZTU1Rsm9+7HMABecHZJZV6jW8M7x566lEW74QMt8/lvdom
         xkiXknMabsbwBFk0qN+MkjUN0bjPExh84ULdsNrmAwJi9IWUBtfJUsSlYwNY15cdCOYP
         yNzvdENrm3vId362sY9QiRFHGQ6n5Sjt/0Ad0KzMQZo2PWGMqSzXknpdGxGVJfX2VTZM
         BxrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071616; x=1796676416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
        b=SQkbO4xUOgJJv2jo+w4Ey0+7xaEf07HzREYS9TgGVBZ7IEZZZY4vRLoqWyS0bxAGKz
         PR9VmTVbUbtLMntv6ikDRfv+UlKe5BaBmxsqTmZFUaE2SP4XlIGypdGBcY2Wjijfdr7B
         S7rAkednaWpjMZOXGl0bFkWy9CBtN6be/+qAC+KWlCwbHBLL7EXYuB+azt/JgK17TBIj
         uU1TRwQf1YV44efEfu+aZsbCujO5Xo3PKrrLT4e4mq70tBNqhiPjGEytKmgvo1pZIyu4
         nJjfqtDF3mjionj/tb0wmpGLqMAKeM/nokURxkSdb68yKzcqbVYOBNbKXRjArP47CVX+
         bXVg==
X-Forwarded-Encrypted: i=1; AL+hErEjRtoRnlB1pZuDwnqO++umFjLd57c3wCFKfqoLmq8n6EO7EqpbSXx5RoivyZCh2wdSxvXDl8hP1XYIAsQh4wyE@lists.infradead.org
X-Gm-Message-State: APuU4Z+sGghRV8GGLgIghUd1U7VrluzH3EVPIaXPlj0BIa6wXI9zBIiK
	EMDRqfDnYwuEA+bON6oXi4ljVvssWnVeH1I4SUFotJ7E+RgT+ryhf+u7sJndV3vo3CBTEGiluxl
	aVJ4gblBwMwZ8DRGmO17M95AAI5DdQVo=
X-Gm-Gg: AZFdTZc/yEwUD1GzNiPzGlQFi79zu3jD/seCkSNGPNVEIvLCbxv2c0Q2wUpoRD+Pa5+
	KxchcU0zBI5YrAtT1ndIeMGXGjM5CBF5tVOUVPNP9S0AdDUyizJ5++hOn9pWuzp2tB8FdhQjb1X
	U0hJiskZaEKjOlyKBiVbB+s1AnsPPXa1QTKcweH4OcWk24GGP2t3KIMv+Qp+oqXoALMKGC+iQfd
	A3PuFznlt63y8ZFhNSwpEthPDohipE0AD/BuE5mKVfNWZJvegx2UUPiYgxm0Z+mz9smWQJX85Y3
	f0yzm0lvJWBQL3ef/oTrCPdUFd7pRZnTJqbAI4qucBIaLzJ/rPPNIXqaYC422qMjHXvhOUaGykh
	phS42hyz5vm776oau3FjsQ6Dn8bx01MiBTBjybfz9WOkAtZEEOpIscVBFcLoy5dUW+/JO7BQayg
	H0kREuU+9dfggS
X-Received: by 2002:a05:690e:134b:b0:67d:a6b9:dff with SMTP id
 956f58d0204a3-67df43faa4bmr17312138d50.43.1796071616380; Mon, 30 Nov 2026
 12:46:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAGn_itz0tqcGeSwLE_4QnH1WcgPwXACzjucSG774j9p+tpZ0mA@mail.gmail.com>
 <20261130204048.GA368348@bhelgaas>
In-Reply-To: <20261130204048.GA368348@bhelgaas>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 21:46:45 +0100
X-Gm-Features: Aa3M54quOGZJ4pTcZEy_93GT1JprsJ5PFTwyhNEdnEyKsursgFioMXnmYUBnC9c
Message-ID: <CAGn_itwO87x6L-eQ_9v-1PvXmf9ncQTOB1BJApNqdD1SMJ08pQ@mail.gmail.com>
Subject: Re: [PATCH] PCI: j721e: Properly check the error of a syscon lookup
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Rob Herring <robh@kernel.org>, Aksh Garg <a-garg7@ti.com>, linux-pci@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Simon Glass <sjg@chromium.org>, 
	Ye Zhang <ye.zhang@rock-chips.com>, =?UTF-8?Q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_124658_854052_85280FC3 
X-CRM114-Status: GOOD (  34.32  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 9:40=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org> =
wrote:
>
> [+cc Jonathan for wpcm_fiu_probe()]
>
> On Mon, Nov 30, 2026 at 09:34:00PM +0100, Anton Protopopov wrote:
> > On Mon, Nov 30, 2026 at 8:59=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.o=
rg> wrote:
> > >
> > > [+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]
> > >
> > > On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> > > > The syscon_regmap_lookup_by_phandle_optional() function returns NUL=
L
> > > > only when the property is missing (-ENODEV). On other errors it ret=
urns
> > > > an error pointer. The j721e_pcie_ctrl_init() function checks only f=
or
> > > > NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
> > > > which uses it as a regmap. Propagate the error instead.
> > >
> > > "Properly" in the subject is a noise word that takes up space without
> > > adding much value.
> >
> > Yes, thanks, not needed.
> >
> > > IIUC this avoids issues like a kernel oops when using an error pointe=
r
> > > (-EINVAL, etc) as a regmap pointer.
> >
> > I will add this to the commit description.
> >
> > > There are only five callers of syscon_regmap_lookup_by_phandle_option=
al()
> > > in the tree.  wpcm_fiu_probe() looks right
> >
> > Actually, I think it also stores an error and later dereferences it in
> > similar way. Probably should be something like
> >
> > fiu->shm_regmap =3D
> > syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm");
> > +          if (IS_ERR(fiu->shm_regmap))
> > +                  return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap),
> > +                                       "Failed to look up the SHM sysc=
on\n");
>
> Yeah, you're right.  wpcm_fiu at least checks fiu->shm_regmap for NULL
> before using it, but obviously the error pointers are non-NULL, so
> checking for NULL isn't enough.
>
> > > and you're fixing this one.
> > >
> > > The other three are in drivers/pinctrl/pinctrl-rockchip.c, which look=
s
> > > kind of suspicious, or at least too complicated to verify at a glance=
.
> >
> > Yes, 2 of 3 look buggy. Should I send fixes for all of them?
>
> Somebody should :)

Ok, I will send (tomorrow). Thanks for brief replies!

>
> > > These were added by:
> > >
> > >   63113d4fce6c ("pinctrl: rockchip: Add RV1106 pinctrl support")
> > >   dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
> > >
> > > > Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,sysc=
on-acspcie-proxy-ctrl" exists")
> > > > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > > > ---
> > > >
> > > > (Accidentally bumped into this while working on BPF stuff.)
> > > >
> > > >  drivers/pci/controller/cadence/pci-j721e.c | 2 ++
> > > >  1 file changed, 2 insertions(+)
> > > >
> > > > diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/p=
ci/controller/cadence/pci-j721e.c
> > > > index 822602836b12..fdae51e368e0 100644
> > > > --- a/drivers/pci/controller/cadence/pci-j721e.c
> > > > +++ b/drivers/pci/controller/cadence/pci-j721e.c
> > > > @@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pc=
ie *pcie)
> > > >                                               "ti,syscon-acspcie-pr=
oxy-ctrl");
> > > >       if (!syscon)
> > > >               return 0;
> > > > +     if (IS_ERR(syscon))
> > > > +             return PTR_ERR(syscon);
> > > >
> > > >       return j721e_enable_acspcie_refclk(pcie, syscon);
> > > >  }

