Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14876606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 21:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VnrW9EFM;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=fHzmLfkI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8tNlmwDXpIfGYZ9XjGQv+y87N9puO1Hy89QJ/+CxlZU=; b=VnrW9EFMYvyym6
	qlpac9ZX7NpSQkkn2Be26BVAQ4KXbQOo5AIJJNX62R0mQOTS1dMIhe6oh5eFOxJ1qs+vezhyA9Whl
	q0e7uVjc8KrYmIiMJgrV60o8ka0nVuigBANQmRPUSIiiHuOWvGRJFjWn9bibrBlvZ1ZgE1fzw4XCw
	5e2Tqq61HMgFfK8sk/R3esE2RFqnLEq0GQer3i670tU9pNP/YXrdPgdFw/7mN3ZRJzSBf61h8eUG2
	cwVNGrXfPbgnDPq6Hqhjdbbxk2/wdd0uNnzJRnovwdvLN273acn/G2GMCwbBr0VDJW6u6/3BGThdw
	U1zgW0fAQA/EKz0qWtHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZag8-00000001WDg-45tM;
	Fri, 04 Dec 2026 21:18:53 +0000
Received: from mail.tipi-net.de ([194.13.80.246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZafl-00000001WAw-2fAB;
	Fri, 04 Dec 2026 21:18:50 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4AEC3A162F;
	Fri, 04 Dec 2026 22:18:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796419106; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=8tNlmwDXpIfGYZ9XjGQv+y87N9puO1Hy89QJ/+CxlZU=;
	b=fHzmLfkIPYt/GL01ts+uQ/PWixcYjZKtgFXZwk6ddQHBuF+AArjglk0JbXRflxVFRJ5o9h
	bjE06yZRiQ3IHzVkfgkKbGOpfGFURnbX4xPPqbvaNBxj5I+n9vKLI1MPIifGQV7044BYAc
	tKnV6rylZSneo5aCbQRe9IuuNcvXoDLwRlqhFdbNLLWckkpK0gXFSAVJY4rNI8wqGdTVas
	9/TwWFyHLIXpxV9GZiZyYMoI2LEGZ6MLpp8xlED0hpTP6PWD1DG34ZU0B41vaG8qjym0pl
	WIyH+KO/WcU8oDMFx5FmwPgjUyC1SJd1nBAdtG26v3xHRTsci9ZTAKd0J9rg+g==
From: Nicolai Buchwitz <nb@tipi-net.de>
Date: Fri, 04 Dec 2026 22:18:21 +0100
Subject: [PATCH v2 1/3] dt-bindings: interrupt-controller:
 brcm,bcm2712-msix: Allow multiple ranges
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-nb-bcm2712-mip-msi-ranges-v2-1-d3f31e52429d@tipi-net.de>
References: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
In-Reply-To: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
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
X-CRM114-CacheID: sfid-20261204_131830_698164_8CC85255 
X-CRM114-Status: GOOD (  11.14  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


