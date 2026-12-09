Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8640606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 22:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qUmgbUsm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZKAdEu/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=h50y3W6veknal65nw3hfjWN8lnI6o8Bih0jWmLXv7Dk=; b=qUmgbUsm4oYVfrdWJn4VwjzoZQ
	UMsqX9PfPuylyrKOyMbAtbDiAhTIAlBx58RlY4SwlqlXyCT/XY+Hq2NrdeAKDx9D9tkaZ6E2KLXEK
	x45teNRfSyt50xEwNpqAkXUEZhQ/MINv5rYg/XjHW2bLh7OPp9pGDROFy9t5T1GmVRq3QnpBXuo0l
	KS+eegpvJh+7VVYZpz9BYw4lVzkj3DbSFg3TNIbsdaq7e3pmJ2d5T0O32r+eXNxUxviACCAJPNuY4
	eJxk+XTDqq/mUmNTiWv+ple9zmw4ElNRvQzY2iuf8yfehXDPyfB7Adb/A0/EHlA12Wv+pZyDQLSgY
	g5mjKjsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQc7-0000000DPjx-2D7d;
	Wed, 09 Dec 2026 22:58:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQc6-0000000DPjg-0PH8;
	Wed, 09 Dec 2026 22:58:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E42686159A;
	Wed,  9 Dec 2026 22:58:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EB251F0092B;
	Wed,  9 Dec 2026 22:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857096;
	bh=h50y3W6veknal65nw3hfjWN8lnI6o8Bih0jWmLXv7Dk=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=mZKAdEu/Ar1xEzC7NQ4Sabmu+RJ/c6G3YiJwSxcqWXG9FYCS50EWTx8Oo50L6vP/w
	 jS8mNzmT39RgcRby5CAlDhUPZODHp0KFZePl8suL7YGZ408XIL7pzkk4pnbwG3IC3d
	 5HA8XKa8kJjiVokJRm/0DyDPlZemcVcYygS8V8bSVXtD/6apICIq1CMA1nbA03CkP6
	 4tUrd3GbgBeEC/IMjjx48dOW082jH00cTWvFEkO+2bKQ3u80UoSRXhLf/J7nXU4H3i
	 BQN4CMeB0zUaH5Ay6+dhkbejUQD/hUyWX9QeFl0eeuYZJWLPA3qQmp2I/rIPgEufCm
	 WLoO14rEtDPMQ==
Date: Wed, 9 Dec 2026 16:58:15 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Niklas Cassel <cassel@kernel.org>, Hans Zhang <18255117159@163.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Yue Wang <yue.wang@amlogic.com>,
	Rob Herring <robh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Keith Busch <kbusch@kernel.org>, mx2pg@pm.me,
	Lukas Wunner <lukas@wunner.de>, Frank Li <Frank.Li@nxp.com>,
	Mahesh Vaidya <mahesh.vaidya@altera.com>,
	Ricardo Pardini <ricardo@pardini.net>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Myron Stowe <myron.stowe@redhat.com>, Jon Mason <jdmason@kudzu.us>,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 3/3] PCI: meson: Remove redundant MPS configuration
Message-ID: <20261209225815.GA1680263@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208212131.GA1595470@bhelgaas>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[cc->to: Hans]

On Tue, Dec 08, 2026 at 03:21:31PM -0600, Bjorn Helgaas wrote:
> On Tue, Oct 20, 2026 at 02:28:57PM +0200, Niklas Cassel wrote:
> > From: Hans Zhang <18255117159@163.com>
> > 
> > The Meson PCIe controller driver manually configures maximum payload
> > size (MPS) through meson_set_max_payload, duplicating functionality now
> > centralized in the PCI core.  Deprecating redundant code simplifies the
> > driver and aligns it with the consolidated MPS management strategy,
> > improving long-term maintainability.
> 
> *Sort of* duplicated.  It looks like meson_set_max_payload() has
> always been broken because it always set the Root Port MPS to 256,
> regardless of what downstream devices supported.
> 
> This series makes the core smarter and less broken than that, so we
> should definitely remove meson_set_max_payload(), and removing it
> should actually *fix* things, e.g., downstream devices that only
> support 128B MPS.
> 
> We might even consider a Fixes tag, although this area is sensitive
> enough that I would hesitate to backport to stable, at least for a
> while:
> 
> Fixes: 9c0ef6d34fdb ("PCI: amlogic: Add the Amlogic Meson PCIe controller driver")

Can you chime in, Hans?  I think meson was previously broken and we
should say something like this:

  PCI: meson: Remove dangerous MPS configuration

  meson_pcie_host_init() previously set the Root Port Max_Payload_Size
  to 256, which was an optimization as long as downstream devices had
  Max_Payload_Size Supported of at least 256.

  But if a downstream device with MPSS=128 issued a MemRd larger than
  128, it could receive a completion larger than it could handle,
  resulting in a Malformed TLP error.

  The PCI core now increases the Root Port MPS as long as it remains
  less than or equal to the MPSS of all downstream devices, so the
  dangerous meson optimization is no longer necessary.

  Remove meson_size_to_payload() and related code.

