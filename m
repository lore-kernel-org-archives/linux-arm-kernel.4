Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F963606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZxKf8jYI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMqTCym0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=; b=ZxKf8jYIsHmbIm
	CV7+p1/4ku0X5wtmCILWfUZlhj3q79zbsT1Zd9Xhr2aHGuFYbJQ7tQEOprHnJr2doABw6Oe296M1D
	/m6ahObg8Dkk2jeID+UfD9N4Xt6JqPzXLJ1aoHPmOVi/ew3QQmzxFvYsA3sUN7zHGeEcTLOQ+fnbY
	HcdrVGrgoLs70KQtIF2mPx6wNJdfuhLd2lABtxieUDsWV6Xs1SYnPPjE7ukkjaCNAC4qMlea4kNMD
	bHGhvY+QXfzufewFP+y4GSY8rEdZmC+WkqbHvHbIzL5xs7hTz1mQaSD1qj1lbHv7bpACSI4mx3Abf
	A0MdP2wIvG7royJi2QNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4Q-0000000AdxN-1Qw6;
	Tue, 22 Dec 2026 12:34:22 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz41-0000000AdPi-379Q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:59 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd84544573so5297925e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:33:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942836; x=1798547636; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=XMqTCym03Ku7yJm5M1qUJjRJyji3mSainqGwClUPV3VgVeWb5IjlpMZ8GRB9DIqWwp
         0ARcYx6zt5pm09xhZccnkp9DWD1MCMjhm4zSvlKAcWXXu22RDOAOGcuDxX9RuMcgW7Ot
         1rJUwRej51X4RVmJGx2E54Q1wmocKWpzFnHbzpUFb1e13XpXP2CtnTiyjq5x4iV7soe8
         ox14YDezT1eAte+ZesWcV6gojBVxTFo2eUNy6Fn1CZjxHkKR1LOIumF81aMT6pmXm8GP
         Y9Oqn0/p9tRYWtcrIIGgKlFiclciByTMf2KGb+JHrQhsdgsIALyWaV9ESeVbmDHBIgJ1
         IsDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942836; x=1798547636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=HtGB04BgJ52WD0eqUGN7skFiEGEcU1Nk6vc0KpR/Usf2vV102dIMuZCcYC6WKW4cwi
         lOTUaZtdHVoB7r3iVsM4/gWaBvqwdsXAgAkXSzcogrKcLCmIUlMkxu1F4ITbwY3UW6on
         9iqB4PEBMteXKeO3Tc/Yg9vsV75KAYtcQRCRoagKlzjjiNqp0mzD36JqFFiJPCMD9KvF
         D3TKzAiQ3SEqPMD9NdADiSsH1jE76o0SavWpC9IYvufMwu2N1dfZrBGn/j1QyKCepRtn
         FVSEVfoHgjj/ttdyVbr4nQhtPygP7KZ2QXvaqqjK6+dHUflbs5GT8uGRkN9NSnPVwPD9
         5IeQ==
X-Forwarded-Encrypted: i=1; AL+hErFx0RE1CG1mnj3Kz9VkqKbEv5587+WmYvXCdM/enaOVITTMazEFYnbcGFFVS3TVguKbtVTFx/Y7xzSCum3661B5@lists.infradead.org
X-Gm-Message-State: AB4q+uFSXduRo0kdigiGpjXI+X2bngfMQ+HaZCxviWjGJPsuk9aFMdjH
	Wup6qto549aRkirlS7vmVW3o/PGeBoqw51F2Git7F30Hl4+izqtDfpfa6ZSA+s52
X-Gm-Gg: AZFdTZcu7CYlqLs0fnaH1CpWX8cIo8mplktHJeeTWCOmdZ1DzceMIIzZlD16zKl3uz8
	PSP5XwPS2yWrdFt3pHZ6JM5TEpHj7zW/+4aytkeaKpPu0ZX9qZCJV8yPit5qlFoH51ljgVGRZy5
	1DWmSDJw50yc8+1jbpLPGRQ1QG1uuF6/b5cE8TCWpBm5Z4w3fSv/c7Zzw1estQyN+MjJwdQtP1f
	IIJUYK0c3jJHQ3zAQBDsslX27Mp4De1GvkDSJsVeJJUsoRV39r442ULGEsuw2aFcf1FOaHtAyIP
	ZHI2D9vzKAxiGAwEAyIgEgmjxVBdtnIvOvHeskJ9eTJ2gC7sYFjflulHZH3oEM4yKWcVilHUnDk
	n6UVJUjr8dOkzMoWgHjZBdbZhCoREg+Edm69GdkacR66CwDKb2IeL1K4URKWU9qWKcXVliNqIbn
	BlLV9xoiWogrLcNx9hXnlT+Kl7S804hpmcWig2EoR8BJjdHxbABqrLsrCy/DKdW0XQ76rpEZfGf
	TiW4JcxGvvSp6RZ35098b7BufhGIAA2J88lJMzvgggsYgoIGRknBgYZNvnchjyLKkVfq64UaiOZ
	0LiRVT1ZpDZh4BFQGUZyD3yJGXSiQYVzbraJAL4qY6UtF/VNzG5beQo7/+n4Id4sEHHc5QGJNxC
	79NksjAXrrMJyci2Ke+8F
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr39524495e9.24.1797942836067;
        Tue, 22 Dec 2026 04:33:56 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:55 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v12 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Tue, 22 Dec 2026 13:33:50 +0100
Message-Id: <20261222123354.89289-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043357_791657_7315B97D 
X-CRM114-Status: GOOD (  10.43  )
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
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
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5


