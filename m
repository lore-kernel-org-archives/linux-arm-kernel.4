Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9328E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L9s2mPWA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBRjH9Xw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Type:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To
	:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aLaqtzZ+g2SsZqAbXp3wupYiVcRzjPtnriBy/cZ5K/0=; b=L9s2mPWA2zdffz2mw6d9yXb223
	n/qxYxV+gEuywMr6+GH6Hm1BZ+ZB1E55AqKezyupcAVp8U4cKjB2P9+DrP5ukV4EwQG/ACQYpm0w7
	rc5UTPUjtRrKAOPbvk/gaRrCLjVVlp1wGfWiAjiriT+zQrAPyCano1dy7tTlxUFhFRzN/nCYpfd3M
	PLsWCRp4YKvj0juzyQ7QfEnBbxvvjU0YUylLgsOLRTUR6B3+L+8vJ1YOLn1SIFvK1vrI64eIRX2Y5
	oPBdjvmS1lt7ysHMr1IuBOobcnOusBJsioOxVlkZ5JdHd12GhRl0+l/Jo/Ps7Zt/bWKdOz0NImR0s
	MAermWzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWkV-0000000BLC5-0Gbr;
	Tue, 15 Dec 2026 17:55:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWkT-0000000BLBg-3nuW;
	Tue, 15 Dec 2026 17:55:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 296CD625C7;
	Tue, 15 Dec 2026 17:55:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94F8A1F00936;
	Tue, 15 Dec 2026 17:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357336;
	bh=aLaqtzZ+g2SsZqAbXp3wupYiVcRzjPtnriBy/cZ5K/0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZBRjH9Xw6ZcpMXOefdWtRQoJKxHAkUv6RtL/iBAbRSwtFUpimmO1oHmnp4lxzdg1g
	 ddpNL12Bv/asaVR3KWVF+Nu9pdsz3jTkonJSGrLIA8L8eK9Ni8NIAE0HtYyit8WGR4
	 5n71tOmpuNs0NLw2ur6lPHTT0ZT6NZL8oW4pyE6oeJbywnIa4Id9FZnoGBuz7OHYpr
	 cc/YqpgmeKnOggcA7jbXtzhNYG4p5cyMKT+gn16NuHuIQJm2V13mANTj3cyPFJT5Wx
	 wcapDyj4mCVtDWx2W+yOpWc05ZGvmEbTR2GN6v3PTHZZQkEsJWWQSYdnZXL4z9vxr1
	 Q21v1Q6PD+7sg==
Date: Tue, 15 Dec 2026 11:55:35 -0600
From: Rob Herring <robh@kernel.org>
To: Igor Velkov <iav@iav.lv>
Subject: Re: [PATCH 1/4] dt-bindings: usb: vialab,vl817: Use usb-hub.yaml
Message-ID: <20261215175535.GA2739550-robh@kernel.org>
References: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
 <20261203-h64-usb-fault-leds-v1-1-8d2ff6b6c742@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-h64-usb-fault-leds-v1-1-8d2ff6b6c742@iav.lv>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Cc: devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, Dennis Gilmore <dgilmore@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-kernel@lists.infradead.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 08:50:59PM +0000, Igor Velkov wrote:
> Reference usb-hub.yaml instead of usb-device.yaml, so that a board can
> describe the downstream ports of the hub and the devices wired to them.
> Drop the peer-hub definition, which usb-hub.yaml already provides.
> Limit the port numbers to the four downstream ports.
> 
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
>  .../devicetree/bindings/usb/vialab,vl817.yaml       | 21 +++++++++++++++------
>  1 file changed, 15 insertions(+), 6 deletions(-)

There's a similar patch already applied.

Rob

