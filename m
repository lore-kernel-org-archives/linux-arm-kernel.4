Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682EF606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 19:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RUxYhJY1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+8q40EJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xtuNWb5hPGJirwpOzC5/jJMIRjIixxz84I9DTUyGKj0=; b=RUxYhJY1EP9e0x
	zFmhPxjXe9F/VbcuQi2vlETSWx2AiXZgvaJLhkPY+adFisdgfSIZ3HuXOKlDskiRyf77lFPelXkmv
	Z731GzoOmGRz2KkPPCFx6NExhRoRHg6MGsAKJnoy9AmgEScOicCVSfuozX+t3FerleJH0fYdhZTfM
	UTQiw0BtXOV/vezniYLnt2DTxdu0mxdR19csgwQRBA6ZT9rqKOtbtlztwvj+KTKugcv/JSDSzfY0p
	0dJ14kbS/WWCqDusdUsObng+TjKQ+ML7kBLaHHr91WZUSIyPQTNDGWk1hMFM+LVg/WDxQFLGnWDM0
	+zQjAmv7EQhiPukd0lEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI1P-000000040Me-18LK;
	Sun, 06 Dec 2026 19:35:43 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI1M-000000040Iv-0Wql
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 19:35:41 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4a9be758734so2115303f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 11:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585738; x=1797190538; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xtuNWb5hPGJirwpOzC5/jJMIRjIixxz84I9DTUyGKj0=;
        b=x+8q40EJcIhusmal3czVydWpJt9DUy1f/DCOqvch2X10eLTtaiyqrQTNscu5Pu9Bky
         PN3ld+0kxNwU4rYe/rKUZUHJMmWNVi/doQDLMfHeC1gQcrhx6h0Ri8ui6tdfM3ndlphi
         /OXWkNtXmHBvkQ1zxunTORvDM5jaWN01LrB7LnoMs/6TE/RnoLOpP/h4LWkR3TtfUvpO
         sr4p2Duvblh/bLiBqzOCF50A3QQujIjcXmtXARuc52wpdXkl5AQwjlIHMExJn2aYiW9z
         LTWQhM7TAlahf4SLykmmqszttGeSdtSZ+VFciXLP5dtRT3iDkjUwqPOO4KgEUEyxwvTg
         8y1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585738; x=1797190538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xtuNWb5hPGJirwpOzC5/jJMIRjIixxz84I9DTUyGKj0=;
        b=yhxZqv+7mp8ubVVzdWKnwpJ20I+tm/SkRfFTB8v5dXpSEE5a66lBtwGBthaqB30G+3
         Dgp3b/Nph0GPMNtc3hN9YuwjN5FHnH6J9UVnQTeYbSCnLBkKIKTD8hIWjCOrM5/DT7MV
         1S9OSurBi1ouQdHZa/d3nCzYQ7hs2GOdnKx3rDed8GwygHfJdvufn7fxeBfIL/BKft5b
         OTMMqYqcHp1Fm0HhJ5PEr4p9mffVBu2Dbw/UB/SS8+vBmWjcsLrSzH0ctjMq4TFAMy28
         8iHyWAXPrzzbYHS49ESAqzRDMMygHMU8jqrZ/ktA2/OGxRtXt1/bCXqzISsxbQhZ85mC
         tfbQ==
X-Gm-Message-State: AB4q+uG3WaKgQJ0+btBi404XH45f8DHXYpbXdbtE+twG+Ub2tNBXH49I
	Y24tPAI8HpIzVnfxjHuZ6F0VQQbHnkDr9aUix72VS1EaUIbMjdYeBffdE4xal4+4
X-Gm-Gg: AZFdTZe3zzZ4vEHWorF0wkn2swTcsNg355UogzdlaoZiz/xucuNHsfI+JaUWxcUcU5b
	l0jyjHDRXFaVRJdyRzao5Aa2VBJMRFyFJolJYwUC99DLsK49uA6o51D4NNMEpVW5YAC04Rsd852
	ps5t+p07gphvxbQEECiy5wKXNhza8jwN3+94I0HAh58UUAzhzpLdrQ6Rxr0YEAbBRaNC10ryh17
	x++LOWTVa+QfPhNWVPCl0yyUvoM8fyOu5uC1//ryJN+VoepzWcPcEpRrrRRCXCD4s0c4xXd0rkG
	mN57T3yJDSkpkH60ORMRwTNLa8T8PewthRiKq0cJDXkDKf+aurRfBOfNLeRrzbcm3+HpuEJICS/
	NuX6ehXXMg1uJ5BfudAaiXtyEYJD1L/0LVf1Gb3ZtSolQt903RWE5cpADTQ/6Cz2UU1Y6/Ziv9G
	oe76nM1bQCMnv4ucai/IHMe71xkD5YPjYpTh7VxtvIveH2Fon+7za1qGRews/NlQy+/gWajsUyT
	8jUfoGZWJlEB7L8OFmyyOso0LGePKx+IyiWK+eac9oaxygsLxwTGuzU7zr83zvPxUXINwi5Zext
	b4MbHgNUA8GarRHFNSyHyERg4Q==
X-Received: by 2002:a05:6000:3102:b0:4a3:7954:ac75 with SMTP id ffacd0b85a97d-4d1ea4b2cb1mr17755450f8f.37.1796585738457;
        Sun, 06 Dec 2026 11:35:38 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm19730078f8f.53.2026.12.06.11.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:38 -0800 (PST)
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
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Sun,  6 Dec 2026 20:35:27 +0100
Message-ID: <20261206193528.136838-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_113540_186458_9777F38C 
X-CRM114-Status: UNSURE (   8.91  )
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

RT-AX56U is based on BCM6755 from the BCM47622 family.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/arm/bcm/brcm,bcmbca.yaml          | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..10635b056610 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -98,6 +98,14 @@ properties:
           - const: brcm,bcm63178
           - const: brcm,bcmbca
 
+      - description: BCM6755 based boards
+        items:
+          - enum:
+              - asus,rt-ax56u
+          - const: brcm,bcm6755
+          - const: brcm,bcm47622
+          - const: brcm,bcmbca
+
       - description: BCM6756 based boards
         items:
           - enum:
-- 
2.56.1


