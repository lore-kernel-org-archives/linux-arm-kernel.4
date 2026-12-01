Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7B8606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CDpR82C1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXC3M49I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=; b=CDpR82C19AbF8o
	CjQ3nKU+Ud9mbJOoZ6FR4H7OuluwSiy2Oih9pZUrGSdB4sIU+wWBCuAxDqhI/0sZVuSOW2Y5hEV8f
	TczO2Y62/4DeSHB5Knk9zMrzuM8b2SPSMk4ZVI3Ri8KWTDH/K7Uh6+aSnggiiGjZeFj7J9f/UANMJ
	C+kntwlSQheakdCTt34oJFlgpsUceNdJTnKxPAgDb5xEZ4AOFP9g3qLv27+i4AwGkEhcw8J+GKa3S
	CzKMnb1/CV+jGc6u960u0rXkFFXAN2ePJZvDYDkNKKphKMNWaLsu3dk9owovY+rMSEpPnrc2hkBgR
	J3MnvXOY6Rz91CTKhipg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLzN-00000007Z00-2xSe;
	Tue, 01 Dec 2026 11:25:37 +0000
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLyx-00000007Yw3-46Rx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 11:25:36 +0000
Received: by mail-yx1-xb12c.google.com with SMTP id 956f58d0204a3-67da7d18f2fso13130851d50.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 03:25:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796124310; cv=none;
        d=google.com; s=arc-20260327;
        b=iLcVkw/1DbvYpOdyRCXt2GNXTSl1nMrdAXh4uf9F0qvyuNdwd/IvHcuY0iIgFARbbu
         zhaWXoq+BCOY5fxDfzmKwlurBfolWdxGHuNe3JKvhl+4AkoSw0fBs8vNl+2elvLZRyNS
         iLBAsG52sTUHqi9vEl0qOiEJ+XWwFexK7p4otwHhDeyiayOQDItGC5ndf8htT/P5b19E
         faAX82C51wGcKSfxy9wJQEZ8wF8BHN+C+pjQJ/XDBlhAob9WVSYZFS5A8Pc53lUMXf+r
         pByIx1z2wxEESxwbJPTicVKLMExnb+hcTTMuuUaPnBgve3qCBbXb7FhQRDkw4M+ga5B8
         t1jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
        fh=X8UYf+xgF8p5xtWoc8ZA3t5zVRCEDLn7lW3ZADKgmSw=;
        b=fMO8+lxfQmGk+ZkgHIlOMMFxo3GBnzKqYrIBomov6VgoI3zQlW7Y512VEUMcy1QWvz
         psqgloU0AI9kIznfFJ+LPwN1lz0LN7IUEJOGA6VqrRQUZ3e+MnlDDzqL5JhKucxLMyk2
         LVcATTgNPJO+IkkP4nFOy7qgEnni9z1lscj7O9JwKcGlYDfAWlzRKMP2FwqBwacA7vxo
         vVUC6WV1Cwq4keLiwBAp8XqyJaWQTYClfR1aOEh5JgYLSKc+OTuIRYdtH9dPO3Vjxpin
         sLPloITyIuKpDA5eYqkEZCYpN4uEwHmk+2SSLgssN1UrHtvR0aCiPEMFjuUrq893tzqp
         Rm1A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124310; x=1796729110; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
        b=lXC3M49IqLrZT5WPEBgKdGV6akEO259npy7tAWvO9ALgNOStd0k6FbpOQQkHxiXAT6
         aeR7WPFDHXxoIMiBAiTGOfBEgFeXA9Jyo9D3TRStIost9VXDRzqKQWU+rBqhbBV2yu/Z
         6+wT6iau9H2TY5ca+mxzPe/AiL2juEPk9VsPT+Js7GA3PBWs45P1+FE28FitJyocDUBY
         gn2paIyKoF6s/enPENGueaqjvUpky74xh/NKJ8a2zRmrhlnKr7z8uw7vziDUcP3Z+syF
         51T8rVtWOD5048sBnop4l+owRKDYYWuSg9o2nlGgyOMSbx+X66PAwu9ZObXS/GyXy+fe
         i0IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124310; x=1796729110;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
        b=EBDq54uDXjQIYnPwBVEP0yowCjTvEwBy+7iWR2JMEoN3o4NV1nA2noNryFEiqTdyXi
         SUHYEsy7Mg3roYgaquA4y1z35jLdsMjZfBnWOdws5iw/2S+pcBkPl6clz9PfoMVXwkdd
         DYXnS1KRLOraPcOUTSdoDw7lXY1dwXQ2j7szFolw3JLEJsMjPbOrV+CeEvBIIrtKqv0D
         VPf/3EmV6ctT/qcWmdO2d1Qnq/TMDayz2UOZNvtkk0RduV8ZzD0d99u4nw+5TZoDZAOF
         2hN0eSRqodcD+Cgh4E2MttgdpdI+aF+2HGZBkWgL4x1UKl2W5yTbZ6C7l8bzAl1h1Nh5
         KBnQ==
