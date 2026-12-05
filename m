Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2E7606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 12:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zfrkTaMY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=etrxbyzx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=; b=zfrkTaMY4X97sO
	wj23VmKSdEl8Bb0AmnWvhozk2gMTAU+W0O1Z/bf+ng0CD9TfxuTxceCziRT46uAasKG/6DFIhj0p2
	LdA9fGsUbJ6PX2/K2QL67ZzBiEd4hWCfOks4fDWzzYEG/6xRxfEZSJb0p0Cm24NYrwjfbiCCpJTxY
	2/MxywLHxPZGthTLGj+j5/oXAu5ec88T7zyfUiekG37ASaHqn7Vs/fowYKwPu7Z0Zu9Jtz/6CmAcK
	xgezfJ0rV4e7d6TAT+4T7/d2n6dSqtHWAq2Nq4dfS5xgD5WrqJm/vevuxUcTyXftQKI8CUe9hLEZB
	3xoUPKxiFK9szJHXUZ4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZofw-00000002OT6-2ohi;
	Sat, 05 Dec 2026 12:15:37 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZofl-00000002OLV-1vdW
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 12:15:27 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-cde827b7b95so824158a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 04:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472923; x=1797077723; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=etrxbyzxvEKsd0Quu6IIypDBduR/JMx5T2cUfo3pwlAF6fnDxZofeJai+3CDaRtpVQ
         WrgoXe516pCJfMF5Op0T+88VFj2iWgzm1z0TxTXkoC22KwOckndalDYeGt/f2CbRKyyf
         EDQJq7WTnCKAgFzlB1CH1ayySfxyoDQgylWrL+/M4DJnaz2gDlIeW5F9zHoJWmMyrgU4
         JUF+U0HWgmyHbxRLW2UlnvAw2BQdkL4SydAnhRzMOYbUYgSC/VQ8raHfJJmevJPI44+u
         0dXZ0+QZsb0mE4hDCP3lNQC4dM+DCR075Mm2gWmSj1mxN1+TVE72vlOID0H1Zgh5R5x/
         BQqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472923; x=1797077723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=WdR9JA42IND4bV3ZuKLmbw4X1Jo9dAjFnyEwo7ItnKx7ew7G1KfRpLhPt4iS/wkIPU
         PCUFFH0+Xe1gA4Qyc3imoq+SK0DU28p8DnWneqVDGBrWfCr468uIerWqPgVvTHtgtfQp
         bVZqHSxIcl4GXSy7VylM7PAz5zpSwbFLJFW8qZuQPmi5iQgPtENPtIfmjtv89D6EKEh+
         t+rqzeyejQdyt+wKAB/ABpZWgYzCE2DGXRw4U4pZ3m9LPGGj/s2gt35JpruOC0zlRIDy
         32X8clyY1043WuOGzHU9FX7AyDmeXXZTMaEf0Xtzx2oBHTj7SZEUpFNeq8KeTYUcCt5I
         NGEw==
X-Forwarded-Encrypted: i=1; AL+hErHyS1hFjtEuWgPtoQNUz7Fr76OYTD3t5gi8hDAtQD7wmSA7coLbK5z0N2g2Ei1hvdGw9bBKN+qtNf+joLqvA1T7@lists.infradead.org
X-Gm-Message-State: APuU4Z+vlk8UzBwDp8aIplXCyDkRFIDvgyZ+0zRLcoFUTToOGfZi2tJ2
	YOJAp/NJqd4wNd8/DnLDoYxYxl0ZGavxL30F2HrgEjqHqIZR9/aLyQYn
X-Gm-Gg: AZFdTZf/E8fdw+gQbySDZ21Q2V2x51214UIo7qF+EqKreE3pHzuwWCXR+RzTODjH3Pn
	kR10ZeNi7Ntxr4UuAa3KdY1RUBpK3E4NH38Vhmwi8mwAw8UN+pW1g2Jpl/XEc7NSjakQA6P6a8Y
	mpDdTgNfzwdMAOZATJgd+3ISZC4u6sloDyR+8USv2y3JtmrwrDxPTi8N9ZPyNMXXpXRwCOzaIeH
	OvijrUPvDvPfDyU5qjz+Pb7eu7gPn734U2z80V+xAWQBUWfmqmPgjVqjRP1LSP5mcECl3P8DJ0s
	+M2FVj/lm2XMNGuopU8m1LsBGzUw6qZQ5ZgSaNp3PkWyPd6bbk7PM09rB0sTRvJ19xrq6IjRDM+
	kWLiroL8rilR28ZR80YZh0KgVIJLAeiodI0xbMrj2VUvpuQUPYB6LWig/H+SZ6+odlK3jrqOV2B
	0R1y0tAMYCs1bLteM8+4UfMTY+eLSloi00a6Pj4KArk+3WuiSkAgMsjPp7iBoyd4brizPKLCHS0
	/Zpdu5+NF3JCLSC6cAXaue0za1cVh4WJffi5RJaMESw9K5RkRuT68LG3wXULuvIw1YL42M7rkIA
	R1zzHMP9L+117gLIlyjvfaVedNdDrojCYyegUCM=
X-Received: by 2002:a05:6a20:cfad:b0:3f9:3f64:9b99 with SMTP id adf61e73a8af0-4156242fc81mr4886155637.58.1796472922758;
        Sat, 05 Dec 2026 04:15:22 -0800 (PST)
Received: from arch.localdomain ([152.175.35.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm2769609a12.26.2026.12.05.04.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:15:22 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Sat,  5 Dec 2026 20:15:06 +0800
Message-ID: <20261205121507.52434-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205121507.52434-1-jerrysteve1101@gmail.com>
References: <20261205121507.52434-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_041525_995805_D66C7063 
X-CRM114-Status: UNSURE (   8.99  )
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..b06265c02565 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi

