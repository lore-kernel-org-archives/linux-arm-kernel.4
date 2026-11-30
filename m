Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A843606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 20:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QOiSwyzr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3WNbJ3Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=; b=QOiSwyzrFcQr0J
	3cThJt6bAeEqZOuzDT8ke2C+OHQEPDMYRdg5uWc8Uj3CvjHZ0REc2YxcbYPS8LJf+2Nqdkgs7JoxB
	fQ84H8AT/vhVIkP7bluoo3u/RnipNldPiJe/ZKryGFidCmHKK7IzJJ4aVx2BEHELZcq1BSs/4cDY/
	VcjCcFi/eFBF8/9BhcYkjDS3yDauPfszOLO9uE0C9mt7XpeTTz6bO/5pOpwqIOmSX+Z7II365/xSp
	JHsa6WnT/NAARiPdk50figz3ENcRfrdvgud2VlXzKrQuizBU3fKlNgcyvGiGvbVFzy/6D0XyC4uwc
	5bpSZiod1ke8hEU7l2kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY850-00000005oB8-39yJ;
	Mon, 30 Nov 2026 20:34:30 +0000
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY84n-00000005o88-0KMg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 20:34:19 +0000
Received: by mail-yx1-xb134.google.com with SMTP id 956f58d0204a3-67df3b1ca06so12293830d50.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 12:34:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796070856; cv=none;
        d=google.com; s=arc-20260327;
        b=rMZ9QCV2UHwIs5kkABkTnzWAfwkhYM+8B1ZeOZq4nYt3U0D4J+YCRE7V5vvRNToFwY
         yO1z7SNwYWYMfBo5AVvqAymP+R/2V19RtGsKQ8r/YywX6ejxyOvka8OBvf6vffHXmmfD
         OTM6FW+yH0zvN+DGJg0gCM0kneJKV64U3r+L2NvdzYqjqs4fechmvBUsN1T6KJ4dtTJk
         pP5lkdwxSDgbQJuB1HGGSmDNys5Q559YMv+fWnfDKZMZEXzZaXHiZZWhDDhpFUkTl/d3
         WdvJm5fVDrDDpi73Kpw72m9FU245/RpW36DVhHIbQyNcwaP16ExCWlsJkboJ3pD6mQTT
         08iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
        fh=pjrbIlUFOs2QzV4j4rd+1aYbWev4qmTbkj3xa/Xs9r8=;
        b=J3poQEucc3AxnyVy8ghwgDzHBxTuUpiwWVsNOSYHTEb5+9PAye0m8eEFq8nvvqMxWw
         FkcX66QGC61WiCWzuDzUyobIQeXipQYekt0qpyMt1OUIqDug6qom8kpY0xrRtA6gQo+X
         RplSQJCjikO2bACfJVGvHKdTtFOburI+fNDOp8wYGYRLu4XtUVk9PNkB5KMHzuCbJyWB
         144UopyI3dJe3mOX8j1ehPClDllNbyqZtVaa0jiAbix52o5UAy1/86rvCzYZzylrSd47
         aJJrJKX78chl74gzlLElUTpEF85Hh1YLnv9ZW+Q97QoksIqt83/i4qGgHzDuKMv2At1o
         yX/Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796070856; x=1796675656; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
        b=k3WNbJ3Yrxae7OOW/C54keOX0GeweefJFKUv+UyhJqaXHfkDtMHUd2eNnuFFHXvxHw
         4wazSfxSd8l1kXRFSFCkEvdM6Wfa0PFFRaMAQBEJQPWsnMk34LhWXhxqc9pNJ8C1mDag
         2q+jz+v+Q8W4qrlS/qtONIHTSM5xjMhuKsgfJdYCNiTXZ7JmVlMxQviV9EsR7862/zRa
         Wj5+kar3WeeC+wGKTbSZXdHRwYTTtlQQ51CwRm+izA7Nbgq7fw50K51amk1LJ3kXtKLm
         /j/9toFOOuvaSAK/C8f5GRBhc6V0A+6uc79m/DZBuXGv/7h1Yrmsp6W4Lh74vZTCK89x
         /Unw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070856; x=1796675656;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
        b=tbSBKwsYGxXB+Gwdlul8cnDZSAABABZbk8z0rhm4F2XRX+c2/Woar+IFNF2sHTvjKh
         wRxZfGSpVTRFIRTUJFf2ZgMHr24JH8+YD/acw20+jZ2z1xT3VMJGt6MR/DJOr90CGmNP
         75I7rUES/8EzOJsheO3DCzHWavNSEc3Fm9NvFKSM5K7yf68USUaEuB9rIcJtMYnaMUFk
         0rEXCX4g0yQF1YqLva6QR3o1eqx6kJIaet0+dWb69xPs4MjFoLMbv2B/CY+HVAPZQwAv
         A6kMT+h8wXtZ+dxCyYVLYnYbxbo92QQySn6J65j+zHV4tRseMXF//Zn4+OUHz2GFTXpo
         gCNQ==
