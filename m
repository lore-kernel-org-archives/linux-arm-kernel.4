Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04BEA606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=22qjX3+n;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=AW2DVq5G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mMOhg+X/d8frXayrFe0EGJxiRCn+J70gFt8spzPYcsY=; b=22qjX3+n8nzcyg
	cOYzYLpzsEDHez+UKpUE1a5ZKtUHv5GnzfzR0KxMdTphNPqyUbJYIgHcs35hMxPzz1nDZgZYPf17y
	X9Q1rM6axiwJSrvYKcXIONRmsVfxCHPPBfD04bh0SPkWtQu1N1OCJ+92NSzLvbIMuK1SE4lJVGgEs
	nnaSYTZDulZLJJG0NVeYoVlLkvuRiaxqdbqEM1JHe8dW0ABhwwpGmM3Y/zhSievwHA0qJL6HUhJYK
	GkfWT5sAGZ+UJSvOTg/vey8hOvOPssgn/b/8x05SDEI6f0wFVJwFI2t5LQVfuGVspGu8RSkHLfik/
	AsqVYEZIbAKsqT+SDNqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3uH-00000007Fw8-0djr;
	Mon, 14 Dec 2026 11:07:49 +0000
Received: from sender-of-o51.zoho.in ([103.117.158.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3u8-00000007FnA-0keG;
	Mon, 14 Dec 2026 11:07:42 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797246399; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Rm6LdsQR/wpS9+mlhWRPg9KFauwTZRK1kbq0vFmgIMzcxNctpjQ/JeSvtCPlmD+jE87HhZck/Saw27bSx4qF+AVuesQmGB+rEedmT+NKXPuLrSv8ogi/YAzwR7zhTfWYsN4OvermUb5bNiCatjPL51IQrFLIEfNLgAGy4EVSTdw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246399; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=mMOhg+X/d8frXayrFe0EGJxiRCn+J70gFt8spzPYcsY=; 
	b=PVrLo86A8sSDMS1pHkljGNyDgYCCPUYhrjgjGkP43ZCyVbhUKbCjSMilbOuJG+UFnAiO3yYiYlDFZ2DAtAnZT78sxUcOA3njnQdbBBWF6qzEoSEJ1ombYqHhIUkcdUasKAC4yGTj9ZeXGmbo0l/J2ISjZcgG3xHCwWspMgucgvI=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=AW2DVq5GXXqz0rC2AvVIf0Qdc4OCZTbNFAcAlzUSPjJt5m/zSDntPKV4qDW+KeEm0veN5qs/qWWk4CSjhlg+eCJaYLFENsYhnsylYteNLm7GV+M5oRBbYsxJ4657h1Gy0d93FEsgtPRePx46906qSMgI72aTKzyiQLQKszAXXUg=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=mMOhg+X/d8frXayrFe0EGJxiRCn+J70gFt8spzPYcsY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246398384199.16389858509524;
	Mon, 14 Dec 2026 16:36:38 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:23 +0000
Subject: [PATCH v2 05/22] dt-bindings: arm-smmu: document the support on
 Camano
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-sm7550-soc-id-v1-v2-5-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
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
X-CRM114-CacheID: sfid-20261214_030741_215053_678BC8CD 
X-CRM114-Status: UNSURE (   8.16  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.4 (/)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add compatible for smmu representing support on the Camano SoC.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..08ea4de8736a 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -35,6 +35,7 @@ properties:
       - description: Qcom SoCs implementing "qcom,smmu-500" and "arm,mmu-500"
         items:
           - enum:
+              - qcom,camano-smmu-500
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
               - qcom,hawi-smmu-500
@@ -627,6 +628,7 @@ allOf:
         compatible:
           items:
             - enum:
+                - qcom,camano-smmu-500
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
                 - qcom,hawi-smmu-500

-- 
2.56.1


