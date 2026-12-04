Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DAD606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PsNET7Lc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qxp2apsM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=An7pEFDLsckykWfwg5hzn2mXfvacQk3GVRpPDYN0neg=; b=PsNET7Lc46ePA5
	MyAXRVvJNC74ELbrTudeHpFSo2KLQq8UuOexVOl5bIBHdNW42AlV/8u8wjwNixc/qVNaFAYlZg2cq
	zWd5o8laQLz5TqpRNqjLOdy1GdO9UDvH91yEM01ffLpsY1NaA2gYJsKbSpX/s8yqm2+t47nht3p7y
	7rvM6RQxAXP1WI1zHqxaZtaS/F+FdzgZ/xMu6ydsF0yCUwq431/kJKZ63f5ImwhhnXnBAAAQ0Wcim
	o6lCIV7xE8Vd0T0da/NUG6MJKGafI2Jo33NDPA6At5OB38gIm0KV++ljrnzZ4dQ6TzS9gm4IW6CZb
	PL8+eMF9xk3MEU92KLVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUxO-00000000iLT-0LhJ;
	Fri, 04 Dec 2026 15:12:18 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUwA-00000000hyu-0dgq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:11:24 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c525857cddcso171012566b.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 07:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397060; x=1797001860; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=An7pEFDLsckykWfwg5hzn2mXfvacQk3GVRpPDYN0neg=;
        b=Qxp2apsMdwyaketX06S4YkyhkgjJHgk0LT3u4+kYUtme+Tssg89Ma43UufN4ITpXuo
         Wjkx6vIZHxSCihEdcjh0jZJ6zZuOB4sokNfq1O2o3FfmPuA/ugLjSE2ARxNb4Nv4KUpe
         KUDPLS+FPMPusxmhGZbv/Hhgp4XyilyiOou2YoUipOvjabhv1akIP4/wDSoxjHNHUQou
         szxaYq6X1nPZJooaf9l0T49HqPfAwegcaoKpbSzILZhiN/VoOE8W3Dw7FRp79xo6rTeK
         nY570uL7kkpxKjNV6YeKn+Azg7PTMyHgK2WR55TjNzhlmytAMGn7XQ6x7tOpBP9UAb1F
         lYbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397060; x=1797001860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=An7pEFDLsckykWfwg5hzn2mXfvacQk3GVRpPDYN0neg=;
        b=y1wj0p0y8XKT4BSQKzpomFa8CZ7DI6yRBgMmmb1sAv7hwTdxfvIlj2KFBYi1YaetMP
         xiiBaEzeaauoOpGCtIvH29mo+TV//NJ6yWhSVYNlQJFrfTAtq9Y8DbsBe9kppXJ0i8ry
         /9y4d6WfPdmc1IGWADyRtrtN+A9elevKcvUahFVNBGU5YFrT/tgYr3NsStkuyUZo3j5k
         rUtIRXrHx30He7iT2jH7lqQWdvAPWQ8GYjmNbD7qppwsfGcfjcW41tqhG5Suz/Rya807
         EooonusRkvXBRxuQ9NBj+uWFrDvsHUDiQ2glquxjnbT0Xqvcfqm4v4lq7vO5bW1CRQ6o
         BX5g==
X-Gm-Message-State: APuU4Z8ooJCz0pObfBqYpS/t3XMBc5Cvw5WwCgdNQyaJvHVhr8n3NmQu
	5GkxSC3RlofriDp0Y5WlAKUA9rEfwrC6HeE8yuMBlRSYIr7kPbO+rY0E7/eYu0Af
X-Gm-Gg: AZFdTZecWRQ5jB+lkYVjW5YF/ieAdVp1ngEbw0/unhiT9bKA9HVR7UOh8AYEJliJy7I
	LYSKAZ1IuBBKZqQRiduLoWvhfPSq4IKi+CDGe33p3h//LgJoXLWD8keksJ9QAetOlckyEiAUlGf
	HR1A+S31P6syiaK0ipa/yVHP7pPeP2MANrXhkvbA2LLEX+RPNXBRAu6PPoIAq9MEO6phookz1A+
	rYui4ZESxSPTlEd3ndqi6bzwr0XMM9zQmu4Ycr+Q0Ptd1DVzv+C8DWjyvZrMmd9131jJGie0H8B
	BL/WKGwyilLyUkHiyX62WLwpDkVKAKAp6LM5Q+UDKe8Q616BBE4JTE58YU7+L7gN9auy9Iz1j44
	Fo08sd7MWur1HTFxR5r9T2QHq8K1I5TntofxncG7P+sWqCHdhGVE+AKlKe6iztBiQuaeDes5XCX
	FrOXEE5ZVusxfE4KhC4WMasExz2Jc9MQGxWj838L8nDhmvCYur6S46SnBl+cyPb4lheSeCh4lcS
	KLEPiYhRmiGzsvpz4o/MZJTf8kAGKVKpLfnat021ixcOl4S7Xpro1HYc7gWizYpiLdo7IWA3LhJ
	qByOYZUUeuTWgdb55M8I1eX7NM4aSg143Szt8SojgkrYHApX
X-Received: by 2002:a17:906:ba97:b0:c24:4128:c19f with SMTP id a640c23a62f3a-c5262489860mr172850066b.11.1796397060030;
        Fri, 04 Dec 2026 07:11:00 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b438430sm128254266b.70.2026.12.04.07.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:10:59 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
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
Subject: [RFC PATCH 1/6] dt-bindings: arm: cpus: Add brcm,bca-smp enable-method
Date: Fri,  4 Dec 2026 16:10:47 +0100
Message-ID: <20261204151052.393800-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_071118_279250_4E8EDDD4 
X-CRM114-Status: GOOD (  10.70  )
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

CFE on BCMBCA Cortex-A7 SoCs (e.g. BCM47622) has no PSCI. Add the
enable-method used by the Broadcom device trees for these SoCs.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70d..53cea935e 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -263,6 +263,7 @@ properties:
           - amlogic,meson8b-smp
           - arm,realview-smp
           - aspeed,ast2600-smp
+          - brcm,bca-smp
           - brcm,bcm11351-cpu-method
           - brcm,bcm23550
           - brcm,bcm2836-smp
-- 
2.56.1