X-Forwarded-Encrypted: i=1; AL+hErGAd8HRx/dYHD5iyBKXFXz7q1mFIWXUOjj9cKI34K111IhMuhLXTOvo49dmdSzG/mLMeUgCV7kIBkJ1+k1HU2xa@lists.infradead.org
X-Gm-Message-State: APuU4Z8IrEYNFttEXfdjMLEw15iNhjg7AsADjDVmf0vw20pP4W4WpgeD
	AbNqoYS0ZSJ6fEPBfYtb+MAfqDCdTrvS8stIwgK/+QG6HVqlTHRTv6wO6WR9hHSJxyx/6Do9dwt
	lHCTbzXkNMwCZJjNcfdhQdP8f8SSbw/Y=
X-Gm-Gg: AZFdTZdDPAnUAysFACy6zyEb++dIeJ0/BvhVdkDaYWukkXZK9NibheCtdcFN26LPHGL
	NGZqD5rEVY8Dvvw9Cy2REWkC6r2bJpP0RhugXwaytZlzXFUdz/Y0bN2idUPsa7L+KQVHM37MDt1
	gWRVud9UwUTmSMWlI56c9LpCjPFm5mCp/LQgS7E7Qbbigy5xo7xH3pdzizvl2vsARRwCkKip831
	QoKvUqhfwIGf+TIR4E46dofYOHif+b5XUFHrVC6rI257AzLncTYYQ2Itxo8OC74n/esnN+JLLlY
	7fMdJu3tiv54+pXGa2bJkysbdBrWqwzw1Mt7M5XG2mGj5j0EK56WLs82yodH77LENBo+zVH69vr
	7BW5aWMQhMxCEWpB8DGlw5j50qWU0skFN3QfoE9YdjiQhYV8lb6vjVJP4Dk1kEr4p6Fs=
X-Received: by 2002:a05:690e:4511:20b0:671:26c4:3ac6 with SMTP id
 956f58d0204a3-67df43fbb7fmr10043610d50.37.1796070855473; Mon, 30 Nov 2026
 12:34:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127101915.1348807-1-a.s.protopopov@gmail.com> <20261130195911.GA249424@bhelgaas>
In-Reply-To: <20261130195911.GA249424@bhelgaas>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 21:34:00 +0100
X-Gm-Features: Aa3M54oRN6C0kjcWE1hHFLcYho2QDWANRvgyKxHbUdUEY51_KpbVLyyjtURDuAY
Message-ID: <CAGn_itz0tqcGeSwLE_4QnH1WcgPwXACzjucSG774j9p+tpZ0mA@mail.gmail.com>
Subject: Re: [PATCH] PCI: j721e: Properly check the error of a syscon lookup
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Rob Herring <robh@kernel.org>, Aksh Garg <a-garg7@ti.com>, linux-pci@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Simon Glass <sjg@chromium.org>, 
	Ye Zhang <ye.zhang@rock-chips.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_123418_303714_69AD1E14 
X-CRM114-Status: GOOD (  27.46  )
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

On Mon, Nov 30, 2026 at 8:59=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org> =
wrote:
>
> [+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]
>
> On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> > The syscon_regmap_lookup_by_phandle_optional() function returns NULL
> > only when the property is missing (-ENODEV). On other errors it returns
> > an error pointer. The j721e_pcie_ctrl_init() function checks only for
> > NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
> > which uses it as a regmap. Propagate the error instead.
>
> "Properly" in the subject is a noise word that takes up space without
> adding much value.

Yes, thanks, not needed.

> IIUC this avoids issues like a kernel oops when using an error pointer
> (-EINVAL, etc) as a regmap pointer.

I will add this to the commit description.

> There are only five callers of syscon_regmap_lookup_by_phandle_optional()
> in the tree.  wpcm_fiu_probe() looks right

Actually, I think it also stores an error and later dereferences it in
similar way. Probably should be something like

fiu->shm_regmap =3D
syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm");
+          if (IS_ERR(fiu->shm_regmap))
+                  return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap),
+                                       "Failed to look up the SHM syscon\n=
");

> and you're fixing this one.
>
> The other three are in drivers/pinctrl/pinctrl-rockchip.c, which looks
> kind of suspicious, or at least too complicated to verify at a glance.

Yes, 2 of 3 look buggy. Should I send fixes for all of them?

> These were added by:
>
>   63113d4fce6c ("pinctrl: rockchip: Add RV1106 pinctrl support")
>   dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
>
> > Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-a=
cspcie-proxy-ctrl" exists")
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > ---
> >
> > (Accidentally bumped into this while working on BPF stuff.)
> >
> >  drivers/pci/controller/cadence/pci-j721e.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/c=
ontroller/cadence/pci-j721e.c
> > index 822602836b12..fdae51e368e0 100644
> > --- a/drivers/pci/controller/cadence/pci-j721e.c
> > +++ b/drivers/pci/controller/cadence/pci-j721e.c
> > @@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *=
pcie)
> >                                               "ti,syscon-acspcie-proxy-=
ctrl");
> >       if (!syscon)
> >               return 0;
> > +     if (IS_ERR(syscon))
> > +             return PTR_ERR(syscon);
> >
> >       return j721e_enable_acspcie_refclk(pcie, syscon);
> >  }

