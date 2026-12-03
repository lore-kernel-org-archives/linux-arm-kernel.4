Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3802C606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 12:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A7CVKw5V;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UONoxvdV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NGW8CX9zyzUPW/fFeGfQdofiGAhhHanBS+TgTMHqy90=; b=A7CVKw5VGRNtsH
	TSbu3q+k73tttotHkl3TxNwwAbKrRQshiQn/xCBO9YRo4whvrWLquM8HOxCmPs44R5m86z3hv4oMJ
	MpNAoyCH+hHerWrbBoQh55U4eCaXK+Q70daRj/jh89yarU1r6RpGfhly0RWQ8Vo9HYRJ87rFL+14i
	EKUaddrRNMZDY8w+7hCJoVAeDmBz/sjtUVlbXw5bUqwxK195GpLR+Hme3UWSreakoHzF89D6BOEl0
	K6LbHRWvJZ6H2Rpg2noW2Y5mbt1As2Ilz4Xf8b/3/IOvV2AGuz+KyPP+y4RMkoEOhtFfmKZfsDeU8
	NnxTLdwpEKkLtKQqf2/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5rp-0000000EZZ6-2dHc;
	Thu, 03 Dec 2026 12:24:53 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5rj-0000000EZT8-1vdy
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 12:24:49 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-386bd881d39so10182985eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 04:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300686; x=1796905486; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGW8CX9zyzUPW/fFeGfQdofiGAhhHanBS+TgTMHqy90=;
        b=UONoxvdVvg2ESuOsmE+CKOoaGP0gJiHzPW/MoleHNB2vUBGpsAMKwQ9/fwTvQknYFu
         NB6zY9SXGRU7yrmr1yBOjUA/PF5Yxsd6MgXLP1SMQXdcVzX48wGVz9rJ2RMhLszmolW3
         H4AtBLUGqE3NCSmsWOEgwczyZCj47tO+k2IzUU4zcepYSGkX5ehTgVmuT1c3I8Z3kxIG
         XEn63LFNgEx+0QQ90NPpNrpWXjrEd8Ji8qPLZuTvWkSJsHgMhCqYiqGw+3/nDBYCmisj
         mZ3jQOT0zCDk6JZuXxmaoDiSehe2N5bBpK9bzE9E3TmpRRozPXFA7cxYRcOJCpLyoMeN
         UDQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300686; x=1796905486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NGW8CX9zyzUPW/fFeGfQdofiGAhhHanBS+TgTMHqy90=;
        b=wy5eQlTNZobHPM2J5MdQ3vNLIspBUI5E7VLNkk7vsOJV2s5lIy3uCpz5PiAbc/kO+k
         vWj3nXKC7ZISeUx0wZM+4scgQzdRjtwkd+p6PSRLFs5N/Aki0sB6JwfYQc4FNCpcD8TE
         PvraD0OcwMZ6ThDlEil01ktJkSXfoK9VYE3+AbCjN1Y+ER91U+wDOy0MHXbzXsXEEFqR
         7XGgU9fmvlXn18IlgKgGt/EdcFiDtuQ+UQ6JoFDBolRSXsaXf7O8AyPVjGvznpN1R4QA
         kn53pqjRHTCQ5cqC1rpOOt+6T9yRVepKvAEtqSjgWiLU7r6aHYCKXqqGxGWSgshsSrX2
         aHxg==
X-Forwarded-Encrypted: i=1; AL+hErEmH1071HPL5p7vHhlLzFCbSVz/fjR0LLaQ4UkE5ILRbRE8qcJEduWSg1CXuzhCH/yt7b5739K+mHBIRZdYc19S@lists.infradead.org
X-Gm-Message-State: APuU4Z9GZVKZ6F6TmSAr9wT/76qZEKy2SSU533hFfnXk2wv/tqJsVEL5
	d9jLPY51nS4xG1hnJvvyLUSG6zUWid68+vVradZpgk+IRVpXwmu4bcep
