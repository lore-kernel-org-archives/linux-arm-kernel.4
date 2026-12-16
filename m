Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6938D606A685
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1BKBx6O9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhcGxN+M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LgvDFXNotNwR8xMZLmaQlgGmmWcCKizwzx1EBgGun2E=; b=1BKBx6O9wB14Me
	19Tn7Z5rtgzmPPxwczbTWeuRcWuCZE0AkQt2eJ/+wiIyRupbqwfm3SZzFAx9ubiev0BaiUILQJCK+
	VpM0DaNOPWaEULs3sR8BMQNI1x5jTj2w2pgUh9R6FaMncHjePLJgNtD7eL9cM5gIaT5zOpDxGgkl0
	HowI43ICnjG+k+FX4TEsbOIrWeBhinMmvHkRwA/fe8makV6LwGw2I1cXbhk94oOHSK6nNt3bVom9d
	BV6YlM0YaaUNV59DIwSglapAP4HeaMCGxKsVHYUMOHpbQkHx+exeIc2RcOaQRwYiQoMtrpSbyl6yt
	zx9oEpYNljPDv4rKJxsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7D-0000000Cu2C-27y7;
	Wed, 16 Dec 2026 08:11:59 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk72-0000000Ctoj-1Yx8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:49 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1174310f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408706; x=1798013506; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgvDFXNotNwR8xMZLmaQlgGmmWcCKizwzx1EBgGun2E=;
        b=nhcGxN+McnriGiMLcuJCY6Hg4sKns8RUC9r7oKFrwh+MI0rrwYntzjO82WjuLFoNUb
         wLfObbOxeVbMMiPbe6INqdn3EJMX50cCqnm4GIEWBR/MHF49WOyiYQOcp4lY0Zk1kdLg
         36rXEj7XpaDWGuO0T2tnqRTuN1AhPRXTLHdUfztc0/cwyjJ4kzuAUIdtHL9pai3HcVjh
         GBeevnaR4Q/o1cOwVBlkCNTC7QzBUcSA6JmJ09MHfDkHDQ7eJAY5BsSP+KkDLw8/9bjg
         ytjaDIHLnW3Bp/hg3uOnKIxF4iN4hXixgK/hQvG27HRwIfK9xWqZJJ+mR6NBGNBMd2Ig
         8+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408706; x=1798013506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LgvDFXNotNwR8xMZLmaQlgGmmWcCKizwzx1EBgGun2E=;
        b=b5idHky0UwgbQJoIx2G9b2LHAoKgcmwFGGFmNrt1iE+COkuvk+MNMPs2YGQWLT0mWV
         IynBIxqTxm4MYM0iha01/Olb/xGSZwe3llVhbIsqRyRK1uKI8sJH0PA5/Lxo0m02HHOn
         I6LXZBhjvo1FmECQGo8gnBtYuSkbvk1WmG9JjGcM6/FQMy7IW3rWzwRm3pRVAANuP2u+
         2ZsqxR/FO8c0wBGQl6hwF//fpDCH4q3abX2tIjRuySgJl8pnZaakTYAAr9gYZRmOQ+us
         IV+rL1KuVEvO+51ON8NQBAHANifJaZ+aQN3qtXMGG7dkmMturnUiZ+16b1bIBx6boRsx
         axZw==
X-Forwarded-Encrypted: i=1; AL+hErH+iE3U6cDgzLh3oS/IZQMDDSHET5kS+4Jdyk137YnFdAF3jA0tnyFrazmyoydvQKdoOfbAsHbFKCRjnxHJVztc@lists.infradead.org
X-Gm-Message-State: AB4q+uEegA4wNfIIhiJ6gPbJkGKprRXFOmVAn9oYZLTooRIyd4wm0mLc
	ca6rDLpOCTJFqKvN48ly4EGgUb5ccLtZ7vXCYriE+8DE05lkf9hpjhn2
X-Gm-Gg: AZFdTZd1mAegZvcjaWPV2FkdlfjuBqMtm3vKFFIzi+eLlxjPkMBKenAC6McACFNSY34
	Tf0d1bP2RLEwIk7jZVWJECigD+oHq76uNFrkkfu08mVEyiXauOMuE/gMtEpqvILIXz6YxUwE3yI
	tiy/tYE7fRnpfXEpntU1aECfgdRInBDpEMyMvOpSM4Cda0Gr2pqMD6lnCMjh73yDOb+M//OvuDX
	XWJzGIzq4vP2fieiwjElZmj/FEJG5hTJxTFpRcEdofeTzjMXkpbBWQSZ6HRiQg2qQeib1d3AY7l
	h5MEJtrNp5JOfEIp0xEirINU0fLqW1yKfiSI9wIh7OWOW6Bm/UNQ7kbPUVIxQNYK6ofr4YYDv+S
	YlXFeInzkUA20yN1WXUmOPBA4uDAr6AH6Ng9HqS7B5ExvNLNs9owhAlFSwsKDIAoxL/YCuIjyqp
	dJ0orXNzApj33RuEW5/PXh6YlmkZP6ryLCPooD5H3ywDnjgMHH8mUhdhrb0pVScWnxHPRaknGka
	zlgzdP18/Am5eLrHdREAEX+wKWaNrszM62nwjrUuM7FCqrf9qUZrsHzrk0nS1s40CV1YwFi67gu
	ZWSagPHinI4ECBJoMPL4iNe2ylo2DdZ/9lEmhN5KbYVct+VjEbdpVDHaNt/SewAwojWp4cmX5fh
	bakYYgufqhv6Sq3U8ThH0
X-Received: by 2002:a05:6000:184e:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4ea5ccbf6bamr3149408f8f.13.1797408706186;
        Wed, 16 Dec 2026 00:11:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:45 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Wed, 16 Dec 2026 09:11:31 +0100
Message-Id: <20261216081143.2332759-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001148_548262_4203014E 
X-CRM114-Status: GOOD (  10.01  )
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

From: Midgy BALON <midgy971@gmail.com>

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../npu/rockchip,rk3588-rknn-core.yaml        | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..a0207b76a 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,25 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3568-rknn-core
+    then:
+      not:
+        required:
+          - sram-supply
 
 additionalProperties: false
 
-- 
2.39.5


