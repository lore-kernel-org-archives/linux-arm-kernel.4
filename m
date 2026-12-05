Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE85606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 12:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eo34Y67o;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+bfzEID
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=; b=Eo34Y67o7PvdRl
	oYOJB/uEQIs3+9kwV6ABHfXUO55hD0OnIb7IW+tXI5/4+8t0UF7QVCELwwa0Y/ckRtBbHyP4V0/YR
	9edas5WEu67G8NyBD9WRSrn7SxYQyW021dG73KnAsbDTPGdHEGiBJaSXnQRJiNs0qHcDGj/Q0wheO
	SaNeEzYQM2M8gGvTXQUlIEC2qbav/aEFPFaJg1oWZc0Wr7pDBt9kYaCI+c/GZHYcMCf5mkqFhpT+I
	T/KjRNWdbxrLQujfYUYffJiFv/z37htiqdNOXY4LJLLqzgNR69xjanApkgbBg+XCGe80hd5Pl+gee
	4Kf904hIhsTPKO+XGNMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZofn-00000002ONj-2Ulm;
	Sat, 05 Dec 2026 12:15:30 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoff-00000002OKM-4AHg
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 12:15:21 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so880569a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 04:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472919; x=1797077719; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=F+bfzEIDhz8MbqdrIuTcekuuF2+QVUAhQC+Jlwd82c+jivn9xqA8+42HGl5h7n//uj
         8se86IZ2zvAWuIl12+C1E+a+SpiWel09P32mB3lXVbnLRDRjTde9KT182UVAn+cKUwVE
         zPNHG69MYB5BZLtIV+qgoGbPWyuGShvC34LYw0Vk9DETFZlAVMnUbRZYN01YC8xn/dVd
         87twfz96VyMrQRtYUEdLLeM3/eavqJFHPapW53JRgzGkLswHet72PmlAH4Yqomlkc29e
         tBmX+xNTGgS+P0uTcHZYnUV4vDzzMOyEuR0DAzkY9WTn5861h4RaEKZJ/+DDESdrUXLX
         thFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472919; x=1797077719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=RbyJco3UT7GYRvxgfAR+W1FFHxu9TIDaAx/anVz/+UUm4+greyFWpbga3tZJUYE7AW
         UzvCuLCd1RkNrM8K2kAfXfUj4OUX8+60QObeibC3pYz95oQ9842/q0JNdD2DkkRPX99O
         YzEJ7knz8yjuanI8b/oy5eDfv63Ntt0ddqDO8arhB79vEARZl9/DVMuB7unRphRT39+y
         Bp4Zzj0A0e4k8RKhSyBOMrvyeTrlNiCev6gkoa5rYljMu4D+V5wtQuGQWItBNMjGcwrv
         jTqUAGc4mwGWoafPXUuWjHJJqAMaKDHBQpcapie04FQUjeIxJTMLM+2vdUNBr5tfSVGD
         5ENw==
X-Forwarded-Encrypted: i=1; AL+hErHo41jXOb1LtyM8aurd/P1ghU1SkFvGPobA2Jb8WXbQifDkMh/AkhWU6TjR4xIeHPBLrY0R+Lq6Wy4bR9No23o5@lists.infradead.org
X-Gm-Message-State: APuU4Z8uqUNR6OsTKOYxfJXQzKlSKCBWl8jPZhi1yCkGDB85waHLeoks
	d8vD3FcCqYsiViEDcmE3COzSn+8bV7z5HdTReqAad02SHdfGwV/wB/fj
X-Gm-Gg: AZFdTZdBcK6KCkz75TtejRrADyO+Y7ksaOw8IJBcHmAo2zDL/K6GeGBa89yS+mSKTc/
	9nYCTMHe2vc9r6ZPPWhFq2Ne19KXSAMxqEpQxb9hRYJQi5KHiT0+Xkt5u5Dk13bQFKvrOmgjcKg
	wVG87fT0CyQ+935Ii3rlkG0px9fXQp+4LZ6PKZ3CKWlxMg+kMHwipiGJdyd3ptA6UshQJtMcUpo
	ccPsPz1pIDjMKzUOjTnIWrW0zrkerHZcyDKpidryh/VuHzyhmny1bXj8HQbKdkVdCByCJu+d7K1
	3o57mdXH3IWtpYwmXL/1fTr7OaSVhMa6i/xIn3lnTlSgfbE2N8pBkKwncZWakKZJq3P9CLYLw2m
	j8Jp1LHIR2kJBoiEn3e7iNyCtLgkoMZ+hvV/izkLpSUZ5hCoWuvwta1SCE99unbWjuykbau5Zy3
	LybygoU5+wZNPJyFwX341heDLl+zLioUHJBtceVEdSeyfKRxpuJLQH/uAh1BDyidHNIP+i4lisj
	WKjD61JD/Ap2c56+2hS/6i+hpHK36USJD0ljEEMHLmV4w/xDZwXA3nlJBcmnzVB/EH54e6/tXgs
	CpIcP4KilpaNlTpsnK4EHFdHkMt1DtNMNO10Qhg=
X-Received: by 2002:a05:6a20:a12b:b0:3fb:b38:38ad with SMTP id adf61e73a8af0-41561938e95mr4684013637.30.1796472919102;
        Sat, 05 Dec 2026 04:15:19 -0800 (PST)
Received: from arch.localdomain ([152.175.35.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm2769609a12.26.2026.12.05.04.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:15:18 -0800 (PST)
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
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Sat,  5 Dec 2026 20:15:05 +0800
Message-ID: <20261205121507.52434-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205121507.52434-1-jerrysteve1101@gmail.com>
References: <20261205121507.52434-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_041520_181563_E314DD8C 
X-CRM114-Status: UNSURE (   8.58  )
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":

