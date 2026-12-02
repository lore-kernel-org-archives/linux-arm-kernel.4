Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD23606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 16:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GM8yY4HQ;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=IiDL6CW+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6qKUwpxTZR9EVKGzvEdFG/E9O3qoFgvxD+6CWR4qFP8=; b=GM8yY4HQ/98ySD2J8/epRnmlDE
	tGxTUTq911pGsp4Q/hjkvkkyTn87ir/DyYBNtL4HhPqB+N0FAFv2kF97k/wwmDVmzwNzKkjBuT08r
	RBTphJCBf0B80xj0/FVXWR9K+vvUTTtrjAPCns0dgGgM9sHJYp+kYN6SpUlEdBJMRU8DY2bDwFBNX
	6bDYpMCzu4uw2FWM3spwkviS34TXiNYcpe/6/fnQOCahzhYdlthmfdV2ttAK/3bqLMf5gq3Go9XG+
	1wta53Ftq5jr3DSbjW+0VX1SYDiwVij07ocAwzGLESqKVLiT4hG7gtntun2OqGmvB1u15/cDSkbUD
	fZSGQ2Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYltB-0000000BqVF-04GQ;
	Wed, 02 Dec 2026 15:04:57 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlt8-0000000BqUd-3Yuc
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:04:56 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f0458cc9easo102112865ad.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 07:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223894; x=1796828694; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6qKUwpxTZR9EVKGzvEdFG/E9O3qoFgvxD+6CWR4qFP8=;
        b=IiDL6CW+GM9XAf6hF2laTe3k4jeGLAbx4zbGpHkLmbn/sEX3kBzyNb0lyl6eBHVwLj
         vFA0lGF9U10YepNRLNx3LMN5IV2e0JtKczafYQnh5DdRUCzltrusSEHJu5Yownn3YMrO
         GpH4TpjMUlzEp7VfX7Hl7qGl8hhng0hBNGnZsXEwbt0q4zO68649e8NGH1XvLcuCY2K0
         RxwCYb+5FaZSgR9CZVemY8EjUGNXQx2/zalCDMCO9usf7TpKFZdVsejUE4Aj7acv4Q5T
         PVpEyReMFguZxBkApFm4BumnOUrc5FMZA9hckhYBurxINmX6KyRAdDBeykpKVMPrlaee
         9LHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223894; x=1796828694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6qKUwpxTZR9EVKGzvEdFG/E9O3qoFgvxD+6CWR4qFP8=;
        b=y8mbr9qQNPFljT4/1ZqnNYHfCqMhC3spMbBhwxue6kOTdwVb+4LN4BWpud36AdB8Z8
         qVCiHIWdE6Naw5CgHwHXSCR1ohRhO5U5rUg2uhWQVJR77OH7SkEp+BvfMAtagzNoOC2u
         EBylYQlj9BXfZ4zlwQQ/9YoRIgQWnkKuUrimRZR9/09TMaalievJ7oePPkRmjN6TJBrf
         1a4C1JiMf7qvA53k8qWjeHZaxxo1c6mrzl6AX9lJZcuo8e+GidBu7IYV41W/IthI01In
         IDmIS9TouQ4axnIn4BlmVSLh4IV4pCRvaqVrQyd/I534KHyNkYW5l7avlGOyMiWZifWm
         MoPA==
X-Forwarded-Encrypted: i=1; AL+hErGP0DoIm32zFnncRXXTPEL5EPM2nmaf6toU8qNDHfwu3MyKBINv7NeP4RYJFlRp7kZmFzDYQGTNgOwp40j2NI+h@lists.infradead.org
X-Gm-Message-State: APuU4Z9fmxFndoFg65Zb7E1YwTKpr5cOL9AdOsYbWy5DX7Njl6RnDNp9
	0Wz6uXdMrDANPgF6X/LcvZMOq8yQ/wxMGO6HaUl3fr5OcsPMN6vU5/embIGjp0wM9b0K
X-Gm-Gg: AZFdTZfvRLHuE3fVzs7cp9YZhT8t/o8rkmzPxez3aUR34Dtk1z05Z8C9HNCYJ+La+yo
	ihRXz302wCx5+kOAuZXmWoCFGezvRMYnYkn8ANfhDRlZjLryZJO4Pa5l5Iho6zPhHBG0OgvK+I3
	m0rgUQIu+sx48OEywHbdtbCdXQkZbTfusY35sjS/eFfOJ36pxNvb8h53NvSMvObApyApMcaZHao
	3EpTMBU/XG2g2+9KYvIink1KxM3sX19f1KVNcIKdjZRmrzgruasrhlkQvlMiCSic2pg6Zt/pC0M
	rUMOIP2NWfoIgzS1sQu8zLj3Qa/pDCP/ESSOBpbypiq/oFfNmmdJueGOOq5ghHE3CLN6PRtGkoP
	9by97+fgGURODGBa6nQZJ4GZZV/Jh0kkSrbDrE8eqJJjmA4U2mrKe3bDYFKrtrgc8axfTncpRdg
	6baM8UxaVXPiFS3kJigxeX9+O58Tno9POvvTfxtLhH1SnXN+yqmhYdxx/20F4KvRCO4JXz7h9js
	miqCVJmZB2Kv8O9gLSNAzorrw4eJLIMWe44HDymdROMA5MwT22rrHm/b2xhDGr2W2RT6rsnTfvj
	goTEwCFjodeUEbND7t2YO1uAwKbk5EM7qr/7ndw=
X-Received: by 2002:a17:903:4b07:b0:2ef:de9a:e59 with SMTP id d9443c01a7336-2f03f1a1767mr393098535ad.23.1796223893791;
        Wed, 02 Dec 2026 07:04:53 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b8a43768sm145454695ad.31.2026.12.02.07.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:53 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Ban Tao <fengzheng923@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: sound: sun50i-h6-dmic: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:46 +0700
Message-Id: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_070454_888142_8368B795 
X-CRM114-Status: UNSURE (   9.64  )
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

The A733 DMIC uses the register interface supported by the H6 driver.
Add its compatible with the H6 fallback. The documented FIFO-status
reset value differs from D1, but the H6 driver does not access that
status register.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml
index 763b87604..2dd107be7 100644
--- a/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml
+++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml
@@ -18,6 +18,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun20i-d1-dmic
+              - allwinner,sun60i-a733-dmic
           - const: allwinner,sun50i-h6-dmic
       - const: allwinner,sun50i-h6-dmic
 

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1


