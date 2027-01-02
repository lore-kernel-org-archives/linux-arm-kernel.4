Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72907606A683
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 14:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c+v3PDyv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRkHrAfb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UND7f5PsDQqs8IR7YEnISa0dqcU2MrxUU6slNTjdSOE=; b=c+v3PDyvWiOS8nHV7SGR3LYXiG
	pyXWKqjLF2wSrjI2Ma1CkmZRbqXxbNm6YiID5+NaW0MTeBj+mUPb38MxgMH9+fgP8IlWHDXQ/RcqW
	ZqvuexwihHZj/Oy/SURyXNe2fUywm2yH1wiTrWSYae9LNpnGfM4Xg9aeM2r8mb0KI4uMFLZGmp3dQ
	fYpg8UnHnSatvj9q1v3SWnvYr6tweMscwy9BkA4bvmu/JpPvVng9Mmbz8uiJeNaRwX305FK50lo4g
	vOrtle+7EwCMofMYY4Cz5CYsIZsi0WOs/FL4XN6QrwEHljuQYLfuAGgatopbkalAlQzwWNpEpL6bi
	ocoox7Iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk04Q-00000002dDp-049L;
	Sat, 02 Jan 2027 14:26:58 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk04N-00000002dCR-2KFS
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 14:26:56 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso6903535f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 06:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900013; x=1799504813; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UND7f5PsDQqs8IR7YEnISa0dqcU2MrxUU6slNTjdSOE=;
        b=xRkHrAfb40KVaRn1AkhLA2IDgEw87Bop+YIKHPRW0DiaZJ8KEa3glsjdZVJF8/LZvM
         cUWZUtQkS5UNxQoIiRVxfoFwSlnO1VVT+JG+XSj5H10MN0slVTioTySWsrUHZJWdc2O3
         YPL3Nx5YaLNBlT/w3KuHvrZBzRIaC88DBjKxfKcyK/vY464tBBIQ3ioPTkBRcMPukH8X
         4vuU3HqlkafJogwOhCVojHdRCMTYmbKjvYd7Ty0DGJBvUhQYzoHAERkz8VZE+RqupD0U
         bFZs7pT9xRSB6n1RMvhm9eT+g/lc1mRHPwlLU878wBqEs+LimQKRfLXHhp1osKJ5aMJ9
         yegw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900013; x=1799504813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UND7f5PsDQqs8IR7YEnISa0dqcU2MrxUU6slNTjdSOE=;
        b=S5lqAtXNYS3wf71eMltXkCBVRKegJjnSCXvapFlXQVXpCGlpNorvwO4Nc6cvgKtVEs
         ZtwXIygjpUrFGkWEszH/SpgE2K9N/KOO/h0kX9xt6RQUOdtLPPHRp7kKNK8lS08CIwb8
         byX2Lij9qxCH0Ltr+Sq/h2GialgZNWPa2XVvDYathTNbwF6nw/yQvBrPvva9tieLVV0+
         qg9pdrTWtodW7S1vmMcQFyupRxOkUHReNXUuPIhRoqJ9/vsaMFQapVMbSRgyUSg9PDDl
         +ZxzDEir/M/peWYnnI2zvsFeH0IZ3YW54nulxhcrFq+Ubls7jAqzR8t66vnlfhDoq/FC
         tSPA==
X-Forwarded-Encrypted: i=1; AL+hErFVYxRhSr0AOFRD2c95RQOQUfCfOl3lD8qCrdrledvCeB9LjxfhAO0MMT81wEc4Ok7wqgro8Y4dSE4lbv+0AOqJ@lists.infradead.org
X-Gm-Message-State: AB4q+uFw8YSrw76Rg0T6TGDxiYZwAg795Ud4kYTUo+NMAITlJoaqFmLw
	6ir8IvC5K1I3D5j1kNiYH23STTPmBn64g2gZ1hoerfaPV+IV81eFlxGX
