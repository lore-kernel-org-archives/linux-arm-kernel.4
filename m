Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04EEA606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=10UVBNod;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kh+Da2SM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=; b=10UVBNod8+QtHR
	elbAIoisO2fVGh598ncCYmTtT0Br7tvnAO2pvzzcj58zihC3pYf2wjjUbBCIsRqZo7gDl3Yzs1u/W
	EvlzHmMuz3AHxaOlwf5u5ixhpKpEzbZMAplDORzvnoiNQLimnvXbVTtARhHagA1p4JAYC9Ox1kDxF
	KdKaRC8EZW4ZY6xliFSQgcdcArTHbYMxqubXbTUh/fjIR8ysTfK3bDC0OBxIf3kgVy5sIpwiBJ4Jb
	5tf/7lcwonX0rWCCQnErCcZPSI5Vwk8KMTq8k5hq/qQd3r0SMJ1eaLGZkq/QJ4HP3/CkgIpRYiiSI
	VrXSPdhYKN1vOXP2DeyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1W-0000000FSsd-1gfq;
	Thu, 10 Dec 2026 14:21:30 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1Q-0000000FSk3-2XG9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:26 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso6577585e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912482; x=1797517282; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
        b=kh+Da2SMVwO5znPt0s/0sRPqwTib3j/F9KLkVT5TZn1uS1RPqDUDgbsk2Un/Del7sJ
         IYiQPPGj9ldA/dD96ABh2ipZWYiGOeozb3Nl3UENxp6bGzBjq8u23C/gy0XRLL8klgRf
         mszNCL3Z2cYvpLomYDyudrBkmF1q89QN5zu1Mg31vP0VXiGMG1jyWzzWSjMpWjYgsKCb
         /TnVTuKUB0rP46kRFH+NR6LVqMesG6sMMZY7FNST9dyLBvCW85Nl09o3BDBtFQCAyVWw
         2oE9+HbHrT8A2hREdgCex1lqHjtjr3NWGmWtJ95U/WGKw6p/aYVuunuVJpkJV/3F99sc
         ij4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912482; x=1797517282;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
        b=XqH3QGFjODHF1TGEyV9fV1IOID/htCbXrUkNU7DupmNhfQTCO8+CWj1lX+Uw5R2LTE
         dFTCTLsZzIEnERNOHMpwGPxf5mvK/bXmaWxrLnRTHJYnGs3C20tKf1T1hUAGkMlCeEZG
         JIJ3G5kWWt1QnUIfVsmzau9mDp8vTJPpZZBCH1djlEHGciZ0YiB9ciVosayae3yHDTUS
         eHIUaOzSd3soo+xx6QbR6vIwy81e9IYKzrf/6CkMuPhrIyNzzMtOFvhPSsUmtfkjB87f
         wW0GxUgPSPKa+j1ZmXqEEQn7rPewH+ib36JBTQZoNgmyS6MySWqY2kQEC735pZyrnlmM
         6UfQ==
X-Forwarded-Encrypted: i=1; AL+hErG7J+tgIuwKjq0+gxcPU0iFT/TdeaEBiI/H78iKcEt2lwpQfLWDGn4gqlcV18VpEvMHySDFnbNUXXObh6nL/1ug@lists.infradead.org
X-Gm-Message-State: APuU4Z8/QAc1lVVeoSoWGLGcLR80cdDlrO1V5empN4ocKDLgXjuPY0GX
	/nOrSQphjKCxJPIjhr7e4etjuAnycwpmouAvyC+TOBugMM+RkQFiF0vA
X-Gm-Gg: AZFdTZcvardVlPAr4KAOx4UxLeTzSdUzKlbS/8lbK2vRK1mmUa3WJ0eHCcanpgg28Jg
	mAK56SIocQtydrqAtxYV+CHgdHaUA0GsTEtTuvjy8eE10Ht+8Q6xvufTX0pC3uXuGdZr2qJzNcg
	yp1k9uaKCz8HmlL6LxOnqbWUVOa6O8sjKobGEd35FLeqxEpn+wdGTbXiOwcT7CsifeAO5ywF68o
	TYgei0dBEiiTersZq/JbPoVaiJwxls1B4xN1YFEOR8Be4bA20ILwJJm9UD4sf8j+4GYuCBvjLUK
	7maKKEg2jAybLqI+gxGcKD3IwkeRY1Cc7KVtlxL80v9ZnKNfTZEBW5eQWFC2eJSKS0vrWvXcORj
	j1PpfFuTmPSn1f/+IQCyVXUj9J60VzhMw8uzCNUZyvqqkZWVqM85mnWzFye4hz9+OpS6FvFOImA
	C4wv5rCR8ZOHUICfGXlReNRh77C1OuxXSlF+9dCii0hJXFwL32lomvZM6IWOs7DjDvUUecFXYUj
	HwJtHe/hlgNIpcmFKAnSYC0jFfa7CTtin34cKN5gkEzA3anEQQ57QhtgaXYl++NoUszQOIRAQr7
	io7GsCJ7Q/Ma5npxJdim08g+TEvdb70jKH/sNU3/jj+AIPJxuk0waDGbaVnkIFj5b0fTskO4Ol9
	C
X-Received: by 2002:a05:600c:19c8:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bc0ed2802emr120093225e9.9.1796912482434;
        Thu, 10 Dec 2026 06:21:22 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:21 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:42 +0000
Subject: [PATCH v5 02/10] dt-bindings: arm-smmu: Add Halliday SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-halliday-dts-v5-2-43cdd5b695dd@gmail.com>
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
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1185;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=qI1ANHLFSThX6wk6K4wL5yRvpsI7T5zO0ukUGRlM6/8=;
 b=XD+2EFeW2/yrHC52MI9/zGDhIyPvQ48/Ucj+bpbvy2Yh6nulGkGxN8FTSfgk+0MLUBF5GITIv
 spUZUHs5iGgBlVhLcjh40xoU5qf8iRGDMBYgTMnoGoGt23Nn8ONkzL0
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062124_692452_8D0C1C27 
X-CRM114-Status: UNSURE (   9.33  )
X-CRM114-Notice: Please train this message.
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
2.56.1


