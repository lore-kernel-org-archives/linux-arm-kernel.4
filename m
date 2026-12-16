Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A30606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nN6/qbcu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiVJNl+Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YX4b32AjoZn0OvXQlKu8rRoACnohNU9QiNTpBbeYNnQ=; b=nN6/qbcujyHm0K+Mos/TMnodi2
	Zx56ENZX4SnMiVJucJXG2QcMbldHFitcFhuMLa8HYDLQZpI//CgAfPViPwkneHaeGYjyYWa3NlPn6
	gmNQHFdfQ8HM1ntwRaAnrmm2GGvDV5OLAucF+Bi8Qc2R+dAcXQVWWCqFircC+KzY+/ooGOTG8OATO
	zyEVioaeuhrgFiwhAa9yEE/dpdeKByhEIbX/t7uJaWCTMlV1kCjMocptgiJVnpkyCHUMLEtnbNpe+
	2wLGDlw9iPCCgPFAEaoBy7FuK3QJdQABgU7xtdM8L4ObvQOJQSDijTmu6XLJLBXgfKTvVAzVE+xTj
	vuLdop6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdu0C-0000000EnWV-2PIe;
	Wed, 16 Dec 2026 18:45:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdu0A-0000000EnW5-0POK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:45:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 89E41623AB;
	Wed, 16 Dec 2026 18:45:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A6B21F00936;
	Wed, 16 Dec 2026 18:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446721;
	bh=YX4b32AjoZn0OvXQlKu8rRoACnohNU9QiNTpBbeYNnQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MiVJNl+Qh1A+2EY/QZcX5zQQIF4PNtwpTn6iFkSZ5HfQVtiW9o4+KteUDTa9S39v9
	 orWcLrBW1KRBFYlaw47w7psds4quHgexJYjo713R7t3svLPDQrYAGPUJRVKLXkMArc
	 y++pN4r699uITF2Yn5Qhw+SybQTRVYEt71XkoNjTkNLis/ja8o2OlQgtvxT1r3/zk6
	 YPGNOKUTTOmCy2DCyEEnpDGEjLpalfIwl1XBrSWNOdX7x3ceOuTrzMpAEiVwPjuwWD
	 taNspmvvuo8G/AhcV/mPWVBBFPee0RAJx0CXORxnLtmArx4JwH5Owe7n8f34qQJM2E
	 IjoJmYrRE2riw==
Subject: Re: [PATCH net-next v4 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 florian.fainelli@broadcom.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hjf3108@gmail.com, william.zhang@broadcom.com,
 anand.gore@broadcom.com, kursad.oney@broadcom.com, rafal@milecki.pl,
 linux@armlinux.org.uk, bcm-kernel-feedback-list@broadcom.com,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 18:45:19 +0000
Message-ID: <179744671951.3136.14138641871457980357@kernel.org>
In-Reply-To: <20261213104515.2030408-2-wafgo01@gmail.com>
References: <20261213104515.2030408-2-wafgo01@gmail.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
BCM47622 SoC, which is also used in BCM6755. The block uses the same UniMAC
as brcm,systemport, but its DMA engine is different, so the binding is
separate from brcm,systemport.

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
Should BCM6755 get its own SoC-specific compatible with a fallback to
brcm,bcm47622-systemport, rather than using the BCM47622 string directly?

Documentation/devicetree/bindings/writing-bindings.rst says:

  - DO use a SoC-specific compatible for all SoC devices, followed by a
    fallback if appropriate. SoC-specific compatibles are also preferred for
    the fallbacks.

Because compatible is a single const, the schema rejects this form:

  compatible = "brcm,bcm6755-systemport", "brcm,bcm47622-systemport";

That means a valid BCM6755 DTB can only carry the BCM47622 string. The
driver's of_match table also lists only "brcm,bcm47622-systemport", so it
cannot tell the two SoCs apart.

If a BCM6755-only erratum or integration difference turns up later, there
would be no compatible to attach a quirk to in DTBs that have already
shipped.

The description itself calls BCM6755 a variant. The top-level family
binding, arm/bcm/brcm,bcmbca.yaml, already uses the fallback pattern for
variants: brcm,bcm4906 and brcm,bcm49408 each fall back to brcm,bcm4908.

Could something like this work instead?

  compatible:
    oneOf:
      - const: brcm,bcm47622-systemport
      - items:
          - const: brcm,bcm6755-systemport
          - const: brcm,bcm47622-systemport

No BCM6755 DT is in the tree yet, so this could be added now without an ABI
change. If the two parts really are the same die and the exception is
intended, could the commit message say so?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213104515.2030408-1-wafgo01%40gmail.com

