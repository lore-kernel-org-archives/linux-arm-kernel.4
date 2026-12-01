Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80482606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 20:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vn/vyowS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDARc9dV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F+x2PwLAjPrbCzk9q6z5WJDNMSnMbVNNLFVntaUjHWM=; b=Vn/vyowSlFs1HF1ISxDnVPhArO
	FTiBpvQn/386cfXAKFSVtcGq/Sd9e+UTo71p7dVz4p7btz3cD1L+0CWQNgkWFtR7dr4/PCPL1JvXX
	+Hy5Yoz30YwgrhbHOmX3+g1ybRNyGIc6kQ93zhAoBYvlJeUqXfm6R5JyXvn9qBNZPSrv09SnFy7zB
	8Hb1vHG7HIXh7SheALvore2dVN4hrtlRAtTEz7Ms0AznJsTbntMJrasF/isGX4UwodORisybnpm4u
	e7GfD7gtbxsZf9aQKvArYcWeFdyEaahqd+1qmFE62KdIIpVdAKULBeYbuwLQZBSGuWa6vDbMLdS/Z
	H4L8uUGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUEx-00000009KVJ-1qeI;
	Tue, 01 Dec 2026 20:14:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUEr-00000009KEt-15dx;
	Tue, 01 Dec 2026 20:14:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9D1B943BDF;
	Tue,  1 Dec 2026 20:14:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156048;
	b=PjmbrUZNEKxJ9ZZ7mQeg5JN7B8ej2UNXwW9pB79tbCbQ6vODyu55KnivWhfNlV2J8tEH
	 nXudyS1toaHttdWibrtB1Dah+U9VrQbayDY9Ru2ZnkwYczXe09FZ3sjy/DlMNk65SpLTV
	 xCkbWaSOS8OEY2c1wKTR6saAD+r/01hKZ5OtwRQkLtkNGNutKXFVXtCOL7wq/pBZbqRfY
	 WJsfPYkYmQMbNco52ICjr6Gwz1CyGJecmFa/HT8T71Ak/2kQI14MBKMcIAZxb6wJB8yA1
	 pk5aOtntDovssvYRfcLNsonGUWvQ4KEwqa2qrkPbzqfxFKh53hDixu6KnBGmhGNXS9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156048;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F+x2PwLAjPrbCzk9q6z5WJDNMSnMbVNNLFVntaUjHWM=;
	b=XAZaeayTBZISYFvB4qKEi4sWauPw+Q9lkkTlrLiO80FJX6KrdDuTvmmhZg+mRhHjV5K5
	 MMEaos2KsAlZ3+NquhW0PTvabtO9u4aP5qYp4kX9YUXvZWfDSdf9tueoJ2h/4ISlQW28N
	 1O1wobOj98o2CyAglzFfufRVLnPNXES0fr1Ds/umSSg/k5+Ofb2lVu8nYmB0uHiGmGY3s
	 JOsUx939svOvpMxSLTQAlQ7etCe4y+1lPamfwgzjEsOeqJgKvXQWh0d7ixYJMz1Z+63zG
	 w3pnKikpHlEC+StOawWbKrcuuM5253Rw9QOf/TF0qbzB/u+rBQb42IJF+1DQ9DtI+3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4A8C61F0093B;
	Tue,  1 Dec 2026 20:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156048;
	bh=F+x2PwLAjPrbCzk9q6z5WJDNMSnMbVNNLFVntaUjHWM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hDARc9dV/Uuha1Wdxm3ZxLxmkPxdYpR8xq8j48HXFTl+2bugtJ0CIpG+lEVs1ZMLy
	 fu+FgYFbeTKProFsYvfzUordBcSthYSzkYd1RxflXhwZYo8SNieaIOt70i65dSyQA6
	 tMNiCl3ZHkqXI/guLkj36Lac/ll0Qsm3ArB5PqdF/CK/AfznrBp4ASBZaQNKou9UH1
	 CSslku8FF1VUC14++wbZAGzBYgA8n/Muuszog6HR+4mxgvitWNm4krIuMxJgeIf1oG
	 uTDa8wIXd0YeH6lm1YKuuODs05MzgFQe79wHjtQOC/GED3jVPw6BbyQEhuizo7grga
	 MyY1pBjSP6yzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D2624F09B;
	Tue,  1 Dec 2026 20:13:43 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 01 Dec 2026 21:13:01 +0100
Subject: [PATCH v6 13/13] arm64: dts: amlogic: Add HDMI TX PHY node for GXL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-meson-drm-create-hdmitx-phy-v6-13-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, linux-pm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1057;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=TFGa5SxijoxB38z9y5Y4YuneIBTuAGuYveGpcUNGzi8=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQza/Vn7QL+34GWeUj3v6+75/0pFbsmGNzTa5CSpiM54/a
 FKMaQ/oKGVhEONikBVTZOmfa3ni3eWjZ77uUU+BmcPKBDKEgYtTACYybRnD/6gEyX6ZE/Gi6w2W
 F79Y3jH1tvOmvGPrxTZ0mSv3lk1StmL4zWJWM6Pp/cmYzKpNp9fcauCsClndseSTdI7SqY6rpVY
 PWQE=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Describe the HDMI TX PHY as a child of the HHI system controller, with
the amlogic,meson-gxl-hdmi-tx-phy compatible and reference
it from the HDMI TX node through "phys".

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index f257fe3860f7..bff4fed29c53 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -328,6 +328,7 @@ &hdmi_tx {
 		 <&clkc CLKID_GCLK_VENCI_INT0>;
 	clock-names = "isfr", "iahb", "venci";
 	power-domains = <&pwrc PWRC_GXBB_VPU_ID>;
+	phys = <&sysctrl>;
 
 	assigned-clocks = <&clkc CLKID_HDMI_SEL>,
 			  <&clkc CLKID_HDMI>;
@@ -336,6 +337,8 @@ &hdmi_tx {
 };
 
 &sysctrl {
+	compatible = "amlogic,meson-gxl-hhi-sysctrl", "simple-mfd", "syscon";
+
 	clkc: clock-controller {
 		compatible = "amlogic,gxl-clkc";
 		#clock-cells = <1>;

-- 
2.56.1



