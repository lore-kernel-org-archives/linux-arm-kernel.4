Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFD5606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d3m++u8O;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n0Zj/bOZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=afOpjmp5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=; b=d3m++u8O1JX49h
	jhT9+4oOWVS0l+8idJUEO6r0FOJ8OQVbnRG17vyMrTczeKOyvhu1Yl6nYhTp4u0iZbzSF+lTUIKcy
	G7i06kXuRFeeQEcB0WPvjCxBSO1GVVEJBSsZ11ZM5zSrgM7dmEpJTQPMo8VdaZm6haQIQsOzvuDSD
	ySDBaH8zFneHt2Wn7HJ4GljEc8NzWeV0DVH5j3kV1nfav1NIHlKG7g7XUq+brmHbutJf2KL0czM9H
	zIRaZiNbmMJzxmkkNfHyWfqemCq5ymKWb5RYiyMQ7BXNki7MLP5p+xZJaSI+eLFqCcuRGnOY4pAzA
	ZS/bJ/r1ECR0WLPw0iJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy11-00000003yyb-0mFT;
	Mon, 30 Nov 2026 09:49:43 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy0l-00000003ys5-3LDW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:49:35 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UrOH576004
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:49:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=; b=n0Zj/bOZvkuJ/jx4
	SW6d0SV74DZeBq02EAOxxTab1jkTH+JYof+NXDQAz0HGrUcAZ3+a07F7QFSi9391
	7VIh+Hw10u01yHutCjynAqJW4gDr8nviI5BKI8KsE4KjYZY9rY4SpClkPwzt/ocu
	h9CduUp7r2d7UQraRgrbynWsG8rXADYTvRgR1UEvx94PF1VHqKs6is/901oK9Dci
	30obl2U9UcVpS7+RUc8MLxgxhGJagZWafGj1iV2sLGV7DIh+dbDzDCKKRNz9ued9
	CkOjBdEkKYVX6v0r+/Dw2dxkVvNbFBHx23KRF7cESuqGlq5MxW+VU/CUJAINmLbf
	PNuAXg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgmf7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:49:27 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2d54356fso29629951cf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032166; x=1796636966; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=;
        b=afOpjmp5fs9phzx4oY/YS9tDAWu9U51uIOPSVhkgg+8Xy1muAp4QFn3YTtdvPOsbo9
         BhDKUgrA/Q2HuFbJfVD95vtT6T1qDZ2kYsOidrCQb5IuigLVu8yJWCwPk1abiavjFtct
         lYNJm6bpPYVnsRUCXrYYmv9UPT1BZBQzZ6058L/ukETyUNxHor1uHHdkPtjG2OFQG+M7
         jdCDa2muxG21b/HbSTlySEODR/3m4Bg+jyHAYff9dvij4oL7MUyxjJnHDjvGnq4CJ774
         nNCPQC8sw2OYA/fKm6XSng4YD22cgpZ/iBa+tMg/IAuzQhRy3+A3JTDKgDIiA06KtTP/
         4Otw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032166; x=1796636966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=;
        b=tLH54y0/M2ShOT3GawrHDlMpFuugLzU5LLF5QDQiT1d1VOl+/v5jgreTTlCodGN/Vz
         oD71dHsVmYfwZGAjwqkOR96JOVrpzBddkpbD1/TJeVA5P75fl6rIKuHwBOBfoGjOWXD6
         82ReZxYepr6PcZQ5StfA4jUFifQ3pD+h7q42aPM+o0ijgKl9S5ByQCcXitcVC2jLQ0Mx
         dBAM7baWwpIbhYJkNSZIU8+njoyAn9rguPII0t65E6QncoQr9sOKUFtW25jAGwGBemSQ
         hZFJ/BvYbEfcMDIhZgu4I6M+ZAvNqHrqbmtAW2ozRfM4gQxTXpinngwVMCebcYu0Rs0v
         NBCA==