X-Forwarded-Encrypted: i=1; AL+hErGNoesoeDKhc2d8p9tFOaU2NsFqAbuO8NlzQGXOjBU+Il+c8Dgc2nw8QLyVYTpoZ7S1di7NCY5XASijL+v74Rdy@lists.infradead.org
X-Gm-Message-State: APuU4Z91l4Em8IpomrZeGGaXQ5GQFXlYsDHhneh6mTiwRAaS2jtgbSnE
	CQ7LV2NMxiX0MtXrcPlGWtQzM6n4tGkfvMl9DvPU7y8uM78NBv5AzhLNEzQuccGoroxj+5qTsbf
	QI2oDFbNh4AEpA0gI1AMA4RBVvFToXew=
X-Gm-Gg: AZFdTZeOef5xXU332/JOBEHmQXfEqj2RH6R3XNV+M/bhbYYPX7CJmH4isWTXczpetLv
	pSKe6LKZood+E7e/GMaUxVnHLzXvA2dbNdU+iyD5HPDe5W1EUW4AxUXumqMuB4E3Yz01q4nOoNK
	gZR+bJXwoC51CzGesDJqLwBIOtD95KFVG6G4bZ8mXWnGRzfhjsWN3qBGC9BOxnk8rsvqhlPE4/X
	/zhE8P/0SbK5DVxnsY6TZPVKLmKknsWhUcsAVLesIt2FmfttwvNC2x3Ok2VMz6BQgNdw51Z4IGI
	Bz3C2RhHLDEA384UwiQAporczzDGrl6ujm2qCuPQEsSTzgZweIGDywz/sJY6IycbEDuwNbBOR4F
	QJ6X5Kpz7bplioRPBIk+v+60xa3I3T2cnPlffrVUCTSQzJT1Edpjy52AowEU8Hf1/3OkQ
X-Received: by 2002:a05:690e:d86:b0:67d:a565:a57f with SMTP id
 956f58d0204a3-67dec2bc8b0mr14227070d50.6.1796124309668; Tue, 01 Dec 2026
 03:25:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAGn_itz0tqcGeSwLE_4QnH1WcgPwXACzjucSG774j9p+tpZ0mA@mail.gmail.com>
 <20261130204048.GA368348@bhelgaas> <CAGn_itwO87x6L-eQ_9v-1PvXmf9ncQTOB1BJApNqdD1SMJ08pQ@mail.gmail.com>
In-Reply-To: <CAGn_itwO87x6L-eQ_9v-1PvXmf9ncQTOB1BJApNqdD1SMJ08pQ@mail.gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Tue, 1 Dec 2026 12:24:58 +0100
X-Gm-Features: Aa3M54r3IRX50FyYHpMyYJTcqSR14EzI3w4tzhP3ENPqaqgoBuW9a12fR17XuIs
Message-ID: <CAGn_itwuYHvbM3WsrEnams8jpkHwnPveBbrDLYguKA1MKSi68A@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261201_032512_063456_C9F6AED5 
X-CRM114-Status: GOOD (  26.97  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 9:46=E2=80=AFPM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> On Mon, Nov 30, 2026 at 9:40=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org=
> wrote:
> >
> > [+cc Jonathan for wpcm_fiu_probe()]
> >
> > On Mon, Nov 30, 2026 at 09:34:00PM +0100, Anton Protopopov wrote:
> > > On Mon, Nov 30, 2026 at 8:59=E2=80=AFPM Bjorn Helgaas <helgaas@kernel=
.org> wrote:
> > > >
> > > > [+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]
> > > >
> > > > On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> > > > > The syscon_regmap_lookup_by_phandle_optional() function returns N=
ULL
> > > > > only when the property is missing (-ENODEV). On other errors it r=
eturns
> > > > > an error pointer. The j721e_pcie_ctrl_init() function checks only=
 for
> > > > > NULL and passes an error pointer to j721e_enable_acspcie_refclk()=
,
> > > > > which uses it as a regmap. Propagate the error instead.
> > > >
> > > > "Properly" in the subject is a noise word that takes up space witho=
ut
> > > > adding much value.
> > >
> > > Yes, thanks, not needed.
> > >
> > > > IIUC this avoids issues like a kernel oops when using an error poin=
ter
> > > > (-EINVAL, etc) as a regmap pointer.
> > >
> > > I will add this to the commit description.
> > >
> > > > There are only five callers of syscon_regmap_lookup_by_phandle_opti=
onal()
> > > > in the tree.  wpcm_fiu_probe() looks right
> > >
> > > Actually, I think it also stores an error and later dereferences it i=
n
> > > similar way. Probably should be something like
> > >
> > > fiu->shm_regmap =3D
> > > syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm")=
;
> > > +          if (IS_ERR(fiu->shm_regmap))
> > > +                  return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap)=
,
> > > +                                       "Failed to look up the SHM sy=
scon\n");
> >
> > Yeah, you're right.  wpcm_fiu at least checks fiu->shm_regmap for NULL
> > before using it, but obviously the error pointers are non-NULL, so
> > checking for NULL isn't enough.
> >
> > > > and you're fixing this one.
> > > >
> > > > The other three are in drivers/pinctrl/pinctrl-rockchip.c, which lo=
oks
> > > > kind of suspicious, or at least too complicated to verify at a glan=
ce.
> > >
> > > Yes, 2 of 3 look buggy. Should I send fixes for all of them?
> >
> > Somebody should :)
>
> Ok, I will send (tomorrow). Thanks for brief replies!

Sent. This patch grew into two patches (the second is not related, but
fixes the same functions and sashiko was blaming my patch on this
pre-existing bug).

> [...]

