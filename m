Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D9460A2617
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JWS9hNU4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbEtN6UF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gMNDoZyMkJ3Xf9rHOjVdnd5AsQa5fCL66L8BlXu4h9E=; b=JWS9hNU4xzCACglzxdpPSOkVsb
	J8e26rqp+3PE3IghbIlKN0UQrbsfDIryp5AAolS+wPjm136QomvtdvsP5UXyMLIqBOtUGJKVhX5lp
	9nqJBYnBTzPmHOYs2fiebKGaYPbfMZVcUo6+mmPSOFa4zSjWs0MD3ZeCEMsd+Dh3x25jXruZ7l/fp
	2rgniJ3Z3hBGJ4yPnunolJJR7rcI7H1pbe/zB09+VUy5czIjT9lV/vQbpfkJhsU7HHaabmgUCdPW5
	0vjJFvCDrWvSc7DSFY2BumsfbO8xamFact1DOqQ69M7jSN6r7hqUU2mPvL0UAXBD5QvKtl+xSueRh
	94ZfwW4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbclp-0000000EsN4-1xPr;
	Thu, 10 Dec 2026 11:57:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbclj-0000000EsIv-0Wor
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:57:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8CA33627C0;
	Thu, 10 Dec 2026 11:57:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903822;
	b=l7pQm+/iIIfBtbUwDf5GOjnqtwkK5fVVZxGifaKgRRFzjIFDpMtxP0Bjl+XhV6UsIjb/
	 FLHdg5s7JH2av5THXCHnnfYKoOcwYL5nveVlHkffxkwQqVkpJDn3HsTclQlzeCDapm4XU
	 bJHu4wo0nBAVA9Qkf8QFH9+y67mQAFKSl6ebwBQWXwAvXNtBYIo6zDfghhUBHU0Hl8hEG
	 H7FqO+MJ7HR8vk4lehi1YLuoSvHRMkTlWP+L4ATuQl38SRGzsXr/i8czFAmyydJTXRe8T
	 +6RzD6jh2eAxuJl5Ay6uZWWLCRDHvZvG+pMrGytBDal9dO/nVrkJ92KVILumhSYvTpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903822;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gMNDoZyMkJ3Xf9rHOjVdnd5AsQa5fCL66L8BlXu4h9E=;
	b=AkRCCURjnyL819rOybDvxmwD1fSMjIXK4sIYA59Ktr+HXqnwRBVw292w5QhzFnAoYu3i
	 zA2IbR44FKGIP4RR5JSHieuJEa0jlTdZR1pGMZb3Y310NRngmYcyolH9HwKtj/9FhzW7o
	 SzZCmXbZ4SDXpn6IOKW3A4ev3kOE2qOlunMshL4B1iHhRXn8TnYCKQTUNYlfhH44Hbmx3
	 uwjq97wQKqSdMADGde3s+IzUlgs5tdVq7Lvd+DPkLB3vhePExWS862tPGUel6v01TKThv
	 AKE9EV+rbbEA0ILcQd6ggPnGryi+77IktKF9s2sFzLEldVInrgEFsKKXCtetRVnnDlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 826071F00A2C;
	Thu, 10 Dec 2026 11:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903822;
	bh=gMNDoZyMkJ3Xf9rHOjVdnd5AsQa5fCL66L8BlXu4h9E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fbEtN6UFYyhw5LPE+5cyChgeWM5SmppK3Xepxcg+WZ7pkdZWiMi7XN2fF0nkZE3SQ
	 fNYiJr4zgUHKyQibHh5NTTXKFP3jre0nIaQAvFjXw01yU9kO3RpKxC7DZ1gvZqpPpb
	 JtMnIjfv7xhNAtrrDL2ZPaOmSx8EIPyJhB+Stc+q9CzNlQVhaxoVFYMUgBOPRL7qNU
	 LVH0vDjK+K2raNqVDd0owTmqU6/JIb1NZmwRxS2n4Fi12RHyudujA3ZN/89d3las9L
	 WPxjWA1HnOEKL9sAyoRauLRN01sRiVAPFP/77oNhNw3nSxC2WII5FxjmjODQ7Jig2o
	 G6I/BrHEhEJ8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0FAE151FDD;
	Thu, 10 Dec 2026 11:57:00 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Thu, 10 Dec 2026 13:56:48 +0200
Subject: [PATCH v2 4/7] MAINTAINERS: Add entry for NXP S32N79 MRU MSI
 controller driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-s32n79-mru-msi-v2-4-1a6a67d990c8@oss.nxp.com>
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
To: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: echanude@redhat.com, aruizrui@redhat.com, Radu Rendec <radu@rendec.net>, 
 ghennadi.procopciuc@oss.nxp.com, clizzi@redhat.com, 
 NXP S32 Linux Team <s32@nxp.com>, linux-kernel@vger.kernel.org, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
 eballetb@redhat.com, devicetree@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903817; l=1137;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=TGWSHsjcNvwvVF58e0FF3Sb/Hu0aQy6wZkw8vUJoYwI=;
 b=AcDTia+DWbApyxilEj61zRsPOt+mHjcScqIasAMilrspqmQ8frAP3MjYixkBrnmLdEV8grsW1
 VpLvYKorxJjBs1IsnBhLeBwAxosG5vTuUJQOiJDLHhL5LGHcmmgrRGi
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: ghennadi.procopciuc@oss.nxp.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Add a MAINTAINERS entry for the NXP S32N79 MRU MSI controller driver and
its devicetree bindings, the MRU MSI controller binding and the MRU
binding that its child nodes use.

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 05b2d9e36b6d..5c7a6a0d9503 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20397,6 +20397,16 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml
 F:	drivers/extcon/extcon-ptn5150.c
 
+NXP S32N79 MRU MSI CONTROLLER DRIVER
+M:	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
+R:	NXP S32 Linux Team <s32@nxp.com>
+L:	imx@lists.linux.dev
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml
+F:	Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml
+F:	drivers/irqchip/irq-mru-msi.c
+
 NXP SGTL5000 DRIVER
 M:	Fabio Estevam <festevam@gmail.com>
 L:	linux-sound@vger.kernel.org

-- 
2.43.0



