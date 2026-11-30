Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2039C606A680
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EUYh674K;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBdzt7s4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NqPh6rcl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=; b=EUYh674KQ+vu+M
	xWY2Dape5AsKbpjhTVQm9Dzy/bd/8Mv6t3GPgLjv19fWjEamvAkBe7JfFDLmVEnXV+IgYdrib4c4e
	R1hbZ2vRn0zQ7+TvTJ0+fZnMQ4EIMpS0CjaOO40Vb7UBqcYrrdovYO3M78AM1c721keKvMKdGglQ/
	bzlB07Dz8aY9v2hJR9Mk9Us/Lea769fdciNxZWAIloRlnAYUEI0IG+RA8JBYKQ1giUOEUOK7S/GmU
	e2wKzQIgtyrII7yj/l9FXkiTHUgkxYrYnCv8iTbMiEgHECLKsthddmvMlBzIqOyUIoUPRlZedNGuZ
	pIgVkuPUbbUz3frdAEfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy0H-00000003ylW-1FNt;
	Mon, 30 Nov 2026 09:48:57 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy0F-00000003ylB-0UJI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:48:56 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V9rc367245
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:48:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=; b=eBdzt7s4RVTwFTKl
	M6BFTpvpQltbDkGm6nTXYq/c30socBoEIMQInJtYiRhoIggHEsnLvb92vPHwoMEd
	jKCVGchg9ogJs4IKlxBcBLtqVlhcjy6vnT2zUGwqvSFRuWc3zuv1URHSMDF5YPeo
	k7ILuwA94em3FGytueaTmcd7Ov6RoJY+6bD+w0ZY+1BKrbAI6OOAeECf2tTFSDoR
	TbIs/4EJo21fxTa3KZB9mFivILLykFVnDNHyiFFKPT77t/1zeZtSskw9FJjyiHhi
	u9G6nFMV96P7xk3XVrphNiJEGTxX72uKrxvDuTpSvd5FTBbvHGDCZLqq/ToLM9T/
	J43xAg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1sfjn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:48:53 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92108bbec59so12088466d6.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032133; x=1796636933; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=;
        b=NqPh6rclzgWv9+KWFJtbyibIYCpmtadkhGbopZUXDPxUIpT0olAqb2YvyLD2XNEGmn
         bpshu9oGsfek7rKIVRRpyfqpr41AxiK01dbIwjRg6Xf+SDHPBJj/hxM3JOeyX+t3VNqB
         VDv/19W6TiYDizSuCfb1PrgbjXFwOaJg2r4rALS6oX7wd6RsFgCPE0LH5kaNuNWroUq1
         J5oW3FDkHwnUGKQ0c5KI9nq0JVavGiQ+LX+6Re6jHrCj4Gm80izqhe3N7I6gY/GFCjAD
         bWWdUk6t+O6+F134utCtLrWnnNNaFuaHaZBJNQTvmo221GPDV3tHdaWXoRnIgQ39Wb/h
         1J0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032133; x=1796636933;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=;
        b=Yl+fBm295suGixnxcFjbvQlsy8EknxCDP4NmNwTx5pntV4xOow5m1EHgHbPtheCgEn
         LKVAVlc1zXatynWd9qR1Ek+qU2D4a3wYLJcRBBujY2+KJ4zZcFMXUKlRl0iUoZGkDYEw
         qc7j/kcc3jTVLSzIXxLCKqmRs5xyoaaWN+yQKk28KnVV0beo3nrb2bp/M92Q39K88RAd
         3KffhPvG0zK3jcHRGsAQYpfnDhPQ8jn5cTnSuS8mFMF8UUl9NNq6mdV7TMG67KGfRLhA
         XM0EwFeJviBFo5neZJePQQkYNXPcRzi2WI7gRobmZV1rK6IUCzxzG8M/QJsFT1E15SBi
         2BTA==
