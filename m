Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17753606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y5w2ELqE;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=VgT1BY8c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8tNlmwDXpIfGYZ9XjGQv+y87N9puO1Hy89QJ/+CxlZU=; b=y5w2ELqEomzero
	qlL85uuojKanpvgvOaTtDEKMcDFoffHsWJj66V8AfImTb64e2x3uceJHan0i0CcAgF0QWLu5zeB5/
	b8zaXjaMKl2NMWcdUS8mo27mHsO5cMMZjCcnQjZtQ6a+eH4owdNJm7/6nPbtp/Se+f2uG8EUz+FLW
	wyPUuoEgLoGzCoqd2B/CoyFAPBgI6uFbbHuPZaYbnLtV3ehxqnAp8he+qtSwANc6JSxo4yXFN0TXR
	JN9cTKt1bc1r7AGdxMAT7ZhzHPpi6K5qBQuezOAvOJ7dHsgESzGH7RFFAK5tfb0n7zzZR5jvvafRw
	vfbwBhOtT+/qv9ghY97w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhK2-0000000B6Uc-1LeL;
	Wed, 02 Dec 2026 10:12:22 +0000
Received: from mail.tipi-net.de ([2a03:4000:43:185::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhJy-0000000B6Kd-1l9C;
	Wed, 02 Dec 2026 10:12:21 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 22435A52F6;
	Wed, 02 Dec 2026 11:12:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796206330; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=8tNlmwDXpIfGYZ9XjGQv+y87N9puO1Hy89QJ/+CxlZU=;
	b=VgT1BY8cRVa9vxSy8FVAH/ofc9JWY2vtGKvS8HbJaQ9yRQ5ThPQJMf3PxTmG0xEiNZvBbQ
	fUAOX+xqFVOQfMPZx4YwRkzX7DgRscTMOpmY9xvB55XDWbnPxAlBDXyf2QpaV0+MVvXJlM
	iZsEjtZUUCDKkvoGi5y2wgc09Dyzi7PM2BjE5DYvz7fwRHMqMvv0olhEO9e6z6e8vuORIW
	3DObkxxa83iW9DxkKgbwlankY2qHpVEGrib7Kh0QyhTep6y69MBG66iXtZTwUQGrlBzWyQ
	oYR64nXVIMMBB2EYee6yijELWlCcnETTrJAu7K0BAw5IefXh+kV4E+r/vOgfyw==
From: Nicolai Buchwitz <nb@tipi-net.de>
Date: Wed, 02 Dec 2026 11:12:04 +0100
Subject: [PATCH 1/3] dt-bindings: interrupt-controller: brcm,bcm2712-msix:
 Allow multiple ranges
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nb-bcm2712-mip-msi-ranges-v1-1-eb3db393f2e2@tipi-net.de>
References: <20261202-nb-bcm2712-mip-msi-ranges-v1-0-eb3db393f2e2@tipi-net.de>
In-Reply-To: <20261202-nb-bcm2712-mip-msi-ranges-v1-0-eb3db393f2e2@tipi-net.de>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Jonathan Bell <jonathan@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, 
 Nicolai Buchwitz <nb@tipi-net.de>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021219_035749_8BF8A933 
X-CRM114-Status: GOOD (  11.27  )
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

The MIP outputs are not wired to one contiguous block of GIC SPIs, so a
single msi-ranges entry cannot describe all of them. Define how several
entries map to the outputs. Allow the legacy brcm,msi-offset only with
a single entry, which is the only case the driver has handled.

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
---
 .../bindings/interrupt-controller/brcm,bcm2712-msix.yaml | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/brcm,bcm2712-msix.yaml b/Documentation/devicetree/bindings/interrupt-controller/brcm,bcm2712-msix.yaml
index c84614663b5d..5ad380b28c57 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/brcm,bcm2712-msix.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/brcm,bcm2712-msix.yaml
@@ -16,6 +16,13 @@ description:
 
 allOf:
   - $ref: /schemas/interrupt-controller/msi-controller.yaml#
+  - if:
+      required:
+        - brcm,msi-offset
+    then:
+      properties:
+        msi-ranges:
+          maxItems: 1
 
 properties:
   compatible:
@@ -29,9 +36,16 @@ properties:
   "#msi-cells":
     const: 0
 
+  msi-ranges:
+    description:
+      Each entry maps the next consecutive MIP outputs, starting at
+      output 0, to the given GIC SPIs.
+
   brcm,msi-offset:
     $ref: /schemas/types.yaml#/definitions/uint32
-    description: Shift the allocated MSI's.
+    description:
+      Legacy. Shifts both the MIP output and the GIC SPI of a single
+      msi-ranges entry. Not allowed with more than one entry.
 
 unevaluatedProperties: false
 

-- 
2.53.0


