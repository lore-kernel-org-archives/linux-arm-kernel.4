Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB02606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=woTfDUIB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kTcYwEnZFJXGQ0uwZFeCVv+HH84vnY7uNL4SuDg+8qE=; b=woTfDUIBhm3R+u
	NpJdfncBb7gamBldwMoVhsV3x1s3y9DqhmJaAysOg4obwvAB9YbaghMPoDYOx/piABGQgn5T+U7cu
	18wLuin4fivhN49qpBCl7HffPcVLKsmy1j5S/lZtGdA6GYsIZ9VHJcDTGoHuO3Fz90gytIcJUcG8z
	6mez7pqjsgCL2twJUqhVQIrrxRo+xu3nNmBCrkoIzyO6063x72wgtq38kpT5uMF3MVK/7Tg/BDzM8
	QA6m8Nlq2Dfyw529XjoQzWU7wsuk/wZeU5qAGljTuyPAis71HjhSLp0mx50D7KfwBA6PrcuRPXTjT
	Zxvn/SoEdYRMR1MHPJ+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirNp-00000005UGa-1UWr;
	Wed, 30 Dec 2026 10:58:17 +0000
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirNQ-00000005U90-1lSx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:57:53 +0000
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
	by hzbj-icmmx-7 (Coremail) with UTF8SMTP id AQAAfwDn71ep4zRr2L4BAA--.2594S2;
	Wed, 30 Dec 2026 18:57:45 +0800 (CST)
Received: from localhost.localdomain (unknown [218.76.62.144])
	by mail (Coremail) with SMTP id AQAAf8DwS3Km4zRrDwYQAQ--.50S4;
	Wed, 30 Dec 2026 18:57:44 +0800 (CST)
From: Cui Chao <cuichao1753@phytium.com.cn>
To: Will Deacon <will@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Wang Yinfeng <wangyinfeng@phytium.com.cn>
Subject: [PATCH 2/3] dt-bindings: PCI: Add Phytium PS PCIe ECAM compatible
Date: Wed, 30 Dec 2026 18:57:41 +0800
Message-Id: <3172c83cf30478b9a79a879129765906d4105f3f.1798627369.git.cuichao1753@phytium.com.cn>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <cover.1798627369.git.cuichao1753@phytium.com.cn>
References: <cover.1798627369.git.cuichao1753@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8DwS3Km4zRrDwYQAQ--.50S4
X-CM-SenderInfo: pfxlux1drrlkut6sx5pwlxzhxfrphubq/1tbiAQAFAGs0CkoFAAACsc
Authentication-Results: hzbj-icmmx-7; spf=neutral smtp.mail=cuichao175
	3@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoW7WFWDtw18GF4ftFWxXrWrXwb_yoW8ury3pa
	9I9F9Iqr4FqF1xJ3yfZa48ua45XFykJF45JrWIqrnIqanY9ayqgrsI9rs8uFyrJr48XFW5
	KF4Du3s5Gr47ZFJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
	DUYxn0WfASr-VFAU7a7-sFnT9fnUUIcSsGvfJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUU
	UUUUU
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_025752_592065_A330CDBE 
X-CRM114-Status: UNSURE (   8.88  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Phytium PS PCIe host bridge uses ECAM for configuration space access,
so the configuration access logic can reuse "pci-host-ecam-generic".
However, multiple Phytium PS PCIe host bridges may need to use the
same software PCI domain number.
As long as the bus-range, ECAM, I/O, and memory windows of each host
bridge do not overlap, multiple host bridges sharing a domain can still
guarantee that (domain, bus) and the BDF of all devices are globally
unique. Add "phytium,ps-pcie-ecam" to the DT binding, with
"pci-host-ecam-generic" as fallback.

Signed-off-by: Cui Chao <cuichao1753@phytium.com.cn>
---
 .../bindings/pci/host-generic-pci.yaml        | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/host-generic-pci.yaml b/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
index 420d551e9af9..30211d37b863 100644
--- a/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
+++ b/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
@@ -38,6 +38,15 @@ properties:
     description: Depends on the layout of configuration space (CAM vs ECAM
       respectively). May also have more specific compatibles.
     oneOf:
+      - description: |
+          Phytium PS PCIe host controller with firmware-initialized
+          ECAM configuration space.
+
+          Multiple PS host bridges may share a PCI domain when their
+          bus, ECAM, I/O and memory ranges are disjoint.
+        items:
+          - const: phytium,ps-pcie-ecam
+          - const: pci-host-ecam-generic
       - description:
           PCIe host controller in Arm Juno based on PLDA XpressRICH3-AXI IP
         items:
@@ -121,6 +130,21 @@ required:
 
 allOf:
   - $ref: /schemas/pci/pci-host-bridge.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: phytium,ps-pcie-ecam
+    then:
+      required:
+        - linux,pci-domain
+        - bus-range
+      properties:
+        linux,pci-domain:
+          description:
+            The fixed PCI domain for this host bridge. Multiple PS host
+            bridges may use the same value if their bus ranges do not overlap.
+
   - if:
       properties:
         compatible:
-- 
2.33.0


