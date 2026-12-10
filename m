Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC485606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 02:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qp2INJPu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfdO7+JW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kJiSP6INRCS/NB7sg7NqhNp1h7hdZb3j4CDo/+fWD8c=; b=Qp2INJPu/f1djRsmFaLu7+Nzvs
	tqjvWEMtwngBbG0hRgzfQ6B+nWaMx+OnTPhr2uBzyfQujoUgPNOE+DaqdDBe0Lj/sZhxWYyUgW5Yq
	TC0RKE+g9ob3hjtJcFwbca2pJkdYULrXHFTbIo4Mk8ccRR86eYmvARRxOD+4K01vp8bKSbYhxck1W
	ZZcFWLe/doCDBcdvg6vhLXdeZt6J1314VhquZaFcqbsxLtqL65MsV3A16kWq+74S2R93CPC5cNQsA
	R3Q6OCAbrzDFdIL2cdqMC3vrj2NaLb9U/dXqrOMRNhhsRqJpIPDoZEDYQxiAg6i6n3xlqyISyZTsm
	wnAOGXXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTsu-0000000DhaQ-2Dej;
	Thu, 10 Dec 2026 02:27:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTss-0000000Dha3-3XtI;
	Thu, 10 Dec 2026 02:27:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E26C2618CA;
	Thu, 10 Dec 2026 02:27:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D774F1F00A06;
	Thu, 10 Dec 2026 02:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869669;
	bh=kJiSP6INRCS/NB7sg7NqhNp1h7hdZb3j4CDo/+fWD8c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LfdO7+JWghHn4R+x7ALfDyz6sMoO70365oMCoFAkk2H0sAzZF6eP/a4tWDHEoz4J9
	 iZFkgYKmqIY1TtfFmgVXlZ19Yi4ylY+k16lZsipdWTwEYV8aidcXwr8sfdZyUVKaQt
	 xXYEagyi4LTlw44aR1vbWUK4juDOmvJ0FkRMtsZZq8JxCN6ee5G8fa1pIFXDkA8QTj
	 EJdN4ZFdJCC3uxsqQlfPSRW7sLg4QXj9bvjei6NMIZtsyUHdhq1ghablWjF8H53IZw
	 zHi5wBSnWUOHq2nsqVYA30AXYQ10U/f9hp/AH36n/+RWNEF/i5O2sCMS8gbbSS5Ce7
	 5obOYCjqmpcWg==
Date: Thu, 10 Dec 2026 07:57:42 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@amlogic.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <axoK7e9-zaAP_O3J@debian>
References: <20261114-b4-pci-meson-suspend-v1-0-be3d04a13304@iav.lv>
 <20261114-b4-pci-meson-suspend-v1-2-be3d04a13304@iav.lv>
 <179682183969.82809.15287481215543039766.b4-reply@b4>
 <20261210-re-mani-meson-pd-1@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210-re-mani-meson-pd-1@iav.lv>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 02:23:41AM +0200, Igor Velkov wrote:
> On Wed, 09 Dec 2026 18:40:39 +0530, Manivannan Sadhasivam wrote:
> > This dance is not needed with this patch:
> > https://lore.kernel.org/linux-pci/20261209130743.619645-1-manivannan.sadhasivam@oss.qualcomm.com/
> 
> Agreed, v2 drops the flag and goes on top of your patch.
> 
> > Why does the driver need to care if the power-domain is present or not? It can
> > invoke suspend/resume without it too.
> 
> It can, but I can only test SM1 (ODROID-HC4). The other boards with PCIe
> enabled are all G12B (Khadas VIM3, Banana Pi M2S/CM4, MNT Reform 2); I have
> none of them, and without the check they would enter L2 and power the PHY
> off in suspend untested. A device allowed to wake the system from D3cold
> would then be left without a wake path: the meson binding has no WAKE#
> line. If someone with such a board can test it, I'll drop the check;
> otherwise I'd keep the change to what I can run.

If the binding doesn't describe WAKE# signal, then it means WAKE# is not
supported. So you do not need to worry about breaking an unsupported feature.

- Mani

-- 
மணிவண்ணன் சதாசிவம்