X-Gm-Message-State: APuU4Z9uGySVui0uwKEybtu8XKzgwQPRMO3U1Jw6jhbpLcfBTCLICuAy
	sYIwb2n7PNXxJCzsVpA09HddKZQy+550IEHTXpUhpR5n4ioYcjCsDt8KILcmnYFOz9Xu9P+MGZA
	HZKsbicjc2J2KxmNZnCiWa1gfXIYZZWW7JpcV1AB36nEE4ABOO9gaxTZCpDMiqtw4hSrGrIYPGW
	LmtA==
X-Gm-Gg: AZFdTZeXWayog6JJnMwvyhTNxgz0Lio9Dt51CfPvce0RI3ay0t5+xkyEo//z0uFY2gY
	iHjNhey/fvxVWo+5ftUsZ0oMJPp1QMi3ggs+FuQa5Bt851n01adVJaEAi/9mgDlUb9qqU5ZgWEq
	mGau+lzXsDN3qWraeEhIgjGS71Vb0AkZt9n92aAWGkbBrFtlQLTYFNFN/8ivWcMVS++uwnbruFH
	QzM5na0T/CqfRvJNbzizvBm3goL6Yqj1cq8TVFHPTZgDLUd77pu3JcUkreJGo1i/n/mdO2sZb3k
	kxzN+wpNl0a56y2BwxzwRmilvP5kFg6VdCdCdLRKBQNyTSjN7XTUSlYCx6QooMF1IGTcktVFeP1
	KcjV5dOs2ywRn8KXcPgnhmGxBOBKA51x5W2JvMzzTNvTg6GEUaEVT4U18OxMAHP10d+GqTkI=
X-Received: by 2002:a05:6214:8616:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-92134aefa33mr804123916d6.4.1796032132732;
        Mon, 30 Nov 2026 01:48:52 -0800 (PST)
X-Received: by 2002:a05:6214:8616:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-92134aefa33mr804123576d6.4.1796032132262;
        Mon, 30 Nov 2026 01:48:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aebe94fsm1119143466b.49.2026.11.30.01.48.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:48:51 -0800 (PST)
Message-ID: <999caa14-5fda-445a-8957-333f89985c86@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:48:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 03/20] arm64: dts: qcom: kodiak: Add GEM_NOC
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
        linux-arm-msm@vger.kernel.org, Val Packett <val@packett.cool>
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-3-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-3-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d4685 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=T-IcixKpUlyPSrJjbT0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: o_6XyLVZbBFPv7pGDaFI6INV8MlqY7Ot
X-Proofpoint-GUID: o_6XyLVZbBFPv7pGDaFI6INV8MlqY7Ot
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX8qp4D/tdqzBO
 IynlgZprSQKZvViNnxua3gnKD5baxwl3mB4IiFvUPPTXSJeyWQ0TJcB2xCVJA+8WG1kwiVSqegV
 JzFH31VBoOSD2CDix0GcAYmaKqKYZ1Iw9iUMfKExtSUp+z1J48u/IA5cUjfoXShzlHgLf18VXvH
 1oiPEm6ccHIUhwJV3wBE2W0snBnaV3v6pFTAtlAZ55rGYDTN8GLVDXM7OekYUvM5qOjb9K/VfIf
 nXJPnNR0h8Ymx310vKyTIFwpLbo1jfToEZ2X9v9jB2ePNHg7u9nAOfDkUzLZM4enaPPKTnYH32t
 /ChlSDecsOjmRXTjYC9SCnxMUtnftMp6hpuA/ApKjhhX8oHeEOtbiC2+PVb8GuNN6n7Cg0wJlRK
 rOiDJLMnLbvc4Ak0FDTGGzm7/h6psRq86kv5R8ltblOCZO0q8FVsb1sHI5YWjBrIGLuDmP9LdBF
 VV0sn+fdncK/qWVkqgw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX5bq3gxGxGLCP
 875gYvy29RBkIc4cVI8JawWBosJMnt8AcZmVNoiCaU1OBCCtr+bMLbBDifdrWzN3TCIwr+DSQ9V
 ZiqS3q1kK/hBnG99iqDNmq/H/957GyM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_014855_297363_7A9C3787 
X-CRM114-Status: GOOD (  10.48  )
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
> On Kodiak platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> Tested-by: Val Packett <val@packett.cool> # sm7325-motorola-dubai
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

