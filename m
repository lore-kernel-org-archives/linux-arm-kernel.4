Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB04606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RTZStkrH;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MP7MInUg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JiSoK025
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=; b=RTZStkrH2TDHZF
	cs1zdOdQ+/LS+Wv6i4rPyaycxIC3sSNQfjYDPLT1bAgy2htlGESSL9KkyfQQRpJrNo50HCvU4y4eT
	WOZuCeAXmZv0ZjVcHjCLlvJHleHzBkBOySi2QXOteZ01s8Qvyxo/uczW812S5oj3jsSeV6/UTKcTf
	QBI3bB1SZmmnPzGiMs7aW9vcOSICv0hMfJbStcoE0ANGhuu8ynnri977BW5KxAgeL1drgT2bpHSuM
	yYSaPRZEemshaolz71x4rhqTf9W5GpR3atvy+/XXJWC51N7ScbB9YcKwnezJB5FiMlBQZgLGAwoVM
	IVmGS96v1TZeOyP0kWgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPs8-00000008aZu-0aMU;
	Tue, 01 Dec 2026 15:34:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPrs-00000008aOj-2x8a
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:34:22 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F78LA2749451
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:34:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=; b=MP7MInUgOwrYCV9T
	Dg8lmohkDBndHalJu/arsVHDMDEhH7rAbS5oxtiUisOdv8ElsbHk3xLbnEti6mmj
	8fTu1Y49EhsrxCtM9yoSdzvcszyiVQ3RfYg42VDsGk5qNVpJ59SYTpYdhb7R0SjO
	p20La4u+dNVBkkHoHJNtBCI8XKEuRBtX+3Oh2QLkR2jWRif6SkK6hGl+Ar6kMIKV
	g85KYdnmSorXJ0SBh6f/gdg2xVu/Nx0Rhjh+IGbTeYjsCc6yWuPWyp5y7npEv1G1
	qwKVPInLicbP3JpCwN0+fbK8CQOv24JDHWOdWUemGqxCazAz2rL7QsG+e2PTJMwz
	4gmFYA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33exa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:34:07 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c78aa0dbso14570270eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139247; x=1796744047; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=;
        b=JiSoK0252ZcaRNqzUMBtYHGWE93ua7xH5yIOhBuFFuE9C9R8ZSC5y7/jCCwFR3NeLO
         1/q6wXyWh5HjJCpg4yHOzEI+C50d26OPj5lN1zCWMnmiZy2dhDQRqU16md0UKdxJshN0
         nApz7uPel5NW1NxabQsHXgpNl0ije6UT13Ad0IxdCmclC77XpQXDKjtsCIZNRI3HRskT
         NmwsbZAnLqAhCucOnDPW9a7qMtsy+1mDSmSC8NUmtgNzUajeT4p379MeN7s4YDs/CG36
         ZL9nka5PDU9VpO+tzZaGQYFf+NQ0rXcEjQpx3STrKHO+mmSKNIsfa40/RTA4nRv5kh3A
         BrnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139247; x=1796744047;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=;
        b=NujzYcFYzlKIYJc5DB00BgDMJql0ht3yVsx4UCEa56CO2KdnEIczwSYcx6PmBrvfHv
         NObCa3fy5jJl+dNsfRaQ646FjXKGsf2bdCyaTP8EL4PZvG0JLkYesiRJzxqabFuEdOSm
         k9fNu+DBRbK/I+9LjPQvEKZoWSziB/VNu5UVF5xOPp0N8mD0yZPb+XlpluG9a4d3m6V+
         5+FnGpEcqqr225egMdP3Op1x3jgA+DFJOfe3L39aHJqqXS0E6q7poOKolq5fGwCLrubU
         5bFrDDwao1p9lyQRB/3qMrgFS4zmWtNXv6QbM2KN5r3RtdHECMCTdyAm2up/17Dd0jnh
         hvlA==
X-Gm-Message-State: APuU4Z/TYOZ6o9a/558FAV7Kysy61Mmb+QEvO9Mmhh+XIaVsXrgbi8xV
	sVw9Lce1rT933bz88+5Ty6hIyfjLWW3rB9HRr3tfgyxYPV7KpAHbuUNIutCiu6ME50rbCzv4je6
	OOMBppKn4qvLwfh5O5E/95th1riq5R0D+nHfNt1xI0XfOUCLGjWwDJlPEmUfEO8tmgyEiuQT+Bv
	6YEw==
