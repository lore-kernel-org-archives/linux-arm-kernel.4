Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448E6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 21:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OIKv3pXg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIqZIQN1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p+zZpdlbDiaAkL1veXWJP/G9qX1sYs50mxrbirufSnE=; b=OIKv3pXgWEe1nTum0rMHrNdkwR
	7tLtjwk60QoGgRRxW97oxFziTc2HWB7A3X5tHGdH4ndavL88SVZWAMLBk704+6+pbokxkRBeT+Bpl
	bN5GfzqKxUQFsa7bbgLdgES3bkcqG6WSgw0Qod9ie3LZN28bb8VQc0AA9Luy5uczgUpBndf//Cb5T
	NbD7qe20b88NK5xsTjsyBGN/sfrC1Ee1qElKFBirSiwEo6yvXvusnbEUUUhtU3DGHkkyz55GcSqi3
	XamcpUV1cEEh8xxmc4pVgrpPqMzV8rn25gC8oYDz4qCCIMCDppBrjl2NnNVtp4OCEEo0N5UNB4nsc
	3oww5nMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbPCn-0000000DKoT-3BcV;
	Wed, 09 Dec 2026 21:28:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbPCm-0000000DKni-0rOg;
	Wed, 09 Dec 2026 21:28:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 982AB407D6;
	Wed,  9 Dec 2026 21:28:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 331AC1F0092B;
	Wed,  9 Dec 2026 21:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851683;
	bh=p+zZpdlbDiaAkL1veXWJP/G9qX1sYs50mxrbirufSnE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VIqZIQN1uWiNLl5dtZ55Au5lT6kQ7w9EiluWwskjpJZ/w5jRvAerCes0Ja9iLbwbf
	 qCW+Gy+1oFlJtGuaNqdYt/ZXWR3Xo6q0XosSpqTK+7mpaWypJ5bykTHOvLmMQFMOHY
	 QkM1UUgQnQO6zCYVa3oSPFCcT/E0rGjMracXESr0tJEry33fNpKQpXu/P62YXBAoYz
	 LUhWBJISfgsTPkdHCgGStaF4u1Y38rnNYgd4NDwyEAD5kv7KZhakVnmwZVuCDA+KkY
	 1A5YIuk7AEqVt561eTBoHKhJ9183bKm4y7a+J8unRe7p0Qc6CKIJVNH6660UxOicRd
	 pzOnQlV5K9aqQ==
Date: Wed, 9 Dec 2026 22:27:55 +0100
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
Message-ID: <axnH22GOkRUYQY2C@ryzen>
References: <20261020122854.1500883-5-cassel@kernel.org>
 <20261208225931.GA1607305@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208225931.GA1607305@bhelgaas>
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

On Tue, Dec 08, 2026 at 04:59:31PM -0600, Bjorn Helgaas wrote:
> On Tue, Oct 20, 2026 at 02:28:54PM +0200, Niklas Cassel wrote:

(snip)

> > Hans Zhang (2):
> >   PCI: Match the hierarchy's MPS to a device's MPSS as necessary
> >   PCI: meson: Remove redundant MPS configuration
> > 
> > Niklas Cassel (1):
> >   PCI: Configure Root Port MPS after scanning its hierarchy
> > 
> >  drivers/pci/controller/dwc/pci-meson.c |  27 +---
> >  drivers/pci/probe.c                    | 194 ++++++++++++++++++++++++-
> >  drivers/pci/quirks.c                   |   3 +-
> >  3 files changed, 195 insertions(+), 29 deletions(-)
> 
> I put these on pci/mps for now for v7.5, pending possible tweaks to
> the meson commit log, thank you!

Thank you Bjorn.

Please also consider these patches for the pci/mps branch:
https://lore.kernel.org/linux-pci/20261013195307.181647-2-cassel@kernel.org/
https://lore.kernel.org/linux-pci/20261209212528.3968087-2-cassel@kernel.org/


Kind regards,
Niklas

