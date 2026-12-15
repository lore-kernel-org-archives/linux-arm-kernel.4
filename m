Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663A2606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a6KZuhab;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOJArYo6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=74HOKxU9plRYRs7MVi3C/lvcHLXL/ahJbBCFfVS2i8g=; b=a6KZuhabLV00gC
	IOfHFVkMuv8aTk/1XHcJfZUwKAdRynoC2uuf4EnFNf2tjwiycv9vx02UyugUcd51AbpqWI0dDpmMp
	mZbZbamdK7xbp3vHiHXsY/jyOlcdXQmMV4I36w0wSrq72sPPs5Z9hnFKnsSIPO9QrEu6i8c/LtFjK
	vMFKHAUl6qSXOKJXDU3b2ihoxlzjKMz+AjpxEVMfeVAQQSN/9FujqPaSyOW+lBSFQyIVIMBj3bI8a
	zgt8ofr/zClAzDtUh3MkP92pTEMVpq0705aqWOabyNsY92Jci5caGmeoTdOJYub/P5CTK3xc04feB
	aDyPbaa1640Px5IzDSUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbJI-0000000BlC9-13Hr;
	Tue, 15 Dec 2026 22:47:52 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbJC-0000000Bl9x-3iog
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:47:48 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so11190885e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:47:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374865; x=1797979665; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=74HOKxU9plRYRs7MVi3C/lvcHLXL/ahJbBCFfVS2i8g=;
        b=OOJArYo6xzG2tCxIKRVQ8Xp7jK6Am/NafXLVzRwmTJv6uxykEFW6zVUpxYH9eLCPMI
         vR9F3AiNeUWDBisEmXu+4FLkt4WVTGfLhLKTMwH1Sy588z3Dv2Avyivj9kKh8EXjDLYt
         BtvYmRM5tCy9kunxG+LwmS0McpcMQOO1kB+bkrVt2W8z9TqyNQF30GjMNKXcQDwlDUCg
         P1W+tKnPZWnmTBYYc9IzB9LX3VAXWOzmHDgSh1xTjAn5U2f5OqxWucDRIEMDIxM49GrL
         Gx5DSV1DHPbLType3WllQEwVFD7Lca6NX7RG4A5t3AiozUPAfkccxKRECgTfOMIT3uG9
         E6WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374865; x=1797979665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=74HOKxU9plRYRs7MVi3C/lvcHLXL/ahJbBCFfVS2i8g=;
        b=TCHdNa3UxVebO6/YP5bSs27/tGyBbQ3vrvdBynsaUY4tJ10nG28lgtRmLliE/BdqQy
         akJPy/KhjhpW9MUC/ABzALG3prIf8STIvs+pgtAtxxkw9SnNWxEH/DxFcUY11UgFz2Fq
         TVxTcRJzj9ea5MO27D2EDyj7nQHEWkjB9GQw7QN8rOX8ZwzzF5rnZKoeCLqMAi+BOGnc
         gXzbV5nAlc50XxHpme26uBGMFjy35zaXlPBM4tr1tX3q4lIwbFdB5+45xn90RD6QB4Mm
         KZyfLkmwCA9AWo0GTAQFo5bvlpRafxeqwrKTDI5lXbWE2H2JHHsnoQX1S3VkgFzc62gF
         xf8g==
X-Gm-Message-State: AB4q+uFXZtiUZeX0rj2yLuedkCIsUvSXdvb0blvct//wsRdxFVa4EBR/
	DyaiN6c2JeCP9Q9qsm4R+9sm46AU0pFrNTxWRsiMJbuH7vn/idJl+D0A62Dupfsc
X-Gm-Gg: AZFdTZcqPDiFCM/gcLsw3XhSGmGSwyQCi++mvdYGUhheD5l4tHZ/fnnJqiJlNR4EnnO
	2wQkW9NREBuHQznCQc0iXcMAa2tvUQONKa1YxHZ5nMY5y12S2RckDb2DBiq/7oh1jm9uVh7WxIH
	1r15FXTwi+thhdVyFiKO1w/WzBIvHIZ+mwglE0KEF0M99EZtHrWZi4D+FNe7AYRZvw8p8/MR06T
	a6NE8ZHLin9Y7hUFlK+8CPxbxemEzKdS06HBjrn+juxqyqpYS8NLd8a8MraVAqyY6YZ00DTun/S
	ML9XrHIbcQo7jVO73wyRKStiUE/urAFZmLWItdcVVQHBEQCRj0lMG7Emn+gofTEtyZwroKej002
	1RJ1HWUnD2qpYFgbIxDpRcmCuFgDXHd3TYf8kjrBpqjJcyC2c5VKuacgNEA2yhlFO4GvWAupidI
	VTFeAccDD185NlWj/F8KL55KfKfEKUfBlccs3wAldC9MJGkRVuuhp9EYCmrpkq94y7q+A5Xm7Dd
	AnTHgsPMnrWHG3sKaq/CjyENaIrQIg0S38wARGcVApuKW53vOOMdMbgO7V3cA/G4R/JqwXBtI8s
	Eo2vPICvCpzrP1KJoFmI3QEXvQ==
X-Received: by 2002:a05:600c:a47:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bd936cc78bmr7364115e9.23.1797374864961;
        Tue, 15 Dec 2026 14:47:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848b04csm1455179f8f.3.2026.12.15.14.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:47:44 -0800 (PST)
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
Subject: [PATCH v5 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
Date: Tue, 15 Dec 2026 23:47:37 +0100
Message-ID: <20261215224738.191955-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224738.191955-1-wafgo01@gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144746_943798_77562A88 
X-CRM114-Status: GOOD (  12.83  )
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

Add the watchdog and the MDIO controller. The watchdog is a separate
block at 0x480, like on the other BCMBCA SoCs. Reboot is done by the
watchdog.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
Reviewed-by: William Zhang <william.zhang@broadcom.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..acaa19bc858d 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,14 @@ psci {
 		method = "smc";
 	};
 
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -126,6 +134,11 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		watchdog@480 {
+			compatible = "brcm,bcm6345-wdt";
+			reg = <0x480 0x10>;
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1


