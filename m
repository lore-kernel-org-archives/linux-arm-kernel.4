Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C6F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 15:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wIu72qOC;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=d1anx1FA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Nn7PPPxceXh1SrZGx9ArSFPvy0HtZy0idUMixTC8vpo=; b=wIu72qOCL5b4+DGyA8DmRD8EJJ
	wBa1mZb91HaMawyo+03IHiDi++56WM9FGLbN9PCc+fr9t5QLMKkihZanucp74/J9DJumZ9H/Y/rq2
	vhW9hql19bazI6PmSzHJgHiLD8KUA3c8HbV50CUGUZwkgtERbXvKAFKXFVhQld2n1tY75to5da/sw
	6e39M8zsha8wdH/uSYDQKuptg5TYaPUaLsDShZjx1BIf2YtyzHpytPmjf6h94e8PXGHtAYWR3pP/9
	vxcqaZoxECKXLoHENZhx/wNiGf7WizifQl5E8C07EG5pZXgkdZJe+lwcMjv3uph/dFuvtm91Sd4if
	XGvrm32w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlt8-0000000BqUq-3tDO;
	Wed, 02 Dec 2026 15:04:54 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlt6-0000000BqUH-0GNp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:04:53 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso5428083a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 07:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223886; x=1796828686; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nn7PPPxceXh1SrZGx9ArSFPvy0HtZy0idUMixTC8vpo=;
        b=d1anx1FA+7IkRLZYi3fNAOrVKupKlhMdGsBPL3K5pKIi556XKlSqLu9Ww18UKnpd1Z
         EbvVU5k7NbpKehXx7Yw68NUJmkwEJl7qMfkrsnLhghB81KT5Yrvgp6m54u2iMGxVcyFy
         s2rw0LoFAnm4m/8JfaYsojgbx4jwq7kmT+8c6evXY4utBDuPJzO9v3tAzeA3gMRTYEuI
         4ouX6sPkUt3/CfqzTE1CewlVQ+62Q6vtWcGaKcpSHLL9pL5GxZi73IN89Z3pUlyLqXR6
         tpaiAdE6LRVPdH0VUDCLsxvwz8JRd1kw+eTGqtnqLzQ9D7Utdl54MfUzSLyXQFT7Ei3Z
         gOvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223886; x=1796828686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nn7PPPxceXh1SrZGx9ArSFPvy0HtZy0idUMixTC8vpo=;
        b=iufU3+07WVDnLNMn1PxE1boz8yfideONPkhAvlx2T7Gvv1gPX0LHV0nJo0tjmlNV/1
         qF3eEMOrGyfi/OjHF2KzktZ/Gmq9uugSyrYQ6Ki7/u/EacDb/uo41qi1LlNMKU/wN0Ww
         cvpOXaaIfwGjEOzfD+IiUqMw1V9iVAR+hdshZfzVH50J4zNBlxXTcP51h7b2U6h4Uw0z
         v23LC2hPdIxEUxdqU4Kf/sTk7ptAAGgtx/Ke8WPelkeSzvxSIXyy7Q1ALcCWtaumq036
         pEDYt5dgLYi8rCN31DpNsYNjwOKAUch9FWPswKP1mobYJ/LabKCLyptWAGd6TNGyMlVo
         hKAw==
X-Forwarded-Encrypted: i=1; AL+hErEJcYN9++rU4Jy+IMchSClQ/IgLldhbSUJ4orY4MiD5b4/+ZngGRHInclGMUvZD47Fz6+aBXnIt66kUp4GPnIMw@lists.infradead.org
X-Gm-Message-State: APuU4Z/2MUkLS9gw4vy/25FHWNL1mId+QPK8zFeeoX5zOiPIqJmASaGC
	8ITTaMMroYEwE0YNGv1YPLiYUGKuhJZRjSVfSmSn66cnweufRbv0GWHzFSuQklNWiLxb
X-Gm-Gg: AZFdTZff2mu/1bL9pi7N9MRA7lK74Om/YYzTDGXw4mDCgP2yLnLH03TEW+F+9wWWKcT
	ZNU68Lim5byb/xwEbzZ5ixl5HFIuZGCnfIzqJ0sbg+87TmiJCVXh9zQxjIiph2sEo9GslE9v7cm
	QG418oUs9Bxs+M3QoK8QjcjljgBHWLFM5OD7ihLXwSkv+JPuSDZnxyAxfUZh8TkGPtkLbRjdG0U
	EzTYOSw9IM/VWB6J2VEEOjmYjX+5NRXj8DTuyozcxWRNLas/PEzpECs20HXzgnbeA1wcvYTRoPZ
	ulXEp9oRf7zCvYaFxqgWCaGM5wexFFTBZEuOSuS7+3rb+n2ocq9N8ixaivB0qxsVXeuBTDfzgS/
	HXDiBm4G7csOAfzqGQy5XobvP6OtIDfty5JaLpgBrpWeV4brRiAXJuU+Wd5/1VlnYJ0gipICe9+
	qFNX8e2hAMhOCvaIQK3rAPSzvHohhvBAZJ2GgRICPiHWRIcBqwAYxhuyO8k8/TRfDGmL4Soh9Nu
	qcwwgY9RJoE+M3v/Q2TL2dnDhhBWMlRx5ip1zgEp3s8rZROqn7/Bwoid8xYSfdEYQ0MDpSF0WtG
	atQf35euOTorMTKbd2cua83KP27OnOEbYMsXuZg=
X-Received: by 2002:a17:90b:4490:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b41c7b606cmr41838261a91.7.1796223885784;
        Wed, 02 Dec 2026 07:04:45 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b776a14sm29653786a91.2.2026.12.02.07.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:45 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: media: sunxi-ir: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:38 +0700
Message-Id: <20261202150438.174717-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_070452_128673_295333E7 
X-CRM114-Status: UNSURE (   9.10  )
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

The A733 main and always-on IR receivers use the register interface
already supported by the A31 driver. Add the A733 identifier with the
A31 fallback so future SoC nodes can describe these receivers.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml b/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml
index 18b28feac..a93c54ea8 100644
--- a/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml
+++ b/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml
@@ -29,6 +29,7 @@ properties:
               - allwinner,sun50i-h6-ir
               - allwinner,sun50i-h616-ir
               - allwinner,sun55i-a523-ir
+              - allwinner,sun60i-a733-ir
           - const: allwinner,sun6i-a31-ir
 
   reg:

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1


