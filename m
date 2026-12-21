Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FD7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 00:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=39bQpnCS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iUPyn3B3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LFf42BVAdsYSC8be0j+FgxNDqx45z9AJ6f35uIWhZI8=; b=39bQpnCSR3PZTu
	nAlNSXdOxIFBL0SwwGFTZvpOUQ6wPDe7ODERVkqWImjCR1K2Bh6abk/eSgivXYOIEJmh6ykErebJU
	VVU+SXmaLuf/d+3qoAgsuTvMPZ57j+1Fz6W7OR2Rezp0TLuVWfJR9W0k/ism6EcRX5Jb9pjInqoah
	W51ECIMGbjczyYSND+kdEoAWFg70IyLzwR20rBFmOW/w9NrlOQUrtW1WG6A17kmW852MlMpPHZkvl
	h7yIklggcp9BAyrkaZg4yVhyjncJflFFJXJpf4QN8ackVctCTAVZTHsO6hbnXBFleWD5emCWX43xF
	XR4H7ctzD+4P7bNACvjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRXe-000000070cY-23Od;
	Mon, 21 Dec 2026 00:46:18 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRXa-000000070b1-47pi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 00:46:16 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1712808b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 16:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797813974; x=1798418774; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LFf42BVAdsYSC8be0j+FgxNDqx45z9AJ6f35uIWhZI8=;
        b=iUPyn3B35bI1Biw+sAEjSsqJeo6h4YSbpLaijhBrDdcNzWY5REX4Ifktvw/HUR3+la
         JdWawWpVMtm++gy3v+o8u55BokgVrPf4IuzXUQSa1LI3nBJFRVMjYVForC4KMBvh55wh
         XOq1X03guQ+j1yKHTysLn6Zzq2yM9guTDGTCfxhgLOgBqg66FsUEq+8l4Cjq6xJ65h3c
         d54mXvxUnVVm93pxop09LgKuMozikzxesHvrekmO1UT+Ym2bqXE2n7LQWXFTpcxpIdI7
         RX04egAorD+U2DoCSrR6JZEUlXr7q7cSjt0v692UOq4ZbMZe0zQBDD6bvSamDLpU2Iik
         jF8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813974; x=1798418774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFf42BVAdsYSC8be0j+FgxNDqx45z9AJ6f35uIWhZI8=;
        b=Pc4Wqzyd5poH0ZUNaLBJL/z8k6px7f7n2M7As7pnY0WF9GL6DJHKsrKwQz3W+YrDKb
         wGu/AaiWgP0cR9Qx9vYxD9sI7w1VuebdKV9xTxAU/vg+OTD3goU69ac1WGUCFU9T60if
         IsM4w6EXn9mK52f7kULh5HPH6NYO45NwZhbf+3xY+kFdNney5n79hXYipNi3MY1YT+qR
         lCciLc8EzE7QpY0BRkJ6jcnhW4f8Tm4nAwhMjDNjfCdPCXP0Ra6qlLzWts32yT5BPjSf
         YBPSGaKiG4kihhBmaINmy2UcHeYt3esbxV9YuUuzLavUhqMrXfaqpCssYxnEQLT5HqRC
         +uVA==
X-Forwarded-Encrypted: i=1; AL+hErGZf9Kv4QPKRLQ6Sjs10HTMf3H2wREi4mIwmWWEkRxrDydy3A9dL7u6b2IgJxOUekiA0qBg+ixdawLKLOHazU4e@lists.infradead.org
X-Gm-Message-State: AB4q+uGzMRNVpConqw2kSZf0Dnzaq4/pqs5xkRAGo+ppaKEr309rZ14E
	VMwiExq+ouSZjtCq9RHxDC34FO9z1Rvyf/Us5RK5EM0tSUrIo2zVg2al
X-Gm-Gg: AZFdTZdniOfD4oTMpsw5T6BJ6c0tDlR/u4HfikmefKzFAs2yDxntRI4nMsvSnF7fQNE
	gOxKZXIk6olobmsqZQQkCnTEj+M8m15lcIAtThfG49BDQyErO0C39pjajG1ZAU97ZZhxJklJC+d
	mbj0erCaYLopeFMVsvU9ybIrXrfIrhx9Zm9Xou/vhF0mHrAm7bW7ODufa6GaiWTB9M2VmEBabJl
	kUWDb8+MYhXjD3QQeDp4mp7dJzYUEoAQ8K7S6LP4JC4yxUKpzTqt83W2544WpsvfFRBPJZfaOnp
	p3ouzSqoMQN/I3efHNYpG2XioDvzJuotbZzFlBc6kkDNYuG10ZX07AyTM4VQgGYkWRx/PkEuX6J
	LT43pOTNM5g7RHtjYj569cPEAML8CSKhoDyOx8jnegdmr8CjBsjXMDdvXmLf8wYRXLGUD+6LXVT
	B8Pn6FoYQEL4n+A55uLa+QByzQm3dC2ceEkLmV2jgpzHrDUukbT5EI6dSXLhHmAe1SJAJfvQMeu
	+//Ko9l+ZrAaiD0N0nicnG6krd9bu8dfJeWIxLDeAQq628d5xlWyK99I8e+zmXqnq5Rs5dNo5pb
	h9HEzcm9yk5bKQ0R6XYnQR5BMwJWl3pAr/aiBHWfm2ezoZsoYK9hjjSZu0yUaa2a
X-Received: by 2002:a05:6a00:138b:b0:8e1:4e60:edb3 with SMTP id d2e1a72fcca58-8f2460f875cmr3729013b3a.47.1797813974082;
        Sun, 20 Dec 2026 16:46:14 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm4023698b3a.37.2026.12.20.16.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:46:13 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] dt-bindings: arm: sunxi: Add WalnutPi 2B board
Date: Mon, 21 Dec 2026 08:45:32 +0800
Message-ID: <4cf8c81c4eaf17a4b0ac9b71d485ee3b6be91e65.1797812116.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797812116.git.iuncuim@gmail.com>
References: <cover.1797812116.git.iuncuim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_164615_027490_5AE05AB3 
X-CRM114-Status: UNSURE (   9.59  )
X-CRM114-Notice: Please train this message.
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

Document the compatible for the WalnutPi 2B board, which is based on
the Allwinner T527 SoC.

Assisted-by: OpenCode:DeepSeek-V4.1-Flash
Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 Documentation/devicetree/bindings/arm/sunxi.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 28437c47ac..31bf943596 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -958,6 +958,11 @@ properties:
           - const: utoo,p66
           - const: allwinner,sun5i-a13
 
+      - description: WalnutPi 2B
+        items:
+          - const: walnutpi,walnutpi-2b
+          - const: allwinner,sun55i-t527
+
       - description: Wexler TAB7200
         items:
           - const: wexler,tab7200
-- 
2.56.1


