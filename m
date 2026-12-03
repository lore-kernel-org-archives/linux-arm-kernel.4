Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BB0606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 02:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=quHtksZi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbPFdOlM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=; b=quHtksZiE2YjBl
	wMOgFwA5Fh9BWTlkti6/fQWVeEyhNPBmwc3H4bvZcxUUfoQpHigUwzp0Zf1d38ochAPSQU+3uNjVr
	FihaR9iT5ZolWh6lw1KVFTimcT19RFvuOUmWFx+Lv8q7NrYCNsAHo75UHiFgmT+CUC5MGjh5OMnqY
	k01HjRuWRrrpvroCHACsd2CtUnhXyUblfejUhXwDzJo0T2QdehzoUqLCzRnD2prUqz6xeFR/fuytI
	GrViI0UJAKKgbhWWoXIhSY7Ow0pJxfG2u+myaXc85bvSY2yA5QbcQmrWSbIVa5oJ3y/juuIxGriIy
	zI6nCPG0V8MRVjOxfUEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwpt-0000000DH0L-2BUi;
	Thu, 03 Dec 2026 02:46:17 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwpi-0000000DGuY-1cw2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 02:46:07 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-385c497bf94so3773591eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 18:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265965; x=1796870765; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=;
        b=MbPFdOlMrkDjIMWuxHYU/PbqipI0HlVvr4+6yPlYg6DJoG93BDq4OPboOzJh0qNT0D
         UfhGSc8m70PFofUK9wOqgsD2iyPUQIpHtRXyhCXetdUdH9/OFyhFggRsJm4bqYyITlJ2
         N7n8zfWO60IpvSoSOQZJPto496AIKE9VRi5ExyfpBHZ5GrNlq1OWL1i7tivfLcdUd4V1
         ukm/ZKhUMJWZTF93iuVpmH4PoD+vh5argBXIJmfJ/FvlLsIIr/vcWjzqPF8edKymSOQH
         hxz8ee3gq39ZewwG1d7xPziI8CUHw0TEFJ0HUy9S4JgDpe1Gghtqvny9FoQUeKjCjaC/
         Gpqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265965; x=1796870765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=;
        b=Q/DQd6Uz0+HVxo/6VHjv+AY6+qBr40QBD672lOQQGtVnKEnU2JD+ZjU+uKXHMeH7eJ
         vqZOt8tAmzDiLUz0xnMdu/rHyaUPhBIEGlAXY3iA1mO0cG+18Qd85HdKP/BELNG0zbaQ
         prR+XyWKh89hDawu0BjLo+EgAKs2P0Hb/+a1SS533xWD0QgwPa5+XzlbzIyP2qh0f0Y5
         JgDF26CVwANvwutfwc1LhBGuccQ33qhpK89wPDNz4rM4vKWVaN2iTSP0QJNzsWY78up1
         Crdij7BdNyg4xQBpEtIyQNgZ/+m06KIbTacnpfshp+ttpj34iciYLhSCVGbyXR8W6/Uj
         V+Fg==
X-Forwarded-Encrypted: i=1; AL+hErHuS3ZJydoODe62L05vYfG5m9ZRqc7PsIcKPCJOY/xHZ1/9tyKKIij1rCOUj3dDQhrBndgtCdIQ0pYYw2mi5mKi@lists.infradead.org
X-Gm-Message-State: APuU4Z/mE0fgBpha6ZbnS1wbecEkEoHCBqzs69jYvs+bywrgTykf7bPC
	SySHveru0Z4RR8UJuZ2Y+tYsKGnKbmTQxmvuxvJNfmXnU65wDexvTcyx
X-Gm-Gg: AZFdTZdlhpp/MlkhzPa1YjwQbcZgo7lQ1GNbMeGvnZAU/hsNdrGCmRj83hz2EPllAcf
	xBvMj+9J60U/1SNi8jOqGfoME9IvYwOGN2tcJw8LRXm/SkI3TMifuPlfqS6lcETniTLKaiOWhxv
	tsIisePP4JlTqEf70OlsuP12H7Uqbq9kTeeNOYlbjjfZa5GBCMYWMWXiK2Ei8pXzyWnUAiWL+5o
	Mh97Q1arUuqau9RxZhfs7GX9iPZ4XDs6uPIArQs2gmN/tweFwqr/GTyll//0zSKe2M3ZhF1ZuXD
	X66fstSCeNBVJ72AbY/WmMBXrf5FWhw9OKXmh467krYIOsHup9gYohsMCgJ55GZbdAJ8hxXEJyR
	4GSVK/v/wtJFxut+jjc3lkIYN6KppjsVhYdtEsHxgYAlRC7nFCgfnI0YU8QTIm1n4r9z1SziAr9
	XEw72b3kVItEZpTQ4Dr3TJJCjaotauIwsbCnfxthxF2KeOM27KuQy35/yA8KdFuicXf5LyYb4YY
	bcDBkMhD5IkhIREqga5XsEiTfh6C7Ql9/8VCHiudaLzCQDLQH80ARsdfCJuX0BCsEiIT3solVCe
	WS9iH6HFiew9yVhsuESMmXwyJtSS4Sc/WObGsjrPyIktmglvoCAIgJ8=
X-Received: by 2002:a05:693c:80c2:b0:35d:4185:5395 with SMTP id 5a478bee46e88-3856eb492ccmr44750353eec.16.1796265965309;
        Wed, 02 Dec 2026 18:46:05 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm110161104eec.29.2026.12.02.18.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:46:04 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v4 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu,  3 Dec 2026 02:43:36 +0000
Message-ID: <20261203024338.13729-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-1-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_184606_472962_A1298F54 
X-CRM114-Status: GOOD (  11.25  )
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

The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
implemented, and the driver no longer counts it. Go back to one
interrupt, and one debounce period, per implemented bank: 10 for both.

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ banks number")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
index d7d0ba32ced4..c04b04acf6e4 100644
--- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
@@ -36,7 +36,7 @@ properties:
 
   interrupts:
     minItems: 2
-    maxItems: 11
+    maxItems: 10
     description:
       One interrupt per external interrupt bank supported on the
       controller, sorted by bank number ascending order.
@@ -63,7 +63,7 @@ properties:
       bank found in the controller
     $ref: /schemas/types.yaml#/definitions/uint32-array
     minItems: 2
-    maxItems: 11
+    maxItems: 10
 
 patternProperties:
   # It's pretty scary, but the basic idea is that:
@@ -133,8 +133,8 @@ allOf:
     then:
       properties:
         interrupts:
-          minItems: 11
-          maxItems: 11
+          minItems: 10
+          maxItems: 10
 
   - if:
       properties:
-- 
2.52.1


