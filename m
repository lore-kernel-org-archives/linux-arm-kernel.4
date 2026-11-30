Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44249606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 20:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DqWAIcXO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejayQMUC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RzRDyiKOB+pF/hyd8heLQW+SJtkw/CBe7cT/ZfyvgRQ=; b=DqWAIcXOf2Q6atr7bAzyTwePCt
	IBPlD7HrZN9XAjcR0HEQBMDcLOyFME3P2q/IE02fx4mpVDogMz7OqZGQoxk3GbTGOOzftJhOdEnqg
	cswyB95RbzxDdR6trurInfzqOTAkZHssiUI5Ln2lYvbYT0cw875giudAGr0aaANp3me+dJ/W1mS7p
	Ney1oEsRMhZhjqMyTHeJer/97/1khawmY3NdnJlVkV+Fb1RdbjT5L4In5dGEqcwhuOvsy8qEaFC+0
	YYTCw5zEKsIxSGC3UzabXzeP4frDWPIirKb5J3GhGiOI/wJPaQV6kajRWehkY1loFCtg5o4s55tr4
	6Zrdh74A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8Bs-00000005ozD-1f2K;
	Mon, 30 Nov 2026 20:41:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8B9-00000005ow5-0pbd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 20:40:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5250660261;
	Mon, 30 Nov 2026 20:40:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E6D1F00899;
	Mon, 30 Nov 2026 20:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796071249;
	bh=RzRDyiKOB+pF/hyd8heLQW+SJtkw/CBe7cT/ZfyvgRQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=ejayQMUC4vLKDeTqOYy3BeyvyAztUVgBl7DPs1NYdREoI0p02URTxHx+oVqtOOR65
	 ihFj/iUcX56hYYVpGyUny398gOL6wrSZLwSbaIR7UHrrnUFFdOd13tcY7HSX6ZuRdI
	 VIbFz/vw84f8oD/h6bFx1YLH41G4qQsOCPnBs1mXLHrj84rAhLdrpOhgiQam+I3Dpx
	 CMoPb+Tk60u0mV1yyBFSCWGcArRLwRWSPYjeHPineB9gx3MrBFPaTAVn5uxc+tzANC
	 2SThG5joVlPeqiMJC6sq4k4BoQBxylca9KU0E4hFKwdxZH7b5jhzMTOWaDRmdLQfzT
	 2zr6Upwz+68BA==
Date: Mon, 30 Nov 2026 14:40:48 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Vignesh Raghavendra <vigneshr@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	Aksh Garg <a-garg7@ti.com>, linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, Simon Glass <sjg@chromium.org>,
	Ye Zhang <ye.zhang@rock-chips.com>,
	Jonathan =?utf-8?Q?Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Subject: Re: [PATCH] PCI: j721e: Properly check the error of a syscon lookup
Message-ID: <20261130204048.GA368348@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGn_itz0tqcGeSwLE_4QnH1WcgPwXACzjucSG774j9p+tpZ0mA@mail.gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[+cc Jonathan for wpcm_fiu_probe()]

On Mon, Nov 30, 2026 at 09:34:00PM +0100, Anton Protopopov wrote:
> On Mon, Nov 30, 2026 at 8:59 PM Bjorn Helgaas <helgaas@kernel.org> wrote:
> >
> > [+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]
> >
> > On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> > > The syscon_regmap_lookup_by_phandle_optional() function returns NULL
> > > only when the property is missing (-ENODEV). On other errors it returns
> > > an error pointer. The j721e_pcie_ctrl_init() function checks only for
> > > NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
> > > which uses it as a regmap. Propagate the error instead.
> >
> > "Properly" in the subject is a noise word that takes up space without
> > adding much value.
> 
> Yes, thanks, not needed.
> 
> > IIUC this avoids issues like a kernel oops when using an error pointer
> > (-EINVAL, etc) as a regmap pointer.
> 
> I will add this to the commit description.
> 
> > There are only five callers of syscon_regmap_lookup_by_phandle_optional()
> > in the tree.  wpcm_fiu_probe() looks right
> 
> Actually, I think it also stores an error and later dereferences it in
> similar way. Probably should be something like
> 
> fiu->shm_regmap =
> syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm");
> +          if (IS_ERR(fiu->shm_regmap))
> +                  return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap),
> +                                       "Failed to look up the SHM syscon\n");

Yeah, you're right.  wpcm_fiu at least checks fiu->shm_regmap for NULL
before using it, but obviously the error pointers are non-NULL, so
checking for NULL isn't enough.

> > and you're fixing this one.
> >
> > The other three are in drivers/pinctrl/pinctrl-rockchip.c, which looks
> > kind of suspicious, or at least too complicated to verify at a glance.
> 
> Yes, 2 of 3 look buggy. Should I send fixes for all of them?

Somebody should :)

> > These were added by:
> >
> >   63113d4fce6c ("pinctrl: rockchip: Add RV1106 pinctrl support")
> >   dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
> >
> > > Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
> > > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > > ---
> > >
> > > (Accidentally bumped into this while working on BPF stuff.)
> > >
> > >  drivers/pci/controller/cadence/pci-j721e.c | 2 ++
> > >  1 file changed, 2 insertions(+)
> > >
> > > diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
> > > index 822602836b12..fdae51e368e0 100644
> > > --- a/drivers/pci/controller/cadence/pci-j721e.c
> > > +++ b/drivers/pci/controller/cadence/pci-j721e.c
> > > @@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
> > >                                               "ti,syscon-acspcie-proxy-ctrl");
> > >       if (!syscon)
> > >               return 0;
> > > +     if (IS_ERR(syscon))
> > > +             return PTR_ERR(syscon);
> > >
> > >       return j721e_enable_acspcie_refclk(pcie, syscon);
> > >  }

