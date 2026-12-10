Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D7F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jRBT4daq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjU9/jt+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gw47684CurCHKDkzpkTtJUQlTIaex/iQC+hv604s+tI=; b=jRBT4daqgBQJ1vYyIY+rPAGCtA
	xJE20DZo/lRsc2TokBCmScuPAPN4LCxW9KzqPcAjb4/FZG/6QKp1QX93851PF+AI0oD2rAjuiMxdq
	d/DB7b6lRBMHTHjxvL0vJKBd2OuDs9JRRygircPh5/RwMjqRojvuFisNCo0AhCHxcqSIwkn24rZAE
	CQHUZkgEnPGagIktpn1HYKfxUQC/al0fk/pgygSlY6YoerQ0hawqNPHzzyG/GuNy1uzptyDk/zwfO
	JG60bR+mMAEXe5xSLF2NAhnfMtBPuSKA/kqIyLA4qOxssKLsKVwlfGPnD/0BvVVCDKmCojg9GT9xJ
	Ws4h8a5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZKj-0000000E79T-2EBy;
	Thu, 10 Dec 2026 08:16:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZKi-0000000E799-2Idm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:16:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F35F944DF7;
	Thu, 10 Dec 2026 08:16:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11C691F0092B;
	Thu, 10 Dec 2026 08:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890615;
	bh=gw47684CurCHKDkzpkTtJUQlTIaex/iQC+hv604s+tI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LjU9/jt+48SgL9kOLU8Bzo0MUhuhx46AimtQODI6eXJj5RZ4Fie6EDke3Dx7yoGNj
	 iJ5KYJQnvmEGFOHnbqdhILDIBH0jK6ZUcFRIyAHv8859FAIDjAt0ZMIbNGpisgEuHR
	 0vWl6nNfayTB3EvP4ELVzj6RCOnp8eZeIJyNjkE0iVwyke6+rPGpQ+VmjMMzxlwG8R
	 GsgFnDfksb/TlX/xNETK/rY+VJdFs6OLn/Jg4IN7HyH4jWoN4IozE1IqxieW4qt9oO
	 TYSXuYwjzx84Ur46hJuyn/hbFMdkPH9MmICL9xnoiKTqzFSN2v94DnLHq3YDJPNZNo
	 e+Z+sEE9/JePA==
Date: Thu, 10 Dec 2026 09:16:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, Russell King <linux@armlinux.org.uk>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Message-ID: <20261210-loutish-brass-spoonbill-dfa9ea@quoll>
References: <20261209080629.24676-1-wafgo01@gmail.com>
 <20261209080629.24676-2-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209080629.24676-2-wafgo01@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 09:06:26AM +0100, Wadim Mueller wrote:
> BCM47622 has the same timer/watchdog block as BCM4908 but a larger
> register window (0x100 instead of 0x4c), so it cannot fall back to
> brcm,bcm4908-twd.
> 
> Reviewed-by: Linus Walleij <linusw@kernel.org>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


