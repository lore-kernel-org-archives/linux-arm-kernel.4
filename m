Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12BB606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 06:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cnvo7kks;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jb5Y9deG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LnLi05RDxq0zf1k08aaaaXMo0WnwgLTnOWVHn1jHCAI=; b=cnvo7kkssRP7iE
	+UiRwQSDDbfUP20ZQiL8W3k4R7Bxy+Y9pFVT4JUQ5uA1uDv2QzQkk76flS6vsBjMAvbDWa+F0WcpI
	MXnUVgcXtmQkBiNWLkdYQL+mOqzKE3HDiA3DoOcNnVR0mxUOwik54gINBjxZg+sCMrihzvIbSK1Xn
	mgglTCuIWq2eEbZ5LnUOzkkb5qqby+sUQjgXsS32v4CTX+sKljooX5ob+0v62Hlci3Yg9MUsNuaFP
	/e8zPmULiTZFS0LO0Bo+V7jsTyXvIbwzV4Mrc4c9DFiQ1/OFlx/jkm5ToaEEiq9Q+pWNzGPz2ms7x
	GEvGHS6BYNhUPwWaGbrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMix-0000000GmzX-2JWt;
	Fri, 04 Dec 2026 06:24:51 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMig-0000000GmqI-36qB
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 06:24:36 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso350633f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 22:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365473; x=1796970273; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnLi05RDxq0zf1k08aaaaXMo0WnwgLTnOWVHn1jHCAI=;
        b=Jb5Y9deGf7D1lH+Y3Se3h+zo1LLTTVIaqqRb6rEEfV6QAfE2QwrX6usKev2yxBUaQq
         ZZRAhjtRjGN3ythzS3m3vshQ6izAAFDOou9CemweJo/4LpB8FqwA/qkc5mcMffj1LtIa
         +L84shp82wN4+6xRWnseLDPO5fMymGmR3OVXp0GMHCWN4YoHr+fpeRsDHLkCUF7AaJ+o
         zZWJavkQIT2TysIIZL9AU/rNdO5v3L/Z0C2wEc9otS1nq43ErXPeriaZP8ckSx6K4F0e
         iXE6YEhiQy2DDYX0rWnmwXY5g5pOReFgnrm3umpP2cfW2D19PlKTrzgMV7geVE2E6Zgs
         ZnYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365473; x=1796970273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LnLi05RDxq0zf1k08aaaaXMo0WnwgLTnOWVHn1jHCAI=;
        b=RW6P7wet/11+RgrCWgiH7CBmAKEce0l1N83kE0WJQjA4UARmA/QVgqqqGku23MbgUl
         cwI2m2XiRotc91ADP89usJVeSQ0g4l8y0aGw5DZRwL69fqB7mq/S1r+VLULH3LCssnzk
         o2R7PqBMwsFNv3RjaiiZcvm5RidjgCNTaWbFYVV0ECC14w8Z87E9h3fLq14FOQXmOijw
         Mk8XFgh4fhYNMSIMfN27bH29GnMbsW/c6h4McabjYxVQfDAMC/nhRQfCaS6wmmyCNSw/
         fLuMI8NlUkk0na3lSL/YwTrwfpfcHZwZ06uL8hnB8NMMZXIYNCW4Q/iabItg9i+7O7vi
         64Ng==
X-Forwarded-Encrypted: i=1; AL+hErGd9EMofDM/UcoZQ6H/EowRAFWszQkns21GqqGVeNNsa93HXg2XkmdN2lFrSh6eNXe+klu1Izbb9K0eS3lg3Y8w@lists.infradead.org
X-Gm-Message-State: APuU4Z/pT00t+3u23PGnFncy8n95R6d+0tUOAx9cqsTDuw1mJFuZ3iev
	kZBGMMxLVNlrOtzzkeAym8JENSFosxJDuykqtAAef8CkAf/rqt6kzkA=
X-Gm-Gg: AZFdTZc6qkwcpLjihJHLUbpEn2U3mTM/33/OVGdhNaga8M2PE1D8rwu+akHBy0ru6Wf
	9r+sye+t1RVR+gjBJCBwb0wRA1AyWJJCJ0nMdJayameu1clUbcVAbLUliN7virOijBN6O4A1WZN
	7o5MTnlk7H3UJM3oSFx6pxlA4GpkEQeldIDpMEvMRdHdqJHrg9KmRsauhoISOx6gALSNMnIsEQ9
	alp2qHZPblRPLnQz6V+lbTcmhix/Uhx1qJqSNEESnyxz1TC6/h3GNX1VS4xrh7+jjX76RCw54VJ
	1ShTJQ1XwrOpKrCOfKdm932v9UFbGyGeZrDNOv1goTWm4Py3iBuDB96MgAYwauO1e8cPJJXdz8a
	Z/WRy8XU+GGl8FaDsAlUCw1ZGjqT8I96J+vk+fxduvPWIOetU6QbYm5+ITvyrH9zleNoaUaKi0o
	gK51EFjvAtwuys9czpqyAQ48kb8dMUwAKX5+uImzVe19WFNZJGc3xZVrL6SFeP/EA9NGTR0fVa0
	FZGGCwyyuSq+KPhMgifKJWN8mEdNiXlzmBQoc+HTAQxNiGeNGEcBN0SEHCHmelHzTcNLZ0ID6sf
	g43GXBjFSjEv/F1S1jh4E8pPhh6rcz6CHF8n4oiaoQBtQYu9DDF8n9ULqawOafIa7JiCz2DUitN
	iH51FZlrES2c=
X-Received: by 2002:a05:6000:2612:b0:4ab:c3f8:9f65 with SMTP id ffacd0b85a97d-4d1e86121d4mr1869606f8f.26.1796365472856;
        Thu, 03 Dec 2026 22:24:32 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:24:32 -0800 (PST)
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
Subject: [RFC PATCH 2/3] dt-bindings: display: vop2: Allow memory-region
Date: Fri,  4 Dec 2026 07:24:09 +0100
Message-ID: <6453e078a3d3e8f102a34a48e8bfa98720eca3ed.1796334467.git.pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796334467.git.pavone.lawyer@gmail.com>
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_222434_806569_C53B7ACF 
X-CRM114-Status: GOOD (  13.43  )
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
the generic way to keep it mapped 1:1 behind the IOMMU until the kernel
has taken the display over.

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


