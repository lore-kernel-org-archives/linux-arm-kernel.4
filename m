Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B49606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 00:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ApwNm0nI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHn3skaM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NFcW8yRtj2lWNa9Z/vrSM8KUuABgFXoBpf/8dQZz1Gg=; b=ApwNm0nIQ+MldiN45WTXEfkYrm
	NTQzBDZjon3XBpyKuk8plFVwxOF/e9zAS7IsBxJzQM3lDaNdC04/41jPdeeG0PbxbCqDyKidjnwxr
	2wm7MLPAAV4RLyjk7PHLv+8dptXf/BMa0JOhhMFMNNLbAGb6STiyraEFemLIuvD6yK+uA8YJyUhSB
	K1wscFO5fRiRI9obKtsC5XQaqqONIcr6izPewfFX436UeUY7R/ZjXxIxxT6MDX1HPzPwan+26/wgi
	sbAUbZK1SAh+x2wekzRrVakxOlT1N9k0OYCNSsdiHNKIpOwEJql8Zq8DTYk0qN4W+rwIADSvQahcI
	aTNAtRHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeM5g-00000000siw-0H5P;
	Fri, 18 Dec 2026 00:44:56 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeM5d-00000000siL-0diQ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 00:44:54 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-386bd881d39so2743195eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 16:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554692; x=1798159492; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NFcW8yRtj2lWNa9Z/vrSM8KUuABgFXoBpf/8dQZz1Gg=;
        b=mHn3skaM0c8ys/4QxxsqxKnaBX6FDX/H79M1W8N1I4MzxJe/gD2cwqWV/e+xHNzIsp
         0sfBNQLUNlCdpZmGXgewnrQl1PZRxpAKNG3/Y7dGXOAhatl55NvhZwWOTeyXi4J6pbCn
         l62Flt7ZdSzCYfBO4/LOvBcdPrmZv8T93ztTAYWNtncYUSEdKfEZ3DSESEaOocGbUovP
         O2OX/VAYqG7lCz/LzVNfv9Y0RZgkJnJHJeykoZPGzpY4ZsPm3M5cOJMt7CX8xPtl90b9
         Em7TKZ4/iVfKaUSkZRUmh06zyZas+jTO2gqHaJyAXxbbgJ0jOmEsypRNB7qZbjbIoN7M
         oCew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554692; x=1798159492;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NFcW8yRtj2lWNa9Z/vrSM8KUuABgFXoBpf/8dQZz1Gg=;
        b=S9mFSOfGVy2CGkdSiPg2PeJcAS+qVOVGL2Z2KtS89RqkeKSUrGdTptpU68PHX5sYF2
         4jMKDSyp7oNqpHZpHVfMoQkZt9jwL9TCsP6hAd623BO7Eo+IUJD3TGISwlEqjMsl8d9r
         d63LEjgpmIusUKfXm7bcSHxdOliyHvMjfczHPpXFUU8MlsumS6wElk3C3BCk9VBaiqk5
         jjpHd0/qzZgCQa/2oaiuehXoCtsXyFokeiPsTlVkJWwpJSoi6Hl1hg/wA0jQNenWgmar
         zIgu6nSjF+3WqFbuV4cPj9nL6o+71NZIDyw3q0He81ELAuAPbr7pGcnmoDLdPQnkg6MW
         DUKA==
X-Forwarded-Encrypted: i=1; AL+hErHd+3O82Tip4RQfKUFmB+/GOovENuBjhL/CECYL9nI2+bD3IHg+3TD4mlU8SEQ2Q2UUXjg4TsCTgn7EnG+4Lhdi@lists.infradead.org
X-Gm-Message-State: AB4q+uGXhL2VGZ//3XJOMQ1bMhNK9daSggWYSlVdL5yniYoLHPtVhNEf
	/bdAo5O/qpqWgzl6Va0X6RtU3Gtb23k7wihmkV9QwovUOO2Bzf/4dw+b
