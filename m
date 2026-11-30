Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915CD606A339
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oU37LieW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hs+XpE/m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=; b=oU37LieWHdeX2J
	JGbLo6tEfQg9nEaPCGRir8Gww01NnvvMwdpv28GsTE82EFcJKS1+zIzEFe8gGW/noDbYdiLwPWTvb
	XdYALcc2AamzQyhtG2Kcs1gC6EOrc8aQONcBS1nM0LuaBdFxBUgXdpc3xJWUWIxKs4U3p8oBLxPLH
	Yxn+Zt1b4UfgEBooBx828fI4R71VZ9M9ORxqWV2ElvE3XcFV0qFZK+ojwTrlfL35GOIKdAIwxKXnu
	0X/xQiDMVxZ8Jff0kOtYY3fkKAikXpr0lhg+oxff33zni6Hywxz6HjArJBJEdD9yb/3wfTiPrLoxC
	C/sPVVg1oaa4JBQY699Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iq-00000004lv6-3kKf;
	Mon, 30 Nov 2026 13:47:12 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iI-00000004lZH-31Yu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:46:41 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4a358881793so5557785f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 05:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046397; x=1796651197; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
        b=hs+XpE/mHJ/Tjth0j2x9Z5M6GIUspYMLT1+tzcqULeCxWlijIvmph9Ysu0jq7AzDQF
         f5nvMTSf5NbeFPABdhkXsi5YT+rKPEmpqRTPA3DqTsdLehQnU8/tTj3dA+KpF2JyIMYG
         eN3L+vd9NFOr8cDsvUZ/F09lbEtMTA+/qlKpNZuMp5nXKH29ummJ3ffE6+PVWw44QTQy
         9LOaewNuELgUDX+wBerHRA8sIawatN5JTpeXU90IydPISoj9KXvxIpEQznE7DE3VYB8M
         ufHKM8YZ+wnX53LWv99pojJQ0niAz0ATw0qy9rQK+UdV4K3PWxC1dCOJRQ73Gxqk0ac4
         mzaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046397; x=1796651197;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
        b=qBdUxjXJYU8VppnQWhKpexoR7boeRMxxK8nsaYPsT8dFvA6Qg11UfoeAMnk6sYZtrI
         hiW+dH5YFvWVZVTR8RvzJ/jHwAJ78+gL8/n/VTBWzxr/D54djQ3ZLDVnRmCJGyLK4TAL
         Fu4fZtapGGbnVEpbNjATavMrCRkjpSX+CiC8CPsgHq2PB450EDCkD0RJmxaZ538K2EX9
         OifPCJ5ayGNzrUZcwFVq0NnMhqYtwCTiKpTlfMATtHzFwQWgTQBF5QU4iib+Bh2bFdgy
         qW6DvKw/lQczMipRE9PBrfcSsQ0+R8/+IZ9ECrZrm8x05wpiKh1kmx76Hr5fj/vEnxZC
         froQ==
X-Forwarded-Encrypted: i=1; AL+hErFwEdvo5BMq9fYuablpGegZgyC6d/j8p0PxCZ9py6ImTSg3Fv+mW5s6kgGBvHekR8qYg1NrRodW6RYkFY15MkyQ@lists.infradead.org
X-Gm-Message-State: APuU4Z/A56HNhQ/smM894uUWqq4/bCofynOQk8Ws+sM47M3q9yaqmg+6
	5I8VgKOR/ckxpxEbbw9cyDB5wvgJkhUJDTPFTjJEMg78jEZlCUJFSrTH
X-Gm-Gg: AZFdTZf4vqZ51FzJTEu1TssnsUiVQLmAiRS0wIilvwwzcU5i1cAxvSyDtp51D7NC696
	QO9elTl30ArmCWMbX3DODIofe2AQ1KmSxprFpT1LOGy0VJHFx70ziGKCjBdDeGfoGfgyirqS4c/
	Yp6eI3vF73Ogj16yKICzQcuWD43FlEKV2KwBVZz/gdV6GNTeC8PcOJ3nGQtgd5kgkD47OG2zt4F
	6zdOOzcnCjHJYRI95y7b4DSyjY6/sAyngQblBtfcne9I5mlEJdyevRtN6o260lCh766+58FqvPk
	j2dmmPL4ld29NF/OBAEJ5R/98iDhuF0/LAiZW9XNuz4MjKf/w3s/JIMAFiC3Rn4I+PB4pVh0g/K
	UIS1HeEq7n21V9CGPf+SH0eL2aq62oOPFVJ4JcskOxF4fyp5qrFhge/QEwn7DvvIO1PhSnzwzTh
	dTwI6jppuHwSz/xUJkGzSyL4CWnTZB4CUCzmmeywhEtJBK6PKn4yMvKv3R1odfGhhHKkpNkI1Ia
	4eY7yugPQ88hXVnrp9R8pmmBkCANjmcOfDzdwd7btsLT/F6K5DreXlwr12MqTWALXsODeUSJRzu
	+d9GwL9T/S7WCNTEGjrIvA6ghsKmWvAUGUhCrg==
X-Received: by 2002:a05:6000:4541:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4abb4c7afc6mr44969395f8f.27.1796046396728;
        Mon, 30 Nov 2026 05:46:36 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:17 +0000
Subject: [PATCH v4 03/12] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-halliday-dts-v4-3-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=rZ5xhc0Wj0SK9I/jsxkVVRd7EbEiuk5dcQZat95a7Og=;
 b=63RGW54oqAghAAcp++wpsuBx7AaMm2YFPKPJTtHulb1XqrYelvCChi0GVkk63ze1jj7up8xh8
 1TDb0wZAjkPCqLmF1W/5bM7WLbGBFdSDTZu41nxtM/+MpyGcvWqoVlS
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054638_879234_C6DD7081 
X-CRM114-Status: GOOD (  10.77  )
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

Document the DWC3 USB controller on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index b77c02c64d45..7a8b72d2929d 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -27,6 +27,7 @@ properties:
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
+          - qcom,halliday-dwc3
           - qcom,hawi-dwc3
           - qcom,ipq4019-dwc3
           - qcom,ipq5018-dwc3
@@ -209,6 +210,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -570,6 +572,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.55.0


