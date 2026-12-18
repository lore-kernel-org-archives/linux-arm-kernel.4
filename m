Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EFA606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qb9BfW1M;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9HdJwu8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FKUvQx6wSp4OsfZccXjxWWXM4M/zh5diqIO14CrTVQQ=; b=Qb9BfW1M+dqCfHFQymuSwzV7C/
	+jcP3kwpVVrhKATUcmfIsiOcfzBuokf2sKJDjnJGNJOh/UdQUiiMTBIQ7PMEjCR6CAVKIyA4B6Vfu
	qvBFWccYDJ4QO23cp/4q2KJNFtKLQhtLJ6Viy5vuXQpMS8ovTDl8ukpml+3kLEiCLUrnkPhwwljaf
	4MDsW2k++cH+T9a0jUx2bUBVCUQDw4/QuI0eoVxSi1BIR9bahTeBZ4QUYk0qUr3H6pVCoHhorf0u7
	RKVFknLd9UNut77abSkVj+y6JW8e1k1RzKqo6iynXtQ5JXTAh3aUX+P/4o1N+fXwoXTDAOOqbEt3y
	Gq23vajQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYK4-00000002duf-3lnE;
	Fri, 18 Dec 2026 13:48:36 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYJV-00000002dRZ-0ula;
	Fri, 18 Dec 2026 13:48:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A09DE60A7F;
	Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797601680;
	b=JjBfbJalLBnRyqc5yX6+Sc/JfWJtiF4YNLxHr9KafBSw37X4WGs7UxKTAom6FgmNRAL2
	 xUGOYC/j/mNeIFLa6/ndO4Wqhzn4NV9hixrwHO2C7NjkOZuEWfQDAyTe9JeIJKZnH+x27
	 8rOsem48lncgH5rp0i3lsoJyJ+Lkb8Y8YGaD0py3TqH4+TanZJT0Joyyxid8dZLx04WZT
	 4VRCqdjEgINYFZDap6/jLtQMfTO70PHzckiWe598g44HloGhG380awi1Dkr/DFNYX6zsz
	 EcH9tJ+X0TWZYPjS1FxklxDHPTlPOYqYHzJfFbrmRsH/4Ejf51M49eJeBRlE4WfETrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797601680;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FKUvQx6wSp4OsfZccXjxWWXM4M/zh5diqIO14CrTVQQ=;
	b=cHstI31xoUN3vXBqcSgjNWrS0wn95Z1h6RhSjPcr7FjKokS+SSQxHNIZKtpTFaBhZMUN
	 gYwE7FV4EMqtnFX4QMkeQnX4Sd789/Uyp2mglZjNIyJGYemd+Rxl4E5+SjLuq849gzMi0
	 eRYe88tentJrNFpkjWWCEX+F0FuTLqdFpgiNBdHROdXkHFO0UiiKnXjv3sbaRrME8vxr+
	 8DBtua0F/QeTV7PjaPxBw2FZajMdS3uMgomwCK7rnp4WZjI0NFbCN9WzaE9vrBujMTRDb
	 0RmKfSJHmiItFSmMMFmK7NU6x9Rf1x/0jgqcU6wTRnLkIbykLqHQVFjya9qcAfm6M9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DBC341F000E8;
	Fri, 18 Dec 2026 13:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601680;
	bh=FKUvQx6wSp4OsfZccXjxWWXM4M/zh5diqIO14CrTVQQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U9HdJwu8MtKD4+LbJuMGRK66mr9YsBUiH7LI4on2itsIzYJYadZQhX7lG8KdIBH3s
	 KGTIT2qgSxPZc4QTBWKMk1SZapPaK9nQt+FbzuzGsSgoNC6zi9VI/mNKWqvWNkIN1U
	 +hVu7xTTUrnw2zlOcy3UHF1A/CnZva5+UpEduqiRjlrvNMQCFilDcxDmUxjNsN6IKx
	 gfxF/wdcdieUzVHOt2YvP9I7EvvxXHOCXNhFKjD3Mr8n2lgbbppdEp9QFpBzG+MuuY
	 yt+DglZGc9XZ14M5qmxnU3i6CobAIpAX//kaeRFLBYZO9hKgJ6KWSBtUFo2sxmd1SO
	 7PgY0v7dNQMUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B4CD55317;
	Fri, 18 Dec 2026 13:47:58 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:47:56 +0000
Subject: [PATCH 05/20] arm64: dts: amlogic: add RDMA interrupt to VPU nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-vpu-pipeline-v1-5-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
In-Reply-To: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ao Xu <ao.xu@amlogic.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=2005;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=hIOBSOnOHs8ehMI1+3cqoU0ObDAPosobUKHOUHr+KTE=;
 b=3yZX5WkoQ0hvo2HsKj5YilkiBO+8NqJyVrzzrbISAmsyFV8UORL+azn3h4KiDsPAZa+mo3IR2
 ENO5OcKxl3YDLELW0xlvagHATLCgVNPCkGG2ajNm5s5PJ+xS71F+d65
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-Endpoint-Received: by B4 Relay for ao.xu@amlogic.com/20261218 with
 auth_id=1920
X-Original-From: Ao Xu <ao.xu@amlogic.com>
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
Reply-To: ao.xu@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ao Xu <ao.xu@amlogic.com>

The Amlogic VPU has a Register DMA (RDMA) that can automatically replay
register writes on VSYNC events. The RDMA completion interrupt is routed
to GIC SPI 89, separate from the VENC VSYNC interrupt on SPI 3.

Add the RDMA interrupt to the VPU nodes for G12 and GX SoC families and
name both interrupts, so the DRM driver can request the RDMA interrupt
by name when RDMA support is enabled.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 4 +++-
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi         | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 434df25f6247..7c852a0df90f 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -2172,7 +2172,9 @@ vpu: vpu@ff900000 {
 			reg = <0x0 0xff900000 0x0 0x100000>,
 			      <0x0 0xff63c000 0x0 0x1000>;
 			reg-names = "vpu", "hhi";
-			interrupts = <GIC_SPI 3 IRQ_TYPE_EDGE_RISING>;
+			interrupts = <GIC_SPI 3 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 89 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "vsync", "rdma";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			amlogic,canvas = <&canvas>;
diff --git a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
index c1d8e81d95cb..b8f87b3a19c7 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
@@ -655,7 +655,9 @@ vpu: vpu@d0100000 {
 			reg = <0x0 0xd0100000 0x0 0x100000>,
 			      <0x0 0xc883c000 0x0 0x1000>;
 			reg-names = "vpu", "hhi";
-			interrupts = <GIC_SPI 3 IRQ_TYPE_EDGE_RISING>;
+			interrupts = <GIC_SPI 3 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 89 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "vsync", "rdma";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			amlogic,canvas = <&canvas>;

-- 
2.53.0



