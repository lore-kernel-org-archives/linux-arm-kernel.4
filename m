Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9302606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C1Y3kCdF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtrRw7bb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=52lqrl/q8U7FhZCSnGQ9ckrmb7WU5xEP1pOfE8r6Z8k=; b=C1Y3kCdFJW9t26NffUA/fBGeSR
	u2ws882PU151jmJBHxPvnajppPgFT8c9xWQEbZtWRa7xyYW9u9buPWkaHt4cpqf5tXkVcnQSVW9TI
	kftwJnue82xW4m21oZCm/HOmAuARCyAHHjhmQdqKDmgUwgc94okuZwIwomA0jhb6k1WX/SWwKfhNp
	8z4ifEyGUakTIfX8xaJDg2xi6FXJk5XdIWBAlb6C8vxfFWoccElpUpiNpBHRCJ/AJMme93SDfm2ir
	KtZeFXErUrLLc/s0bjYp/8XD/oc3cPxglbYMYKxUe88nQ4rFQ5046jhzCy61yLGQNJByU+EXo6ZVC
	rnHJN8Qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRMm-00000001JwX-2gOP;
	Fri, 18 Dec 2026 06:22:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRMl-00000001JwM-2emc
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 06:22:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 55A2344259;
	Fri, 18 Dec 2026 06:22:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 569C81F000DA;
	Fri, 18 Dec 2026 06:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797574975;
	bh=52lqrl/q8U7FhZCSnGQ9ckrmb7WU5xEP1pOfE8r6Z8k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZtrRw7bbOCDvyY8qxjiQrmCY9XaKwTboNcP8g0Oo45857ngjsK/Y9kN4f5ddDops6
	 rxN+Hxp14wZ0PwGSPA92nQUKTwPosJ0mSYd8HCoAtV8sK5z4aN+pawWE7ndwkdOKGK
	 /wpWYj1Cry1j0NK7Q+6qp2ms6w4HpY66+Bn+k8eKPr/SegcYdMo4a6GB/2wAHWU/Ly
	 UYoZkVwosRX3m0ZYLVfbwaNDWR/ccFM2xezVb12dBID38rqaqffGR4Fg2SeQtnHo+l
	 wO6IuiDgjfujvRXf20KAr63X/N23QGyZI91ew531hSsgf3Pb3x4+SDfUu2b4N1rYSC
	 /Fk9Y3vyFQ1Sw==
Date: Fri, 18 Dec 2026 07:22:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, Enzo Adriano <enzo.adriano.code@gmail.com>, 
	linux-sunxi@lists.linux.dev, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Alan Stern <stern@rowland.harvard.edu>, Samuel Holland <samuel@sholland.org>, 
	Maxime Ripard <mripard@kernel.org>, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Daniel Golle <daniel@makrotopia.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH v3 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
Message-ID: <20261218-thundering-automatic-sheep-e2ae79@quoll>
References: <20261213013127.3204917-1-alastair@d-silva.org>
 <20261213013127.3204917-2-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213013127.3204917-2-alastair@d-silva.org>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 13 Dec 2026 12:31:20 +1100, Alastair D'Silva wrote:
> Add dedicated schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
> controllers.
> 
> The A733 EHCI controller requires five clocks (USB subsystem AHB,
> companion OHCI AHB, EHCI AHB, companion OHCI 12 MHz, and MSI-Lite2 MBUS
> DMA) and two resets. The OHCI controller requires four clocks and one
> reset.
> 
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  .../usb/allwinner,sun60i-a733-ehci.yaml       | 77 +++++++++++++++++++
>  .../usb/allwinner,sun60i-a733-ohci.yaml       | 72 +++++++++++++++++
>  2 files changed, 149 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
>  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





