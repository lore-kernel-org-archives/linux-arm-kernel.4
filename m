Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8389A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 08:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mEMRTJpr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UtPxQWla
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i3f/N0sBBR9WUsZopVBobKuFDng+4glUFfAc7T+RSMI=; b=mEMRTJprPSGWkX
	8sZgnLzUxovEs/pqird4Orzmur9koUlZaStEmRFce4Y77s35pUR6FdZ+6R8pXIyDbtS/APgemcnFj
	lTKtV2phhiWJnOjbc1Q2ca2G/bUIU8RYnRNTTBvciAaz5r/7JB9+pRpHQVrXWrvyCBgQmtniaY4rP
	LfHfdOettpx60y0uaOGJumunXePGoylVuI3WAykqkCQ2mrRtiyLKNW2kFNbtBua1ry60jRvDyFZhF
	R6I7A8f4SSQb0RAmNLIAd3ttrCcFQkFCb0qYMVeWBpPsIGPrVdrRt4k4/wIItyMap32Wmo/UTcwiP
	fj8fwCb7/VRj9S5vpAbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlM5-00000002Bwd-2EUY;
	Sat, 05 Dec 2026 08:42:53 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlM2-00000002BvX-3veL
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 08:42:52 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f0458cc9easo18062455ad.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 00:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460170; x=1797064970; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3f/N0sBBR9WUsZopVBobKuFDng+4glUFfAc7T+RSMI=;
        b=UtPxQWlat4pixo6/iqfahpyFgcJGQar7bRYglJ4glPF8RjoIh0Cz/KqPFAQgPPB4b/
         FV1hnVzXykuo6XHW4ZKPb9lN5jYBWw8cFTPdl91imseCfrt1dqNtHZC9QI/ESGxJjUo+
         fm8PpwHA1V7rqwM9I9UJtuwUgEupkvuz1lqU0Oq+VsIo2rlcykxm2uU/lPaNFItSAIwD
         uFELDWCJ0909SZRu15dgxUIi3PhzxIbtvkdia8TXqhqh51DFixevtN0ZE4YBgcmRuRRX
         C0tC/d+vtxogfccGkSQDs9UgRy64hYkR/Hu1oc/VLAd6TDOt+QXh7nk0nbp21Fc0fDys
         FZ/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460170; x=1797064970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3f/N0sBBR9WUsZopVBobKuFDng+4glUFfAc7T+RSMI=;
        b=SxItA2XE4tvTlGRJ2vNokN9NTqPLHZVw6Fv6GEjatuESv7TpJeWLhPLJyNMAvug9C3
         05i9FBC3vNd30HSNl61NExrd8ezj2T/k6i3IzMT5Mf9bizNYxuHb8jiIVeFYPMiiSP2T
         NVIclit2sFFKOEYHkEITGfO1U7oIpgEdN6uUu+X6fWTTA5YpIHCXROzj7aschnCXaYQ/
         QeJKkpjE4PMGsqy/I88Pknw4jwRGJeLvMAu9FfILK8TFo70qHav+L2IFAT1OduLgo2FJ
         rnK8ECmRVEej0bP0+yoc3KAEIO2Wqyh6nF2hGzD1JldwHDNYcl0S21H3suXRhMNAhn3e
         34PQ==
X-Forwarded-Encrypted: i=1; AL+hErHpjV4gFb8v54Y8jot2tkMbFW8wXuHj47/3iVaJV5pJi6lBVtqE0FNqlcpBCTSuFGwoG7Ht6IsiCDSy8ne3d2f6@lists.infradead.org
X-Gm-Message-State: AB4q+uG9GFyFqqCCautX2IzuI9ydwaj8AOuHAue0qUGbixK2PFDPhiyD
	ZANPwSIeHHpPSNaSn8AtzdWkEETmC4ET1a1qYMxhcBbYBXCNlQ6y+lfN53ekA4clqCA=
X-Gm-Gg: AZFdTZez3LNHki6zsmv/6jkKK2sq75usUCuX55KWcq9dMh6xuVwL7yCHBCGWw/+Btoj
	dEz14InhOHweSjCwgJ0HYm/3BEvXPcpjll6fM0RLg9WdNvjGVFSaShVi38YsDvk5Vx6eqLJaQSI
	bU5dZZvzkTqdr6+c+DYb7RJblfOu/3RCqc4Uxf9o0nEM22waUMeS7m6EiWcLc5eFCZ+6cIEAupi
	b282SLtt/y0tvezsajSCpdJAaOrA2xMg8EJk67mQnyMS9aO/BU1dRs9TdZX3rB4wMwoNa8sW2QE
	ePnAhCkeOPv7/SLa0vfTLmkfTV9/vLHYnI+UD9bJwjfOtEKq5OA4S/8pUf1kGZ5jRuyhqIjR+CG
	zQgKC3ATWAWirItoRBlcBuiUxmj+/VlCIUdKSceaKPhYfr3//fAHZqOjXrsVcTXZXJeHCeFG23L
	ZABsuFbKRj8rBYuEnjY8tWW/w+5iQ2emS6dLbMny1DIxgfs8SH+o0B7Onv3mfZXxCv7tWsGWyR5
	7Mt8xsHmBFWvCM08uO5/Kcz1C55BZK5U6qh8sXoPBgRRa9sOOBGJ1sFnoB4JuKU7slkK2+iVRAc
	PIlWOY6CwzrdPrLYE2xKzGCeJ9vwXGp5J7lXQTX9ftm7dqZOTX8GJFeRo+o/b4BwqLUkXXNKO1O
	4NxrRhl0qgyyys68RebOO2kFVTauTJifCWD3SqFEnZHQ=
X-Received: by 2002:a17:90b:524a:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b5e06481cbmr4232405a91.37.1796460169964;
        Sat, 05 Dec 2026 00:42:49 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:49 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 3/5] ARM: dts: bcm47622: Add I2C bus block
Date: Sat,  5 Dec 2026 16:42:19 +0800
Message-ID: <20261205084221.1564842-4-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205084221.1564842-1-hjf3108@gmail.com>
References: <20261205084221.1564842-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_004250_993031_6702A0B9 
X-CRM114-Status: UNSURE (   9.37  )
X-CRM114-Notice: Please train this message.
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

The BCM47622 has a Broadcom peripheral BSC I2C master controller
matching the brcm,brcmper-i2c compatible.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index f0359f7ae8..d4da9de269 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -199,6 +199,15 @@ nandcs: nand@0 {
 			};
 		};
 
+		i2c0: i2c@2100 {
+			compatible = "brcm,brcmper-i2c";
+			reg = <0x2100 0x60>;
+			interrupts = <GIC_SPI 77 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
 		uart0: serial@12000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x12000 0x1000>;
-- 
2.53.0


