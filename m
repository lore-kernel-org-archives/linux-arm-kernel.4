Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FFB606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w6FWdn+L;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icAbHepY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8apjcZrpVedWEgri0n5GQ/ZGDc2Fogfxg0WjOYjJxCk=; b=w6FWdn+LCmdjwX
	DpTXyc6xx2VuuhK9KpW7pt6FAV/c3MimwCSwCwlTtZEyS63kjCrwXtd9tiCo7Dhh2KFDa9dfOJmi7
	O0/3kzWVTkJiRiIADfh8LGGzktTFGUr4Jqvz6/vxlMb6+/Cx/GfaQyUX+vlSMLzg3Uuw0BGv4jQsX
	dmENZrPU9tTFieQwlFkIxkJXxY+gAyWucDM5pSDHXpXwX0HMcGlyH+GVZ/y9bkPPMMq5ovIlXQr/f
	FCQjFSEtIa+7XzHytvtdA3NNgCsnJ9/+JKnBh19vop6ZbOnoOJ+oYTn/gqvxvoJj+QCkiM2ZZ0DwK
	Pye03cf6niW07LfwB65g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQWf-0000000HXLf-20Ar;
	Fri, 04 Dec 2026 10:28:25 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQWU-0000000HXAM-2oER
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:28:17 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso4100825e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380093; x=1796984893; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8apjcZrpVedWEgri0n5GQ/ZGDc2Fogfxg0WjOYjJxCk=;
        b=icAbHepYq8LWIUDgqb2G17o9roCzBqWM3+6Of2vZUBnr4BcogQbEN81BWlWrMoofRa
         GaSlRa0SKkWmpkR29WzsxXfqWJizmgrBrvl0q1W4dOME+n5aMs2tBtLMtDbzbY44JlM9
         OaTvoRdjxgBFK7fGxsfHS2chqZP4Zgmxzm8elXjuWALnBRb2TwCWjAUNQvZiDY/IwfnL
         QsDwMabWmamAGua32ggl/KgTBAlDIrZ3hyIuswHOyqleeXgHh1Lychmke9YO/GcG3ieC
         KFiQB9QagswWRrCTvb8R9aGoaX96OwHf14k2YEFU87zx3L+kxU4IockbJtwqJtyIefry
         mKFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380093; x=1796984893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8apjcZrpVedWEgri0n5GQ/ZGDc2Fogfxg0WjOYjJxCk=;
        b=dpz4nWUPJq7PWEClyKU7cSptboJaoBXWiVJRRCzrLJmgifvxz7tw+z2hArKKARndtU
         YJ238j5vp/y5PUUN5Ix+wK8WNx8WIeOCfjTwjE14cGt3dFLBewPKE+7UfsUGeDrrz/+F
         q+w3ckqMegjw9zsEPw5k7PQi9KVk453vlxk7nLP7JnRJhpxskdv5OhBlxvBBnjbvzNvP
         xla2ZhNM3T4amtKF05WFtI1Py/yOl52/88Zxo8ZWd5eoS1H7WD9WQymF/zauNXaUfTSL
         rQouy84Zmor8HgQYhmekkNBjMh6r7FawPe8+gwgxqYzZoe0yfcSJFVGfk79/ed9hzN8c
         QLAw==
X-Forwarded-Encrypted: i=1; AL+hErFdM0eg0bosr5k2YGKwcxpE0xcVe1cdSF1rbUQ1DgBXsYdpTa8WxrEB/EC14+fatUHaOrucZ64o1tNCzRwdgNlD@lists.infradead.org
X-Gm-Message-State: APuU4Z+wa72EUQfLQYQP2KxwgQASfwrla219G6zZ5zquwtdKRUDqeFF9
	Qa94pMr2zle5Bel4FNGOD82b4tUv3JoodGzNNQz6u/DK8PpoMOzBpyw=
X-Gm-Gg: AZFdTZddBFoeRyQQpGxSg5u82s1wmkXFbpNV600f+fAyVJ6RHJN3HUWjPtkOnNYfsdT
	nOwMsgKEPguOhWWAQ2hMNcpB4PK9R40LsPSbcscCkZhLyxPaIT+sfSvWwEwws2frtxaUorsMsRH
	ToUHhR3dM3Z7Kq2ykWYILdkw9zTPZRiDsJKlKTZA0iQ4dq5FNiAbDETO0BbZb0n4MBDXUWo7RCT
	TydQ2kGZY1Yx1sHWRu7YIKMZ1Nps+sXmBCr+K7H61HUBfh2f3LIVsLVmF6HkhYi1LHsIPA0d63h
	/3/EERpygF0JpqFJ0X3bM1JH8mlu4ezOgVtOwXppNkQNbFkKPMHXVhiEB2sYQygzOWsoRG5PFui
	iQyCrA4TUc2M60GKppEXJ/p1uPIADa051tMs/5JClzkszb5ONaxqLjapNEY4fHVgyYIRLQHZrro
	k+lW5XTc5Mn/EccL67chuy5m7J8CtQEs99zAiifD8FcdqSRm3Xwqo2WYi7EQd74TDDZeASLvdeZ
	+ililPhzX2oI0ncvJvy8dYZqCzIM5Ec8PYiA9ddxT5mEvCakjG/Mib45zFIItJfUtgJuWGzrDHq
	EoNeBLIMw9fKvoTjZwgv8QuWENfp3zdi0ip4Njuer3c0neCupNEPgye8qWsUItWDd7PNVuUvRAJ
	uxP9C00W6YQpbtZkB
X-Received: by 2002:a05:600c:3b04:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bbeb8cf058mr27122725e9.30.1796380092769;
        Fri, 04 Dec 2026 02:28:12 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm157625515e9.14.2026.12.04.02.28.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 02:28:12 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH v2 2/3] dt-bindings: display: vop2: Allow memory-region
Date: Fri,  4 Dec 2026 11:27:52 +0100
Message-ID: <20261204102757.47697-3-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204102757.47697-1-pavone.lawyer@gmail.com>
References: <20261204102757.47697-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_022815_829305_20197253 
X-CRM114-Status: GOOD (  13.90  )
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

A bootloader that shows a splash screen can leave a VOP2 window
scanning out of its own framebuffer when it starts the kernel.
Describing that buffer as a reserved-memory node with
"iommu-addresses", and pointing the VOP2 at it with "memory-region", is
the generic way to have it mapped 1:1 behind the IOMMU, so that the
scanout keeps working while the kernel takes the display over.

The binding sets additionalProperties to false, so allow the property.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
index 93da1fb9adc47..be75c5ee7042e 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
@@ -120,6 +120,12 @@ properties:
   iommus:
     maxItems: 1
 
+  memory-region:
+    maxItems: 1
+    description:
+      Phandle to a node describing a reserved framebuffer memory region.
+      For example, the splash memory region set up by the bootloader.
+
   power-domains:
     maxItems: 1
 
-- 
2.54.0


