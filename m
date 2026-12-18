Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F07606E1D5
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 12:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nCoIlAGE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=czfVk96O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eKupCVxpZl7US5kWM5YcP/CE3S0CWpZDfsdaM3eEpGo=; b=nCoIlAGEofdGhb
	dI+/KVTTDjyoPipZf4LRXZ/wp/kiJZVbVLwoPMf2/QOTYMrxJiYhsqVMO7LnqBJI9DZrt7A6psJR2
	mXF02PTdG57FuA2wUHdSONyrjH2g8UMZvOEJ27ywlnKBNGGsrG074Rp9ny53H78c/sUJwGcWqmYVK
	G5pNk1y/1+PYkoN+eWUJpdQcuFFL2NmWuFxCxuWAH0Unpo6yX9MmG5mLF8ARim1UgGGxbsn7Gjb0w
	1eLmji/jKTRDab2UFyFV9W3crTXDKtgeP0i6Q7iVMz7A1TJGQITXSQfHyX9YzXx7Um4UJbggrzD5u
	oF+m0ym3sOa1vYJdHkgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeX3Z-00000002O4W-0B3e;
	Fri, 18 Dec 2026 12:27:29 +0000
Received: from sender-of-o52.zoho.in ([103.117.158.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeX2D-00000002NCC-2EoH;
	Fri, 18 Dec 2026 12:26:07 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797596740; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Z30CPDd8QbxPf0mqJ+II/HA1mcxY7R5xmDLfuKGtpuhpbxxl5aSjtBxhwq+Dhy/jE/U9+JMXy5GXInimN3Zyh3wNPb67f/uvQFcK5XzFKCaYEnEdve1VV4YXl/qGRfhZMDjhseXG30/l/znQnzNmpNYks59v1xpJtrJjBBmb4W8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596740; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=eKupCVxpZl7US5kWM5YcP/CE3S0CWpZDfsdaM3eEpGo=; 
	b=GbyROlyHgRCL/+2Gf+5nQbn7OKubtggmy8w9ItdCjzUXPdubIayYYeUSb/veKx0HJn8EdGDvEe9ywiTgcQa40VoM+qC6th7teAXrAczbd9BSHvQa78BuRgAUe1hAhhNSmxEh83wxZYj+FDL2ccrEdgB0NuiFSFqmZ83wBUxigIg=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=czfVk96OHxPM91yTfjLYUrHGiyd0Ha6CXg2HqIVlzq+hNz8SRoo885yCOoFBSOaGFy55mXNPkUBDPOfuSFiiRC3UK6zkk7VjdnapaoSPwwzD5S4IcUpIZzEpaQUgcswEV0a7OOf7ig4sGfZla3ZqGcpPm0ZPJVzw6YjBHDnBqyc=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=eKupCVxpZl7US5kWM5YcP/CE3S0CWpZDfsdaM3eEpGo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596739345906.5734063019471;
	Fri, 18 Dec 2026 17:55:39 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:12 +0000
Subject: [PATCH v3 15/23] dt-bindings: usb: qcom,snps-dwc3: Add Camano
 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-sm7550-soc-id-v1-v3-15-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org, 
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
 linux-mmc@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_042606_156824_4A8B166E 
X-CRM114-Status: UNSURE (   8.28  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the DWC3 USB controller found on the Qualcomm Camano SoC.

Camano has a single, SuperSpeed capable controller. Its interrupts are
the same as on Milos (dp_hs_phy_irq, dm_hs_phy_irq and ss_phy_irq, no
hs_phy_irq), so it goes with Milos in the interrupt constraints.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c585..a12eba900895 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -24,6 +24,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,camano-dwc3
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
@@ -364,6 +365,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,camano-dwc3
               - qcom,eliza-dwc3
               - qcom,milos-dwc3
               - qcom,nord-dwc3
@@ -550,6 +552,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,camano-dwc3
               - qcom,glymur-dwc3
               - qcom,milos-dwc3
               - qcom,x1e80100-dwc3

-- 
2.56.1


