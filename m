Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C10606A685
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i+bHwix0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Xw3W14M/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LBecdQq+hGdbul5YyIM4Ks5ATvDzvFx3ZC3JqUV0TIY=; b=i+bHwix0sAAKTo
	+2FfJ6N8D5e/bHbbNX0xw8uSyapqDMqWOJB6Ac2F9JUORy+OrMGk987ea7uo9h98mPBZ7yHZJVoEd
	/WabJWbNJ9VKYuhBBtMjNHMPw0TV6SojlqJtrTrf+aPxDW0LDohND+p/TOBMOmtFlbHjf2huS4k4B
	KNH0RKxOtUIjGWpqabHyAfoYGHyuAychcT7MjhA9dtdF6PKEzm5V5iOJE/UGD2G8GiV/a7ejCAre1
	gOXwE3o0rwM3JXT6mfDLkFh/kHGsOm/h4phUvK5bqrGxrYVEYf3JROswuiH+Qm5rj6KQJTTWeEG/u
	zesLlw4duFQjhrg6A8Tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3vA-00000007HKC-1yrg;
	Mon, 14 Dec 2026 11:08:44 +0000
Received: from sender-of-o51.zoho.in ([103.117.158.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3uT-00000007GDN-1stf;
	Mon, 14 Dec 2026 11:08:03 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797246423; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=ZD3L/dcRxfe+Rkcqz2SPSEq0LePounq2TL46PrfN8/rgWcCAPdmhKl52G9Fw63ISxfuJhMoXbJ1RAYXqLZtXkwWALERTk/SfgVQJXwRO1sz77RmRTDVa8fgkHOoeDlj0PDX1DBpeMT12BDoLBaOsaD+IRrLHKcifWsebr+z+otM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246423; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=LBecdQq+hGdbul5YyIM4Ks5ATvDzvFx3ZC3JqUV0TIY=; 
	b=aYtdOuDXhEbklBYsMtm/58sZxRi+wXaAuCDgSfNjDB+AUuvvze2hxm9GWY4e94k1BnJzh1QyoxgFvWmaF+Z53VnXZLcw9RF0+hFAn/6+a8EFUVgQ4i/FS3tJthGnOoBdBbWNJgwLYuE8lkJHsxVj3fJhk2gkI6XA7pvLhe9wYFI=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=Xw3W14M/MoZEOxQw1z/izzlMbZhTqhMisWMrM7Wd9LKYRVvraXgNJheBSYXZspzMM3vIj/+VRlCJKflrS7zpvQJLVRwvvWULJ8gM4rWMeIlsRAoHc1AHaJAVvkmwa6YWHGrGIkMHvIVIjo6KJtmcyRS3PK1zOe1OmIWmAUzGtmQ=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=LBecdQq+hGdbul5YyIM4Ks5ATvDzvFx3ZC3JqUV0TIY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 179724642235416.875585988775924;
	Mon, 14 Dec 2026 16:37:02 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:37 +0000
Subject: [PATCH v2 19/22] dt-bindings: mmc: sdhci-msm: document the Camano
 SDHCI Controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-sm7550-soc-id-v1-v2-19-05cf157bf454@inferno0230.in>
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
X-CRM114-CacheID: sfid-20261214_030802_002124_2ED76034 
X-CRM114-Status: UNSURE (   7.40  )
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

Document the SDHCI Controller on the Camano SoC.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
index cc43a3ea1d41..5baa24b976e2 100644
--- a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
+++ b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
@@ -38,6 +38,7 @@ properties:
           - const: qcom,sdhci-msm-v4 # for sdcc versions less than 5.0
       - items:
           - enum:
+              - qcom,camano-sdhci
               - qcom,eliza-sdhci
               - qcom,glymur-sdhci
               - qcom,hawi-sdhci

-- 
2.56.1


