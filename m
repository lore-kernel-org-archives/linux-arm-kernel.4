Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26CA606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wr3NGhim;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Giyb1wFy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=; b=Wr3NGhimQdpf9d
	knFEETklk+ejIogb+ExSpmHP28yUUzeM2uJ/8iE5DHOECIzeZTrRhHZLGpombedmtEkq68ArOAdvZ
	jbkgHj3m1lFJTri+6f0caGGJ0EWFMo1TyQEQMhrTEHXzZ/r0FrAsD1jBYF+J08z6oeb3JgvR3eoJN
	5/ho/9Hkg5fVARjG2ugjHre7psIIzJJwJM77Kae9GXepHxbuQK6QJpAqh45zREAqB/6OCFGtTqwEB
	RElt3RgSKIN3sDyCfQ4oqTtfSPmcvhY05H8t8J2ibFCvUTNnUyuZ4u/rfFcQD1IuL0NlcxpgIu8v2
	XzG/ThU+4jJn6gO4r6SQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfpo-0000000CIN0-3nTy;
	Wed, 16 Dec 2026 03:37:44 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfpj-0000000CIJD-0bjZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:37:42 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8dfe501002eso984907b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392258; x=1797997058; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=;
        b=Giyb1wFy46bP6BixJq634gvvUBwmXmucRYZ38VNAIIBokRSKJeaaetfUKi/WgzshHC
         +KQJ6CqllcAPaHv/lrNqCOu/upHWpx5b+wq86/7lZnkrgri1WZOkYtYGtHuq9UAqtTFk
         tt4p4dla4ygkjBb9KlIYjnUolVqPq2cpykOlFPCcVd1Uqz5C+drzQZ55PpTSaisikNAK
         LmLe/Vi0bkMoq5XEKelWreF7IBR6uIDJvIgOYHiIVK1S8UUlQnJ27bfrgCtgf6JNvGWr
         y3Ma49+ZYGJpLvzBqzCr0qptFUzv9IOiAsQUUtVBKDTw+xVRDZvrKeAgY3OIKNRT5TsZ
         P4dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392258; x=1797997058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=;
        b=z9KGa97d76EOKSmReTm1Fmw298mfI+MufPzu3nensFc8mBn4+ULEaAAKUX1g+Mpiqp
         Wndj4beoErfR1k3QgEOEDOSerR+yIRyNCd4VRbx9d5bBWzEQd/z32QrehwHvys+VdJOQ
         JB809uxtNHxNXdc236IPwOCwBiyGtK6lFSXF5r1ovmY9E3mtyyLadPnOek+PPqMYu5TY
         WH4X4a94LiARv/C9aAYxBbbXEHYDzQfefwDkgbLVmFFiV/9GR9hhXgV+4hA5um7kAJHA
         /M2UlRd0hmXZmKroXYgM6hENN3X9d1VGjlrv56141vpL6hpCv+Xqrni7zWq0ANl7BhVG
         bE/Q==
X-Forwarded-Encrypted: i=1; AL+hErGKav7oFHZFs8tJ/71l8K5f0LPHTofCWWf2w+svw8h3sdhlNaswFM3PN6yHHP/E8kygcxZvST390IgD2CuV3tU5@lists.infradead.org
X-Gm-Message-State: AB4q+uHJe85baidjLI34lfujDJBy3z/8ycKl9aMfOJ1fxKeAg9tfplCc
	4OeBVH/crQmYiB+NfkhLNxsF3cIwQXEGsieNTtW/Zev5mtVGR1+bVysh
X-Gm-Gg: AZFdTZfw/iOvFFgzY9p+pixeGhRFRf5kzgaMrlyzyEAap73FT/KDNGYY4iumTVq0yq8
	fO9grXpQ7iHZ2l8bPtrWOt3Ej0KX9WEDWH9qehDbMHLppp6rDb8UKJueDWS1gZbtvULr6AcUvnh
	cNQQwLfqgvFW5F75Vb5t88zfiw24URaElEaBKBroZxbh5OoJcOnm+GfSMCm0msEiqd/ni4UCYss
	5mM/vMAPPOKm7M04d1EWzTBTefwnntHFcBo0C3QNhH7j4gh6CgBj1kHTTKX32TZARo/NlvAIq5t
	Ihvr3bq0XXLoNU++m108pf/ATquTq/T5TuxWbQwsdUrwSwsAxfrQagxNIvu2oUFPeg7BDVvBkEm
	sRyUXgCI1s0+Ja9bygVH7Nalgn2CBPpuzPnski1XXUuLx0q/4//l5PVAH03rirs8q4Qaf12wWnt
	+1vkMwkv4Yj6sfBq23PpMKRW3gITtBzhGyD+5KPLG1fWt45mhpqMtl1lpcim+VN2E5t1Vo+YKPA
	1U0Trimsacc34ThiB3Fa2g0VKDYV9iWahs8493EnFF3XrIlQt5mzs93nuAX27OPhmQVy7YiTrjr
	JfYTBZjTf9pS62PfspxE/LLGEsjor2bkCdkHEsFKWqIu7NpVhyacuOSdD90DKYnAtt6+
X-Received: by 2002:a05:6a00:1819:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f08d6c5616mr935634b3a.35.1797392258079;
        Tue, 15 Dec 2026 19:37:38 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:37 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 3/3] ARM: dts: aspeed-g6: Add SWVIC and SSP nodes
Date: Wed, 16 Dec 2026 09:06:59 +0530
Message-ID: <20261216033659.46486-4-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_193739_196001_751314F1 
X-CRM114-Status: GOOD (  10.67  )
X-Spam-Score: -1.9 (-)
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SWVIC address and Cortex-A7 interrupt routing are fixed by the
AST2600. Its SSP also has fixed SCU controls and can use two of the
doorbell channels for queue notifications.

Leave the SSP disabled until a board supplies a dedicated DDR window
and opts into SSP ownership.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi | 29 +++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
index edf4b74f5aba..3b2e66c2460e 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
+++ b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
@@ -72,6 +72,35 @@ timer {
 		always-on;
 	};
 
+	swvic: mailbox@1e6c0000 {
+		compatible = "aspeed,ast2600-swvic";
+		reg = <0x1e6c0000 0x80>;
+		interrupts = <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 187 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 188 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 189 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 191 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 192 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 193 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 194 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
+		#mbox-cells = <1>;
+	};
+
+	ssp: remoteproc {
+		compatible = "aspeed,ast2600-ssp";
+		mboxes = <&swvic 0>, <&swvic 1>;
+		mbox-names = "vq0", "vq1";
+		aspeed,scu = <&syscon>;
+		status = "disabled";
+	};
+
 	edac: sdram@1e6e0000 {
 		compatible = "aspeed,ast2600-sdram-edac";
 		reg = <0x1e6e0000 0x174>;
-- 
2.47.3


