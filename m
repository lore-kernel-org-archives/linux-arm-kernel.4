Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8E3606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z5rMLYo1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSh3ziGP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uCqQ+e2A1NSqg+Cb3ruSWJSajTRoedCcfCDAuv5jYok=; b=z5rMLYo1rdGDNl
	/MPTb1zix8fCcd57zjVZzkMcnvS3l86RI59r/KfS2KKc8abJpYWDfvomt/3lexkX/EGY8wZGbRuW0
	9ywnUOsgCusFd5pkyDW6aELKolmsb2GavzktZgssg1pmAapi2HSxgGEra2StGuaMHGrQjI+xOlMI4
	FUKHa0HYQRhaglFyFt7fFQbMG2aH2VlH8wnudzm+CAWLtTqew34bn7SxYbZDzxUsbcB0TFhisav8R
	pHzj1C+lJrM6+M+ioUdDo++jShMq14z0U6YIFlFxpGNO1YqtT52fWoSLAgm4Z9wINMhuYz1zyocna
	SorgQfH+9XxygRr4VdXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUIK-00000000aXK-2sxz;
	Fri, 04 Dec 2026 14:29:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUHS-00000000a4U-3YDS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:29:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 77B94422B8
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 14:28:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1921E1F00933;
	Fri,  4 Dec 2026 14:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394538;
	bh=uCqQ+e2A1NSqg+Cb3ruSWJSajTRoedCcfCDAuv5jYok=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RSh3ziGPvaU9uuf0ueSctslo5hZIeNVHM866jJfWXhIfacn1x3YbtERXYhks7Z217
	 q9jXI8J1L9joF5wJVJTHCc+w2fUHu4ykeNFGe4HjOy2zL4Zq08XZum+c6+7d4qtR8U
	 CG4OKIiQFBcmyRUppODni/UgrK/jGToUfgS1qBhBm3fZ1FpYYHGJsCqaGbNzXofUA0
	 KkgoyyiXzPhHyXzh+8jzsRdtNjzi+/m1Cqe3vA5Qerjdugy/AxTPjlJJYC9/IoPsmJ
	 7IArIdSkOPCMNEOslipKXpMXriMlQEhVUPvb7d0u2M9cEnom2tzKVvuhHyn3DdraS1
	 GUmYHPCa+jVIw==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:49 +0100
Subject: [PATCH v2 05/20] ARM: dts: ux500: Use the standard battery
 chemistry property
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-5-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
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

The simple-battery binding uses device-chemistry. Replace the unused
battery-type property so the power supply core can read the chemistry.
Found with CHECK_DTBS=1.

Fixes: be3a60a94390 ("ARM: dts: ux500: Switch battery nodes to standard")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-href.dtsi    | 2 +-
 arch/arm/boot/dts/st/ste-snowball.dts | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-href.dtsi b/arch/arm/boot/dts/st/ste-href.dtsi
index a85b2c352c69..459f82134d03 100644
--- a/arch/arm/boot/dts/st/ste-href.dtsi
+++ b/arch/arm/boot/dts/st/ste-href.dtsi
@@ -15,7 +15,7 @@ memory@0 {
 
 	battery: battery {
 		compatible = "simple-battery";
-		battery-type = "lithium-ion-polymer";
+		device-chemistry = "lithium-ion-polymer";
 	};
 
 	thermal-zones {
diff --git a/arch/arm/boot/dts/st/ste-snowball.dts b/arch/arm/boot/dts/st/ste-snowball.dts
index 3b629dd7f798..2e2f787871ed 100644
--- a/arch/arm/boot/dts/st/ste-snowball.dts
+++ b/arch/arm/boot/dts/st/ste-snowball.dts
@@ -19,7 +19,7 @@ memory@0 {
 
 	battery: battery {
 		compatible = "simple-battery";
-		battery-type = "lithium-ion-polymer";
+		device-chemistry = "lithium-ion-polymer";
 	};
 
 	thermal-zones {

-- 
2.56.1


