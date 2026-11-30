Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAF3606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I9WDN77Y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CROyGR6I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=; b=I9WDN77Yuip5TZ
	AwxRwnJBvTBzEXC9WOMtjgCxkiGf6pUGPMV+yfaDvMplnNDDVBFoEf+R1xooQdIRzsENtaUPtqG+Z
	lrgfv2I28ghyrjdkT9JWiHk6e0rnh8PcN99HsttHM6xFJllBCvAoBKKY68ZiMJZcX11IfOLzG8dTB
	BufjtusxVjOkRoUXS1BoTa21vP2qU6DDA1wK7geJc/fiJn7EhwzZMuphx5I2M/XpmmlIO1UFgef9o
	J/5pyh75ZP2fJsazPxsSbefd/Ig/H2yxvPcQ7fDMnz0dr8ZtlhZxYaTucaHyRUp93Jgdz6aeVdSn0
	9MWGyv+wc3woSKNeGY2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iy-00000004m77-2lkZ;
	Mon, 30 Nov 2026 13:47:20 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1ii-00000004lpy-0vXv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:47:13 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so8875271f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 05:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046422; x=1796651222; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
        b=CROyGR6IZd3j7E9ynM2j4hONlTNejyHt3VbB62nh8f3Tf3jsVsHbVXxJzWrbcINbWX
         P5q9TFn2bvMZiSeXkQ86u1CzueXLfUNMjXM0ybPQcPVmLC1IMMhPdK/9BflEY/h0Z2SE
         CJosXg1bOfyulUFI+MIlyDB0DEtGfEq6daCXSd7Ab3Te1Avomspju90OvGA9Dolz5py3
         DaRM4Os6Ht6TR5p1PeO55eyPhGGInehGG13bpBryHPY5P+b89nSNtjG42M5gc2ZTGz73
         CoJKA20sZIhsjxx6d4wlbMqUILbFXfuGv71eg2i6vXp4BXvB4YE6hRYWKnH4wLMpikkB
         zzfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046422; x=1796651222;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
        b=JCXTnJ76yR4vOWQ3bcQnngXcGKlfQ2O9/89AyZZPUeW7A4Csqq7ZPGugYw7CXN0JJM
         hAlhr5v9tAuK7C8MyToRoLrovSA84Y26xUYGsLBRjzxsAvPhhtzmv4dZXM/2poIkGqvd
         7ABk+06Lq/FWqKPnkRumooDdYpBZg+gCZEUsCdQ22XGjORfzFaUQHieq6r3fptK5StfV
         SPlkVeOm6NE6FWiefb8vYtSCL5hKgeiEBheIHCVUqMcYluVxe01/81j4aHnqa7KX8Pv+
         jCG7hXYTv+dK8UnzXJJOQhcGkQYMnKFGtJxbrPh7aPDLdDRdMnOT4r0zLcvj/qcSPIUa
         8MiA==
X-Forwarded-Encrypted: i=1; AL+hErFoRXPf3PmWUMQuTIFnbdDTU3WPjIhAwKk3dKl7uYCUK/H6U0SMPbrHu3MznWc+GIL6awhymW+wE/2IpY8Kem1X@lists.infradead.org
X-Gm-Message-State: APuU4Z8AJmWlfMeXV1vlNYaS1q4j+hUFErNVNSsfiCm1V+l4KtL7xdGk
	pLuA+KnCUHQUrhVtHS2bexLceemse0Wpe/LRyCmTs/HZY89uqwqBogfv
X-Gm-Gg: AZFdTZc6kb0SU/SdPoqQ+tRCj2aCAZjpSlSP7DTzyH435eTL2vM7d4Xe5xQwJqra1c6
	qbC4eEJ655EPDacarvfqjW7PHUgJpKf2tJGR3czS6dOZRSPe/iVti+NIhD3j9EJkQue1XMkMLIc
	omtSYDt1Aek5rO6Mjm3KMhoPL6Upb2H2QTTHqG3ufD3D0TVYHzqFP2z+wVqno59jWvJtkHB95HC
	/1Lu0AtKa/o/PS1MK/WF/V8mFt+djRgJQa5poI722gdLR/+1RJ6j6bRHmXxUhTvl9/Ys7tlTun7
	NvGdd6tx8sZB//pg5QBJlex3Zwf0gbdM0vqWl1meQXkNhD6DQf5BECrM+w1wujlLG9EFnTw+t9o
	Z6NY2XveDrrBkX3/VwyxTr8EP3RjoCbccKbzw8e354M6iDfmbee9ghsAMGmHtHrxQ+/iWAWgaya
	5GA8mdzXLPXofDqsnZp7cU1RTq1LbMTE4p+h3kKvh81blNxIsGr1TxInAnt2RNrr682WwDiMWdl
	16Xi768B10CEPiWDJ1g/BejZGcGvv4goedQDwXIpqXVaNtCu1wAQKsX0eN/4j4EenAzyLoSP5p4
	sZ8/MC08nHbsv+7N4pbBnfvbxAfZDndG8GauMg==
X-Received: by 2002:a05:6000:1847:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4c6e973cf96mr4639663f8f.35.1796046422399;
        Mon, 30 Nov 2026 05:47:02 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:01 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:23 +0000
Subject: [PATCH v4 09/12] dt-bindings: arm: qcom: Add Samsung Galaxy XR
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-halliday-dts-v4-9-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=2499;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TtiN7Msc7uTuW6T0CJzI0zGrguODTxw5QIVDsu3TZtw=;
 b=7vFKm49YG3kuRIU+c7x104hKR4ym0Mpd2VKg+GPGDnbFBN4NTwwN8fALzpTNqh3WlCfYOPYn7
 kw4MUx5XP2qCsWm2kaC+E0qjWFBBbPeTvEIuwSU02yxSCXMhuDcBo3r
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054704_953967_7FDB7C9E 
X-CRM114-Status: GOOD (  13.50  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
index a7157795870c..3817a52faba3 100644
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
2.55.0


