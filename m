Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BEF606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 11:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IPThaBTY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aw7qRAxO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B03pqYtrdDfB1arINxSoXRVeNCSwnG6QjIlASSzBUGg=; b=IPThaBTYbcYinFj54LRm1tOd8y
	6tPHYTchlBgazxXr52WlHaln6YCAZFZnYPx9ykKxH+LMv39zfUnUkIzGXqtUUQ/YfeCY7i7iA3sQZ
	0UVjls2u73WGOoWIrx3ycS7DG5vPCLzKaRgZrWXfCX+14ZLRnJlYFs7ET+k1iWrRsdo4c7WJ/ixQZ
	qHF0oCo8eICYx0Dyc3YMteImz3VXlncLOvgZ4LVIWAwDpX+HyspTlOx2ZnbMWmg1EByb70vYPSKPR
	JInZlajZGppWO89lSoU4Vl2r40HgMyJ8PHYcJeiN8NTZ9FOTKQHBcWDCM18m+nJi28rk/4GuWLxFW
	MAZDGORQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR4g-0000000AMvE-2Gt7;
	Tue, 15 Dec 2026 11:52:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR4c-0000000AMpF-1VBf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 11:52:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 128AB455F4;
	Tue, 15 Dec 2026 11:52:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797335522;
	b=QpX1WibSKOVdfXB3AWK03jDbKi2ko8guLsxKnqVl/IGba5/WTN6TZHoNWmmoFtI2zw3H
	 T4qMc0cJayAkEw8hiZutqUNUXslF45mI0ODksZHOWhHHaOIHpjyzE+9MThQSq7w79koPi
	 wEgbz+ONdDgkjEBOV+izSfIUDtPuB+INowzu4sLXR/Zv38XXKJcRwXnY9zs3mUji2p6U2
	 bWLVGQ24ejIQ5NnAmY5L180PX/X5gYal/EJVUX/Vc52tlJX1zjgrcGd3A7SCv6RrfLK1j
	 4/ZODshnDE4VoFfw8ylFqv7OPJpjX1aBZfxarzLLyKhZ1EfUs1VNQ2KTm+QG3P0lc1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797335522;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B03pqYtrdDfB1arINxSoXRVeNCSwnG6QjIlASSzBUGg=;
	b=DP5RmBnJGjXCCpcU/90lZ51pBbmRHBC6hRaOzdWnftPZ6xAv277aEpDHk5Fa0TYD+l06
	 rv2Z+u2GrnOgPKujK6IwidyTJwd37ZgIb02pRPMzAKo9X4+Ve48JtkEKGziRC6FiJia1D
	 d5jHB1AojUP/G3TdAA6iwT7hwxjmBSThJLxvruNQ+G6PcoTOVEMnUe54ja1zn2DksI7Bb
	 0SIMBPNhxMnS8tv1TisUnNP4H3m7wmY5oW6svW8F0sXlhjEdg4fsf2bskAZOktTwuxvG8
	 XKaGPIdQqqguiQbaaQYGtzgSM6RmEuO593OOtm2Cwjet9KbQjMRfuKp2CFZ6+SvW8+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A9E1B1F00936;
	Tue, 15 Dec 2026 11:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335521;
	bh=B03pqYtrdDfB1arINxSoXRVeNCSwnG6QjIlASSzBUGg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Aw7qRAxO4q5us/vbWzIMwBuibO9EH86DKLrEhiz/EAKroj+EulYtK69w9k0m1Nxjj
	 9vgpQ2qqcdI2bHTyXnT5jOII6zpL0lFTmvSeNN5aIxsmXX1SHn5hjpCcMO4cdC6Tsz
	 EZjw6JkRbT5KAn2gkwaOC3cuHw511/1fTCa74Rk8dUeu97Hk5usijVFCcWq7yXNWAl
	 p9M8gVpUEc+90S9QGCyNkOMTmfaG4c6cFqwyXE+mwJlt+gpBmEMX3/i7kEfC0gVzHF
	 mWrx2+h/Xnq0K40NiDg0+uonzV7Xqp2IyFyyul1TkC5YqpF7TVWm4zrLuLa9VI5UrA
	 IbBZPwbwzmmfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3CF9C540F8;
	Tue, 15 Dec 2026 11:51:59 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Tue, 15 Dec 2026 13:51:43 +0200
Subject: [PATCH v3 4/7] MAINTAINERS: Add entry for NXP S32N79 MRU MSI
 controller driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-s32n79-mru-msi-v3-4-6a6aa759cdff@oss.nxp.com>
References: <20261215-b4-s32n79-mru-msi-v3-0-6a6aa759cdff@oss.nxp.com>
In-Reply-To: <20261215-b4-s32n79-mru-msi-v3-0-6a6aa759cdff@oss.nxp.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Thomas Gleixner <tglx@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: echanude@redhat.com, imx@lists.linux.dev, devicetree@vger.kernel.org, 
 NXP S32 Linux Team <s32@nxp.com>, eballetb@redhat.com, 
 Fabio Estevam <festevam@gmail.com>, clizzi@redhat.com, 
 linux-arm-kernel@lists.infradead.org, ghennadi.procopciuc@oss.nxp.com, 
 Radu Rendec <radu@rendec.net>, linux-kernel@vger.kernel.org, 
 aruizrui@redhat.com, Pengutronix Kernel Team <kernel@pengutronix.de>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797335516; l=1137;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=Qmx7hmt9+GQTUWS7vcSYZyWYkJ/vsMI4EYSeMorsJsQ=;
 b=EFysCL0+rxd2RuuOBqVT+voGvbTo4/6/eg4hg0UxqwTLGVSQ/W5uOnKG7tksXTBX0G3IFYC4G
 L5SWzWvbqHwAv48DeW0CPQdr1hlpdfmtJSdO2YEku0udmYZ39iGwLZW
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 93abbb315065..df6ba02bcaf5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20273,6 +20273,16 @@ S:	Maintained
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



