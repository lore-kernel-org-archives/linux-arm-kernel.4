Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71CE606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 18:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MZdTUn8y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gwQbbLlNVxFvbL8qvRD7ShzJHqbNSI/YWHaXz+tcSY4=; b=MZdTUn8yUcH/Vf
	OpQ6WOj0JzJIf0Vq2nIQUZSTbF4tKDwUI/MIOyrJ8GCdh2TdaYORnvOkpqNjIvwUU1lZFG0kRMKup
	ypvsZDG2Ua45ZnCnuXjKWHAuzO368X1PKCsC7WF1Kp5FlKRm3V0gYmiHzzwoerRidMg6FeeKoX9PB
	f553HqGkmS9poxzzBHqmM+whnCSHI/3uc1bhbyFly8v++8prfpuQS9WEEEsIRBy3fl2o4PcRTswAH
	MqjgJkgEimDFaFqH+V1TKgsEwIWFB0rKloNx5lOjOs3vqSlzo4nsgnmvQsUM6Ntyzk/+fhovG0Gir
	zdlmA0+woIx/QGXKMeXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYUX-00000001EIY-17B1;
	Fri, 04 Dec 2026 18:58:46 +0000
Received: from nbd.name ([46.4.11.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYUS-00000001EFU-0HHH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 18:58:44 +0000
Received: from [2a04:4540:1400:b6fc:7b90:6b35:724f:c910] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xZYUI-00Cits-0h;
	Fri, 04 Dec 2026 19:58:30 +0100
From: John Crispin <john@phrozen.org>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Ray Liu <ray.liu@airoha.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org,
	lei.dong@airoha.com,
	Linqi.zhang@airoha.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org,
	Rajeev.kumar@airoha.com,
	upstream@airoha.com,
	Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 1/2] spi: dt-bindings: airoha: add AN7589
Date: Fri,  4 Dec 2026 19:58:22 +0100
Message-Id: <20261204185823.3797250-2-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204185823.3797250-1-john@phrozen.org>
References: <20261204185823.3797250-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_105840_134038_B34E7B91 
X-CRM114-Status: UNSURE (   8.63  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AN7589 SPI-NAND controller is the EN7581 one with DMA addresses
wider than 32 bits. Document its compatible as a fallback pair, like
the EN7523 one.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: John Crispin <john@phrozen.org>
---
Changes in v2:
- Use the subject prefix of the subsystem (Mark).
- Add the Acked-by of Krzysztof.

 Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml b/Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml
index 855aa08995b9..e8f73115e7a4 100644
--- a/Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml
+++ b/Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml
@@ -18,6 +18,7 @@ properties:
       - const: airoha,en7581-snand
       - items:
           - enum:
+              - airoha,an7589-snand
               - airoha,en7523-snand
           - const: airoha,en7581-snand
 
-- 
2.34.1


