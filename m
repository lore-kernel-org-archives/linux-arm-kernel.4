Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75552606A329
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BS1Yw+sU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XC6suH6V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hBi/5ZAhzcaF71d/88OG3m+llUXpp4Yg4Qs/5yOepRg=; b=BS1Yw+sUVFvRE7
	t1CDb7pU42AjoDq+nVoz4KUmvcht33Jw9D927+NrmHltLyE4kb5TuggUr2k9ic5IqjHo8LflAaqDe
	42uZQGJjecAJOpSVNTMak3/znU7RFSIlNTygUoXrR76r/OT5yxsyrvYEnpP+D51JZQwbM2YyUCKa5
	Ld3jt5YsCGQyR62p/gMMhYbdLKKakx/LtSz+s2nIZyW0w+vGOqKKd8Hc1YnU2786oe8RP6VRf5me0
	Wm9nluutDLWE+demHklmQDnrcgdWFPkwR0iGpGCoJe0N158GHue+8hNs/A8dc9rKNanlmc1GzSOBg
	p7uA0wJ0fOrJzi8Hapzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl1X-0000000D5Zx-1y6h;
	Wed, 16 Dec 2026 09:10:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl1V-0000000D5Zq-24QM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:10:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 265734084E;
	Wed, 16 Dec 2026 09:10:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 483A21F01562;
	Wed, 16 Dec 2026 09:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412209;
	bh=hBi/5ZAhzcaF71d/88OG3m+llUXpp4Yg4Qs/5yOepRg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=XC6suH6VD8JDVbMcXysGD6+fLw9MTDFtxpX48BfheFDZt4trtsEc2eabx3AnUrxfs
	 TvF4PXG1oaJBh0lt48ux91XibMvLjwgPAykogZnldGpwZrrZNbc6EWP/Jc3PeD1SWw
	 6TWBkaBh+MuAXrpu3fMR+qrB6Vc7QwWowS5sX7a017CtDE0tJGE0RkfAsh0BJX397p
	 CovQcqQEzwlOT0SDpIndd6a819CiOSFyhxJyFRSmTzrK1bv2y9OSjhwzz8zYAxdpLO
	 2C+88mzEufQyPj7W0MHwO2lOAo6mTss9oFg8tpP0Vy49bsGQcHP2Tt3YZTAUBcS7QK
	 bkDXQ7jMM4lqg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 1/3] dt-bindings: arm: bcmbca: Add BCM6755 and ASUS
 RT-AX56U
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
 Scott Branden <scott.branden@broadcom.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261215224738.191955-2-wafgo01@gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com>
 <20261215224738.191955-2-wafgo01@gmail.com>
Date: Wed, 16 Dec 2026 10:10:05 +0100
Message-Id: <179741220561.18224.11148795585802648288.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 23:47 +0100, Wadim Mueller wrote:
> BCM6755 is a SoC of the BCM47622 family. Add an own entry for BCM6755
> based boards, like for the other BCMBCA SoCs, and add the ASUS RT-AX56U
> to it.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 7 +++++++
>  1 file changed, 7 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

