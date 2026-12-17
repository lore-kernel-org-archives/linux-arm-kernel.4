Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25320606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 01:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FgXCS4Zd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mlc0kvU+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=; b=FgXCS4ZdO8O9LU
	TEfuzTxoSJ4k8AlMRJ88tC/LwQ3Y35XX4vOrfpEcRQ3disq/XciUeAAr5DO64zTNInKL5NjQpNC+N
	H83sq8v+IPDwFYMeewngPkpoaYnsteYLDNJ8UbrjZfB0wjGu8pUF7Int0xCFojppQXqEQyVcTcePj
	KJoi3Ht/UAwr0AOAcAlYerk1gICEYWTdH6HvDBbEQjeI0Ldp7pF5xPBkLb2RMeOnRnjRAXOYA/3Ee
	zf8pJL8YsTycN7W69lzsPPhpimPZ94kKWVk4PgWa/pcULBuRIoWXcm3oklq+VToSjKmdkqNlsUzNi
	5xY/OElFeuxsDod+f0cQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0La-0000000FUpN-0Js5;
	Thu, 17 Dec 2026 01:31:54 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0LX-0000000FUn4-3roA
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 01:31:53 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so1777955e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 17:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471110; x=1798075910; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
        b=mlc0kvU+jHIWEJBR21T2ue5DPRrIyo4NQeHIbQuMsefRfZSNqFIJsLcYOFxTr4MehA
         071+djHMRMFfeZWarA4isC50nb6ZcsLU6KsOGzGJTXySBbGJYyEl1LfWsIN+tzGR3b9A
         q9d9H9GtrDHX+1GtMbQUILVvo3R8I70sT3zIm+xeQ1cCtTBWnXO6BfqsqyuuAvT+KPGT
         h39zkjiDdVLZr+b49xu1N7LELPaJnDa3WMH2xppmHpKZLpU7gxTSvTJyAmRBaUg5iwPv
         MBgtG/C1MUi5+iXQK5xVv4uht7VCUDlhMJ8vlGw7jMeUnHcxUA0qqy7Bfw1I6IBA96Vw
         6F8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471110; x=1798075910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
        b=Zo35uXLz2J2ylk7hwUI5sNVkV9bqV4IV5XqTeu54jbzgGWt+y4JHqk9916NKAWNbRR
         pWF8ouWYOBcm1/2nssfKoR1bK5ToBIF1gqayZkyUsjIeBaDCu0rf0aAWE+dmvWCFFW2B
         23qSqFsXLGlpD3Ni+BJpp+GEJU50T/3BA8wCErMcenppWWtFKmQmTw2OejUPX+olVDJ6
         D3ihcWPNtsqeRPsTSlKnelFXO3glVRC7IbZISHiLJ0fSYbS80Sn2uf1qEAxOT1iZvoqZ
         VE2p9EjOhD6TRRgs7u6RX0lW97/6SiM7LSsNdzY8iqkSaSl0pDMlHH+iZTBYcLhn8AmF
         lP0A==
X-Forwarded-Encrypted: i=1; AL+hErGBB0lBwZMv2yo9KDSgyg9GtwwseCvnqr/xLfKpz1RMOOj7pTgCDyhi3U+FrhoiC9W8KLWtbNIyOMe2kABSADnf@lists.infradead.org
X-Gm-Message-State: AB4q+uE3meN5bgq5nepgVPvxAKG5zCYUKX03F9W3+aJKSdsBWfCwcrbK
	1Vt7gqSUHNa9hZ5+aW8QkvCLHwwc+St9dcMPm0doXTyjLCDhfjeoQoe/n2SMnFpypj4=
X-Gm-Gg: AZFdTZftvf1sReT8jFT023gEyApPFpGzaAfIj8/FIYyf/UPbPVkGUVYDos/ueDZpe/v
	TJMJkNVkSuKfqJaU6fP63AFeeahMlSsTYTqsoKqAKQVGg3gB4msfuz7PhezK2PZesxQONrIz4xh
	8J3uzEZhAsPBpUR6Bzyf5R5HdUKednqAt0hoNt+/2I370be/pjFIy7DsnwLCHhVAcLR+mRz9Csh
	smhET9sFfN/vCDPIQKoGZGGsJildvRSHKyRI15O6sETqNHE1WDj4sxSxb1DDhJmnWRK6ZRpsiuW
	qR1w4yB8oD7JetZhQxYBl/UvU6F55UhN3y+nHUbGJcFlkgmCJ1umDqmjw7D+zmSrgzEr28NJiTq
	Xx7Ys8D8yEzEkBEll9HnJz+IDkVGe8bwfCQCt3XcYRfe/osFYD1YX6p33ekFG49LP/Cyr66kXiI
	cR7gqu0KesUWWduTtRPr/O6dmQcK7+zDo7jfBL7YVWA8wNbpt7R8SDrB/khUzmusDJmkgBHccXC
	TNrZeYASOIh1mwcps2k85ze+2cwjYLAZukCQTaNTwWG1jkTGeL9V1EAEnxtE0k/IIn2sIDt+ofA
	dfcPLbOEqlcUUxyWbCisvRq42AG7lPcBellSvXjIa4NMw6meAMVmTioIw+ajxs69sxuPfcb+aXW
	Z2/SDlGncxrNSxqB7AC+nIwpkNaDfrpTad95w+CVHkpVDZq045Nk76Yg3rRUlXIW260uiUIk=
X-Received: by 2002:a05:600c:8b58:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bd9e0faa82mr4888875e9.35.1797471109965;
        Wed, 16 Dec 2026 17:31:49 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm142621685e9.9.2026.12.16.17.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:31:49 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
Date: Thu, 17 Dec 2026 02:30:32 +0100
Subject: [PATCH v4 1/2] dt-bindings: phy: samsung,usb3-drd-phy: Add
 Exynos7885 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-linux-phy-next-7885_usb_phy-v4-1-ffd69bd78024@gmail.com>
References: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
In-Reply-To: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Virag <virag.david003@gmail.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_173152_012462_919E0C48 
X-CRM114-Status: GOOD (  10.36  )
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

Document Exynos7885 compatible.
Exynos7885 USB PHY has two clocks (ref and phy) like Exynos850, which
are already described in bindings.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
---
Changes in v2:
 - Add Reviewed-by: tag

Changes in v3:
 - None

Changes in v4:
 - None
---
 Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
index a9af03066d8d..b258c6597700 100644
--- a/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
@@ -33,6 +33,7 @@ properties:
       - samsung,exynos5515-usbdrd-phy
       - samsung,exynos7-usbdrd-phy
       - samsung,exynos7870-usbdrd-phy
+      - samsung,exynos7885-usbdrd-phy
       - samsung,exynos850-usbdrd-phy
       - samsung,exynos990-usbdrd-phy
       - samsung,exynosautov920-usb31drd-combo-ssphy
@@ -236,6 +237,7 @@ allOf:
               - samsung,exynos5420-usbdrd-phy
               - samsung,exynos5515-usbdrd-phy
               - samsung,exynos7870-usbdrd-phy
+              - samsung,exynos7885-usbdrd-phy
               - samsung,exynos850-usbdrd-phy
               - samsung,exynos990-usbdrd-phy
               - samsung,exynosautov920-usb31drd-combo-ssphy

-- 
2.56.1


