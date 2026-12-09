Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64A4606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kc9iE0Z1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=jixt+Lz5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpqV5IfX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1H4EvSL9a+JfeBc/bEz+Xw4bzSNtz9G9tp3D572R0P0=; b=kc9iE0Z176WmWm
	ff+rO9MlTX8zRzs0aWsG8tmlNmyuD28O7glAk6Y0Ur3iQEx0qubk8nXnccXFfx8b++0ZVRbbDJGBK
	k2mSnQbPqU+vuQLvsvJb2jtTq7H3ReUZFWFb1XFR8ecmNq/j7kAziPxgut7AeBEIgEuVliEA2QAPX
	80er+MJi3CRdEaxvRLaoNooJ3lG3BscGNGhGf2wtcs5rrcUu9tg3LnwZXTJRYsotpGpruDMrgZ99O
	U5L+odani3zuaC4a+TSMw6ztrqzte2oVmV9Gs5Zas2XmkJ55RISinMtIDitil/BxIuraERDmnWjvk
	ZBt4fOgfs+ydBMJe3oqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbChJ-0000000BAct-30vB;
	Wed, 09 Dec 2026 08:06:45 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbChF-0000000BAZK-1wlL
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 08:06:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=1H4EvSL9a+JfeBc/bEz+Xw4bzSNtz9G9tp3D572R0P0=; b=jixt+Lz5bp4JL+JhfrO2mHWe3m
	ba/T01Zneles+QIIiY+b4MiTlE+PT49BYEfn/grc4u5Iw+tv4QVVLcBismlATiTOdqwYK46YONm/L
	UdisBfzAnW7BUGFGkWSO7zm5cjmlSwnOEPf2kHxchezx4jVsBbfWve8C9mhgqtShqgT+n6PCDdMJt
	cu+ej2DP0XbkGj09qdpkAmFv3W51uSMJaQg6Iktjc9IcXy/emcGE6L9qpi4rAHqOvzd4Wxui5Ecot
	CUZz8MuBKJNq5lWANbe/QhKxTxmsswJya9T5QwjdUK04Gg27SdVrayCmETtxdox1PUcDrDlP3rA60
	2SYPCSLA==;
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbChC-00000000Un8-0rWa
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:06:40 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso3080577a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 00:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803595; x=1797408395; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1H4EvSL9a+JfeBc/bEz+Xw4bzSNtz9G9tp3D572R0P0=;
        b=VpqV5IfXEHaywD5YdO2WIvp5Q2odbAHllwvCtUpZcYazBhQ5OqUjWYIXbl8J0EdKBA
         vXtBkGzUQ8MyZlVtDijbww0jhHElXS7p3Eii8T4NTOs1CoxaKFEpXUbNsLsLFA0YDc/S
         7n6+PU7Cd1f90CjRTY5Ui9Vp7PuzPlARF2WP1ryutDSV3fS6D1np2oN90G0seZjTPL3H
         YTPTNlgozLALh7jH9n2YdNDpfKt//EcAVgMK+hO6SwLbUlP7giXtyDRPYZlUQLcgXaC+
         oz+2vNaetzr1CDrw/uu2dTxztj6PiW1Ck7HBHxBnT9ngZH8NSLdELJrx/wg7sRrRbtty
         WlDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803595; x=1797408395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1H4EvSL9a+JfeBc/bEz+Xw4bzSNtz9G9tp3D572R0P0=;
        b=ui4VdyrZKhy2oVpXjo10zCCERKvOZcjdU5i4iLgl4Y/KVi0TQnpPyfVeDY3ZnfQSpF
         ARQmf/U5IJJ+6CD2tMdCV7WsEOyxrkrEt/uvMr56pwl6ngWexluaGzoeoidVF/zY9BVx
         fF2magv1/5YRLE8jXAuBBxO2PrLYKaUTVk4K1hT+hIojD+/1b3fdr3SvwhR9ORI1o0Rn
         Y16fAnxh4TRseN5g0WipmkFTMwHg/rZvrSFIu+XNONag8nnnCHRogFnljVY2N0RdLwXi
         cpi7eeAM23APvaxZ8jsKFbSiQ4FxWxxyJk/1t0ecNFNj2EIlVYR/rFUbwpo5+RecKsur
         Gspw==
X-Gm-Message-State: AB4q+uEA8cCngTyBRxhoPq9IEd6370YidYCR40WFkIVZuZJ07P4Wv1rR
	c2CCQ/NX78mkcNbEQ5o0dY9/YkuPdAYCyKoudq7DbVsJLr+B+0IZM6ciEvohMSNg
X-Gm-Gg: AZFdTZdRUaINtK8MRsX94X344MDOrqx3ZF1wwm+jhTYMK5m2mxFgrKy8XImEnpr5L7g
	/1tlts56DnrWVO/I80CR6CcUfrOVSxR/cJnWkMT4lh3X3QbeNl3A64pPg8zDWm4vcMRUD8Q08XM
	SjEmAWXc3AK4mXd0b1+WSLf3sC0qI+TkJroR5p10Wqy+BFjdzZHlxVBUX7UINTdzD6M0FEEf7Y+
	ButPPo6b5QbiuQuYuFQDP7vwgbThtknRB5h8d8xHk/WcNNyaydcbp+5jcmMfqDQQc27gv9wfwOZ
	5Fp0y/H3xjJryhlWLeZPsJ3BOmA594lyxBqLAaDqEP8KBzQAoZHkszzu7x4tTgfeYo3sSuzBaUt
	Zuu3erjSs4F+kBQR/nefXH2y326tqqfp3mP03JX4s/JMyVd+zqVXLVTQ4Fu8nIQpg7IA1DT/wru
	oAtgm0UCPGoC8jE4HeQKL5XlAQGuf/IpscArBDU+qOu9aeDlYl5YhI7e3OU+o2VjTkrlUdeCkiS
	z9Q2kbVzGw1VntdRpo8NxjG+VXd+s75qykOY3g/3DBcMNi4qbyxivDc0+R/CVIfl71ApSOC2SGX
	jaFW0QzATA3+BvMRhU6TlexVjA==
X-Received: by 2002:a17:906:cec7:b0:c54:8ef8:123d with SMTP id a640c23a62f3a-c557700a366mr264589266b.20.1796803594833;
        Wed, 09 Dec 2026 00:06:34 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c19sm57894666b.34.2026.12.09.00.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:34 -0800 (PST)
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
Subject: [PATCH v3 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Wed,  9 Dec 2026 09:06:28 +0100
Message-ID: <20261209080629.24676-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080629.24676-1-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_080638_587918_D515EF50 
X-CRM114-Status: GOOD (  10.37  )
X-Spam-Score: 0.1 (/)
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

Acked-by: Conor Dooley <conor.dooley@microchip.com>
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