X-Gm-Gg: AZFdTZfWJl/WJs+XtyDbD36fcK1+QTttphm1utbXAOtmuJg6dxLrUA8042OE/pPs1lX
	ti5nGlQG/2kMjxEPCvvRDiG1AZprRb2klfLjM+p/Z98G/k7yxRICPQWkwJ6Ee7pUKC7TdLuyUjD
	BOjAxeRDTzCTCeQTCzZfjmMYQ8sk4lzZ2rA+cjsJlS0nJNKV9TaW8FknXbuqYXZS3boYToM6NnB
	tCDou0MgfVe3pDCZwfbk7XUt5uVdC7RYzwCfRIac2x2wgGC6HsjX85NWq9VbeJ+RdkiRGmkUlbX
	vYCBTaHtZ+wRfvVt2TVp7moJ2VCCmbawFyK0pluABk8NL5SiXD8eYUZlJKfJGyZOQPOlBLNssQp
	FeCY4TcXTIaFh9wVARzOWr7TonBfCm1PlFRoExwMuHRD7+GjFqicK9EAZJFGSaveupJu+MctwHI
	oJ3r9o6TcnGkiOhLwpN3wkt9S4u8hoJaMci5j+j8AFloMFvGF3H74FaBigd1Ah5A4Fpbb/z4Esy
	uJ98vJHdlds7JlsXDWu/ceVReF4jazill1XzwA7b5YFlLEMI02p4NVvaa1X9kmEsaOtWciOQoeT
	TlHXeO1Wm40jr4+8WPnk9seaCr4M5oQXRHMjd6AT7zD3tSWWayjcIroMHcDXvUfTlDcWhjPWYLE
	zFFFeAOPdK+9O5omWL2BoKRkj6eulvonQHT/wRLyYXMNy
X-Received: by 2002:a05:7300:691c:b0:376:6530:248f with SMTP id 5a478bee46e88-38a7261a7admr4461772eec.24.1797554692148;
        Thu, 17 Dec 2026 16:44:52 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:2452:deb8:b338:9ba9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm10577700eec.25.2026.12.17.16.44.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:44:51 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH] arm64: dts: imx95-19x19-evk-sof: Move the CM7 node under soc
Date: Thu, 17 Dec 2026 21:44:44 -0300
Message-ID: <20261218004444.222895-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_164453_197004_3CC49662 
X-CRM114-Status: GOOD (  11.20  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SOF CM7 node and system RAM use the same unit address at the root
of the tree, causing a unique_unit_address_if_enabled warning when
building the SOF DTB with W=1:

Warning (unique_unit_address_if_enabled): /memory@80000000: duplicate
unit-address (also used in node /cm7-cpu@80000000)

Move the CM7 node under the SoC bus. Its identity mapping preserves
the SRAM address used by the SOF driver.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 .../dts/freescale/imx95-19x19-evk-sof.dts     | 34 ++++++++++---------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts b/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
index 264703f6eef6..7058cab01af4 100644
--- a/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
+++ b/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
@@ -8,22 +8,6 @@
 #include "imx95-19x19-evk.dts"
 
 / {
-	sof_cpu: cm7-cpu@80000000 {
-		compatible = "fsl,imx95-cm7-sof";
-		reg = <0x0 0x80000000 0x0 0x6100000>;
-		reg-names = "sram";
-		memory-region = <&adma_res>;
-		memory-region-names = "dma";
-		mboxes = <&mu7 2 0>, <&mu7 2 1>, <&mu7 3 0>, <&mu7 3 1>;
-		mbox-names = "txdb0", "txdb1", "rxdb0", "rxdb1";
-
-		sai3_cpu: port {
-			sai3_cpu_ep: endpoint {
-				remote-endpoint = <&wm8962_ep>;
-			};
-		};
-	};
-
 	reserved-memory {
 		adma_res: memory@86100000 {
 			compatible = "shared-dma-pool";
@@ -32,6 +16,24 @@ adma_res: memory@86100000 {
 		};
 	};
 
+	soc {
+		sof_cpu: cm7-cpu@80000000 {
+			compatible = "fsl,imx95-cm7-sof";
+			reg = <0x0 0x80000000 0x0 0x6100000>;
+			reg-names = "sram";
+			memory-region = <&adma_res>;
+			memory-region-names = "dma";
+			mboxes = <&mu7 2 0>, <&mu7 2 1>, <&mu7 3 0>, <&mu7 3 1>;
+			mbox-names = "txdb0", "txdb1", "rxdb0", "rxdb1";
+
+			sai3_cpu: port {
+				sai3_cpu_ep: endpoint {
+					remote-endpoint = <&wm8962_ep>;
+				};
+			};
+		};
+	};
+
 	sof-sound {
 		compatible = "audio-graph-card2";
 		links = <&sai3_cpu>;
-- 
2.43.0


