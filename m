Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE48606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cDptHUTd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=nlSMgm16;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JzGBAQt+;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iD2+pIRo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=; b=cDptHUTd7p10NP
	ezrN3HW/WRNgoham0hXJk8TYZQ+uiYjLEPts/qTYQwzK8vHjeUpS0ydtmgUMzqeJS2bCaQaig9gRo
	NchXjR2r3S1IZreeaxqyEeFXz9WIZeZgoLeAZxkXntFDvU8FhoJb6nivqhH184+VE3+hZXtsuFyth
	OodUXccZkw03wONojDg6LOQdbOdGjgc+YPIxzYR8G6nxHYOYY2s/LxSQN5vQOjz6D/Ez+lWnpJTjl
	EWRsDC/8lLRGpBGH1emaZpAXP6GQ9a/fjD6gEgh0iyJdkgP+1QLZqiBQUZU15HtyHbRMUcI/BPUcN
	RQ+Gg66hFM3l/FZ1A5ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPrU-00000008a76-1Gew;
	Tue, 01 Dec 2026 15:33:44 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPrT-00000008a5s-3gIx
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 15:33:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=; b=nlSMgm16cKCKakQb5OaWF0XRWJ
	uC+jx8XnpldpCwXrQ3eLRoJsnYjyLBd7PyO5taOT3ho6SrUaVdysjtAwY8LS2LmXmZyxi+hILEGEK
	mIxB8/gKzod3CHXjgYVPnuBP5GyR9fFhLOC2Wam/O+9Bm49QeA9HMqCKgjDUjKD8Nje7r6peRM5gJ
	1ju1eAAGht4oRXxv7al/ShP/4RBozxa3BZSPJwky4m7abz0jUbRp43dT3EuLMH8AD8KJpoZ35wnbb
	PhPf0DOjkWu19YWUPJz+kRchvV6uIS9/f379YAKUUrCCo/LTb4HnjAo3FRmnJx0q+051eRxLN1J/9
	6dkbmJkA==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPrN-0000000BBtE-0yNf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:33:42 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6pJd1079491
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:33:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=; b=JzGBAQt+lVFEUzQm
	IocVMNow5W3u+uqFt/KXi9jsRRN2Kw6hRxboZilSoiK+hbEafcu6zqmfU3nzvGei
	M/lFs/ybYG0ILvyaHKY3JOXKpw0lfj+P1wHJ98vhbT3r9Fy1XNWK5S2UCQaFkHlo
	8gsuywozVd+dl5ixxa4bv+bj59sW+spX/j0I670tG1hM+u/sIGJmrnKP8X8KjNnh
	Vk3NPbw2+Gil4LlH3SxZYUmCykUiVLNVZs+tJLB7pjdtssYGxIWQ+wPicybRvR5e
	dwh08q3g0nxbkOWV8C11tMKv3Bo/3dXxx849F8VE/3Idd51HIoH4/DnSNM0gTu5r
	l5MLNQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2gwm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:33:34 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so11284187eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139214; x=1796744014; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=;
        b=iD2+pIRoAQWYPHx346as2qF7Y7w7SUv51cHloxovEOxtsKIkrxolVzjnGlsgBMW1SD
         pPgSYBk1l/GoeMq10dM6ctvJsd8YfseRCFfZT30B7vTQIjoBo+v8c7DxtuL2HWfWR228
         YUoRTSKtb8oDAsH88oo2h4AbUg2q1Wff/s/klllBMMYfXjsbOIFvxoOAHA9LVfepkfzi
         yErGOtPjFNNLgt9CMT/o199XGuLBnbvkV0AUj7NvK3YD1JHtSdAxMUlFn7aXItDB2lyH
         syNGBL4HK8B4JRRb3AopCt0THxQZR3yUjf0lDqVGNpkituQuKkqxxR32CuHMEuJxYOaP
         1tTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139214; x=1796744014;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=;
        b=NmcTqqL56yf3/Lu0ej2fOCk3QuJMXZ1pSaoV2fkbTy5sCToUHusu+3FsBqH97eI2Yw
         VZWWN5gZ6LJsF9nx2Pwzvx36Z88M9lVQdFoncvgLG3tt7xODxSQS9+P0d1fzTM0Gai9Q
         hraklozmVeQRp6lUjzYm87pchXt3OL/tmbZ7TvcV+Tq59UY+vQZqMhUzGcUwZ5T6kKtL
         dSWqkGRB3YLlrB39qlAukTJSexc8NRto0MD5ID/OeLtDW3dtrSRdnbQb0vw7/eshBlrc
         QIgtH/IyRCAj5PbUKPjGNOeB+oBOd3hs9/s7f7dPU1xU58VPYCssAbFAp/m8zTpobx/x
         oo+Q==
