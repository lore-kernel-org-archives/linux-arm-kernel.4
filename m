Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DE7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qq4d+G1K;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iUiVeywp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JFVvYqglRMFaP/6WSl+H1fL/wvBfiTwArMpuZQRsL9w=; b=Qq4d+G1K26lpM8
	lWCq8nxcJXAwin2RvxiTtxx1YT7zmEXPz9hZklsQ/R0lhRBFxYkAEKpRc+fnETY4yatOS4lxnhLtd
	s4tO7kn569PSMkpXyLqPV6iHHiZeMg8Qtq9JhiHEoGxLJx4Ic0kcju/KTQbbMOHVywJVEnYXrSN+2
	ajRRdrZiblxRyi49Xxk6mLW1Cizm19xXm5thwR7/RZ/mzjU14HSsYRpy1VPlutvf3PGq6OTbw92gw
	Su/UB6a97jRiNDgn4Q1FY87hvWDSVCpgPlOsKN+QLr3A6uEqHy0OIX/pqsUK/hmFDBTOb7RN0kPyd
	1XUDIY0z8kx+9Q3SJRdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIRu-00000006PaF-45D8;
	Sun, 20 Dec 2026 15:03:46 +0000
Received: from mail-vk1-xa34.google.com ([2607:f8b0:4864:20::a34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIRV-00000006PLO-1DKv
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:03:22 +0000
Received: by mail-vk1-xa34.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso2332858e0c.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797779000; x=1798383800; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFVvYqglRMFaP/6WSl+H1fL/wvBfiTwArMpuZQRsL9w=;
        b=iUiVeywpiIflAw0LsY+HOaF4wKAjpsEbIkmyu7wKYmvi0QPDcGpYYavGmYE4RTqK9j
         QqNWVUFUeFiMlqyyHJqoG0NE/lC5sT+7vuSUa5vYJuTwu5YSSSa260SpBqWcdb74Yu1p
         sBye7+JTn9cwxnVZCYDITmUNhEXoUF3BA+3tYJ8e5alwALNL+gCBEqQdRWfWprPPdnzd
         iBjx4mk0xMHyXbJQsikYnz1YY0op7L/v2QRWrzabGh0HEM9+ty9U5uOOUbM7yOcyb3mC
         cDluAYLYV3LNBXIRlqYsZ9OUZnExQW0pwnQDmUW97lNn9H6P1tlMMYgBIkrQrBuNbtVU
         +5QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797779000; x=1798383800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFVvYqglRMFaP/6WSl+H1fL/wvBfiTwArMpuZQRsL9w=;
        b=XESuhjlhgz2l7INfAXSIUheM0eLyGxUPRqJTTFSu6sUHflI4I3KBKCY4rEsXRvscvr
         jdvWmu7buni68+1URGEAhBWpOMzlnXhn7dt8UYOcxcCSK9UZqtbjKYvoVR8ZM3hjexyb
         2iLaWy8D+Hbct09QY7FdhUk9WA8+WcyqGqV/pU/6rBqJfF0elQf4EdJEF+RPWN0dMuiP
         OEprvRcoTc/kQMHNH6Y2TIYfz+DxUrBIZtD58owOceMY0CJyx6NMpBmL/blpuzizzhWw
         9CaVPxzBaHZWXVWve0G91P7A/P1nVrnl8fgWFQJ1pAH3kfUGWUDaDiq3KesmnXudxLso
         BuiA==
X-Forwarded-Encrypted: i=1; AL+hErGAWYMFdfinoTchQpnhjrH3be50cWxNoDKpehBmHb6DqSczDlUqzYZj1PxZx48QMPlFDRkg7nydL7hLJ4dYkVxb@lists.infradead.org
X-Gm-Message-State: AB4q+uHqUnMjJjcImXHKmicLTJ360vMv5r5BD18Mp+ywk7xWmk0IZCGd
	Y9GSrbT276JNuOuEh+AWAH/2kvQwzs5M+iJZdWKHpP1nf2vOKmuJ66Sv
X-Gm-Gg: AZFdTZf6Zg/RqJt21aDfSnk8aqquB8QKQUrN6Xt61BviA6rBhElQ7XS9TjNADfzmJIy
	2V023INw8qduyXX4VlyT1BGHoFy/RH8FVNT9W6pUg/poWbEDDSsZbUUVi6s66NdvuPsLlfOECbV
	dvIflZzIUm3czvm5TPvNGzbqnPd8agStUm4rcPHStuyZ4j7TIGqL0lnjJSVdlz5uoDLEFOE0jMK
	tM4HUZndFeUSdSxgHdvGjhixzzbW8QSLYHGKZZUTtJnG0I0COaMc1NeXIZCx46aX0WbuXax1Lox
	3jYHOMXkJfQcBRANUK1D/UTC6gtLdNS1+CspDJuYcgUjzES6ecDOv2WLw/8jgkyJGRIyBLta2Wv
	3RhG+VNWiOTuy4cx21HIgv46/fQ5WTT7GeU6zrCfZDLxcMV5wBsiM86eqv+mE88zw3qDOlEEq2N
	+PcFujtjaWPK6HXq37cffZa23dcvh1bLZfpJQYn6+AXqagZmm72zHiRhJcd41/kFm0obfor5WZc
	njE6ZnUmhUw42PNzCNpNIsdfrbipcrUeNFf8fUU0nIRHoDlwpFHbYpxe9Xy+WlRuVHR0tSLdXn9
	TVff1B8EQTR1FxLkczGeinUOas1ZSmNhT9AHx1hB++AgbclJKO8x2ZO4b5PYcFqlXL1+wFb1tBg
	AIxeWZJtN0c0w0WC8izZ3jEzVnmLdaTlW76zD01Rg5Oe2VXeFLpurQ99FB8YnUBiL9W+PdElomT
	qORKdrj73Q4xeTomy5Og9MYA==
X-Received: by 2002:a05:6122:7c7:b0:5f0:433b:6ee4 with SMTP id 71dfb90a1353d-5f1d89bf104mr1422211e0c.12.1797779000183;
        Sun, 20 Dec 2026 07:03:20 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:19 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 6/6] ARM: imx: tzic: return -ENOMEM if of_iomap() fails
Date: Sun, 20 Dec 2026 15:01:10 +0000
Message-ID: <20261220150110.17055-7-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_070321_348329_67739150 
X-CRM114-Status: GOOD (  11.68  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In tzic_init_dt(), if of_iomap() fails and returns NULL,
WARN_ON(!tzic_base) only logs a warning and execution continues directly
into imx_readl(tzic_base + TZIC_INTCNTL), causing a NULL pointer
dereference.

Return -ENOMEM if of_iomap() fails. Because of_irq_init() treats a
non-zero return as non-fatal and imx5_cpu_do_idle() calls
tzic_enable_wake() unconditionally, also return -ENODEV in
tzic_enable_wake() if tzic_base is NULL.

Fixes: fffa051281f7 ("ARM: imx5: tzic_init_irq() can directly be .init_irq hook")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.
- Return -ENODEV in tzic_enable_wake() when tzic_base is NULL (Sashiko review).

 arch/arm/mach-imx/tzic.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/tzic.c b/arch/arm/mach-imx/tzic.c
index 50a5668e6..000000000 100644
--- a/arch/arm/mach-imx/tzic.c
+++ b/arch/arm/mach-imx/tzic.c
@@ -152,7 +152,8 @@ static int __init tzic_init_dt(struct device_node *np, struct device_node *p)
 	int i;
 
 	tzic_base = of_iomap(np, 0);
-	WARN_ON(!tzic_base);
+	if (WARN_ON(!tzic_base))
+		return -ENOMEM;
 
 	/* put the TZIC into the reset value with
 	 * all interrupts disabled
@@ -209,6 +210,9 @@ int tzic_enable_wake(void)
 {
 	unsigned int i;
 
+	if (!tzic_base)
+		return -ENODEV;
+
 	imx_writel(1, tzic_base + TZIC_DSMINT);
 	if (unlikely(imx_readl(tzic_base + TZIC_DSMINT) == 0))
 		return -EAGAIN;
-- 
2.43.0

