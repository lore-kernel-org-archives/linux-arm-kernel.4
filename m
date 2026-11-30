Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8190E606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l7/8l4iD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GejXuOX9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=; b=l7/8l4iDhx6KF+
	8kbRXovRmmHDYhoi4Ct7FULROu/vGGgeNkJl8VUszmqYJzFRGH31QMVS73sOkTV/bRSjOtMzJ/Pd8
	iT1LDIZhj4QePdOp0xNlVm2MnxRlTSb/90YLc1s0+bGjFCPhS5HUnqdkLTgVjMSPlFOx2mpkfrSwJ
	HWgkt95iRgDdG1GzQfG+voiG2vwANdxBI4TJdv9Ykrmk9RptYcGKO5VsRlF1hzPwR+gL9jm67Eijh
	9df5rJWD4yGsKvSA3Bhd5DDyL0avT+o2GI65uErH2HhuBwvbXJp+Iw/xv1J6FXbKERLFgqr4nMlk2
	kBCM5m5xFPxnKDShclkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iP-00000004ldJ-1d0T;
	Mon, 30 Nov 2026 13:46:45 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iE-00000004lWl-0zQc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:46:38 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so9014220f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 05:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046392; x=1796651192; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
        b=GejXuOX9Cshh1jiodmaUv/qSq8Wu1/snr6pyRwDuVg48nzEyKkoDT2AKN6Ma2HRZWW
         PRZiDKISE3zMdGEQrHq7T0VS4N+feUCfsKko8lyZskR5Fe3eGL2/ZOA8dEiqERr9C7bY
         +BvjwQca2MkZLxJQAAmw6da44QYolHbJOH4AjzCy7nwUIOoiBBDh4DWaf7XN9VQt+xat
         b+0Uzh6+mPvy/pr66EiQ2aw0oRvZLCzgCKOSN5jU3ntGuwNDFCnNbCtG4/5Vgm16OrEE
         qgRw/Y4USa9FI4tKErGc0fsPhdnUQVdpqntROhp+GFgNMYU+2avTQEXPs3csGBBa6Pba
         rtRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046392; x=1796651192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
        b=Nw7HopT2573gGOwPLWZkVd472hiKbb2yUCysacQYH1B+fwpRrsZpiDpeWUPnS0qbq3
         cc7mqwjNIDyYhGzMTln/6alvMJlnZJI3NuhNP2kWkBxB8Y/VjLSQxefk8OuTX1IUQtHg
         jCFbgdqN1vk2qeFt3Ib8TsVXZJIByn2JrwcIYntmMSwzAgxu3y2JP+O4nWqzgKGJWyDi
         LpnAOFITC7yFFhfD6i382ayDaQs4wKeBLrEd5ZMWadcXUtHYxUKX9YFRRRetkWlQTJgM
         fqEeMrqXdoQLppNPKcu8L5BMqT4OLxQ2S02gD6nxGaTmj+ynE+WRPstp2t5gA0Qv38IN
         +uig==
X-Forwarded-Encrypted: i=1; AL+hErGV3lq1v3NthRotvvo3W9sDBYsgC5wSFB1jkG3qWuwibkn8bqf97t6QReMXY9ZemvyUuJgJ19lIvoSqxVXQe1jO@lists.infradead.org
X-Gm-Message-State: APuU4Z/yt1LWclfLztdQrkdexGEysFurn9jZ+WabPewysRGr8sYk0TKI
	hRFn2OlEBRvhlmfI8aACh68KyZrw5BHqbqWhUxBFe3bYoUl5WFAAAoHw/Nk3moIgGG4=
X-Gm-Gg: AZFdTZfMQz2Ql82qUGKQZPvFB50QMXzEk3yGX9nBKOWBAK/Eppvkhz7aC3uu43abO9i
	8M1Kp8bNENJme+U846Col1YVjHJ+a1K1HwAG3QWlqPUmH35RYGVa1yZU6tufyHJ2oNaOa+9TZEf
	zX8zjA1zbGdErC2/+9dYHZwB+ispJzuL7G9RU0jQoYBNDLkBqyycvPo96Aibwf5AaMmN0sR7Ku4
	vELfSw+4AjsHY5C7RLASXb1HJAMbSKqPgaCvyvdm7L/tkCyXiXBWURR20W9kxMbjxc9fQLzzg9d
	tDXIOWhTNOcLBjTvkwS2ZNv8hIZEwWhlYpRPD9WhG+Z7txrEYoeQ+dcqGQFGUL3MXPtGhmJBwmu
	cyxfFZJ63VRjBfQ8r6hkaqFdQiv83UcklotWqF8xQtgj3lvi03X44gb2CFAezyreu/jOl+QtLPI
	bCZQ05Y3K/bkXEjBmZj3KTGBNpamyesDWrdMBijfosx0DHjV/yPqN5+8K/zfoDuhRMCgQChr7vb
	xSLIZFWZB0VGzMfdRt9tyCNL4n0JTz1Tgv1ls10RcnyQF+Jrc+yaYIY6W4lp0KcJXYtfT8K31hR
	xhA5Z7vgbgcVMk+pV/0xrW0niOUeDhS66FGJvg==
X-Received: by 2002:adf:e886:0:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4abb2dda339mr49983942f8f.37.1796046392237;
        Mon, 30 Nov 2026 05:46:32 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:16 +0000
Subject: [PATCH v4 02/12] dt-bindings: arm-smmu: Add Halliday SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-halliday-dts-v4-2-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1185;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=48k8tRM2Ds8B2KdX/k6MNHyKgJdAqOSEc8lLmnEqak0=;
 b=EmHAEYk0tLIuRp1WX1kdJqjZVydT4dKf2RLVskIX1tOYogdvwrKF/yvtlyDYKR11gA4oxvCJI
 aZTabI/lkBbDBy6yvDkvEangKCHG6/6wsOA6I9vTVItDLXdhbZMw7A/
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054636_104018_98FB4179 
X-CRM114-Status: GOOD (  11.07  )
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

Document the SMMU-500 on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..925afa8cca8d 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -37,6 +37,7 @@ properties:
           - enum:
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
+              - qcom,halliday-smmu-500
               - qcom,hawi-smmu-500
               - qcom,ipq9650-smmu-500
               - qcom,kaanapali-smmu-500
@@ -629,6 +630,7 @@ allOf:
             - enum:
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
+                - qcom,halliday-smmu-500
                 - qcom,hawi-smmu-500
                 - qcom,ipq9650-smmu-500
                 - qcom,kaanapali-smmu-500

-- 
2.55.0


