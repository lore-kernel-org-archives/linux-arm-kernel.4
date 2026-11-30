Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C07606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YkcAmIJA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yxr5tuDW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=; b=YkcAmIJADDD/cm
	5v5fwEJqvGk00KlhK1D6ViO/0URX1UrgamA6mocZGPLGHMhNk1yOY2IiujniR95X6Vrr0JsB2lJMw
	5sRJZPk5JVyR4URMP+fSSIu1XcryrBaf5voCEx1jK/fiZd9SnWffkWqn0PX0Tc0V03ijqRv3F7+j/
	ZLyyCYK2JJ4bLGa6qyRb3OFzJYz0f3lcg9iDsgpF2yKOF7MP0KZxa59W8fE5ZlrfetODJToHlwbT0
	30mnygSP4T3olZAeIncXh6+DcKOoPg7L78HaiOt5fCoIafUVHrtvJ4K/QEDXuvCjO3nEMGloccepb
	xzgcGblV8K+S0tiaSvWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1ir-00000004lvr-0inq;
	Mon, 30 Nov 2026 13:47:13 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iR-00000004leI-0pns
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:46:49 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-492f0a1b685so7578599f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 05:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046405; x=1796651205; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
        b=yxr5tuDWp8vox4hQMQYackwxf4OdShCl4aKVuqoso5UmFw95Jhd5eW93ojAnnzvc+9
         4IVt8xgTUBEQcF+tUA4/wdqSgB7FXWNLPdMzjyDfkgBQBMPhk52Q9z6kegLuU3OPhkjH
         WRJs3M7hhKz+NMo0c5OT+2qgtjZEi8wKyBPfJ1RZXLJkUp9nf9ZkaVXEw199McjYSXi4
         tfUY7BA+ecTZzJrfyIIrSadv2gaiLjH5MCex+0z3vjy45xCZ8rjFqgqlAiN4AtjEtGcc
         4RyO4M7VLglvmGfTnemW4JmnySmUsewkYXBvulT+63PVVym49HghU7io9SnBoVaQp1rF
         h2hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046405; x=1796651205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
        b=J27XA/PV1QGzSK9J9bmex92Afg4LUU1pkIWgjMqzD59vx6pPYialSx6QIMVZJMl6Jh
         t0szMtK80b5Qy33MJuNR7P7XtEQDPaTxD5dQM+FQlIptvUng5oirmlh6PhCHWzIuerGY
         JJFkUW9hJMP+CsV0EJCwOfwe7NTKQdx9e2fSVgDUlkm5zglRXwHpES845j33fm7gCRlc
         kK+0DN93mtQm1QDzGSyAmGQlAqC5O64jFHlJQXZbvCId6uT0w/chvh8QH+EcLWq53AFx
         G+b66dTcHXYzMIx4awSANccurOf1ihQFZ3RtWEm32X9S4rUpDaaYYNewsaOMuXerQQRW
         zgqw==
X-Forwarded-Encrypted: i=1; AL+hErFXF16q5RTwbWVPLDHYUJxkPMyLTw4NdHY0feSDNoSd7mf2HzVcxaeF7jxjJfrpfZl3sTfQ5Cu20dPwfpTkIsyo@lists.infradead.org
X-Gm-Message-State: APuU4Z+SDoiBrLbB3lYnwjiR/Sq/iAZIdAroLiVTdAJzrFqQTx4E5akf
	1++sfE71XWeKS5vka7TrsYo0HsDpxS/uWBoZilTeq8Qzpq7PIrhfostO
X-Gm-Gg: AZFdTZc7Ch6C3XyAbEfKWpC0Lz5T9pxZcZbScr7rKtIoXu+IBNKUOoNFiEk++Lyji0l
	YspMo0MsFlIxLJSMXDi8XbfQd3p7w4jstaxPffZXMIqNxfvUOCxMm0pp33R/fSY276XtgBavCmp
	aeMfL0gFV8YYWlkvfy9Gy6EIACJ/RarT1BLbLMf3wV+oLwJ96PMSMOdo37V5iGxqSkSFy24Ov8x
	LgfqWkiN9BdgcmcC+oH1xFRu1UJcujC/hYVp2rYsBtwrf6xUaszxSbDXpVwEkIIZGroIPOZGGVZ
	nkqPe8fhq7zH4emF32cpcGyfPfmcCXf12qYgCRDNv+GttISQjC/Aw1uPOU0Rm0ESLPpSUhOcXD5
	vI87/XAzD6gODeouYib3+IFd4n1Y4M85XJq4aSXGbh9K5MDKwO7MpvMN8d0aZ8lhs8H3o9E4BNf
	PhwUns+sLmZnwSMUag298oursySYjO2TBAf6Pq1cdDYuMnPxZ4cuUd/JiAXTKrh76GeP7VNgTjT
	5VmrVerTYmfvm5cfhCQEzTmRzGwGmk6bOY1zaAfpShe+L3gtu+/iq39x88dLz0cCfEfo225Uw6E
	WjaH6nNT6vv5B53Tjgh+5Fr3ib/OMQCHlDjZgQ==
X-Received: by 2002:a05:600c:46c4:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bb888106damr690779085e9.20.1796046405488;
        Mon, 30 Nov 2026 05:46:45 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:44 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:19 +0000
Subject: [PATCH v4 05/12] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
 Halliday
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-halliday-dts-v4-5-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=LnBBJKb9fDjzFgKcPxLWG+G1ECrWNheGC13yLk2PP7U=;
 b=c6tUuELqcxoOegptaENauhi8EkPTQw59VHmF2UXlGQ5nr8g3xZFJZd4li8Vxmq/VjhOAL66CR
 MdchfyHGduACh+Pa83YitVwInYpaLuYqAqAQef1ZD3OCkrA7GRsbgSh
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054647_275962_BA825B4A 
X-CRM114-Status: GOOD (  11.39  )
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

Document the QMP UFS PHY on the Qualcomm Halliday SoC, which is
compatible with the SM8450 one.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..a42bba9b550d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,qcs615-qmp-ufs-phy
           - const: qcom,sm6115-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,halliday-qmp-ufs-phy
+          - const: qcom,sm8450-qmp-ufs-phy
       - items:
           - enum:
               - qcom,x1e80100-qmp-ufs-phy

-- 
2.55.0


