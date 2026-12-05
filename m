Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CC8606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 08:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dICwpfOm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqT+hfWe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=X3Ghr5huM8WNsQYiZutoZNHDzwopayYzcgKuQo62g8g=; b=dICwpfOmyR8fVIQqg2R3c3m6Uy
	AXB7d3+tILp4Sh0LHwyLE4Y3/r62XYv8woMXPCP7adiArVH/XIINi2Ojqee9TLfCDItymQLD/EQBG
	aoLo95BrwdP/+kfpxevX1jpVlRNd3SvBWsTjiyBJWmW/41odfZsj/4t3ZysAvPnhZC5qj6z9MeqOI
	r9DYGDltEWzTFTK+EXoWJlaHbNKQ23ZdQx8N3q7Npvatx2TCsbaGSwMaSG2oCaINkA4XgFbSNnBou
	iCE9unmi+/F5PXu5GrVphrfPwQB7VAp1pGEBmAFEIV7o0ONkSRZzYEhN3D0qBxhMIfMoKB18DqLlp
	r/3gk7KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZkoC-000000028Ry-2RMt;
	Sat, 05 Dec 2026 08:07:52 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZko9-000000028RE-0CUL
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 08:07:51 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2e9ae391a05so12396275ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 00:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458068; x=1797062868; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X3Ghr5huM8WNsQYiZutoZNHDzwopayYzcgKuQo62g8g=;
        b=gqT+hfWeAXEnXZTYyYE9w+Pn+Ioj/in508Qld/R03ZiG7JECVFSptllfa6aP0V8gMC
         HkJWB4MPialkOXzRkAaiYmCZTrJ8NJyzxC1EK5J4Y+006b+AzUW/EkwR5+USJe++AMjz
         cdE9m//i5uT+4xYZdSQe+nlag7QQpXIDgIng88m/BBwIUQmW/LkRUrM+FbbMzAvVGnka
         Bc2b/OuqqHgQ/4tauE3JMINZGqOIFtOmD0tzqdOYY9dxCIgppaTZbsqbRpvUaEp0nTGl
         TAfGQrn8nD3EQUoYgrcZiuvaAkfMFNPkD2tCXqLUrVRK4ijBUZnuEEl2deKxLjYuzZO0
         2Vow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458068; x=1797062868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X3Ghr5huM8WNsQYiZutoZNHDzwopayYzcgKuQo62g8g=;
        b=q9jQCS8tOyd7VKvqpjUntnn6fEg7IseCTmg9OrJufOc2VEKGNedAFEt71Q7C5AIDBs
         HeoZ6G6qwX4k55cCgYDdK4+f6Ju0MsT4BM0yoQ3wh4daixLakXi6tPOTTMiJZghr76Cy
         VamImEQc69aCef1dOUKQgcx/DVFvJPobmL/VdUeIh1TFUfPBfPfGEXoG2suml5huC/uD
         nI1R5qPIyjgnLxLvJ+yer32fG4fQatifeIUmlCUR2UfTMoicU/CVctkdWR5ssltKdzoN
         8BqIUllJ1/vLZ93jUIniimt5NrFKFWb2Tw9Bf+gGWAwP1IXroSySv8RFP9bhVtaz0950
         F5UQ==
X-Forwarded-Encrypted: i=1; AL+hErH1QnegiMczjmF9Oz6KC1yKGaA4uCgzZG3MMEQ78ch6ek30SGCU5c8ydBE+y5PrAYQxZJqmtzcZWzuxjKZ6ApFk@lists.infradead.org
X-Gm-Message-State: AB4q+uHfkWoN9IqOoCtP2bVfh7vzU8rQ+kPZXrvwgn+/TV+YIVOP+22f
	yUQEFJupxDEKkChj2L7Bgur3MPaxH6WXE/hdGNvtNlY5Z8e2VjynN8Qr
X-Gm-Gg: AZFdTZegeGcKDs6AsRwIHYsUxFclNW+Xz5KhNYxARUJrxhDZu3FLMXtXZ1v5vZQJDlf
	Ub7lmYUpM00AjwjI1rCadYRZ6lqj20nVY6eJb36o9losWZx0Qvhi+9nMpi3j8Q9vZaN6hT6tF06
	jtnEq6OBzbBk86NjCekgl2iffkeAXWF3ZNZ9K8dS2A8q+LPqaL5MqurOV1/GqRRFxw7lng7cINE
	vHeGsuVjJUZLa+nCeoAhvDZWiL3MA1bOG5vYGxGXJT4ITQxjyNteMvk0veb86UqJ7XQsvpuiD1J
	6FUTd2Yk2DkXhQ+pAK+Jb9hRpr6eEZzflRGAfAf3P08Jh1RXnhmKMw+AAp4zGFfosIy9pY6yELN
	/owBMjDk1/POYzo3UDV09hLGfCGpXFPNniy+e3DWJ/9XUsYHP+zbzC7E0vPKcouYhEZ4/ilsqEY
	U5Zo59qyGbNM1fgOkaxsEVpCqJP4KOsV10UxyyBQxbYE4wAsY1cOnJHcxadrmfHqos7wPkgGqQL
	eJ1t95FMNlD7EmxnjwWhetGzWUGl+vbgfV+zXxPskubFRPinEaH172UgXUut3ZYbzySGgPYz1Ja
	o39yjGn63av0jhacVqeXeZ+C9GvZMwg0Oj7WguVQhx9+cO6V4Nugxz4akz/Lm707iYGsNWC4/90
	g+ufEJAEIlRKis13EGnJERvWeGvYp0QgPrGIAxy4qi30=
X-Received: by 2002:a17:903:2b0f:b0:2f1:6b63:150a with SMTP id d9443c01a7336-2f1ba28158bmr29943765ad.20.1796458067946;
        Sat, 05 Dec 2026 00:07:47 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa36fsm24455855ad.25.2026.12.05.00.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:07:47 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	Ho Jie Feng <hjf3108@gmail.com>,
	devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: arm: cpus: Require cpu-release-addr on bca-smp secondaries
Date: Sat,  5 Dec 2026 16:07:36 +0800
Message-ID: <20261205080738.1477219-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_000749_099486_AB08BDAE 
X-CRM114-Status: GOOD (  11.38  )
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

On BCMBCA SoCs with more than two cores, CFE parks all secondary CPUs
on the same mailbox. Extend the brcm,bca-smp schema requirement so
cpu-release-addr is required on all secondary CPUs, not just CPU1.

CFE leaves the secondary CPUs in WFI, not in a holding pen. Correct the
property description to match.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
Changes in v2:
- Change the comment to "CFE leaves in WFI"

This is a companion patch to: https://lore.kernel.org/linux-arm-kernel/20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org/

 Documentation/devicetree/bindings/arm/cpus.yaml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index b83c7785f6..edcf1d49b2 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -492,15 +492,15 @@ allOf:
           $ref: /schemas/types.yaml#/definitions/uint32
           description:
             Physical address of the 32-bit MMIO mailbox read by CFE after
-            a wakeup interrupt. Required on CPU1, which CFE leaves in
-            a holding pen. The kernel writes the ARM-state entry address
+            a wakeup interrupt. Required on secondary CPUs, which CFE leaves
+            in WFI. The kernel writes the ARM-state entry address
             before sending the interrupt. CPU0 is already running.
       if:
         properties:
           reg:
             items:
               - items:
-                  - const: 1
+                  - minimum: 1
       then:
         required:
           - cpu-release-addr

base-commit: 21f8531821461fa0c05e4605c01d8d56d28b514e
-- 
2.53.0


