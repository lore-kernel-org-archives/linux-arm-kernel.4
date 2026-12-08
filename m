Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06B2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CuMwIoAb;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NAgQxVDF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=; b=CuMwIoAbODqDa/
	vIJg275k02scnPDC6ylowAeYWsRzxYhNkX+Mxc1IEME7A9x7wzA24W8tuO6pdPHOHieU31vJXQR/m
	sP8CNKPjr0AqZ25JHr4AMoQBeLP4Ma8AfF3wzuncHqxaIwv6rFJWtuaC0Bc3981GVUXKZNDnvLkqT
	QgIHEkWu5HYcI+F7KeWVmKksVLQkeDAmxnOalXyxJ9Uv/UIbGQTCKSV6maSuYtnXzV9aklifkuJ3r
	Xqthv5uH7D/bEFgIpsgTdgqTL9c/CJbAwa7ZjR4H1LtWegiRLNRPu/BpI2kkkEuLDWpPe14lqgFVn
	yLS9A/v+1w2b5uSIYFqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauvr-000000092vg-1z15;
	Tue, 08 Dec 2026 13:08:36 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauvj-000000092tP-2rJ0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:08:29 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-49d05d51553so31159615e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 05:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796735306; x=1797340106; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=NAgQxVDF7tMiCBQOpkkvbwP+oFGFAy61nX/68zkE3yyIU/p3mj8ODYAg3RIKteNj//
         WEGf+pV1b8qx6qJftgUy0UQT+dj74w6wXggdA0cGGVGcJpAk3p5rF5PX1GDbw9pEOXWv
         /NzhTT1OfVjSHpVUEEd/2zj+asQ/J4DbhbzvblD2UD7cUKA7cu02qr4ahwD06fIjb6os
         JnmtTq/E5ei0hVsgRNBxV9IaCBdygCvX3JvcdZGEXrYsMkmOYS1if+s6DKdb44nfWy3H
         8iF/KyRgVhUpSgmlcNiODWw1alny6/OufigrI+cp1XlE0fnOAscAuJimcoTx3vmhaJol
         jwgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735306; x=1797340106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=1IaHx9W6mlC6NaFAKpBCgj0RJ7qVIK6p9TkyK9QUTToN/zSpSAOnYFQWKCRsouCoQk
         G+F54DevJm4fW4edF2HrFvg0tlRtswAmz2TYPRy1kbeDnjIyVQqe9kY5S7sBWBHKu102
         matwIXYzhovEkfTRXlp8ww4FeoPmd3BccTjvKWmyqqgtzoQu3gRtt6C1diobTN1h7zsg
         RdSkr/onzzeueSPXQdSXLfOiioUoMo39bD/2fHQ5auKnOspgZfBjg/CtaKdykvKcvsF0
         hBccw51+aEi8nQuQyzEn9zwXE4lehbDaid8mn7aFshIJgiLrfUx/UJ9pj4DEKY/7jmjR
         HaHw==
X-Gm-Message-State: APuU4Z8/8+4IuOoS3ZSMJApMTniWqM7pEqyqlFhe+H3QlkHuZs+s7IRj
	TpEd4DdOvS5IID/CSYk/uFzYysfWpxJd9EhjWYljSL+p3TvS8cfnOeR4xn9f4QGCifY=
X-Gm-Gg: AZFdTZcGXN8KypQme9qB+THJwkuhGIyLEbRImLSUNaC4RZxnqQHWpL7PcI3MQ6OhXi0
	m3Csjjun0HT6nDfN9krTbSf1RWFVAkesf3fv/9oyOcQzi1ca80ymgHpXZHDWaC3ck47VT5bTvoK
	vLbDBbB5dPklOrvBzu+sx900n17A2ukA86H9Shy3lbqcdgGLlSszzWHj4JjCL025N+XjM4kam0z
	c/NF6YbF+oEHt2jWivf604rXWjMZV0ghGZPUNpkrFE+PcCVX8wz52/f/SWlgsfLJ4PmWw2dEzLV
	jXKoF10ExLLIDDDCYf174vxpUfXtXFKMzAH+RMLm7xHMfdO0dzwx83OqgM+mD4mg94ZzTeaik+e
	kz9ZlLDCBSbOU/gFnyea0a/rRZcwwsmPW+zUBD7k7RUl7iSLykdpwex9wOllGqFojENVzJ8InlZ
	dmelvGZj8Zfu9vzAyhG4fMWlgCMblyNMq7kOf0k4vrd4yFuypECXGtRMcj56VcV/sHT8G2OpXKs
	OAUCbWIu8u/i07Wc5ir/WVdydrmwCNhIZ3HxvQlEj8QxwSdMEsDg1LTNit1y4XP6KwV/z7Yj8uo
	LBPwzLU97ct5OD282QvHDplPIGC83VbzTtCvTxbYixPhocHwG/Z4hm54GP41suvm1yEa9a45rYp
	WmnjNmkOKZg==
X-Received: by 2002:a05:600c:698e:b0:4bc:78e:3a70 with SMTP id 5b1f17b1804b1-4bc078e3aeemr43136975e9.34.1796735305614;
        Tue, 08 Dec 2026 05:08:25 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a155csm45182975e9.0.2026.12.08.05.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:08:25 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v2 1/2] dt-bindings: arm: ti: Add byteENGINE K3 am625
Date: Tue,  8 Dec 2026 14:07:56 +0100
Message-ID: <20261208130757.559408-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208130757.559408-1-frank.obergfell@bytesatwork.ch>
References: <20261208130757.559408-1-frank.obergfell@bytesatwork.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_050827_752486_C8A9ED92 
X-CRM114-Status: UNSURE (   9.24  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the vendor prefix for bytesatwork AG and add the compatible
strings for the byteENGINE-am625 System on Module (SoM) on the
byteDEVKIT-am625 carrier board.

Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 Documentation/devicetree/bindings/arm/ti/k3.yaml       | 7 +++++++
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 2 files changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/k3.yaml b/Documentation/devicetree/bindings/arm/ti/k3.yaml
index 9a0d62234058..1ad83660225e 100644
--- a/Documentation/devicetree/bindings/arm/ti/k3.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/k3.yaml
@@ -50,6 +50,13 @@ properties:
               - ti,am62p5-sk
           - const: ti,am62p5
 
+      - description: K3 boards with bytesatwork byteENGINE and byteDEVKIT
+        items:
+          - enum:
+              - bytesatwork,bytedevkit-am625
+          - const: bytesatwork,byteengine-am625
+          - const: ti,am625
+
       - description: K3 AM625 SoC PHYTEC phyBOARD-Lyra
         items:
           - const: phytec,am625-phyboard-lyra-rdk
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..b88083c1b0ad 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -285,6 +285,8 @@ patternProperties:
     description: B&R Industrial Automation GmbH
   "^bytedance,.*":
     description: ByteDance Ltd.
+  "^bytesatwork,.*":
+    description: bytesatwork AG
   "^calamp,.*":
     description: CalAmp Corp.
   "^calao,.*":
-- 
2.47.3