X-Gm-Gg: AZFdTZcArc2nB2dyUVH870+U5PxU9A94RfxDawV/zea8Cyms+EHufcThfnuqlya7rDF
	gzeTUJCFskmCVV5if6ILytgz6YEVhegiZOLMQ2VAlAf7rXfdaTchkIyqhmU2EK2ND82TAogMubh
	SbAfl6uaSPk3vKYwM//9hLGttba5bo/Kb5cDRqlSOryPD3DQubCY7O2HDJ1tCEOzDqP8kOHhASm
	mXV/Gx1UD2+m4uqmu0HzjTrBpV5BZMrgy+ueJ5RmJGd/G6YqTkBj5nagZxla0wKkjdmYM1XCZGb
	ZFStcWjW9LMP8Yo5TIQB0tcf5bdKgsOUBOM+gSvrEVK5jXd2hSkj37TGgDGBbiZJphJ3lTYePBY
	CUzywGfhHHarsr/0CHXjss+glrPDaJEYboke2ubcgcXijRNoMWR9rwcsfQrEZDeZp9ZBavwkKXK
	6Y3nFmQrmoZtQ/q0UDAX3eqk0ilBJOA3NnLJ6e+q0Z6YL8nfEG71/F1ynLu8Fs+iL/ts045qjZF
	P+uVPTQ/RG0VDZ7jTH1uwPWrtzdbATu9NL73EEkJnSdKCdZDB/cHuBmu2CIndwEvajD6uEzkBW7
	0o+Dc3W9QFzy2/o9TltQ5s70h4/u1E7JgqG7QXYlCw9gBJ3d6OIQG6P1iuX6ckdsEySRBYPUx0g
	8O3h7nCrqDAUUIAG3ne5xmw==
X-Received: by 2002:a05:7301:c00f:b0:387:7d6:a91e with SMTP id 5a478bee46e88-38707d6aaecmr15071271eec.6.1796300686500;
        Thu, 03 Dec 2026 04:24:46 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm108777099eec.25.2026.12.03.04.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:24:45 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ondrej Jirman <megi@xff.cz>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 1/2] dt-bindings: nvmem: rockchip,otp: Add RV1106
Date: Thu,  3 Dec 2026 12:24:11 +0000
Message-ID: <20261203122416.682071-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203122416.682071-1-weihong.guan@gmail.com>
References: <20261203122416.682071-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_042447_500249_CBCFE59D 
X-CRM114-Status: GOOD (  10.93  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RV1106 OTP controller works as the RK3568's, behind six clocks and
six resets: the RK3568's four (otp, apb, phy, sbpi), the arbiter's
the RK3588 also has (arb), and CLK_PMC_OTP / SRST_PMC_OTP (pmc), as
Rockchip's own RV1106 device tree lists them. The RV1103 has the same
block.

Allow up to six clocks and resets, and add the compatible with its
clock and reset names.

Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 .../bindings/nvmem/rockchip,otp.yaml          | 38 +++++++++++++++++--
 1 file changed, 34 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
index 7e4d5e1c4..0db99a365 100644
--- a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
+++ b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
@@ -19,25 +19,26 @@ properties:
       - rockchip,rk3568-otp
       - rockchip,rk3576-otp
       - rockchip,rk3588-otp
+      - rockchip,rv1106-otp
 
   reg:
     maxItems: 1
 
   clocks:
     minItems: 3
-    maxItems: 4
+    maxItems: 6
 
   clock-names:
     minItems: 3
-    maxItems: 4
+    maxItems: 6
 
   resets:
     minItems: 1
-    maxItems: 4
+    maxItems: 6
 
   reset-names:
     minItems: 1
-    maxItems: 4
+    maxItems: 6
 
 required:
   - compatible
@@ -174,6 +175,35 @@ allOf:
             - const: apb
             - const: arb
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - rockchip,rv1106-otp
+    then:
+      properties:
+        clocks:
+          minItems: 6
+        clock-names:
+          items:
+            - const: otp
+            - const: apb_pclk
+            - const: phy
+            - const: sbpi
+            - const: arb
+            - const: pmc
+        resets:
+          minItems: 6
+        reset-names:
+          items:
+            - const: otp
+            - const: apb
+            - const: phy
+            - const: sbpi
+            - const: arb
+            - const: pmc
+
 unevaluatedProperties: false
 
 examples:
-- 
2.47.3


