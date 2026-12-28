Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E49B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NFRdqRQi;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=SwhfrGJC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6r2VyUCNmWEsS3jt58ZI737c5Tz/oKlb0VbJP9iNC4s=; b=NFRdqRQiN3/Afv
	qfkWUT5QBTkmoUSUJfTRNvsohIrChVKLnm8C2BwS7bXxQbNLkYZpVu/829rjlGlifnr5pgjUfmzKD
	K7iIP5Mtun7OfB4Ukpe5uz/6wie6/yXqNLUaqUa+q8LBPANPFrbGWnUBkLV0U7O5mhbWv5hzt8rgM
	tMNj9iuud07rDwz4NMxHQ08vaK1k41IYvjpo+UkI9gkAYGHNyZHRPyAe1vU2M65YspJB0KjtvJdPN
	bmech6ghPQLBqzUKN781r2PVg/7OSeZn4QojKVIX0a0+5BHWqhvjRZuP1/GLJzpcVXy0gE5SS+luy
	2zN7e0YoHMm0gA8X29dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8eK-000000024e4-1GAT;
	Mon, 28 Dec 2026 11:12:20 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8ds-000000024R1-2CGd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:11:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=6r2VyUCNmWEsS3jt58ZI737c5Tz/oKlb0VbJP9iNC4s=; t=1798456312; x=1799665912; 
	b=SwhfrGJC4poJb54du+w/TkdsDTqJbYdEzJhoO/Efb/34m/LbmBzkORCB/qQRGaGYidaTBnNF7F8
	pZcIBhkJ5z+rYwHfTBl09Lk6xlUZ+OU5SM5A6kldoXxgCXfbMC5U19urNnFp2JbYiLMdhUvn0u+uM
	+GIMNWT0/Klo0pOawzN9CGDEwlin+qjxN9nLpfZSrXrUoveLvr0oi+iEApNvPP0b7Fq2r58Ser6os
	pqd9RWSIydvbG6a8aGeZLQUSf9A+dgS6xgW0/GJROEXQx9Bp9DBuFSyiQly1dxoDrH5fFJkCinHJD
	adfgKJBzjORS9mallt81U/pvX5DlSHxtBPfA==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:10:02 +0100
Subject: [PATCH v2 09/11] ARM: OMAP2+: enable shared gpios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b2-panel-via-bridge-v2-9-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
In-Reply-To: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 hns@goldelico.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=757; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=B+HNWGxoSQI7ehKxFRPKXbGvEJ7gRA/r6xyjrXu3hVc=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOtc+Zw2rab04NPQA0Yf3mqlGiyuVQvREa2E
 Li1Q2pTObKJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDrQAKCRCEYUX6QCjc
 8Yc0D/9T3tGBBVeh6TcUQsx+FfTtj2RdUuahaU4SRMQYDwxcrf3FEb5WSriVOYeHAiUuLyEJaBV
 DAqewa9Hs7P43F9gXrJ2EyAGcKmlQYOdbqpW43qzmCNSPYJXabAQxZN9Ecr+JMcLI5aYtK8WI8I
 9+/aZkYB1nnz5Ke5aTuF21tK/PENhj0bm0vD5WORFxK8sla8aSfnu1wfiZv0yxPtd8x/A7gXUnI
 gg6rtDlkayvRGZfkH7XSBCwsVJNWOegxNAuUluO2rxltkraTzh2Q2r3X/gr474y+//6y7yijxWa
 UVYHXZsz4L7gC0cqNijmRavpaoiP56onx4Vb5MoyH/mPlTpgkkxwy/0SK9JbYqQ/XAM7oUTTE93
 kE88qr1jErWyVMf4Y3GXSquhWcWJzzJjzKxcdi0EtvtLBoEsG87wcjB/WrpJm91I15bD0QGnBmb
 8a4KgjrYE/EsHSad3Tj+gM+gyRhW79D6686tMj+GcUpCFaFdIRFpyux7oqganXgB8T5mU9AQi6l
 9LaurYU70Bdh16PxlFuhofGN0flyjgUKOgcpdGCT8y5UQ8HfuYdu9R0RyE1m9eY8nEGf1Qnyclz
 6sC3kL/gKY/kWJa2C4pAVPCNJi+KjVmsYlJ/Ucq7WJld9elO/0vVZo9O5LnTJ4BZ3YKv4tvBEig
 rh0NlZIGr/q5PWQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031152_564491_D97BC821 
X-CRM114-Status: UNSURE (   7.84  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is a shared reset pin on the Epson, CONFIG_RESET_GPIO in combination
with reset controller does not help due to not parsing of gpio quirks, so
enable shared gpios.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/mach-omap2/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-omap2/Kconfig b/arch/arm/mach-omap2/Kconfig
index 79f8afe3a6bfa..c137e5e8f9caf 100644
--- a/arch/arm/mach-omap2/Kconfig
+++ b/arch/arm/mach-omap2/Kconfig
@@ -35,6 +35,7 @@ config ARCH_OMAP4
 	select ARM_GIC
 	select HAVE_ARM_SCU if SMP
 	select HAVE_ARM_TWD if SMP
+	select HAVE_SHARED_GPIOS
 	select OMAP_INTERCONNECT
 	select OMAP_INTERCONNECT_BARRIER
 	select PL310_ERRATA_588369 if CACHE_L2X0

-- 
2.47.3


