Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7E5606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HfhWAc7l;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NbezZ9DL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iE5xcsoVVsytthIWQaHujzKHqs17WbV1mfxRGdBGHlo=; b=HfhWAc7lMbrEvF
	x4I2NjncFlAgly8A85Q6brP2fRA/5U/dDZ2gxb54+WmUIq6gf4RM7e+3FcUX/ARVqDE0DHjI2lbWi
	Vso5eWFRLBcrJrx7rmS/jh5l/F80H/i3VscEYFCoJrybc/N9hawzRwd8X/4tubxnWvtRyItpddEOd
	SNke4xYX95MLj5OxnOfJE0vuYSPJjb21iCKpnNJ7VX5fyhcgw97tt2USTyEhMFMq9zG+HsaNAGQ4/
	cJ9snz4rcLc+AE9D48sjBbrrZ1ihTkI18HY5hofDh4nWdRR2iyU1bVEBJZTtBbfsOiyzyjGKxMPOi
	D5vgv1ZU3uFNYJhwMsEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0g-0000000ACkA-05NI;
	Tue, 15 Dec 2026 10:43:54 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0S-0000000ACTK-0FmL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:44 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso415271f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331418; x=1797936218; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iE5xcsoVVsytthIWQaHujzKHqs17WbV1mfxRGdBGHlo=;
        b=NbezZ9DL5+Ru9R4V+DV/6fQ5eH7xK8k6zXEIeQWU515Zb6Y9DF92ttemKdg9f7sD/E
         Tp1EHYPlAqmknzfrDj9+CcqE5KRj8XKSVceGPHnKubTM7ksfIBUsNpojVp+R6WIRqFGX
         jW8kyPf0A/c064QTULMLqj0/wcS0TeNoDWluiwmSnC4KyKsmf3Npb8Z1q0S3kIeYTMWD
         a/rurmh6/ZKvu2grwpYGHapyroeg46pnX7ZVAmBE3QlzNpKFmnxGdQA8NBMlCdzvI5Eh
         2dOlW3sGB9v8EoUGG4eEFvpwswT/suYE/9sPyDPPyiFBrb9Bpi5Z31RmOLlNFfY8nB9u
         QTqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331418; x=1797936218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iE5xcsoVVsytthIWQaHujzKHqs17WbV1mfxRGdBGHlo=;
        b=nuFc9chA+PB5skbSzDTwIInD8DnwZZO/vPdi/VfysUEDyo4Nr2gssEiT9KoZ8QRniC
         ua4jStsL0guRWBwW7P5+iXsYXJGarW14ZAsWxujjrxNV4F/4EWGxYoJ9quOWqCzVx07Y
         ShEf9xQdJAWq3rSPu4hFUGrpxtmQ0+X3AVY7pur8UfeSId7Dv7NoKIJJiLbtPTrNUwOx
         Bk0kG+9YYeoNbeTsURGCsyZY9V3OAz7mA6lrfTqvnCyhOyweNKXcmCKFHtmv0/1mlmaI
         yQIxn99vJW/p3bz1cY7FsF5WZXlqW0F8MQ7hm7qvGa+U+Yj3z+ovQSSZ7CAe7Zim77vt
         WQxA==
X-Forwarded-Encrypted: i=1; AL+hErFe0hynb93MOOoDczv/3Zw9fcNGtMs6P5fxHOygGqZaRWjHsJISKwVokh1JlhN7HpfaBQCimHeOpkKRfUCNpMZ8@lists.infradead.org
X-Gm-Message-State: AB4q+uENGeA96Fk5NevlftTUqHQq/MNcql7vH3jj5qnbveIk0eGT+a66
	E4OkhN/6fRKzauDeXfL7QfTpQJ0C4J/Uu8fCqv/SJRmepLXhs/NljJkF
X-Gm-Gg: AZFdTZer1wfCjNwc9qBdA0WfJkBDF/1ZrlLIKzhL5rmGf0pQk0wXqSvGmaIQoH9sQJG
	EZvSD00PlZ8Y1W/LTYssgNoVDZe9tI57jJimmC2U8HSjqpuFReeJjS7IskCmrtPK4fUJBYwY06s
	VeBEOWpvE1DBE/PjWbvZt/hg2Mpo7scpPpoePFAFZDrnqh9YAcUsUAzLiB8O/oxjN4HOOpA6KfN
	CL0q2oxPhZpJYnGoOIvNF7ze87xdJyYYpQR6SrjZQwUyVxKi6VRxM+46PZ3k+LrWOtv9nDA1zuy
	iAFqszVYIZeNrFf8ORkjyWdhQxntUvxtgilYOzJSA+wVAnRY4JHBz+YWD5QnCJ7J5GVGfgjm9Gz
	COXODCHFnlQ2duJMvyNJeJnWyGFdwR7Uts/eynlREyODobN06o6ppDMnmwHtFD6hndk9n40cqpJ
	3L3BOqhUi+4edBHqjCO4ikO8dbXfHPYI4MmszlMdTITc1WzVyr/2epqucSdVDmvtz0SrEUI0WxU
	KDaNgfIat9TucBzGwwm7jvu5j2DExyrMstquD1ZyVnGZN3PPzErzpgx/l8zJMg5gVmqe5FgI6vF
	aidCbqJ2bQysoI+hbK9aO+/0Vekp+Fjv+J4cVfI20ana3JCdW92WIe32AU4JKGkcWiG29+GkUgc
	=
X-Received: by 2002:a05:6000:420e:b0:4e8:9fe2:c825 with SMTP id ffacd0b85a97d-4e89fe2d036mr6357286f8f.37.1797331417872;
        Tue, 15 Dec 2026 02:43:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:37 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 06/15] dt-bindings: npu: rockchip,rk3588-rknn-core: Add
Date: Tue, 15 Dec 2026 11:43:23 +0100
Message-Id: <20261215104332.1959585-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024340_819134_BB295F3E 
X-CRM114-Status: GOOD (  11.12  )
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

 RK3568

The RK3568 carries a single core of the same NVDLA-derived NPU IP as the
RK3588.  Add its compatible.

On RK3568 the NPU NOC bus-idle and power gating are controlled through the
system PMU rather than a dedicated register block, so add a rockchip,pmu
phandle to that syscon.  The RK3568 NPU has no dedicated SRAM rail, so
sram-supply is required only on RK3588.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../npu/rockchip,rk3588-rknn-core.yaml        | 27 ++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..fac807db6 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -50,6 +51,13 @@ properties:
 
   npu-supply: true
 
+  rockchip,pmu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the PMU syscon.  On RK3568 the NPU's NOC bus-idle and
+      power gating are controlled through the PMU; this points to that
+      syscon so those registers can be reached.
+
   power-domains:
     maxItems: 1
 
@@ -75,7 +83,24 @@ required:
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
+      required:
+        - rockchip,pmu
 
 additionalProperties: false
 
-- 
2.39.5


