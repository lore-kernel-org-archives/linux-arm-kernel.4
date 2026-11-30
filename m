Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCD2606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 19:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YgC0aB2m;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIn7Xm6a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=t2Ql2PqMLV0ms2ReRobTZouwp2hnWTX/9ZkgrMseJaM=; b=YgC0aB2mmBnmQRpBYsHZn4bnGa
	HtwOKPSGWZIvSYjOiJRHAvBvOL8VAAaN27LYTFxDDoX15QfIPp2yvR7hti+LaiZ4cCFTQgsqshIoU
	gT3ZGIYttDZZM4erktV/J9Eosr9d62sSXraaPhEC8sMm/ZUC9uvVDKMRV//P6La9kKEddqdt0jSvl
	8+u9vJ3OITFRM3PjcUakAEWLrGd2yMTonAKAwQzMH0xf3VQQI4v/TS1nkrJrybubZRnPIXHO/Rnyy
	6LE+h1gARxthFqf1hhZJ7V1vfHLHX5XK6N0v/3Mj4oYN3ZzLt2dDBXii7rYhzcQjnBA9QBC2WAncL
	8MD/f9Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7Wt-00000005lNf-3jMu;
	Mon, 30 Nov 2026 19:59:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7Wr-00000005lNZ-4Bdj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 19:59:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B28B942B8C;
	Mon, 30 Nov 2026 19:59:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7BFE1F000C1;
	Mon, 30 Nov 2026 19:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068753;
	bh=t2Ql2PqMLV0ms2ReRobTZouwp2hnWTX/9ZkgrMseJaM=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=VIn7Xm6anJNxcjzt8pqbvmgA6jEPF+lLqkv2oBTE4OU6UvmWo3sXxi0h/ja6rIes3
	 d+994YramwtHtKR93pNOqMIq611bwKB7NxrVQvLaYjjryGL7iVhUGLYdT48KvPh20+
	 Rs43fRnPPUuFca7E8jyNbRmaANYZoVBRkoDsIE6I0mtpZcvIx26toIkqgHJrIhyAUY
	 4YJm5UciBfAUlCDKTSeJi3OiDB1WHNd4XSLd1LbQ9U5KaLpOSv580NO1jrdp8yXETM
	 FUoClQwVjmVeNzI32ISXf2M1wR+N2cW904HhN7fjs1ALg2KcpPkDhEWkzfavpHec0W
	 vz6R9C/XeeEzA==
Date: Mon, 30 Nov 2026 13:59:11 -0600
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
	Ye Zhang <ye.zhang@rock-chips.com>
Subject: Re: [PATCH] PCI: j721e: Properly check the error of a syscon lookup
Message-ID: <20261130195911.GA249424@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127101915.1348807-1-a.s.protopopov@gmail.com>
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

[+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]

On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> The syscon_regmap_lookup_by_phandle_optional() function returns NULL
> only when the property is missing (-ENODEV). On other errors it returns
> an error pointer. The j721e_pcie_ctrl_init() function checks only for
> NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
> which uses it as a regmap. Propagate the error instead.

"Properly" in the subject is a noise word that takes up space without
adding much value.

IIUC this avoids issues like a kernel oops when using an error pointer
(-EINVAL, etc) as a regmap pointer.

There are only five callers of syscon_regmap_lookup_by_phandle_optional()
in the tree.  wpcm_fiu_probe() looks right, and you're fixing this one.

The other three are in drivers/pinctrl/pinctrl-rockchip.c, which looks
kind of suspicious, or at least too complicated to verify at a glance.
These were added by:

  63113d4fce6c ("pinctrl: rockchip: Add RV1106 pinctrl support")
  dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")

> Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> ---
> 
> (Accidentally bumped into this while working on BPF stuff.)
> 
>  drivers/pci/controller/cadence/pci-j721e.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
> index 822602836b12..fdae51e368e0 100644
> --- a/drivers/pci/controller/cadence/pci-j721e.c
> +++ b/drivers/pci/controller/cadence/pci-j721e.c
> @@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
>  						"ti,syscon-acspcie-proxy-ctrl");
>  	if (!syscon)
>  		return 0;
> +	if (IS_ERR(syscon))
> +		return PTR_ERR(syscon);
>  
>  	return j721e_enable_acspcie_refclk(pcie, syscon);
>  }

