Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237C2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 20:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t0DyRk1q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igodD2px
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k86IdardMtV05IZFIkIcA7JmkiUOGvjbRb7rDYTEUTY=; b=t0DyRk1qtPz21unWnXkJBADgmE
	mi1VAZ+67wAyVx3sFjn7cFFrxQYomhsu/41vi+k6e2wETgGHYiWDPr18J5ft/2Y1dlzSsodQIB+MU
	8af+gw90CQHpOkDhQzEFUOTIJ2TFhtd5ENLg+xfmPVCkDfFrp5keNvUT6+EhLF6uAxKCsIl5V6DWC
	hK6tmbSGNr8DcoGHgNGp+sm0FRFzuqn619vgm3YjBhfw6H9QLdncC5/tTgAFXbwkdQIlDO/4VYugI
	wMeZYJaXErnbtWYqse2QmgT71YH4bFyKgr24lfzOiFDbn2wyJfxJDL46T96whbtSCNbGBlKzsGwoT
	Zpb33ZEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZV0-0000000BbU7-0H0F;
	Tue, 15 Dec 2026 20:51:50 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZUq-0000000BbRS-198c;
	Tue, 15 Dec 2026 20:51:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5C8FF61D18;
	Tue, 15 Dec 2026 20:51:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A82DF1F01565;
	Tue, 15 Dec 2026 20:51:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367899;
	bh=k86IdardMtV05IZFIkIcA7JmkiUOGvjbRb7rDYTEUTY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=igodD2pxxco3nlT0KVTXajzP3RVOIi4YaEySjkSjUONaS5N3aB/hRwH5JKtKojuaH
	 poc5oSIaqCEiSUa5u33OKDMQC7BdkhZK4iykJ3+77TP3jutDmqLXBSSnjCK4Koz2So
	 kKeX7MWRlLc+Rfw1iR6If0CuUoARre7Aj2aP5ffkJknsyXEOBrZkrJs0XynqXuPfGN
	 JS2i/PRbeMPUTN26WNGrcFKSzv1x9BEVW5HBUOJ/Vx/t0ksDBFyMrY63f0wble6tJP
	 RtmqcPvue4asgggtjMnvZxQ5Ml1/PducBu+AnaU8BJ/aQgyebNJBMYj48k5l0BAgBs
	 FB29yUZxAUzkA==
Date: Tue, 15 Dec 2026 14:51:37 -0600
From: Rob Herring <robh@kernel.org>
To: Nicolai Buchwitz <nb@tipi-net.de>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Stanimir Varbanov <svarbanov@suse.de>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Jonathan Bell <jonathan@raspberrypi.com>,
	Stefan Wahren <wahrenst@gmx.net>
Subject: Re: [PATCH v2 1/3] dt-bindings: interrupt-controller:
 brcm,bcm2712-msix: Allow multiple ranges
Message-ID: <20261215205137.GA3833161-robh@kernel.org>
References: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
 <20261204-nb-bcm2712-mip-msi-ranges-v2-1-d3f31e52429d@tipi-net.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-nb-bcm2712-mip-msi-ranges-v2-1-d3f31e52429d@tipi-net.de>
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:18:21PM +0100, Nicolai Buchwitz wrote:
> The MIP outputs are not wired to one contiguous block of GIC SPIs, so a
> single msi-ranges entry cannot describe all of them. Define how several
> entries map to the outputs. Allow the legacy brcm,msi-offset only with
> a single entry, which is the only case the driver has handled.
> 
> Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
> ---
>  .../bindings/interrupt-controller/brcm,bcm2712-msix.yaml | 16 +++++++++++++++-
>  1 file changed, 15 insertions(+), 1 deletion(-)

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