X-Gm-Gg: AZFdTZdriHSxznQlZMfSpjCuzH1II++dmKvWIsGTYExc2TsoIrD0DcX/LAq9r4iwAAY
	mJQHCIt3oYaK/KepIwaZKkg7PVcs0LEB4lXbYhgQcIe7re6lH+zP07NWmpE40lV++WmTLx3tOV9
	3Xc0NadqpzJ9Nbgzi/ubEwt3t8mG62Iws1jEYZeuzZCxTzfyfAf5u2RUXz/Cwq6Ko3HrClA8gPV
	XkKIs5fZdHimlWBPfGkhZmFWwNXfoBpKRURSfNFVTd37gdk9m3llJwkSoDMWSM/5zdLJy9sWFga
	4pDJr6f+MbmoJRNXVGKrcI/IfT0JMBeuHn+ciWvsYnaeRnFc+PLjP7MmPXNixdvpobEoAvb4mUR
	LahEE/ycynWvO63v14K+8xRBtKjcxx+PlvydZkT/br+m536x2wlp39O7PtSOA4zT+n7Td4p6jue
	vLK0jL9WYmMFT/szBsnjAydWOntTsk+oHmMQGQv/A9buXsqEVWmcMa++EQ6mT9W+k0nj4NK0CUm
	a5077bQR+h47HfEE6zTygYHDMZxjk88TyiLawjGVWvLr3KtDWCeVOhng6keZuJQlKtQjFLS8bZ2
	XYu1thjP36WPGIn6SI5Dbm2YVJRmqmnjguy3ki5/Gs+1lBYiqGzFfPsG6FVwBi8GqqK8JYc1wQ=
	=
X-Received: by 2002:a05:6000:2081:b0:4f1:6f40:9603 with SMTP id ffacd0b85a97d-4f16f409714mr27501634f8f.6.1798900013400;
        Sat, 02 Jan 2027 06:26:53 -0800 (PST)
Received: from localhost.localdomain ([89.16.219.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm35523323f8f.22.2027.01.02.06.26.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 06:26:53 -0800 (PST)
From: Stefan Dej <meteyou@gmail.com>
To: heiko@sntech.de
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stefan Dej <meteyou@gmail.com>
Subject: [PATCH] arm64: dts: rockchip: Drop unused pwm-fan from BTT CB2 and Pi2
Date: Sat,  2 Jan 2027 15:26:47 +0100
Message-ID: <20270102142647.4250-1-meteyou@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_062655_639372_681BF057 
X-CRM114-Status: GOOD (  12.03  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pwm-fan node uses PWM7, but PWM7 is disabled, so the driver never
probes and the kernel prints this at every boot:

  platform pwm-fan: deferred probe pending: pwm-fan: Could not get PWM

Enabling PWM7 would be wrong. Its only pin is GPIO0_C6, which the
vendor device tree uses for headphone detection. The vendor device tree
has no fan.

Drop the node. Nothing refers to it.

Tested on a BIGTREETECH Pi 2 with Armbian kernels 7.3.11 and 7.4.0: the
message is gone. Not tested on a CB2.

The problem was found with the help of an AI coding assistant (Claude).
It also wrote the change and a draft of this changelog.

Fixes: bfbc663d2733 ("arm64: dts: rockchip: Add BigTreeTech CB2 and Pi2")
Signed-off-by: Stefan Dej <meteyou@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi b/arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi
index 04cf285e6..d094be4c9 100644
--- a/arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi
@@ -66,13 +66,6 @@ led-1 {
 		};
 	};
 
-	fan: pwm-fan {
-		compatible = "pwm-fan";
-		#cooling-cells = <2>;
-		cooling-levels = <0 50 100 150 200 255>;
-		pwms = <&pwm7 0 50000 0>;
-	};
-
 	rk809-sound {
 		compatible = "simple-audio-card";
 		simple-audio-card,format = "i2s";

base-commit: b26739a0015c6bf48c488be6965c86b4ae0e95b9
-- 
2.43.0


