Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D5C0606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NzTpf+yR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Es2+xRWd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o5kLI7leut9QpmUtO8k5hIBbm6shcVKp3gcV+21BAe0=; b=NzTpf+yRgHSE2N
	TJvEtARsmOXp9KnZE+v4Tu2SIekBr1pyS4VY6Undq2uYcno1xfnPGjLO5URDz3iVUwoxKLw/ALSWV
	N0tlGTmsIYhfQ+TTDIovaP9/rdztLWELzxskKbLvLyKNrMfUgwnYcjzM7TXbw2V/yg8qEdBd37iCy
	MD/NnjVG+kAeOhxuOIs4jnHzvQHA/nYph4u00ZDDWwouXfMlyUIhOZ4e3bnzaxyfr9ZrWVFCumYTO
	aR4s4S/OtNz4EqnGd1VJJpE628nt126NFU96ejczk5oC9DstOIbglYAqO7idXmEdEGja+ziwIADHS
	YCouDDWshk5txu/aJ+Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7XI-0000000EsgD-1Wdo;
	Thu, 03 Dec 2026 14:11:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7XG-0000000Esg3-2BhO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:11:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A998C62178;
	Thu,  3 Dec 2026 14:11:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7803F1F00893;
	Thu,  3 Dec 2026 14:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307105;
	bh=o5kLI7leut9QpmUtO8k5hIBbm6shcVKp3gcV+21BAe0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Es2+xRWdQfjYeKb2Xjpk38xlCdpHslDj1YzZr0yATwmlnGYxU0A9+OCyd/+D26uJK
	 X1Ytm+oXupqGi8JjIHpsGKGwpwyK94XPB1P8T/OCRUKM4F2EgC8ZXiWA3cR4W/yGqD
	 buVWsxBXntG2t8aTfP8CaXsyGt5RmZ6NTX1jKfuc3quGk0F6WuTvL9yBZh67prsUsj
	 aLDOlUqjKH5YGdqOd3OLs6lACg6vmuRBa6bACqTPU15xL9WjZGrvYCwh15KWqtDnoF
	 oSQ0WWEqeLfFmxkeGg+xaOwBXGFrWZ31Mkwd7678J6Mc5XI+KoFE1lDfZs16ImrzZo
	 xl7HVj2ohcOPg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer
 AX6000 v1 based on BCM4908
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261202100006.157858-2-kudzo51@gmail.com>
References: <20261202100006.157858-1-kudzo51@gmail.com>
 <20261202100006.157858-2-kudzo51@gmail.com>
Date: Thu, 03 Dec 2026 15:11:41 +0100
Message-Id: <179630710169.127483.10323915302146635816.b4-reply@b4>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 11:00 +0100, Kordian Chmielewski wrote:
> Add the TP-Link Archer AX6000 v1, a router based on the BCM4908.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

