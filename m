Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12343606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WzV1YFAQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HzoCTs9z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=; b=WzV1YFAQOj4B3m
	bzrQHypi+VEHcf4LGE41MUkDr6SxJZxgGsCeF30DsTVVxtlcNYWvpJfmTGVBDO1VHYlrzPUN4b388
	On/57Xy/P0YvLgoE4rCJVags0QATzkBkX8eFnkiMMjNp+3nxJctAe0gJl8zacrH2q+f408fVuztzx
	pbZlebAwlGupF95mmDFO7XvGVw1hOziNJpov8kgMkXHCUHSSJCXLENBI3UUmkr/cqpFR3pRKd/Ibo
	izkE0yI6X5tnLMLW3rFjSD+rsmId0T4m0k/JziUlvZyvqdFaUxYPSZ7pO5YajaYFfBZWu4+4VEUO1
	g0Vqrj20cBTceqmrOwKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iP-00000004ld9-0dPP;
	Mon, 30 Nov 2026 13:46:45 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1i9-00000004lUo-1a82
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:46:36 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so95484905e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 05:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046387; x=1796651187; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=HzoCTs9z4Ob1YxK6tQxnig6vTcVqcIN80LVyTs8tyxL5Xw8THe+QAJxEwidcfUfohG
         SjOOknnd4MU6EvO2TAjRVt98VLp8hhIVx6RVr4ZCGTqWORi/WUF/niDszH4cQIspojYu
         fInz+dnZ7iFoyljF8utLrZpcWd1Qx2dKIzkQvjCsDrCqb3iVW+zSUd2M36k+UVnY05MP
         KCFMubDZZH3hTHbMKO26ZyeroimHNwzgmZmwaP+8sghwQg7rmcgW57Ffu4f1B56PxxqF
         tlNd9g1JLMysKfbwQWDdVsfyd34fmxVsVafjmntp4+1QpnEtfUrk03l51b9zk32o6TJz
         Omhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046387; x=1796651187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=CAQZtdwWZ5hxziJm5sgff68jYm29kKPKAW/z3SblbOgKxwde7ZEhziCrqcX7OLbnjG
         m8dAllUXH00XkZxy7hw+b67dQzHYOQBLBTdNYf5gBi7+je3VidYpdRzW3dtb1+EJ6PWi
         tDdT8wGbB9d4Hly5VDrm06EtJ9aP2dYHwLjS2e5LWeygbP1HijqjYzGOhYOR0+e3vNLL
         cfUFVOneDAsWrZyPIUP+0AmifZSL9yR06rYW3eCnh63xVnC9GIYeaS9+YksYD8q/oCfQ
         nqcCeQzy761Glv8/736nGs4LMEqZ1hXS9SyrcLpCOGr4RoHGcqndAocKCVXB8N8Qxbfm
         Vb7g==
X-Forwarded-Encrypted: i=1; AL+hErEzkldrcRqownijziFW83agEYOkeWtk4QNod3SMP1wqQlmDXS7kVvZHlTPp7cldGDcQIehJmLdaImlplQCuP0oz@lists.infradead.org
X-Gm-Message-State: APuU4Z+FqkhQoL1/f8xi/Lwo9xiQDXWKI39Jc5fo9d2G4oBRimdWMobB
	J6IyaokrPxeA3flAlJyhfkYblYviIIv4KVGpvuhqllJz25ZUlkYs1x9t
X-Gm-Gg: AZFdTZdZEKXj+s79Y/D5Zo1yFs9YtVnJa0XngoJoemOc2uW06zm0a7f9b4I9PzVxRka
	+3fDvRXu+qAGpH5v2kx/ZABmHRmsUSnHGw2txEdbWEmbvS8LVtpdXC3WsBLuTRHJ8IK2rYP2oE7
	QhijgBl/9T3vvq1v513zvmQO2Z+hOJIytzRgKjkCHxsjeK1EwzVtVw7CNgQcnhuxcaBH3zBnKRd
	BQ3/I5K/lcdXMVLow0VUgI2LFzeAwPcGI7PoIQspvVRmclnwlXvw3Ls5pxkLx6L0Lz5flsS37oW
	dym56qJjHteZNSAtHrggDCSsXcV4Zw0p5ZZ/+GIgiH5ZS1hMY3/uETNsdI+0dd2E99GBPiDf2ny
	nndZLBCSU7CUE8q9y1MOcmpQpGLjCB3yi1ukTDS3oxFSMOdW0OB77l14TyIPNvYZEtwKogeXwGR
	yV5PVd0+Lu5EFl3sszcpbaS5qoCAouE4wQouzH2Q2yR2up+4GBcMC8U1jwJWIUVDYhvXZC1vBwJ
	14Dn6PDvth9TWumlRB61PjfEuWWyb3BtyFa7/kJ4TAbv1+iJawDEsaELTyaJLUJW/xml3I2Q94j
	jXdJjuMD4daz7rvBuTuhN1LTV1gQEztGLerOaA==
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr695890895e9.24.1796046387490;
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:15 +0000
Subject: [PATCH v4 01/12] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-halliday-dts-v4-1-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TIEe9N/cyAzKgpuoZBtDZhrBfZnBIMsVZBId/jMf7sU=;
 b=rEZ5A5Jk5Y9C0QCucITkftTgHHuBiyDror+kWFc+JuROQgIjqiU2Tg8C1IW9iSHBqIcPc5aWs
 qJBrw/KbYMgAMRWpV7z1bXEpS+hLB9XOboXJ2MSae4WOU45Mb7gbYiG
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054631_329906_078A6AD5 
X-CRM114-Status: GOOD (  10.89  )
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

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.55.0


