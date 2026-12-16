Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4447606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bIkJTW8o;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQyDVFRB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XqB+QnmWu+YkWcUxmFEAmgpmZQOGUuX0FQFaLKDWaEY=; b=bIkJTW8oqraA3h
	ckf9RTClcqe2lCHHToZWVBmz3dPz3xb96/pQICVhRcfDmLTML8m6wyt+wr/U/eDGFHTuTD6wuzVUc
	ullj/LsyoYZxEdQiBj/TeaE38XGWF/ze6EaSjHTF16j/hPUnCm7Xy8iV4Dz9ADxRmpIG6Rtcxlx8E
	YL292O0y9Sib5+MC6Ra5GUdr3vHHNiaOLnE9HlKdQ4FTEohyMjvTpZ3rKswicVbjNa48o0cY0li+j
	ta2lXqA9YugEjpz6kIdnmHILJAQwtV1WrT6GekM+z04LbL4ayJ5Aw8uXFhafkZd7T/bU8W+lSTsfO
	cpoaH4eOTRl7/rjpALEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7F-0000000Cu5i-0Fkx;
	Wed, 16 Dec 2026 08:12:01 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk74-0000000Ctqp-1xp9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:51 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so4318185e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408708; x=1798013508; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqB+QnmWu+YkWcUxmFEAmgpmZQOGUuX0FQFaLKDWaEY=;
        b=tQyDVFRBPgTH3mmKtDO1ltZ1miTs7eMXWsW2/nFWbRHPk1IXYrCb304SxP15vgEqDd
         cP8bVKY/XUhoIHrnq3VuMQebxKj+xRtD43+VwfZW1wZPsZqOFjWXQOfpUAqZlDn/LOr7
         fpL1s3a5GL8qRWBGOFt0z1Tl11u5M6lZVa9DSPNiXvjPQoqrlRbjb6i14WMfmS1qbIYk
         sGaOuUTTEqbQq75AnbA5iljPjGInx9bwCIlPEQ8JE4Ur+6/fmLG10HRFYq3b/ONEqm/i
         SphOpaxtqpbHAdjKHima7TTd9PXBrtx2m0dVzF5uY6wu8U58THmOji9QHuIzenKDT6zP
         zXEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408708; x=1798013508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqB+QnmWu+YkWcUxmFEAmgpmZQOGUuX0FQFaLKDWaEY=;
        b=kYQD5XmtPZPhAyrRPhN72iZHpNT7+QuAcBYHm4l9d/f7bqxrL/uQIpV2xOKxF7RicH
         V9N6ylqvwvZcwVbjNd3gPzbQPXDddHKAWCiGGJRXPEyHw+xdYlqFBUJQ45xOLKhmD7Rs
         JeBZC/1E+HCqqFLADQT9fi6x07VRNIKWvjkgrf2Et6tfxE2krJucttgBWtiilo78eFmb
         a2HOE6RB5TAbQOBsmTDp9wbHwgz8RdNrDrf0aZR5oZJ+f4PiYXwp2qDq5G6tDBCbY6GR
         vOHaL2DKe3NHfgOhBDOd142fx66PY0aLnuNUdsOy8j1KcZjbRIaJZvDJpoKXMrDWSCbS
         mjoQ==
X-Forwarded-Encrypted: i=1; AL+hErExgIwxp3bnSGEsoJjeiJV1HRArgiuPF/P18IqChTgtYJZiW2JxG/HPJmIAIKABe+Npqljhq+FJXzwaEdJPN+ng@lists.infradead.org
X-Gm-Message-State: AB4q+uFlX5qrTu62D2XmTMV4stJ4sy4i8xwHXvnsJczsEgCNrRqWCSYR
	gRC1qRj6TlEcbi0+2f0w8mm9RVbUtbn/EMGGsAxlyuBmonegegEAksk+
X-Gm-Gg: AZFdTZfs8MLMlNHtUTMzoTiAIrnmoel2iYqDjzbhp7HPdT2pQ7TMpv/SdZ4JlUqx6S5
	3xEYr/lzuisBWxUGnV7bKyPSvneRqgCJQKTT3RhcXSyNYtOEVC2lnPtha54h1Qh4MoWAkCph3wP
	c+ojC7NvQ1Qf8xkkXFOTRR4Ri3QrIkHY9gXeABUjj15hacNh6qmYUl5Mh/yGOx49o9gY4nlVfGK
	IaLt1c3ZsChVfp5azkJFYv0XGjrgywG/NyRcv211Y2MHfZLGvuTPjvmGVIQvaLVLOxTVm7EgYH/
	h17g9MIOwU/6Xo9IdttB/MESe2nO5rGm/4IJsybYHaWxSbuQ2JA4PVrgCsIZEYGC9Gsb9cWuzKS
	neVFL767/mJeFCu7l0K9dDtIV5qrROMkqXu6afueA0umNDOy8wAkbU4es8U+n2VjZ9zkgjYmMzM
	F1Kgf0T0dj2t78J4QRHTOuAz6Ucs3ZY/t4CgAVhcKdcVZPsUEghGRcUOXKbaOU9IO2FWAXtImWG
	sg86o0TLN54VdDWu9PIwoUAP6khQqb/xuh0gs4vOY6eUOXqJMfhIRiFm8+PGLh3CCsMwIIEY0/G
	GLKOS5bP3vIiGsu7urfO67WrYSE5RyOj/Rb/l9uzKjNIkhS1bjDuVSgN2C9aNPKE0eJU2m4Oeyc
	LS2C7NaSUxjzosHnN/yw1
X-Received: by 2002:a05:600c:4ece:b0:4bd:8168:edb5 with SMTP id 5b1f17b1804b1-4bd92c72b01mr35647245e9.2.1797408708521;
        Wed, 16 Dec 2026 00:11:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:48 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Wed, 16 Dec 2026 09:11:34 +0100
Message-Id: <20261216081143.2332759-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001150_544135_85771F37 
X-CRM114-Status: GOOD (  13.35  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
the v1 ops and their 32-bit DMA mask, so on a board with more than
4 GiB a page above 4 GiB is mapped at the wrong address.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index c366f9cd1..9d618b91c 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -601,7 +601,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5


