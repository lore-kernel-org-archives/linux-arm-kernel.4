Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12027606A325
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 16:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T0sb9pg+;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=fg/XV7RI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=I4WQeu1sGBa8MeRWfnDPD1fpxV2vNugB9dcF4yKeXBo=; b=T0sb9pg+IZo5+oSzBvE9/88NVL
	u0kxnEV1HRRxpTUHCzYHXeCIpJneSt01YNce0dFz4JHQGqsJq0exyNdur4bnDGh7aQI4RjB1Yz6Ry
	oOUi+QBkKvOK2RbY0g4B/l+3ybkl+Y/UepHzMs9pq/R/e7zicNoRE04yXCZRBuWWLEYEQ6Qu25C/N
	htC8epsaFiJ75/lm+7VAc59oT8ky2ebP+57VAfE7b+/zHmfcnqXGw+/4TzAJnMRfspSXV1Ra2i+th
	avU9OhymcEig56V1xVd0F4BkMnoRVXSteyB4IpxV6tRgtlJjzW8QAP8cG2QQEQUGpx7917zX3PLm1
	CDMJqNNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlsk-0000000BqSb-2bL2;
	Wed, 02 Dec 2026 15:04:30 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlsh-0000000BqS3-3Y7H
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:04:29 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so8300754a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 07:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223866; x=1796828666; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I4WQeu1sGBa8MeRWfnDPD1fpxV2vNugB9dcF4yKeXBo=;
        b=fg/XV7RIqLKb2XY0Ln/J3kMqcfC0XLKY70wO6nsl16QxyxKf/DDRNHbxoHkKZb3kp7
         O4YxW8aTnimukOQZpA9qGpXvnFFjYszNv8/JvMfou0sOWhYw1ur+GrsaBMWcm4wapUco
         PZrU0W2k2C6imrIefMDyD+0cl9Sj9Jl8V748/ZJO+Luqrv7UY+Eh096XL8PaBgpqSjE/
         j3Z7FI/yDqOAUKXdzBpNpC//pSfnc2/bVIyutEu+4y8m5kPLPfSZYIS/VPenfBGcLsJq
         x2GPwXr4+KqQM0gKJOED5dAriWmQQsaeq6RfA5V2GioNxyoyRCdls7mhNhOEboknRSuZ
         BHZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223866; x=1796828666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I4WQeu1sGBa8MeRWfnDPD1fpxV2vNugB9dcF4yKeXBo=;
        b=O5cFQSx6rQmr2LxuvZFUp4szKoQmdHFvP/izD7e1FunTLicDSV0ALTi8pKrHfCBIBV
         RDa+GdzuAK3xrGB7p+2bR1i6OaZs1OrDGgLsJeu8m7c/7heuPDCZYlbv4A4uc6GAb+CM
         6uxXJ+WxVzHengdaIzDrBmygdD3MmVVooVfdCmz71f2LHB27xEcF1SNKt3lkYKZaiIXG
         Bnrqnaei3B/dUInNovUJLS89awPuNT3C0IKreIdEgOVUHyj32KHev7q0JE7lNCLBe0OH
         BQ7ZRINkjZ67rbz11wLhYgvH8UjB4Rie9mnjMqXBrgL4pBJS83Qp6ArUPHMS4QZ+bAex
         a4lw==
X-Forwarded-Encrypted: i=1; AL+hErEabYA6sHI7mBAaoNqS+GIPV68QOCX6t3srZCrdhPspM6WJNEvlqJzCKktLhMu6CoSTBlfnGk5f9tPFFDYpwhhp@lists.infradead.org
X-Gm-Message-State: APuU4Z/tffRSi8DG4YBeO32dEp57GCtElFkPIDOq7hDgkjige1ns7W0a
	W4aQULxu3BdN5VEbY0Fin4v7DwUXQjIcTkWQgJt1JwuQGmvBiHAtrUycbXx+3rYnyZey
X-Gm-Gg: AZFdTZeBgifRAJswswT7IiY4hsl86+HWKM3izNJLur3MR+hzCEsUKwiAluKsz1ihPyy
	5vEbG3ezZNbjnWjJ1ymI7X/2X+a4nKbD4yXzQlj1wmdbcF0KSQA4X5s7BDmSGH/oZPP3BvghIF1
	mwpRX3wMekwxImn5+8Zn3uWLTKHxo7/NceWNOEOaVlZtwzO65YLLN6poLpcmrbxg1Up0ta5PfQB
	ZkrUaB6eV+4Rx4uQ8iRuwViE0Eixdpvc2JqWwFpk/dF5QEg0Kz7zTqepKB5K15e9iOSkOS1HbHq
	i1YwIXsX6oN8yiPatC4JCKRlgRMACMctYDIaPXu/NddILgQ5niMAkpNMdLMaQXFwFmmIsTX0brO
	QB/vF3u9ACXDM1u58D3qcjE4qluB+20P7LhMxILbNX4u+RGSMMIZMExmIt2WHiXuGwqoZusC6SC
	KZxpy2M7XqhYsyucwFrJOaM6FPloiVWThTEUq2zuDIC8Eh13Wev+2F2NXrsKn3YHtVlmSGTHkaQ
	OqYV3ufE90nXIqMIDaKqWEbwWpEGBzCvm2uLxlKZkDZGgPbRbHmFAUQ6cAh42G+cwGRxAElxfTY
	KV+t86lT7iEfuoTU0HJlQNQo26qhgwPSkpSsn24=
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr42309434a91.28.1796223866314;
        Wed, 02 Dec 2026 07:04:26 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm62687492a91.9.2026.12.02.07.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:25 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: sound: sun4i-i2s: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:16 +0700
Message-Id: <20261202150416.174091-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_070427_920259_B3D23598 
X-CRM114-Status: UNSURE (   9.04  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The A733 I2S controller shares the D1 register interface supported by
the R329 variant. Add its compatible with the R329 fallback, retaining
the existing clock, DMA and reset requirements.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml
index ae86cb5f0..2391d1cb8 100644
--- a/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml
+++ b/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml
@@ -36,6 +36,7 @@ properties:
           - enum:
               - allwinner,sun20i-d1-i2s
               - allwinner,sun55i-a523-i2s
+              - allwinner,sun60i-a733-i2s
           - const: allwinner,sun50i-r329-i2s
 
   reg:

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1


