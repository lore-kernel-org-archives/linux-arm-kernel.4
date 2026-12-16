Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DE6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x8JcyNc6;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=br5L74w0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mmiXCe11bwUmtc98cNaOKb2axK/4HVaZ0Vu/H/3LfU0=; b=x8JcyNc6EKN2ktOtg6xcfIO4T/
	I7l9HQKRsooK3fkxjPHVZ/XveHExSh5FHBkhy3R8D7jXWLQvk9LG9N8ho7QNoN+bULFCB5XXH0WxO
	paw3SpzR7zNHRWJMX4O3fGuBX53/lc4D3el+wsMCOvZf05ko3oUafJd/yukqTkqRw+uX6XrUYL4mz
	YWgPLcsBW1D4jaSAoFhfZgUw8Jjhn5+YLOOiVnPOZ6qUZofNwBEZ/Ase+yZQhE/+PZeUZQwVUfdEL
	oVBirBvqHz8CsFK9vT26Ku3mG6q498R2iaoTZCHUKWCGnQGzlP0DYdyBV81Vc9qYgBdNgO2Uqhwfv
	1WSiK6Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpHK-0000000Du8y-1Gdj;
	Wed, 16 Dec 2026 13:42:46 +0000
Received: from inva130.nxp.com ([92.121.32.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpHH-0000000Du80-2Pk0;
	Wed, 16 Dec 2026 13:42:45 +0000
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id CA52E6000094;
	Wed, 16 Dec 2026 14:42:41 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y2cTK123jDAs; Wed, 16 Dec 2026 14:42:40 +0100 (CET)
Received: from inva024.eu-rdc02.nxp.com (inva024.eu-rdc02.nxp.com [134.27.226.22])
	by inva130.nxp.com (Postfix) with ESMTP id 7595D6000096;
	Wed, 16 Dec 2026 14:42:40 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 7595D6000096
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797428560;
	bh=mmiXCe11bwUmtc98cNaOKb2axK/4HVaZ0Vu/H/3LfU0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=br5L74w0+qrFNrK2zRGG+zeykMO66TI1Gc1r4P4gZN86qAnwcMVT5XosQPY1kJsX/
	 Ef+EOAb+YFwSksaJAyR1Dl26+3CtLKqa3hsIpSwIEXQ17mkzyoLIg8I+DpNrcWsWtV
	 ODDGVrr5x2yicweVX4IXW+o68dWFnoQvchQsutftncrt8UhimmGZmR0I0/yNUwUfmH
	 xL1Pc1Xi4unoVUjq54Psbz6TzXh2zAKkbw3LnxULMb1MtmJQANO0fOfHFoRvBYWy5B
	 2USp0cxu6fJxgTvyMuePA8FxEEVSe8qxX/EWfw20GA7qHU1s73E1EWx9FBEZkaI8c3
	 bF6I8NhxlzSZw==
Received: from lsv051416.swis.nl-cdc01.nxp.com (lsv051416.swis.nl-cdc01.nxp.com [10.168.48.122])
	by inva024.eu-rdc02.nxp.com (Postfix) with ESMTP id 2F40E20351;
	Wed, 16 Dec 2026 14:42:40 +0100 (CET)
Date: Wed, 16 Dec 2026 14:42:40 +0100
From: Jan Petrous <jan.petrous@oss.nxp.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>,
	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
	Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>,
	NXP S32 Linux Team <s32@nxp.com>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bogdan Hamciuc <bogdan.hamciuc@nxp.com>,
	Ionut Vicovan <ionut.vicovan@nxp.com>, Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Chester Lin <chester62515@gmail.com>,
	Matthias Brugger <mbrugger@suse.com>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Richard Cochran <richardcochran@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, imx@lists.linux.dev,
	linux-pci@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH RFC v4 03/15] dt-bindings: PCI: nxp,s32g-pcie: One PHY
 per lane
Message-ID: <ayKVUNsYY9ER+U5+@lsv051416.swis.nl-cdc01.nxp.com>
References: <20261125-s32g_serdes-v4-0-3bfe0589be8d@oss.nxp.com>
 <20261125-s32g_serdes-v4-3-3bfe0589be8d@oss.nxp.com>
 <awcKsk6KvpnNTbaj@SMW015318>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awcKsk6KvpnNTbaj@SMW015318>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_054244_024431_8BC734A8 
X-CRM114-Status: GOOD (  16.58  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

On Wed, Nov 25, 2026 at 10:20:02AM -0600, Frank Li wrote:
> On Wed, Nov 25, 2026 at 10:33:45AM +0100, Jan Petrous via B4 Relay wrote:
> > From: "Jan Petrous (OSS)" <jan.petrous@oss.nxp.com>
> >
> > The SerDes binding describes a link with one phys entry per lane,
> > <lane PHY_TYPE_PCIE 0 0>. Allow up to two entries on the root port, and
> > make the example reference lane 0 that way.
> >
> > Signed-off-by: Jan Petrous (OSS) <jan.petrous@oss.nxp.com>
> > ---
> >  Documentation/devicetree/bindings/pci/nxp,s32g-pcie.yaml | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/pci/nxp,s32g-pcie.yaml b/Documentation/devicetree/bindings/pci/nxp,s32g-pcie.yaml
> > index 66a050028278..b90d169f57ed 100644
> > --- a/Documentation/devicetree/bindings/pci/nxp,s32g-pcie.yaml
> > +++ b/Documentation/devicetree/bindings/pci/nxp,s32g-pcie.yaml
> > @@ -57,7 +57,9 @@ properties:
> >          maxItems: 1
> >
> >        phys:
> > -        maxItems: 1
> > +        minItems: 1
> > +        maxItems: 2
> > +        description: One entry per SerDes lane of the link.
> 
> Needn't such description, that's native means for phys.
> 
Ok, I will drop the description in v5 and keep minItems/maxItems.

Thanks,
Jan


