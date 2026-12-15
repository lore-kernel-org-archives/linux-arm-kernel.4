Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30960606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aywiys4s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgxZe5rt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rFTwnksXfddA1EAefR9pEhi2v9GKXlx8eALvqdPEiwQ=; b=aywiys4siWHf3m
	APqHA1ji4gi6kZyjwKmvrWf2Cjd34D65XfcYy2acvoELW3+zjEanqla26uEKE2MY34R6XiFR5edYB
	wkHrSBJTQnlIzHrm2kbA1aue3YJgEMucKHLyQC12LMvjahQU3sNQLqb2l635kXML87SDfeQLvqDgT
	NEn1Xk+Lt5vLP9Lu60Rwff9Xzpml1ZVrfaoqhAktb2pbbumrbmueFRd+UbGE8+0hsbW5bo6C7g7+i
	WCYR4HcSNhtX6B/G4qOhFx22BAs2JJBxezLVqzFe7XfGNsmoJrJz1yIb+d4E3zqOQZLfJHikFovbb
	15swhZnz720rp8VinZUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbJI-0000000BlBz-0i7a;
	Tue, 15 Dec 2026 22:47:52 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbJB-0000000Bl9c-2wa9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:47:46 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so963715f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374864; x=1797979664; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rFTwnksXfddA1EAefR9pEhi2v9GKXlx8eALvqdPEiwQ=;
        b=VgxZe5rtC4GI3k9/kSZaz21s22evbTiVB1QoVjCZlQ/+6VOrYD+pqhuXRSUq+CkKua
         DpgYJCER7xLktgrM8EHD3Hjys1HmDgZcct9h1rAmVsVc/+2yG1hY7V3Ood79cFl+hbHI
         jB+DXy3Ewb/3CMp2zVBW+zVpdHsxPCoVriOyMmLKNCG9tsAzwEwJtM/cQ/gxjCzGkisS
         zYvnzaGucpCuoHhrEeCEQjitH1ipo7DahQeojOppgXzjGD9u1B5cNedBTL77u9XuqTSc
         4hz8vBT/uQSWnTRTwM2dv/osHlOmHPlgsV+iQMm4A8YdPENIrDVMZrxrbOTLMFn2dEbB
         eMPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374864; x=1797979664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rFTwnksXfddA1EAefR9pEhi2v9GKXlx8eALvqdPEiwQ=;
        b=uY1UAl2Pc9WVQ3ZnIjIQrXxjjANCZGw5Q1yAcNV5B3XuFV0EhhDp8/BfCj3PRWD51Z
         SO/2sh+0/G8Hm6bnaeGfay5EHgt5NlEnlZEhYDh2K1mt+hpzRH0ozmN7yMyDxkiNSYj+
         k7NDETG8Dc9wLzGJuN3LYX8FyiVqn3BT2K70Zd7q05XnW/4gkdw0nTKRAhzN59uyB9C+
         45PeF5THmMWLf8qIp1pXfUSH6D1IuFNNoB6UHa5HM2N+4L1X5CnnGxAjlBq5SfjIyJ4O
         TSe6Pu1ML8lWWXr3zC6JbFXk0oX1Kt/R5cZlIyo3qjfjEIuVjsRGe4Gkd7RNsfp7o6sR
         x4fg==
X-Gm-Message-State: AB4q+uGzIdv+lvGS3xlfjqRT4vPlu/IlCvXsweYzVycvq72IbIPTjxO1
	Sc8S7pqrSQo8PUOMbHNMobzgCczbAzwfFwBuyzK+4Rip+gB1GgdLCyn2oSuIOkNM
X-Gm-Gg: AZFdTZdBIuuJQo/+qDVZEOrl+ffyogNwGVKMptIG+sL3nSyPVeves+UIt2bMUGlGLAS
	LJCd5kHQSTZ4Db3+tHt8d43ofDDlQ/8SZjV/g3rdMg/tnWiNgVLbVXdKMt0Mhvz1covno/bxJxx
	fD2y+VTe28Gdf2OY1oHMGr2je7qDZebjoeV/L3x3+8WT+CombsvMrf07B69Ult4BUSk0eRX7VoN
	ZDYgA7C10aRIAbGkUhccni8TwXDBX9K1M9eZnsY7R5RWi5W3tMqbYqPxgm+twlI97mb3oEM/v9y
	kxklAMviej3A3LDrj+2O9GdERpqKMOg8otrjV0U1FIGB7BocEYxKXG1r+imcEptW+Sccv7+HY+p
	GqVpydAMAsnHEM7cpNC1AmdHzmrSoZs6dvr15OtzhHOkPKUcuBOUIZL7awfCx7mrJTt+QiUsXE7
	6CkZfRIVCfuyFbUbADgmrdQsD0iVjQgYvYF/eZMBvi2SGlGY4kgNh/MJmnMF1NOttdb6KPHdaMd
	t1Ci1Ejrvsc9BgYdAG3Lz9+g82ClOMyk973TnD/voE8dO/G+j6HmYrZx69G63aeVXjBMrR6Eglj
	3XH4Mp5nlc82G8g/DnepprwG94Q=
X-Received: by 2002:a05:600c:64c7:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bd92e5213fmr14019205e9.34.1797374864134;
        Tue, 15 Dec 2026 14:47:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm17961425e9.2.2026.12.15.14.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:47:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v5 1/3] dt-bindings: arm: bcmbca: Add BCM6755 and ASUS RT-AX56U
Date: Tue, 15 Dec 2026 23:47:36 +0100
Message-ID: <20261215224738.191955-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224738.191955-1-wafgo01@gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144745_758312_20CD36C4 
X-CRM114-Status: GOOD (  10.40  )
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

BCM6755 is a SoC of the BCM47622 family. Add an own entry for BCM6755
based boards, like for the other BCMBCA SoCs, and add the ASUS RT-AX56U
to it.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..54f248a5e845 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -98,6 +98,13 @@ properties:
           - const: brcm,bcm63178
           - const: brcm,bcmbca
 
+      - description: BCM6755 based boards
+        items:
+          - enum:
+              - asus,rt-ax56u
+          - const: brcm,bcm6755
+          - const: brcm,bcmbca
+
       - description: BCM6756 based boards
         items:
           - enum:
-- 
2.56.1


