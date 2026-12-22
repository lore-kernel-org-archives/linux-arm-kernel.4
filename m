Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09305606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oGgFEMgo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQ2M5Q/7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R69QqSrjkzYV/iE99WLiCOD/nriiE5Y1WfVgqPJhmz4=; b=oGgFEMgoGYlMFjiAhOj9pP4XrP
	Spomki9ocuDSTDdqFLsNwuN5+q89UlcmwXrGyly331eKxiKAmjLx9WhFkogQXg4s0vPE6SqirRhtx
	ghUekumGAnN4AuzQ8Cd4Y4dXFK7KhhuALUWpC1+KRyCrb7VWqMBicCq7l0y8+nTe7CfGoDIF/BJfe
	Tf3c9bjxJdyfCiitU7zSsqtvja6XbPmdJMCie70AZeA6W1jIurVjlaS9I1zPIjXDoXX5t5yAc1v/+
	svvj/5ibXcBGFZufsnGxXK6ofjRDeMU7O79eL8pMbf6qa90fvsRNZum3sB6oh7O1fIUSeMuD96s4+
	yA8c5JRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvr2-0000000AC8R-0MVC;
	Tue, 22 Dec 2026 09:08:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvqO-0000000ABmx-3orB;
	Tue, 22 Dec 2026 09:07:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7C2AF4424A;
	Tue, 22 Dec 2026 09:07:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930460;
	b=ZCz/il/IU9VZ+li8CepGvLs1JSOv7G6gW9vC7yZ9DbtmldsoqRduSsL7HdTrpygeVz0i
	 P5JWD62D7pi/eW11v+ooMXdqXkhdCla9QfgQXl+TJM+pJdvdqhCuVvDJ5j57xCPi5GI1f
	 GmC4hAxK/4zJTIh/lGluuwUI+N2Ihlv0vDFkSh2Q5fUOmwxaF0EP2p2rGJ9e5bvqG0C+I
	 mlHPm/vz/gxjsTRH2Jg6snDnTX60iRtWker51Kb8u5ctE8Gtfd7DuRAHeQn/monh+W2If
	 5b7UP1LGKu4hvyapq7OFj5taNUYZzf4Q7aUV+bdCR06pNO0sMsDRAVZ1Hnxmg2B8a7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930460;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R69QqSrjkzYV/iE99WLiCOD/nriiE5Y1WfVgqPJhmz4=;
	b=z7QedG/45Vx4oAdAPRX7k2SGC+MlpQrcy+OScdCsSmsCJ8SmP8YUWIw8XMoWvfA0bJJA
	 qPjX0fcDOVM83yupc7tj4I7u8/86tVHsi2zPxnSsq1Eyzi1EU+DsaJ5a5LSEuklWBotIH
	 X1C6JSEtNze2I9R8nu/jaxRXjNalxPsWuqdP4cMs/ibYZi/W9ZFt/HUlR4uAjze0rmm7u
	 RbtoLb3Iv+V2RTHZmYsvNSq4PtzSzdN1QtPHq/frQbuTUwTubLRinC9bZ3sIKKDXv0Tk5
	 Lj0rzt/5dRwlOQ+NYS+aj9EUKvm2Qn4QkmUqMJ4oczF15xn1nQTGaEhmqz9/sjylV+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DC80F1F000DB;
	Tue, 22 Dec 2026 09:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930460;
	bh=R69QqSrjkzYV/iE99WLiCOD/nriiE5Y1WfVgqPJhmz4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kQ2M5Q/7FMDlgtqaSswub5+xP/dAtqiYvt7nav/OM1GHS8EVuRMEMe/oDsJO8sq5j
	 oqr0NgYCULfltvn+mj/Xk9mMQ+zHScHm74ma9ctOPPv3v0nVNltxiSC5cn8GGhKNrS
	 HXj4ROw06dw3bECd1A1Zqz/Mxv3ZOGresnCoVyhyHovLAv+D81njCogakdgbW1UsTU
	 DS/DbZenaBeGvxealE9lQj2y3fDN/vy9bIpIAKho2+uJcpd859UBieye5kAWdBtjJ3
	 iCoEYYOg3e9he9p83cBtlOj3OZV0BDwS0y0IgbiyRP7NiY4l3P8245eIhzCmLm2jEy
	 qcIoqUD6vSFXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 65C0D566D3;
	Tue, 22 Dec 2026 09:07:39 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:07:38 +0000
Subject: [PATCH v2 1/2] dt-bindings: interrupt-controller:
 amlogic,meson-gpio-intc: Add SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-sc2-irqchip-v2-1-7e272c4024ac@gmail.com>
References: <20261222-sc2-irqchip-v2-0-7e272c4024ac@gmail.com>
In-Reply-To: <20261222-sc2-irqchip-v2-0-7e272c4024ac@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930459; l=992;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=HJQqzNTbSMRd8G3JrfAAmtumq3t06HLYt7aGn83QMWI=;
 b=OfFadFGuBu3crhjltrh9zLQx3Q1BllRGIGFAMaYCOuxPErRFIJI+9tUkMrka54/yCkmCDs2ZL
 T/64s1RBU8gAChZcphpMreNnTgNZHtgP/EoVe7NGa3wo9+nguo3eh+w
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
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
Reply-To: msingh2127@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

Add a compatible for the GPIO interrupt controller of the Amlogic SC2
(S905X4) SoC. It is S4-like with 87 GPIO lines.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 .../bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml
index d26671913e89..eac649f4d057 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml
@@ -44,6 +44,7 @@ properties:
               - amlogic,s6-gpio-intc
               - amlogic,s7-gpio-intc
               - amlogic,s7d-gpio-intc
+              - amlogic,sc2-gpio-intc
               - amlogic,t7-gpio-intc
           - const: amlogic,meson-gpio-intc
 

-- 
2.43.0



