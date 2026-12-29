Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AEA606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zu4QBxcB;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S3rYFsXu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=; b=Zu4QBxcBdMIenk
	ltHXpNZXfl3sMYvoy/mD68/XiAryO6nyVAfDRsgwgnf8vN8EA0gpPJ7WJCUKASUT8+HQP2utXnfd8
	UTNiYbRYegqwNbyIBC2OOvuuJmQeE0DEzLwY7GZ5dRATli6Wj60tiTEVAJonEeSRJl713trx0GRpO
	U6pe+vOdZ1WRFzo4utzQTiJ1PioMi8if/Y5yXmws6jmTRoBNYZ5TMKxMGTz1ydmC1nS6CkMdm0uuw
	LSAzzfIT2h24dx0QrrLwa3wiONYVbKFSwmf/Q6dtcvc4Cf47l2d8c9X3OaF5+M8YI420X5OHsB9hj
	6YkKZ0XHP+YqCQATR8IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWri-00000003z4Z-2gjK;
	Tue, 29 Dec 2026 13:03:46 +0000
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWrd-00000003z2g-1y1O
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:03:43 +0000
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so537508a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549420; x=1799154220; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
        b=S3rYFsXuFWbiRhb3l6XN2nIGlrFoEAUMIwEIUVn7eTLarQRLSmtgrORkcWMvIA5UmN
         WtyHybDkjB9F8y/qVhX0575Yurs28qc8r3zfRh3+aaqSFWeAxA8OfY1H9fJK+DevldV1
         cyD1IMseg5Z8zAqiqiW59PHDjkV+bIK3rTSlI2Poc9afs7wa54CEDsqn4oa8W45g9Hum
         +HbjDxq2/YfJHCiSvP1/AyL7WJgLqwGNPJqNCAJUWyhx4sdRrbGx6UdjMDEEpbchYXJ/
         Nm4QZkSZmF8PqKxWZQQuk6AOtNhIO3zIrxLtvGIYKgwLQvaFD+8ZUmlGzeRhsnMZssW6
         +vdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549420; x=1799154220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
        b=URU6RVuD+DoCMiLXb6hEk91e+ewLeM9LpiG2oANc5jKGQ4gmAef0rXxYHU10CwF2oe
         odCLdRgeKeCuO/bI6x4mTX1XKgJT9llqweERUrCVV5ufhUMTABOqh+3B3sYbMqTaxwh4
         EUH4BkQVijj8RsyCVt8XSQ3cNCwZz9zmRJpaOLyDT2aXLaVfzJGX8rDzS7Y8rs+9DA/h
         jsIVVqkk5ykGLzvMw/2rRABmXXGElzvLK1+58OwSIM+dHjJtKstWnFllyOqEr4+6y1FM
         9/Dp3QhMC8/cwdM5+TpJCg9/bZiz9YB+nkYpemOFd4wUj2SjhwE/zvaXg/SHLfn98lW1
         CntA==
X-Forwarded-Encrypted: i=1; AL+hErHErISFyBHN+ANFUWZzZwi+1q3AumUVL4wHxoUsHG78IfQMIk0MJKOI4B8jgxpE/BJPbdETConQZOh8/mUUTlca@lists.infradead.org
X-Gm-Message-State: AB4q+uFaqD2nEm/OU9VBxy9nEsTFy5iM9VVy95gnSq3DZ4K6Z4q9kvkj
	/cn6h4o0CTpKX4rp10Dmc9k4pu5HOsckxc9gfsBkY0NSN4GgLSCc9EIzzsoveU5N9g8=
X-Gm-Gg: AZFdTZezxDymTN5Sehzo4PnSW+5ID/HRJl5rVb8KHTY6N032sCr3nriYlZH0BY+PNya
	ZE9w6SwLyWbpvXWBEBat5Ne4bLsILuFtf4HL4AgNIqwNFeJR+sUDc+YT8X9VkP91bmMdjQpVUgD
	2HtCA/WBWCJmdRr+3lWml+kg2yt6IRDuwhNjcigQ8ewSDhGdblaOTh7GzbaRflmlh4xx6EI3t9l
	QouiNTtE08VqhEwjdvJzvMlatktT+g5JC0XRFHQNsSMaoEdSRZHl07Lap1nrxO7fXVnRgiB/Z8m
	YvoDXnsO//mrBf+GlW2HeSMsWDt0wzBK96h2fISc4LUhWfeskKEX0pfEOKfqYdRvG3b3I+g1eDo
	KrVzJ75TXVIlz2d0RbSr2U1A5Bmg09+M6TaFad6Hcu0NoyC+ccxaw2DPgqzpw0LlLUgDVxpKjtQ
	DyTI4mlDkcQg7712o2JZAC7/KFhMXtXqkrDHeN8WEzp09/1igvL0zEBRXjc4ztd+hR+sw6UbmHR
	Jmr2JSnjcIJHrVdYdrgFzedFqyNB/7VpQpW1HtJAEeS7/fvZ2LYHBDowxjcNYt4EqPer6cOPhx8
	YCF9574dgo8Lmr8EjjOu5OwdC053jqcELmq4mS1CX+QvVugGGkbAETlcKC59T+0psLscMKgF2hY
	VMyZI
X-Received: by 2002:a17:90b:1a8b:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3bbbb44f27emr19032912a91.18.1798549420491;
        Tue, 29 Dec 2026 05:03:40 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:03:40 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v7 2/6] dt-bindings: arm: sunplus: add Tibbo LTPP3G2 board compatible string
Date: Tue, 29 Dec 2026 15:03:07 +0200
Message-ID: <20261229130311.189856-3-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za>
References: <20261229130311.189856-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_050341_627991_2946A00F 
X-CRM114-Status: UNSURE (   9.04  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add tibbo,ltpp3g2 to the list of compatible boards for the Sunplus
SP7021 SoC binding.

Also add myself as a maintainer of this binding, as I maintain the
LTPP3G2 board and its DTS.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
index def7d0cfeb31..8ec006576f74 100644
--- a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
+++ b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
@@ -9,6 +9,7 @@ title: Sunplus SP7021 Boards
 
 maintainers:
   - qinjian <qinjian@cqplus1.com>
+  - Andrew Gaylard <ag@ffroot.co.za>
 
 description: |
   ARM platforms using Sunplus SP7021, an ARM Cortex A7 (4-cores) based SoC.
@@ -22,6 +23,7 @@ properties:
       - enum:
           - sunplus,sp7021-achip
           - sunplus,sp7021-demo-v3
+          - tibbo,ltpp3g2
       - const: sunplus,sp7021
 
 additionalProperties: true
-- 
2.53.0


