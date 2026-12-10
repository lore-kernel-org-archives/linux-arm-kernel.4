Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA1E4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SSI4Bsll;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7cBcED2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a843o/Db9IuEPboBp/q43YHWgnWIUoMzgp37NaFTmAM=; b=SSI4BsllWfy99hZdTnqHrhnMnW
	jzV4Ac9PAyYiA32FKH38T+0kk/4A3bTbP+jsHyuI6KQgn62dtLmPYdgAG997U0oYvdxNdDj2kX7eU
	GxLqFn26fuW//LKXvW9y1YoQeu+XrX9+V4wnw2pk2aCMOhJxnoMOYXQYv8kr06rtARPWmdB08Ur2o
	E05cuQ69K14tLtCmWBIla6QAQlnRZE3jnBTxTqUDRZn325YC6zqGMepj9dohLJ5niHZG8Me6C+l9C
	deKb4E/oZggSYQdKf/9bBZgurme69L/0vmfRtIHKJRzSUflfUp72k2Q6XkDQOvOAFRbqBDm55/1Nh
	YdG6qWeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfKg-0000000FYex-3lL7;
	Thu, 10 Dec 2026 14:41:18 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfKg-0000000FYef-1eLD;
	Thu, 10 Dec 2026 14:41:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E358A45C6E;
	Thu, 10 Dec 2026 14:41:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8989E1F00A11;
	Thu, 10 Dec 2026 14:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913677;
	bh=a843o/Db9IuEPboBp/q43YHWgnWIUoMzgp37NaFTmAM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X7cBcED2tdlGQV9D+J4WQd1R7assVYEZ0E7YfFE1trhQbCi2yPYzzRaOGKZFVl7Lc
	 k9zg3PSs47f5Fkb7+aq7U0Bvr92nj4CZTHcqy4PP14/hSg6jb4cNyvna4vSQp6JTIV
	 H59nqM1Iel/Btt2PmH0SrHpOssDaYGXDrf1dmo0B9/2QZ2HNTidCEmsSs0oUA3CqmZ
	 alUmLStKZOJzu9E5czp1kpF8l8WJpCQFxscaemCOcCB2uEN4T/ns40XMiGSAuCdRa+
	 cl1/hOkE4nm5yF3ZnCMJ6lCarKE/PTeBXgJtYaCZogvWhTCmnhDFaWmFZVJaNDjGxZ
	 t75UU2rNrbptQ==
Date: Thu, 10 Dec 2026 15:41:09 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Yue Wang <yue.wang@amlogic.com>,
	Hans Zhang <18255117159@163.com>, Rob Herring <robh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jon Mason <jdmason@kudzu.us>, Myron Stowe <myron.stowe@redhat.com>,
	Keith Busch <kbusch@kernel.org>, mx2pg@pm.me,
	Lukas Wunner <lukas@wunner.de>, Frank Li <Frank.Li@nxp.com>,
	Mahesh Vaidya <mahesh.vaidya@altera.com>,
	Ricardo Pardini <ricardo@pardini.net>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 0/3] PCI: Fix and improve default MPS configuration
Message-ID: <axq6BWk814mtTPnc@ryzen>
References: <20261020122854.1500883-5-cassel@kernel.org>
 <20261208225931.GA1607305@bhelgaas>
 <axnH22GOkRUYQY2C@ryzen>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axnH22GOkRUYQY2C@ryzen>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:27:55PM +0100, Niklas Cassel wrote:
> On Tue, Dec 08, 2026 at 04:59:31PM -0600, Bjorn Helgaas wrote:
> > On Tue, Oct 20, 2026 at 02:28:54PM +0200, Niklas Cassel wrote:
> 
> (snip)
> 
> > > Hans Zhang (2):
> > >   PCI: Match the hierarchy's MPS to a device's MPSS as necessary
> > >   PCI: meson: Remove redundant MPS configuration
> > > 
> > > Niklas Cassel (1):
> > >   PCI: Configure Root Port MPS after scanning its hierarchy
> > > 
> > >  drivers/pci/controller/dwc/pci-meson.c |  27 +---
> > >  drivers/pci/probe.c                    | 194 ++++++++++++++++++++++++-
> > >  drivers/pci/quirks.c                   |   3 +-
> > >  3 files changed, 195 insertions(+), 29 deletions(-)
> > 
> > I put these on pci/mps for now for v7.5, pending possible tweaks to
> > the meson commit log, thank you!
> 
> Thank you Bjorn.
> 
> Please also consider these patches for the pci/mps branch:
> https://lore.kernel.org/linux-pci/20261013195307.181647-2-cassel@kernel.org/

Thanks for applying this!


> https://lore.kernel.org/linux-pci/20261209212528.3968087-2-cassel@kernel.org/

Sashiko had comments on this, so I sent a V2 here:
https://lore.kernel.org/linux-pci/20261209221400.3997277-2-cassel@kernel.org/


Kind regards,
Niklas

