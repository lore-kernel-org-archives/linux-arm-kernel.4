Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7770606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 23:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3ZW5HCo7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCASYIgW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tPDIGrGJgcs6mjeZlzyGg1wBaGHZYUNKcHi4xjgLJPM=; b=3ZW5HCo7B/dYwDhGQsqI6LineU
	+DJuLbA6aCXeWV99egSmGMfquHN3jI7zTADy4tIFC24SkeY2+9Se2pP1MdOuf9MBqvdlMWCR4S2TX
	1Gty93jiwgfoA384b0Dj8lyK3X73b8MkVNTMUU0UD1CoazJhz/qCzr1OYDzfamhPFV72vXQfAyyse
	dnYBPq4cKYemMZRtx1UpUWbLyzmY8TqgwPHF/u6ZWzMUXeYKWO7BqlomGveRvSd6zPskMylO4eW7a
	jol9JfZXosmpSAuTF24AfRe034tZUN1uJkLT2ALep7ZmTHrleHEeJtnn1Pt/jGRWiUCBsD0aVjHBA
	esfA6zpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf3zy-00000005Rbr-0JeP;
	Sat, 19 Dec 2026 23:37:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf3zx-00000005Rbj-0a1q
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 23:37:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 399E26018B;
	Sat, 19 Dec 2026 23:37:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53031F000DA;
	Sat, 19 Dec 2026 23:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723475;
	bh=tPDIGrGJgcs6mjeZlzyGg1wBaGHZYUNKcHi4xjgLJPM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NCASYIgWh6awIAv6RrFtAg0rF2ILAMUITsnWZnk0iox5u8ffNhU++DNSEdZg0ujZi
	 K6STaFJFIeua6FZeDXTCj5xNPr1UArsAgW1vU7heWHhRardOVmUL3jJNNrv6urvRBr
	 ZS7fzzHm5eNfLLhKV2NNJwUTi+ymxYZPr9Y6LNm1uKBs2HZPcKUz5xAFgKvIMKcGET
	 7QyYHO+zbHE5/Q7FIy0Fth44s/5GRahEsLPOAHM+WLbpwnWJy1ipw8jev/vKH8hAfI
	 jZ84LRG+l1hdK4GzzPkbJNwbTR4Uleifjrq34xGTME3hEbwRaPQxwccXeJI4gyhLMN
	 ppvElag/lw0Dg==
Subject: Re: [PATCH net-next v5 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 florian.fainelli@broadcom.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hjf3108@gmail.com, rajashekar.hudumula@broadcom.com,
 william.zhang@broadcom.com, anand.gore@broadcom.com, kursad.oney@broadcom.com,
 rafal@milecki.pl, linux@armlinux.org.uk,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Sat, 19 Dec 2026 23:37:54 +0000
Message-ID: <179772347445.3147.5448177477576820600@kernel.org>
In-Reply-To: <20261216214012.273316-2-wafgo01@gmail.com>
References: <20261216214012.273316-2-wafgo01@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new binding
  Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml…

--

dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT

This adds a new binding for the SYSTEMPORT Ethernet controller in the
BCM47622 SoC, which is also used in BCM6755. It shares the UniMAC with
brcm,systemport but has a different DMA engine, so it gets its own
compatible.

> diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> new file mode 100644
> index 0000000000000..e42f324454502
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

[ ... ]

> +description:
> +  SYSTEMPORT Ethernet controller in the BCM47622 SoC. BCM6755 is a
> +  variant of BCM47622 with the same block and uses the same compatible.
> +  Not compatible with brcm,systemport, the DMA engine is different.
> +
> +allOf:
> +  - $ref: ethernet-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: brcm,bcm47622-systemport

[Severity: Low]
Should BCM6755 have its own SoC-specific compatible here, with
brcm,bcm47622-systemport as the fallback?

The description tells BCM6755 users to use the BCM47622 compatible. The
single const leaves no room for a pair like this:

    compatible = "brcm,bcm6755-systemport", "brcm,bcm47622-systemport";

Documentation/devicetree/bindings/writing-bindings.rst says:

    DO use a SoC-specific compatible for all SoC devices, followed by a
    fallback if appropriate.

Neither the commit message nor the binding says that BCM47622 and BCM6755
are the same die. That is the usual reason a shared compatible is accepted.

The binding also has no per-instance properties for queue counts,
interrupt-router wiring or WoL presence. That leaves the compatible as
the only way to tell the two integrations apart. The driver later in the
series matches only "brcm,bcm47622-systemport".

If the BCM6755 integration later turns out to differ, can the driver tell
the two SoCs apart without changing the DT ABI?

One option is to add "brcm,bcm6755-systemport" with the BCM47622 fallback.
Another is to state in the description that BCM6755 uses the same silicon.

> +
> +  reg:
> +    maxItems: 1

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216214012.273316-1-wafgo01%40gmail.com

