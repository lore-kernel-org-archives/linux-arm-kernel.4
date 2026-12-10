Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A705B606A686
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RGAqul/d;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YhHzeWdK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nXLN2CZC+bHtRKJnQMzu6RTUr9eespvOBbcrHpwzrpY=; b=RGAqul/drNbg1s
	RBYDRJbx5PMwO4yF6G+gHpFkmc6cSIkuqT8wxGwl14ZyRgtlLJ+HtOBb9uS1kiIB7clPtu5YezQxq
	O0AJ4XBG6+tW/yCRXPeBPVQABblhwKb9JQLAMtaBfjaJds6jSGLj48t6fPXUXom/ZqujvxjZh1hUv
	vv0ICEkWdEmfVzYDIqde7mH+0RAlR7Dz3yx+bpu7+/oK+NKjY0VBujHXbuL71pYqiTT6RXxbcy5FW
	XCwLsA/v/iJt/RGzLc7MxJe3NrGTiANacPMz01CWZMeqxXlDZ0LVnacu+YFq7l29v1RTwbEjh3/7k
	RFF1OfqF1blbIPTpDw5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1x-0000000FTSN-3LkV;
	Thu, 10 Dec 2026 14:21:57 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1i-0000000FT6s-0Syi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:46 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so7065155e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912500; x=1797517300; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nXLN2CZC+bHtRKJnQMzu6RTUr9eespvOBbcrHpwzrpY=;
        b=YhHzeWdKekL4awY5huiudBVYIBUiDbMWqe/G4oaE7a65htrV1OLZ0NHB14Xsx64YdA
         qjpvrrXMT6gxAtQQag7Ucx36cHzDtQBzQeUj5R8U9LBskOSc3UalwZD+riliFfXkCBvU
         oBEL2RyEqEidjUc9IsjMTofId5n28X3zdhRbdHoxfqnTna06bObf0prcG4rBLyq5iXzs
         54vtnkdZr8h2/XZcTmEBhwChzcK9MIYlgwNxEcn/KDoPMGzuMBnGRVi2fy2ENjdNf1X5
         8sPZIZFRVqtXe5cGewhtEi8//ASqRhRMx8TYdkbp1ROPBaS75s60CozsdkCIF6bSdGTm
         zeFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912500; x=1797517300;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nXLN2CZC+bHtRKJnQMzu6RTUr9eespvOBbcrHpwzrpY=;
        b=GjIREKW1O7dbeKkMKoGX+gNwtcEOHhQxZ4VLkDrCEO58fvwV71ZgHOejH+OOeZ33t8
         UAT+CPJzsjPtU090QehIA3mqyqW3MAlAT+glMafRrvuYgijGOotCi9aOiYLD8srNz4VD
         YSE0LdJvS5IZ38xXmoWOkK1G9WqUoAd9PNh3roeqRdIY28U82FNR/KHmUSXzyNV7a/Gf
         Qn8MBL3qD1sDce6hEmLCzcqcpsFcisp+FXouD/pxro9mwcXPJ3L/CwAaorE5Sn915Juh
         f7rU9+b9BbXZYkkQIf39lxDYC8YZkn3agGflXr4mumotsw4hManNMxTe/fW6m+OoZ+5b
         T7Xg==
X-Forwarded-Encrypted: i=1; AL+hErFsJlK6qRmuCZGJO6jtGqLbq6Qn5U4HwrNQvhAhI9Nk2/X+i90q0MmMeTRUZOEvIn5CMDEP0nAE26NuLyoyo2mC@lists.infradead.org
X-Gm-Message-State: APuU4Z+3rNj8Q8l6Tttuv7MzMzc2RKDiZ7Croq7/7VXGp6LZiXs4rhda
	+VCutQctYAm5TXDTHF6t8+sQquW+i+HVZeuX+w7dacQDfLy3F4vcL/wP
X-Gm-Gg: AZFdTZcXMsp0TeJOvg5/ldRhczbgpkZbnbU0WVBeW9ADclZK10QMDCaSisX7YysUP0Z
	hislSvLN8VLbQsb3M2iHa6oIb3jVAQs5K5CfqYaChe/MzTqaAGGm4fP7yWLTY2o2igUUfMEEG9+
	jELEbsYR7onw/4cGsikpI0SXDPVcKaQIMWXiYxiSjQw4F5NLuhP7cBpK+gTgxYqfh3BG5OMMvQ8
	rOeaxF415S+BH3U9HgEmyLIb8AZ+63OG3eDlOB371FJfWYQiC9b49iGf3aCtwqheIJGjvtaKy1+
	kj9YHH6lhf+hvBmhCRotpn6k0gWh8dV1+6ghYpk8V7gmit4RQlA0NateyMTrtETRnGbGT8/iLOL
	YpfIRDPy5QVTOc0BWbrb7V+anhIMqiTRwJ7OrGSueGxvyDbnqBO3fddcaKWQjaFid7O3T735r4T
	SGbSi3Krh8FyIxEeN+7Iur9c3J7xcE0ir23Ve9b88kV/7443nBQ8JSn+XAaBo+prMEHmHuPZyTx
	gl8ZugSCi5wYD2wBLjc5oBw9CXGX64xjNtPZHQ6lKhsGb8IIf1Qc7CCofdk00zxeSZwQ2N3St8V
	PAavTQ8zX1XBnVV+xznyxGOjsvjrYmSHGQnht6vxkZyE0DqRgH3chg9SDtDB8+LeaUuLIydUxBK
	U
X-Received: by 2002:a05:600c:34cd:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bc0ed594ebmr115869755e9.34.1796912500459;
        Thu, 10 Dec 2026 06:21:40 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:39 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:47 +0000
Subject: [PATCH v5 07/10] dt-bindings: arm: qcom: Add Samsung Galaxy XR
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-halliday-dts-v5-7-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=2499;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=fD1g7ijZwrRNPbW3Zn2XSZeoY07Chjvf/XUSuD18GGI=;
 b=pVUOt4bAdgaS/yQwCVUGHj6IRh9nPk7LnTKxTRrX/nNyJrJEYTHI4o5bJcbkcHL1lHyqK48NF
 X15R9sZS9kvCF+bbRJFgr0MsTsTq9Mp591QRgtaE4f/xXrHCHYWDU9E
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062142_197172_D3BB2822 
X-CRM114-Status: GOOD (  11.76  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the Samsung Galaxy XR headset, which is based on the Qualcomm
Halliday SoC (SXR2250P), and register the "halliday" codename in the
SoC naming convention schema.

The vendor firmware has separate device trees for rev22 and rev25.
Each gets its own compatible, with "samsung,xrvst2" as the common
fallback.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 Documentation/devicetree/bindings/arm/qcom.yaml     | 7 +++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f..9d392329d437 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:
diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..3bc66dff8c27 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -107,6 +107,13 @@ properties:
               - qcom,glymur-sip-crd
           - const: qcom,glymur
 
+      - items:
+          - enum:
+              - samsung,xrvst2-rev22
+              - samsung,xrvst2-rev25
+          - const: samsung,xrvst2
+          - const: qcom,halliday
+
       - items:
           - enum:
               - 8dev,jalapeno

-- 
2.56.1