X-Gm-Gg: AZFdTZev0mb1rNtPkqaLfrPmnyULzwjUbzn1FvFIiMysgHKmZNQhMI9AzFGeMoSA9zZ
	hSbf4Yg7t4iKgMfZ7e017uCeFgDoQEI6j4OsPNxvcxrCAAeQdzDBc+8Xx3ghLa5lTlIc5b8HTER
	p/UPCnYvmgjOGbu+wGkO3FubP2PQPWBJ+9gjWb6IJl0hF+x4b8lmlOusjHQbl6Yw9yuE0YzhSZQ
	RUR567q/8MdP8lMbFt2TYJq1FL0sORfDt9e2S/uZowbRDkZ7+efJ6QqwC7XX1dAyaBfl6sHE/9z
	aXRQa1aK/5XYXSSwq/E7Z7sAv3LECAL0FRjZ7/DOqOC55ym+ddGA1lfvY9BjAAk8otN/KWG8yRw
	wP6P48AZTB7IyN9LHGAGh7q+5n5LCRsGxwYUdxgq9EdcNRPi6cAazv/8pMMRMucWFFcF84xSRoN
	RiBViQ
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr34625079eec.24.1796139246259;
        Tue, 01 Dec 2026 07:34:06 -0800 (PST)
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr34625037eec.24.1796139245559;
        Tue, 01 Dec 2026 07:34:05 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:05 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:49 +0530
Subject: [PATCH v5 19/21] arm64: dts: qcom: hawi: Add GEM_NOC interconnect
 for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-19-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1170;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=+3q0zpQCX0OCulygMnCjiAmA03HVgSonjDLXCxw0iOk=;
 b=OUk+XyYE0tJoiSoHcunPqH+2ZlWhZOWAYUABKjIUJKZWT+9uSX+K0bDpJKoMbBMQu3bbNjv5k
 VVtF+uItymUDO68KtCQeWLdVVT6qYxDJeMwWGPkscGZzXKUJQU1t9qa
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: W_gaIlDXKqU81j5RV5ZncnTK8ObGYUG6
X-Proofpoint-GUID: W_gaIlDXKqU81j5RV5ZncnTK8ObGYUG6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0PtzEjWCWl36
 y9ms4FoAUjgcyqB6wa6TVQbIDWOohZPDHDeyHOA6vy2xzx9Vs+QSSVNbA1RU6DT2RKMdP+wBd5T
 8ZrU/DhBk3VQhXfYwFiKOpHKF4nr2wmcnQeIK0Zi/Ka6SWI6JwencYA0IKmp/7BZhNy15E24IAl
 hbmCxkFyliiv41ZxuYc1sMWfEiX2hlqZ3Mi1y407urEOnthgJTuXb93k09YLBFwLKMsE8Mx3Pw+
 ChWIILK2bZGwb8ajCshGviSL1Qb+AsPkvk3rgY2oL/Br6dWW+h7uk0Oi0fr3w4Pg0gIiTqrVb30
 LjFySdhjR1rGvSyWMiBwkIml7U6ZujPmPctkxLlVUSLpJMQ/S4/HGlI2uRdcTU6IEiKSEZ6x8fr
 PoGs7isMld/kvNbaLH1ghis7xUwpqeXohvWXuzmZd6ZNkybztwC5MX35WO68C9PDMAqG1rimeH/
 g1NnENncq6n9NX0qcWQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX6Xr2A6BREbHP
 c8lmQa0YMKiq6lBoSr2QnXN7awew0zntufzruXHmjA5d9R5t9umJ7+xlJXEqkZxtK3mV2+UwfZc
 AkVQTHwpx1tjg8nc4gapMvoeIhQPmuE=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ee8ef cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=-u0lSa1b7RXV9CCC13MA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_073408_958649_17E7A0DF 
X-CRM114-Status: GOOD (  13.11  )
X-Spam-Score: -2.8 (--)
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

On Hawi the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..bb60ed9384c6 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -3685,6 +3685,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		remoteproc_mpss: remoteproc@4000000 {

-- 
2.34.1


