Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B421606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oPWd/vkO;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cd+TbOKu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yXiiywiOulW7bagSOlu1vTvJpsDSOyFyLg7v7LpQdYI=; b=oPWd/vkO7+Ee4KPkXSgtS9oAUI
	1umi5caGyp6D6VAKShNOqxELueCuz27i74rjjL4wLB5tBUx5ULm8o9lNmvRoznFZ3f06K66hp1F6H
	p8Psm3mlACzeCSf60n7N/XxjiVwcboxD+wJWMEJbcKUF4r5N5vm1cky6Evn1jQsO8VZRhKUJUksfn
	YRpkZPj5RElqxcZi9X4n2Mwru++HxWWvXDtDAzpjS1rYSq46nw3FKhZhniBd+uIC2Unl9FdkKDp11
	/oxBpzTaXnCKEuNLoXdMDCiFqxdWqZG9lvMIRaIxwE3hwiqL8ayacnGk2ipJTZweEGDby812rvZzL
	dbxb83VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJp-0000000GB1y-3EZ1;
	Thu, 10 Dec 2026 17:52:37 +0000
Received: from mail-wm1-x346.google.com ([2a00:1450:4864:20::346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJh-0000000GAv8-3xVa
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:52:31 +0000
Received: by mail-wm1-x346.google.com with SMTP id 5b1f17b1804b1-4bc1be418c4so536925e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925147; x=1797529947; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXiiywiOulW7bagSOlu1vTvJpsDSOyFyLg7v7LpQdYI=;
        b=cd+TbOKuC21J/jGTMUzHCdmpTpFLF8n5hOchKco0d2k4rR1db7VqcLchZ6PxZBlia8
         2EJ+Zt0CTiErMYxg/VWrt93eA5XKBHUDvetcg6a8JsGNl/CdDYA5M1RmPQUCcPadktrw
         znnwKQKAhl/vKFDyDIDHwLAgEWR4QFPZnluK6AJaKngA6UQuBU2W31OjXicrh+0Vj3+4
         l1+C4+izwIo7J3Z+ikMoZLqg5XPEpLBVUbLnCi4k2yjauBq2BN9EyuEIgB+bdxjo54c+
         GM9AF9jyK1e60xAL4dbw2kt8D3KGzKfqP91jPVAU5Qch57YzbrpiOTXrvVTq2UkTOP08
         rMXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925147; x=1797529947;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXiiywiOulW7bagSOlu1vTvJpsDSOyFyLg7v7LpQdYI=;
        b=e3dcf5R9fntD4zNzPzHcYvmpEVk4eIim7pDLZKNq19OPhiaCmso6f0O/4QqALE8NO4
         87nOw2Zju6Xpul+IVxF499Zk1xkd3Dpx2Peo6QDxijScmM+38NPByNgptuN7NniacYo+
         GxJi3dryDkMq/5t1GYrRa8IX9Q/uxQL7df910MYQ4DqBjnCvItWHSHgPzbfUeR2m/nyv
         J6YwCPuqveoRNtwu+jbD2dUNL/0ESZcLYCSlTuYX4nf0wcxaFSW4RBcpkH7QacSLOXWN
         oFXcakSJ5AWmKKqz6slCwdm5jFm1MW2LlC7Hp2laPHaKqb9XOt4bAAc6gnd+zcUpMruW
         OP2Q==
X-Forwarded-Encrypted: i=1; AL+hErGf2SfX/AhLM3rd4hNhF6wKMGWxaHTZjAVsWJWDfQ8PjJKff4+VzjdpMdc0M2luKKyhLn91xRii0/yXiRR6WZW9@lists.infradead.org
X-Gm-Message-State: APuU4Z8eL2O3H9UOTITfiRun0DaURtZ2cvpXpz/7ttKz9WCh8tndYZ2N
	xdl+mH5X7FNl9vHUAmMRfa7FBbjPeNMYrh9sJLexhCmd7B50OWY3RG828C882ZETk2DQpH1MsjU
	8//SDTAdISdujZ8OweTGPYg==
X-Received: from wmbc19.prod.google.com ([2002:a7b:c013:0:b0:4a1:f1e1:c6d6])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:354b:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bc27a4e4c5mr1805045e9.29.1796925147338;
 Thu, 10 Dec 2026 09:52:27 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:04 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-5-vdonnefort@google.com>
Subject: [PATCH v4 4/9] dt-bindings: reserved-memory: Add lendable-dma-pool
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_095229_996800_EE6DE835 
X-CRM114-Status: GOOD (  15.31  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add bindings for the "lendable-dma-pool" reserved-memory CMA pool, used
to dynamically unmap pages from the kernel direct map before lending
them to a secure world.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 .../reserved-memory/lendable-dma-pool.yaml    | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml

diff --git a/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml b/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
new file mode 100644
index 000000000000..6c9aef45eff2
--- /dev/null
+++ b/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
@@ -0,0 +1,58 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/reserved-memory/lendable-dma-pool.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: /reserved-memory Lendable DMA Pool
+
+maintainers:
+  - Vincent Donnefort <vdonnefort@google.com>
+
+description: |
+  This indicates a region of memory meant to be used as a pool of DMA buffers
+  that can be dynamically unmapped from the kernel direct map (e.g. before
+  lending to a secure world such as via Arm FF-A).
+
+  On architectures where the direct map cannot be arbitrarily modified at
+  runtime (such as arm64 without rodata=on), the operating system ensures this
+  pool is mapped using last-level (PTE) page table entries.
+
+  The reusable property must be set, and no-map must not be set.
+
+allOf:
+  - $ref: reserved-memory.yaml
+
+properties:
+  compatible:
+    const: lendable-dma-pool
+
+  linux,cma-default:
+    type: boolean
+    description: >
+      If this property is present, then Linux will use the region for
+      the default pool of the contiguous memory allocator.
+
+  no-map: false
+
+required:
+  - compatible
+  - reusable
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    reserved-memory {
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges;
+
+        linux,cma {
+            compatible = "lendable-dma-pool";
+            reusable;
+            size = <0x4000000>;
+            alignment = <0x200000>;
+            linux,cma-default;
+        };
+    };
-- 
2.56.1.987.g2ec0ab4260-goog