Looking at the patch again, I think it's kind of messy to mix up the
MRRS changes with the MPS one.

AFAICS there's actually no functional change in the MRRS part; the
only difference is the rename, comment change, and warning text
change.  Those all make sense (at least to the extent that they're
meson-specific, which I doubt), but IMO doing them in the same patch
adds confusion.  I think it would be better to do them separately and
decide why meson needs it at all.

> > With meson_set_max_payload() gone, meson_size_to_payload() is only used
> > for MRRS.  Rename it to meson_size_to_mrrs(), update its comment and
> > warning message, and drop the now-unused PCIE_CAP_MAX_PAYLOAD_SIZE and
> > MAX_PAYLOAD_SIZE macros.
> > 
> > Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
> > Signed-off-by: Hans Zhang <18255117159@163.com>
> > Signed-off-by: Niklas Cassel <cassel@kernel.org>
> > ---
> >  drivers/pci/controller/dwc/pci-meson.c | 27 ++++----------------------
> >  1 file changed, 4 insertions(+), 23 deletions(-)
> > 
> > diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
> > index 8559d132dcde..48e88e425474 100644
> > --- a/drivers/pci/controller/dwc/pci-meson.c
> > +++ b/drivers/pci/controller/dwc/pci-meson.c
> > @@ -21,7 +21,6 @@
> >  
> >  #define to_meson_pcie(x) dev_get_drvdata((x)->dev)
> >  
> > -#define PCIE_CAP_MAX_PAYLOAD_SIZE(x)	((x) << 5)
> >  #define PCIE_CAP_MAX_READ_REQ_SIZE(x)	((x) << 12)
> >  
> >  /* PCIe specific config registers */
> > @@ -37,7 +36,6 @@
> >  #define PM_CURRENT_STATE(x)		(((x) >> 7) & 0x1)
> >  
> >  #define PORT_CLK_RATE			100000000UL
> > -#define MAX_PAYLOAD_SIZE		256
> >  #define MAX_READ_REQ_SIZE		256
> >  #define PCIE_RESET_DELAY		500
> >  #define PCIE_SHARED_RESET		1
> > @@ -256,45 +254,29 @@ static void meson_pcie_ltssm_enable(struct meson_pcie *mp)
> >  	meson_cfg_writel(mp, val, PCIE_CFG0);
> >  }
> >  
> > -static int meson_size_to_payload(struct meson_pcie *mp, int size)
> > +static int meson_size_to_mrrs(struct meson_pcie *mp, int size)
> >  {
> >  	struct device *dev = mp->pci.dev;
> >  
> >  	/*
> > -	 * dwc supports 2^(val+7) payload size, which val is 0~5 default to 1.
> > +	 * dwc supports 2^(val+7) MRRS, which val is 0~5 default to 1.
> >  	 * So if input size is not 2^order alignment or less than 2^7 or bigger
> >  	 * than 2^12, just set to default size 2^(1+7).
> >  	 */
> >  	if (!is_power_of_2(size) || size < 128 || size > 4096) {
> > -		dev_warn(dev, "payload size %d, set to default 256\n", size);
> > +		dev_warn(dev, "MRRS %d, set to default 256\n", size);
> >  		return 1;
> >  	}
> >  
> >  	return fls(size) - 8;
> >  }
> >  
> > -static void meson_set_max_payload(struct meson_pcie *mp, int size)
> > -{
> > -	struct dw_pcie *pci = &mp->pci;
> > -	u32 val;
> > -	u16 offset = dw_pcie_find_capability(pci, PCI_CAP_ID_EXP);
> > -	int max_payload_size = meson_size_to_payload(mp, size);
> > -
> > -	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_DEVCTL);
> > -	val &= ~PCI_EXP_DEVCTL_PAYLOAD;
> > -	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
> > -
> > -	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_DEVCTL);
> > -	val |= PCIE_CAP_MAX_PAYLOAD_SIZE(max_payload_size);
> > -	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
> > -}
> > -
> >  static void meson_set_max_rd_req_size(struct meson_pcie *mp, int size)
> >  {
> >  	struct dw_pcie *pci = &mp->pci;
> >  	u32 val;
> >  	u16 offset = dw_pcie_find_capability(pci, PCI_CAP_ID_EXP);
> > -	int max_rd_req_size = meson_size_to_payload(mp, size);
> > +	int max_rd_req_size = meson_size_to_mrrs(mp, size);
> >  
> >  	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_DEVCTL);
> >  	val &= ~PCI_EXP_DEVCTL_READRQ;
> > @@ -363,7 +345,6 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
> >  
> >  	pp->bridge->ops = &meson_pci_ops;
> >  
> > -	meson_set_max_payload(mp, MAX_PAYLOAD_SIZE);
> >  	meson_set_max_rd_req_size(mp, MAX_READ_REQ_SIZE);
> >  
> >  	return 0;
> > -- 
> > 2.56.0
> > 
> > 
> > _______________________________________________
> > linux-amlogic mailing list
> > linux-amlogic@lists.infradead.org
> > http://lists.infradead.org/mailman/listinfo/linux-amlogic

