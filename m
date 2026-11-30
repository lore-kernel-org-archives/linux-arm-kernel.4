Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222F0606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A4Y3IElQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQCvobdd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=; b=A4Y3IElQ1snfsy
	k051LMqQ80JeXEeOwD9uchCBvRXjlZ0bgaxDGouGMHYiCBYSs7WguPHNI2mRA8XYxrtP8udjBXGws
	cYyAG1+CvkDC5Rxt8gO8j+gpAUOXa5rRG+FVYjPOyXdRHY2b3E879rUwB9pMDA1UQ5Gbrs3jwzQy8
	cr+n0rV9S6xrhDxxKUt3npCG/w+qMtzXLnJcbirXA4O3XsqWiCXfVgjKp8V83dMVD2NAuTrmHBzQ+
	LX3kq7S5s+teK8mN4+wcSsFIShXlAY2JcgRCEi8xxU3kuiuJdgInWUwchbadimmKOBw4YaUjPpO3E
	zgt/o1tVhYPsaDAbAlDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1ir-00000004lwW-2GxJ;
	Mon, 30 Nov 2026 13:47:13 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iV-00000004lhX-3OU3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:46:53 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-492f0a1b685so7578676f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 05:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046410; x=1796651210; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=DQCvobddNPbaHqrB1NDEQGFoOZgdNJ+iiqIdQfEY9yed6tSBtLpBNquMTKoD7icIl7
         hGIdppSrvuYosHE8o9UMwey4vXaZG8+c08zirWXF/mB5kkRMkh3oPE7TbNSKEumXG25G
         EOGHcChULYipuIxs90j81e+jOenVtkq5ASJEsAJcxYh3doHP1txT4rIBhz18PccWLMjY
         vHkfiqDXiqxLowBxb26sqZ0vtG3nxl9k8oXkne3dhSr+5HsEG+0/21u+DE+uF+2UN40d
         0iT5mrz02QPtZd8YFxtUxyfmw2le7mKJCmkMSP6Vy9ekZ/hRsVMGEN92/a7m6ctoA/pz
         DPnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046410; x=1796651210;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=v74xfqzCDjLfIsy0fbMSM4KJMvU38qkWt8dxfqjMVFDBVH2OlgeyEF+pTvydqhmPQA
         4zz0WijpwqW0JDfK98/HDamhcXdh22AjNHHzLeQmKUglYcI5+CY1zG7jWT1WaZYZ4HJQ
         lXL9VsW8jVToMrGjW3pCl+YgggpHZGAKTQQLoEpg5J50qGx3OrzFl8QOHYe0QmIQLUdv
         aNmJrDdfJrxi9ID9Zw8FpuKbGi+U7yp3uRdIo4AMDmkmplGPs/EkrKKrWj2/xxch2zNi
         oLcawj1fl3AzAa2VwgiuOb8XdbOaynnMfxuQ/IF+ARd7G5Euj43AmxUPOhy0zYDSr6Ai
         p4NA==
X-Forwarded-Encrypted: i=1; AL+hErGUoEqZSvPbppXS8nAnbKa3wCdlcKUOU0BF5qoTl+4o009drrL0l+u+skHAL/Bf5DYI23e6boIJr10N1+hgzoec@lists.infradead.org
X-Gm-Message-State: APuU4Z/AOUM5SNS1kZmGl9kIrUpk2WO/yzqNxnRWvLzskDFSvrHTaqj5
	0M5NkTvqCQPMHRDZi1Bv03/l0A4nHIpL1pIiO53qzwDcNg3a/XNlLRRe
X-Gm-Gg: AZFdTZdyywm9Rg8vmHTLhwTjogQxMKZQpp/wTD1BdrEK4tftNYh6LuC6HsqTMa8PH1H
	Dw45TctNTqAWI9JjMUXng7aGPTCgGUgPdQ0POdKSUFLzWxlhjsY8xYntTTND3kmEXkZknPTZZcs
	x53gj83rvb9O7dP6PR/YzboaohpX3ouqf0rV1VkBX0ZamNNvYISqwGRS+Itw/Mzd+BLMPCG8OKl
	q4ql4eg+NcLlskCHcc5WldxPjZKoRG0XKGOgYQpBWPiyy9adlw4oQecCFEkcczjt4bbcT882Zhw
	xjdUfD/Ao3KM2MWWlNI1vLiwO2iN43B0N7VslrJrIzidEO25oHizHroVlIYSQA5KZdy1mfOB2yv
	RrHRZYLF/CYT9Mv+Pn42QNX+gseQ3zfsARdrOHsJVsUK+8dMDfc9+Hlhbsr7Ln9wzei/VUzJzY+
	+LFHwPL/Z3FzUsogTwZ3+/OV24Yz0bs51VYmhsvwATO9RtACMHFoOMgEKSYNb/YJklt5EqH1hmv
	9TvO9Nlg7OL5nQubVkrYoP83zuhhEOBgj5rdU/0Gnh90kl1R86qgmlSEe+wbHph9SICBniT4y85
	rwtd4oerk+lGwgH3PFsd2uLT4oCzjDmMpynIkA==
X-Received: by 2002:a5d:5f85:0:b0:4a7:1613:7206 with SMTP id ffacd0b85a97d-4abb57f7b6fmr66872525f8f.47.1796046409766;
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:20 +0000
Subject: [PATCH v4 06/12] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Halliday
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-halliday-dts-v4-6-8bd36ef89b74@gmail.com>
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
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=991;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=iODhhsd3yfvGtcciUvxgx8qkDXgsEtkBlczLh6ZRfrQ=;
 b=cT/P1iaEthC7UfC1kDW2iao8XKyMiFiO+fMhoZxscQCJIUi9pBWNMrNy2C1vNXDxFN1gkibev
 zzgwH9PSurcAKE1LME8v+eW/I8BXNCTcA0uCaRpbADv8a/OTj+tLlVA
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054651_875797_5607FDD6 
X-CRM114-Status: GOOD (  10.70  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 23bf98c2b9fa..1512fd1d7471 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -14,6 +14,7 @@ properties:
     items:
       - enum:
           - qcom,eliza-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,kaanapali-inline-crypto-engine
           - qcom,maili-inline-crypto-engine

-- 
2.55.0