X-Gm-Message-State: APuU4Z9+s22lQLD0ePLopzfm9AgJF90hjF4/XXIzerQ0HFu4HWizDdwP
	9WmLxbB1uPNt6+OdOInY3zIfTEPIzRsc014Gb34kF7eV5KIJPqNfS6shyx1rKbCs1lIBLgoy5LZ
	VxEF3l0bQ8vuwr3vtKJ+EEGIpyZRuKsgiYU5tRYV+uZ7u0psoNulAxTfSAW0kFk9zOEzULHdtb8
	UKuQ==
X-Gm-Gg: AZFdTZfxOfHxynLzUAjs/fWyHP4I5EcuN4N0EdpDVlYZcKVhPi9S7SOMhxm7pBuhZn7
	lrXmGbI7Nn6Be2VqAn1MB7OZS4nLU2btNU7cgJ65muU/x+uaYlmscaoN+gJ+DX2LmIQPO8DZBJG
	rjP5VlnzWDWOCsxfjwaFf4eK+SZYCG0SPAZd+Tdyg25mCmFDFJo2RdW0CHIRartsuS1l1SwVh/x
	D6niwviYUYOToGU8Wx0NUH4kb/Zuo4P0jb23VXo7ap1RAZs1b2wHZE4TV7GhJfKYb2HFnuceFzk
	sikJXq8vQ/e4Vc5/XvjCfKkpsduV9iBzusSt+jaeUGeEnj9ou0rIQYHOM0mCoymSN1xJYRuMYyj
	XlUcdNCEFpSKZpG8Q/ZneTZsXV7iY3FQxQQS+0RZk1tUk7yQF5h8S8l4WIdKpZ+NdDEXaAxV0zO
	gDynvm
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr52176275eec.5.1796139213840;
        Tue, 01 Dec 2026 07:33:33 -0800 (PST)
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr52176208eec.5.1796139213095;
        Tue, 01 Dec 2026 07:33:33 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:32 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:44 +0530
Subject: [PATCH v5 14/21] arm64: dts: qcom: sm8650: Add GEM_NOC
 interconnect for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-14-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1152;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=sdwPxWmUJeooZGoKjgEuXb+B6GU9FTvyWXYbHS7tH60=;
 b=rqGyDVin80T2xulMuOAKbPyniG19D5NmK7ZO6s/w2Mqum2GMrJl2NdYvdKXzUorApbZa6itVA
 sP2ynNdHDbhDZvbmKPI8SaIHk1J0SftkCDd7fHOUcjTJdHpjAQ17Pjk
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: zpDBshwd4A-THBaPN_ApOKeI5O0TMj3n
X-Proofpoint-GUID: zpDBshwd4A-THBaPN_ApOKeI5O0TMj3n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX259HjMV+MBYp
 MG/TpLG7yMQjf3ta+SJCl/G/bfL0nBAkAf6ecJfBpt2NRzWww/84MNP1sO7IdoDipUt+xuCLdwT
 CpYNQNLG59PIKOFM4opjKGjrpDIbYHs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0IDDiUuAo9Fq
 xO3MBu79+3z70n6PghU4TPzhzep7AORO/Vkiaf1QAIiwHL/zMqe7DKIXVbEm/4sARiO3LklEuw0
 meSfpnl5DGztEMMtwB4wgU5aGLvbiu4LIz3Xab6Zc+q+EMHAwgrv31P6h/xAyHERfbhVVgKTmZu
 9xt+pnOvJ/klQMJdydEGdvaXZGbiWwi5hWM4pQIDV/OUvdu+HEW8lfh8WKjc5cj+6TBCeFDqDBT
 G9ZNZBItzRWFOhoMaSuR/jNge6GS7OrR93CCJcZjUHhsO/+1uI/Pr8c3jWT3zZjuG9hX8xVWGR+
 MK02zRmq4UdW4Sv7Oc81yy8+CqKMgEx4uPLAyKAtcgae+53qcTdQ9lykl41Xt+U0Tsy5oW4N8M6
 ih9tNa+stq+Qw2yco9xENDXD3PTbVfHq3u4FLbcjqpzhQtZn3Q70iOcrPzrxPVruL1+Id8mBOCX
 pOa/ueaa50G6LlzzEXw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ee8ce cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=LWIT_UWqXYlThNCXQxwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_153337_650665_8C34CADD 
X-CRM114-Status: GOOD (  13.87  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SM8650 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index 5a030f9646c8..ecd051ecd680 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -4413,6 +4413,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipa: ipa@3f40000 {

-- 
2.34.1


