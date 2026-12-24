Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367AF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 17:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SLjV4MUV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6YLTSFS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=; b=SLjV4MUVWRPmoF
	Fyhpfg+7HohesCDatrrLTzlE5pEAwEPrBpT1rbGTNFeXqLSmP8WxZDO3H0NvxMi9pPG1VNjbbShJF
	rQVj8iKFFvuJq6uDrg76w34RqzvT7IpIcKIGftEqhVWoV9w+8y0vK039ztjLkkVmK+2xB72npeXcj
	hV+gLLS6fL62IMbl3D7AP4CDqgTVnYcBzD2xM3flMVEYB7OY8smiwo9u9FLLKtFLCm1TfdYRB2lyU
	xd5a3JOJGzwAXY3UxI9LYTYXBUVsjcZrD3uVUAw3KJCmr78XLT6ufTY/VQJpR5MFp5RAamFWrYvhN
	ZvHi8CLKDEXL31bxrIeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmlw-0000000FZQR-0kuT;
	Thu, 24 Dec 2026 17:38:36 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmlr-0000000FZOf-16ls
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 17:38:32 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1cd844d8719so681969c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 09:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133911; x=1798738711; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=;
        b=c6YLTSFSgwF+598WgCC4N03GFJSxFksi9lhf+CfjKOeKNN88HRb7ozkN+3aCLyqzOd
         3RqTHSwhdGp7Eh/vNhH+R3xq8x6Y8uFC3GNKugEA7wXSO3bCchazhVRguISMNKtlA8XC
         LsK3jkrDC768o3YwdlfAwKVp6iXlCIT1iDiJfKkNCrCcJCm7RWwM58qNiPJeBTe70Urf
         KQVo48iqUIV1dsONjMGDzgOyZxVGvrcl/Iuaq54J7hYlTYsGxa5VRtx7zLMZv4AThbWE
         XT33R8abzYSzs8YyLBYwPffvPI4AQL7PoROX4SgG2E91B3BADtxvANvRYO0mHrpIrSiw
         nU6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133911; x=1798738711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=;
        b=qRdVpT8wlj/AXi8tKyZAncA8LM4c0ON6QMA7pfXn20+kTDwwiof+owfsG4Sfxxukfg
         IM2rcn0L4TM2SwtQczL8bSd7vJ1ze9mB8Ymi1b+CXRoVm+RSb+Ab4jlCnumsVltjZW8h
         tMkjZ0gcXcb6Lwmyn0zgLTZa+rtd3/GvwEM4a2uKOoq8zLhNmEPnG6XWOyE3d2WG0Nmt
         wZiwBYkTrACCOkbcYEr+HDVHMSHvh70CAyIy7pPEFCvpQAP3tcznyBbuOf3GZw0CSfEi
         YDs619I/RCUHoJ03KhyNPb9mI506ZiVRtq+1HbKiOrZfsCaCE1+nDEVOewYorHen3iDc
         jAVA==
X-Forwarded-Encrypted: i=1; AL+hErECybPsfhMhmqvMagEbIvlrD3pLCej4UYv5diXeR+aTwItV/ivnATGdSicVE87r/JH7+AOs4hVOCC82Vc/3fsbk@lists.infradead.org
X-Gm-Message-State: AB4q+uHUacYEvhC/jtgbmX6UEGA1VZey78X/I1dNA5b8ZWRgP9osGLBT
	wonJvDKbnd56VapoJIQPFtVNDv1hzi2SUuDKYv0zoCLDDqh+JyOVvsBt
X-Gm-Gg: AZFdTZd6UzGB1dsZskWlml064G3aEq83nzRWdBph3YK37xg853WV3gNZwuLHCHcav2q
	rw7zVy9/JMJo0f3D0cHZjlZcchOCYy52tPkxZPCZqFOBwoqo7HlJX7+lIXrIil4f2x2I7PPIGEz
	8r5TFbOv9um3DUj5feg3CY1Oa2cU1Dt+LMC9hnbasKNiEJBHay5B0fCYQ+1B17zUFbkHwQc/EO0
	PVX0UC3ugYB6dt4uheifJhx4tbbFiB1bnYjF4Ig9CoaxYVM6si88XyEIpRph9Y5KlyQj80+21HC
	I16hg+OjAy0RaoqrG8qnNdpsRO4t1f/7m5HW/W2D5JrGPH5tvb5nZ+z6LZODm9Wut2TtrcphX0x
	a1BpVFAENJrmuomwmf+7iLuBt0x3PvoLNcZJkxSWz842XtyRbf+7qEtc/LuEYObHXVaXxsOdubJ
	S3OhzXI7uKDNZC0sUyJnJudqW68Yz4ONyw9Pz0l6bgXPfSJmKmVaWYWK4DvmJgMhm8+wjNwAUIB
	7RMpZIFSPOBlSATM2Voas/TAki0yKS9jWrqtel0cyPY5xBn9WCTPLU9xO4zj/QJtwZRabqmSn2N
	98KC5CWLU3xhmRG5eN26l1AqB9AAlcTFJ+EA0PnoWuJyC7YRvbagDZ7w573u
X-Received: by 2002:a05:7022:b197:20b0:1b7:7a81:7a22 with SMTP id a92af1059eb24-1c9b2109fc9mr8253473c88.2.1798133910615;
        Thu, 24 Dec 2026 09:38:30 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:30 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:58 -0300
Subject: [PATCH 3/4] iommu/arm-smmu-qcom: Vote for the interconnect path of
 SMMU-v2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-3-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=1546;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=TbWCSZNHWV10pDJB9P79nSFBkd0nWySjKlWDagQ/+d0=;
 b=+rRJdOdEn9BAcjgWG8mUVKVzPEJ8bnwj36M27TDQ22x2UNTfacAP8j6lJ99dfLPuNfXw2Qi/B
 8tsgaoWzqO/Cer8WI5xTwt3rL7OokZfcO6aCZI663PqgrUbZr9Ak+e7
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_093831_317207_EE80BBB3 
X-CRM114-Status: GOOD (  11.47  )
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

The MMSS SMMU of SDM630 needs the multimedia NoC's bus clock, which the
interconnect driver manages. With no vote on that NoC, a Motorola Moto X4
(SDM630) hangs in system resume when the SMMU's clocks are enabled again.

Get the optional path of a Qualcomm SMMU-v2. Except on the Adreno SMMU,
vote on it before the clocks are enabled on resume, and drop the vote on
suspend. An SMMU with no path in its node is unaffected.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 106dfd4032c8..63bdaec4235a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -687,6 +687,8 @@ static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 	.def_domain_type = qcom_smmu_def_domain_type,
 	.write_s2cr = qcom_smmu_write_s2cr,
 	.tlb_sync = qcom_smmu_tlb_sync,
+	.runtime_resume = qcom_smmu_icc_runtime_resume,
+	.runtime_suspend = qcom_smmu_icc_runtime_suspend,
 };
 
 static const struct arm_smmu_impl qcom_smmu_500_impl = {
@@ -805,6 +807,7 @@ static const struct qcom_smmu_match_data msm8996_smmu_data = {
 static const struct qcom_smmu_match_data qcom_smmu_v2_data = {
 	.impl = &qcom_smmu_v2_impl,
 	.adreno_impl = &qcom_adreno_smmu_v2_impl,
+	.icc_init = qcom_smmu_icc_init,
 };
 
 static const struct qcom_smmu_match_data sdm845_smmu_500_data = {

-- 
2.56.1