X-Gm-Message-State: APuU4Z/m52c9bXhXm+tjf3Tab1kobOpTW45tysa6oCLLKqIQqBOfdmJg
	hdQ4uEwuMNeFHFKkGDIHqOdud+jt/zked0GEuRobRG5B0nUsWzuxc6Kp30j2pd4gFQrlJVL3fMI
	LRQWu5XpUKOP9ElPcCMaPd7hNYNfH9w2ab5sdy3gbQtDtrK31Zvs2gjDUb+0zwgp0gOLs36TBAR
	VO2Q==
X-Gm-Gg: AZFdTZfRpgk6bvzyZ5hgy4dGpDGLRkQGhbpohJql1z2/kdHxXXvRjrx19OxH4sVezY1
	x1bOdU1vBcpY85gVuOZiMMHJgSXBAW4CfEZ0CnhI6Mke8+lKwuE4jmaSLmSDRVSIYRQ6+y61TR1
	6qnCJpm8Fw88QRd8qBPtIRkTC4RTRxVR8/nQRb4nsdm//ONB0/9J0VX+c/O6Tn+brQ2uJirNzOI
	iSfGMMcDX+mok31f0+1YhFpuWK5v4lCWgKDE28khzoyDFIgvAucA9rJYbTRG5U1p0MF6PROkURz
	KSUfI/Bi2xaAlXiNs8oe6SdJhGXC6q4v+L3lDQFsdxiLJSc6+zKgndsJRC4/q9BnY96Kx2Dzb85
	Hpkwut2TVrUJovp7R9cxOl2D5j/55mTAK5lbvGqPPpxzMZuqTe7ouUx1qNd6XScaiTut/RTM=
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557166621cf.3.1796032166362;
        Mon, 30 Nov 2026 01:49:26 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557166351cf.3.1796032165907;
        Mon, 30 Nov 2026 01:49:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:25 -0800 (PST)
Message-ID: <5417eda9-e125-47cb-a7e2-df00e696d80e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 06/20] arm64: dts: qcom: talos: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-6-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-6-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXwPvsXMfcb0fw
 OQ6tJmCjepK1476ddqnzWpUoHR3IrBpc9KkfTghEftpmNOxGenq/A21gPoxY/XuXu98jz3yaEwx
 UChbyVHQj/EtEVePm2fLuHoN5cInimwocBFlmifB8sfecKFQZXiI+VD8GxNZeORtlvzYYmpTEGA
 GInLrj6YiOLY4FQbn3o72bAXJaAa7N8ZzVSr0rod6wqwE983z4r8z8jITEiafwbGfIf2mY2mZEI
 uvQqLl4qpA5wq7KW58d6iUq27AT4hc7VpX904qCLDeVg5AcWC1/gOZW0kP0n/Jp5I7t+lusitlX
 nKHpbREJQnxZmhaqBtPEFmDx2rcNeMgGipiDFqgc5gcBJOuFr68cexRJIzkOobsGPFVn+uGHfcM
 pygRlsm7a1OOrTnL04J0dys4PIpsOjn1ZN+r4mE8NxUPa5780Wh+MScabjYBaMPxrbenfPKCmhh
 YMUe9P2V79iiVOFnKyQ==
X-Proofpoint-ORIG-GUID: AJW_9p6tTxCpcRs_W93aI7tutNvO2CS9
X-Proofpoint-GUID: AJW_9p6tTxCpcRs_W93aI7tutNvO2CS9
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d46a7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=llHdCVt3w6ifLJCDUH0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX9weOKKAjhPZg
 0E3/AQZAL7CddCC5/d34UqRIJMD8Lq8C1ebijT9rCynnMMPGAohVGwWOCzUxFvfmS5Z8RFOaKdw
 dyRlZjVipaoOqCX/YVqAIk70FiIaZrM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_014927_861535_484F3961 
X-CRM114-Status: GOOD (  10.70  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Talos platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

