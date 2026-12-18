Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8031606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oX9T1tG0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7xbGf6E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XrNYUdiYzB+ycdTqj18Fuuu7eLm9A7HHkD1zoBrpdOs=; b=oX9T1tG0zqYw7S
	dJz51e1MnGFcKYtmMVqXYYRafi6wNT3Q4ZaMAzJ7QyH9UeFflYD28avUXCk/XP5jPzsV+5ePTwtjd
	kJAxOL81Sq24Sd77fgB3pFW4WH1WDLeJSWPlG/ENQpuN6VmHGPHFTo9gcztvLVk8Npk/VaagXX8eS
	oQ486zwZwAwqA6aU3IG15It/Siq2tsQLH/UcTr8xHvwPNXoiidLckcwTiV7Ju1dVadLjejy/n/mk0
	fDJXnENn9APhAS2u2Ky2mewuOCJNl6lK8COQ2pR1o2tJ2h0ODedpVK34BNjxCWKaO5GpN/U1fpAXi
	zNcm7rDMnOBKU6Tzp6Rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea6W-00000002xes-3Jj6;
	Fri, 18 Dec 2026 15:42:44 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea6F-00000002xWH-0Gtn
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:42:30 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c55abbe80d3so342165166b.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 07:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608545; x=1798213345; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XrNYUdiYzB+ycdTqj18Fuuu7eLm9A7HHkD1zoBrpdOs=;
        b=x7xbGf6EjCzxrE9LQTvnspSToqZV/CKXzWhQJr9/xxZ6S5RuMT3hepniLny3dKsZQ5
         oQaxzI0TwXWL6DoDnBfgkEdi8e3ZfK3/rfsMow1mcYmZiTHJFyecLG/aJVsF94DhGTax
         MYt1vWhvxyJ8uG3dZYIhirb2OYQBKZzzbP1OaSFuAp3+kVLoICwjr37Ly5d/8h3wogg2
         rSwKKICadz57ZMVWePFweQ5fbEFBVPh79tTGfSQzDiKfCOpmacmzfuUxrE519T51In+P
         atB9w1k0salIJ6QvKwtd/e8/kIH862KgIw4k6Dsgz7EGurZztcUGtEKDKgUiSWKjIZDm
         mSIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608545; x=1798213345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XrNYUdiYzB+ycdTqj18Fuuu7eLm9A7HHkD1zoBrpdOs=;
        b=n5p642qG1anI4XLpo4DTMQMCuK1c+yvhzc6Tg4bLsTqd+3z0hcgLiAIrIgHIzcKGNE
         8XdcFQBAOUEJ+uQu9N44BEGh02BmGXxQaRwIiso0pqlWqGkyHs+odR6zr4mAo/AMrHrD
         a5vD27sci7ygiLjQeqDAhkXGZ04xScbhUZX/GXZLMec+pte1j9TbCZDMIrz/U9ioJpa+
         Q49spi5nRr2QJGg40I4f2SaG4ryDSHaRY4Rrf0Izq4SVq7/YrONuzn0vdPJAlKxtdPUP
         OfnkZ7e2ZVELWRFWLQGKlH0UsQwt6FRsXHuBMIBXHE4sErUKqCg2d2SzvKPFHhbdsi8+
         6qYw==
X-Forwarded-Encrypted: i=1; AL+hErF5gWelgZpvSNXIrygVBnHmHfimvtWLO7/ta39ZL1z/r0m0Y5Zp+8WtUel1+4Wp7OYC+XofaDeQ9r9QVwwid07m@lists.infradead.org
X-Gm-Message-State: AB4q+uHD3IJLboo8PFEnezxWv9F3a09qJbFRVN3BS7cB3wALKSR+Mwvg
	wCm37Tg6blT6JPRVyUSH2gP+UhxVPSqcmgoHcFoikbjRKpwjmgGebulb
X-Gm-Gg: AZFdTZcxMUfetN1AQConQ+57QZCn8ki1sOxwxhEQfuit2Cawv2+WfAoEwPqRBmyrCSZ
	foD33eMFA8gjjwyg0IaNyz39joXEG/JvUszzbuUonAnMpW1Y4JFBlrVpMSdwXErB4fBuRsn8XKB
	xhBEniO070Em4CZvRinJ67RvacE9ylDfiIljQkIPdV/wYGmmPtaHHwL3q92+3xEOQu6Dcj6ZONc
	ZCS6EVi2QHDh/9+MofRq51xUneZLwU3ZuSWEa5/O1awksOb4TVe3iGvkvqgvFc4iE6xI5H6skFe
	b5V2rqjZv25kDaKibJe3BrGDd3P5eFm9XPbLBYgwXxW67qHGRmFo4Xq3uQvDH2Chvz0ftfV8pVs
	NJxikZS20UeLeisaHgxC2/lyf59fNMZtnIbOqUuoNzWVb5Zl7IdQutYpABRyPK2oxfczCiRESZ5
	SKxg2qnkESHB+TFcAcb7G8dsRKH8eR4i4sunjFbkcv1/lMDfMWKN9P64FdAW3WQnvptGDDHGN5r
	KqiPdsLbZLDQDxqG30Elph4K+KIwVRaujiW9m00zSO0NjtAqSmwGA6s8VwC5jh7tkdjYnyI6oM6
	sqKhjgM6WjZA9eUm0qrZxPDXUxWB8fjEELgOSiAIxN3YlnDWQbBQXlVM9inLBRjdIAG2be6Fbps
	j
X-Received: by 2002:a17:907:e153:b0:c56:b13f:3d83 with SMTP id a640c23a62f3a-c56b13f3f23mr281520166b.38.1797608544988;
        Fri, 18 Dec 2026 07:42:24 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm47778066b.32.2026.12.18.07.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:42:24 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer AX11000 v1 based on BCM4908
Date: Fri, 18 Dec 2026 16:42:16 +0100
Message-ID: <20261218154217.559880-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218154217.559880-1-kudzo51@gmail.com>
References: <20261218154217.559880-1-kudzo51@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_074229_269388_6D7E5E04 
X-CRM114-Status: UNSURE (   9.40  )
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

Add the TP-Link Archer AX11000 v1, a router based on the BCM4908.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index c766c16d8975..bc45b899f28f 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -45,6 +45,7 @@ properties:
               - asus,gt-ac5300
               - brcm,bcm94908
               - netgear,raxe500
+              - tplink,archer-ax11000-v1
               - tplink,archer-ax6000-v1
           - const: brcm,bcm4908
           - const: brcm,bcmbca
-- 
2.56.1


