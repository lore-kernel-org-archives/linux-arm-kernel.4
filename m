Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFF2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 03:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kwhemc5e;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eyF1ze6t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YS7+3TBs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=; b=Kwhemc5egeLgb9
	xVBul95W9vP17exrT2z2NwWf2QglCX0NKZr245bKpPtTcjNle1WzsVUbwBFz3KTbPKdYky0DY3oIO
	rNzJzsIIxFhQTmtxwJdlKZtDOSduHmWK850vDf7ViKjB37QmpUbduHH9iidI3ge5J3/+n8cVQFd3f
	JEbmD8kpWByBLppTSKIWnUtWYzWt/lDNiNlK/qfaHhjFJuXemWLmraygKoz6DpUzchrCKWlcI44yP
	w3ZrEyCeDmgN+qQY73fx3v/4cKqNJI5G84DlXVCJHk3RficMayuYLtciLG+hhzqlVhtHdfcolCRl9
	MP0hD6yMDCXNWOsf2YxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikLx-00000004zav-03wD;
	Wed, 30 Dec 2026 03:27:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikLu-00000004zaH-05ak
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 03:27:51 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbZfE403477
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 03:27:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=; b=eyF1ze6t3AznGipx
	3YPOR+y8aLjgkOAdEbwc9adAxKlPQnPxNjZvJPv5MgjfzQyVZGEcg941D6ENdGln
	n+xwG5UNXG9i6eEwjF3WgM6Qb8bdJsdXzil/enwhhAVhDvkJHX8Ucrs+zotha9JJ
	en0T2DxPg1GnD4bJqHiY6SL7eWnDXestcK4ZFD1U4VVGR94brk8FfXThvBsITwoN
	ncsXV0BCsuDJhz1MHXfRtxQNZCQWl9jW/gbZMTSo9FIh2vLUdJCtAODhRPAkmbKh
	xHY2EaReLt1nO2Hyn3VWyC77x6L8bGRr4UFAqEahSoWalOfDf6R6D0WtOafFY+th
	JB2jOQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm15mv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 03:27:48 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce46c12f1b5so3818040a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 19:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798601267; x=1799206067; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=;
        b=YS7+3TBsVhk0Tcwz5F0w9jNqfV8j9BxXkvjbsfWzz8D8TH5X3Hu5YIPrwooDHuVAIZ
         lF3JRWAAko/3FVQ5QrRds8PKdMcp+Ix59D0vYNwAhI0AyJSAVAss2U2dOz6+Q7O82uga
         HPEcfTSVvEu9FpEcGb2C5DdoX6ZoJGfFDR9KmSJEqMbk7xdwNTc48XFqoSciwozCr3yX
         qkyHtH+K7xXr1y4TrwWHFmjgDoaTAHTdnMjlrHkMJM4BS9dmX/ifd4LCEyVfdEQnvz3X
         dHvaEXGMvi0/xf5kA5gWOHxCgjEvGVSAxm+CVJxdTMGM7uU565GGfbFhVNpFdqgBhHU2
         AAJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601267; x=1799206067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=;
        b=S382peoO+8Vs1N3ABYiGZwOU4/E3FCZ8lxsNqvHEqtp6Ih4FTPyO0T18533BGrmJ4E
         3JTBRS2sAtgiozLhMQe1gQhTyYBmDHGzNhQIKFP1DMg0ygKJA5VAra3xGitbpGuRbJfi
         qreqrRmGztKeVnQiRJiU8hN62Wji8RGr5cFHqzww4nt6dLMN7soJ7bVYQGAs37kRokOs
         lnpJjcSVxRN9gDb0KJr0VTeI7vc0KEeWWKTIL+dFLl8cuNDrSSOh6WRkJjaWHk4GBYtV
         BkSNG+TDMy3vXJTaPtf21nuEyZCVq7mzRx2YHDHrEzHvrZEIr+nTECTqQ7sb9WRCeqWg
         vqHQ==
X-Forwarded-Encrypted: i=1; AL+hErHs+dJh0NSCRCUNS2vjJIlF83u21UEH+YMQ62oc6ZZvr7IMp/n/+tmEcVZS0rL95z5gG2PqthmMQr2Z1Gfxe2wi@lists.infradead.org
X-Gm-Message-State: AB4q+uHahpYWdUznmv+lss72VUzLpO0I1kWB9+hhCeXbK2DADF8JbwED
	B2bRK0w0hnTeh2HA8AhAtAeyBZ0SzSFfjmNRMYRl1LKVsNiW+gUC0f0v8O73B2M27etzFCug833
	/oRBG+H1DMGTUM0zvAqye1q4Q+nA5bA/OYa9UtvIZ1WBP8TP/6YWBPfG/E3jRkf2eDfSoFqrp0A
	iTlQ==
X-Gm-Gg: AZFdTZc9u5ng68s7no+onKk3XZJy5d8wF+UuUBhnLgik2PuL9qQJ85viQoij1jPYmF0
	fhyXWRrFJT/GVMASpMHELwfmsmyk1TIx9ZSB0uIIBW7Pj19sYytHNNOfZLq9zMgFfD1BpK936lB
	zgXJamOQ2TK+yunY9bGJhxpDKp5JdU/zjYh4kBt8o7tYo5+I7DkEuXa1yN2HuOcAoMR0hSPJlst
	2pH8Ihs5/3LD7NMmD6SSUynOrdqVjy0wx35TMOY3YebeqwIf21gOOKItUPnU4xTQIqPmIDccwd8
	ZBJTYSVBJ6ARUMsvoeQ7AGSefZ088nPvi0DBT0cAvqU3CmJBwlY58n/GzsQXc22gpbKGaDFqeWy
	esGRJHGXeNEl8iJdY6PG3eZgiAbbB/7f3+1PXgjOwdO324TwRxmu6GuEXOKhzSAweivcwb/XOwj
	+C/1STpWDHSVcwuQ6TUI0f8TWbAXqq9WRAfytsm4U=
X-Received: by 2002:a05:6a21:6116:b0:424:7416:6dfd with SMTP id adf61e73a8af0-430de2f0266mr24042017637.62.1798601267493;
        Tue, 29 Dec 2026 19:27:47 -0800 (PST)
X-Received: by 2002:a05:6a21:6116:b0:424:7416:6dfd with SMTP id adf61e73a8af0-430de2f0266mr24041988637.62.1798601267064;
        Tue, 29 Dec 2026 19:27:47 -0800 (PST)
Received: from [10.133.33.41] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c12aed8sm17046669a12.27.2026.12.29.19.27.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 19:27:46 -0800 (PST)
Message-ID: <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:27:40 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/5] iommu/arm-smmu-qcom: use identity mapping for X1E
 Q6V5 in EL2
To: Chia-I Wu <olvaffe@gmail.com>, Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-remoteproc@vger.kernel.org
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAxMyBTYWx0ZWRfX0KWo9KDul0QR
 aeXlZrVzTrZ0GbGnbKoRlibYsp5oCrvNmSNFbJR5PRC+lRNT8ZIx8+6niftxzve8zdaqeMuFjtq
 kYsWu3HyZkxj6pocwvzMvkire4svRYk=
X-Proofpoint-ORIG-GUID: sbCsyNpXqaJ3rd2ATLuNj16C0LH7Mh30
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b347a34 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=RW_WBB6k_gAAaxkNOjcA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: sbCsyNpXqaJ3rd2ATLuNj16C0LH7Mh30
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAxMyBTYWx0ZWRfX6gbG0z2Rfjvp
 6z6VSKM7rXgt8ZOd+YxURZtjX7MbIXRvVHtCz4XnuHtykTlQ8uugLhyA+0Dt1UJryC3C1J6WvGl
 BDe4nca+6J+yrOY+HBUsxiJqXcDHHX6Q8YC21Yul0TNciEbtATMnal2pPwZT1spSQNuI5G833so
 QQJqX8eTPc6vD9z02PsiyZnMksIlTDPur9iGwT8O+FkhsWeIfAm7P2yKYJO9Uwj7iqNe+raWIa4
 7AHyP2bGH3Cgt1tym/o0uydb5nHFXupqkJrV+BffRArC1pLY/7cs55NsSO9rJ1bYFj7mwoVO/H2
 APpIZ1e3DhbURzaMCKRPrgVfubxMLgKPvpaNOVGTfFF3AwsRI8C6u3G+PExMek6rGfxVyubsPAV
 HecpG0spczS1drAE0s+AuAuI0IjpF5il+FFLz5tWqESLlmFjYZ4UpGqnOP/bhmWwS+flBJZo4W4
 2OkLbTB+OC699s9e4+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300013
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_192750_207411_E40883F1 
X-CRM114-Status: GOOD (  21.63  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/2026 9:31 AM, Chia-I Wu wrote:
> When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no

The code doesn't check EL2; the condition is "DSP has iommus and
firmware lacks GET_RSCTABLE".

> choice but to fall back to IOMMU_DOMAIN_IDENTITY.
> 
> Assisted-by: LLM
> Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
> ---
>   drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
>   1 file changed, 13 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> index 583bd58fc7b5c..3a743ce3d89ce 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> @@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_of_match[] __maybe_unused = {
>   	{ }
>   };
>   
> +static const struct of_device_id qcom_smmu_pas_client_of_match[] __maybe_unused = {
> +	{ .compatible = "qcom,x1e80100-adsp-pas" },
> +	{ .compatible = "qcom,x1e80100-cdsp-pas" },
> +	{ }
> +};
> +
>   static const char * const qcom_smmu_500_tlbival_errata[] = {
>   	"qcom,eliza-smmu-500",
>   	"qcom,glymur-smmu-500",
> @@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_device *smmu, int idx)
>   
>   static int qcom_smmu_def_domain_type(struct device *dev)
>   {
> -	const struct of_device_id *match =
> -		of_match_device(qcom_smmu_client_of_match, dev);
> +	if (of_match_device(qcom_smmu_client_of_match, dev))
> +		return IOMMU_DOMAIN_IDENTITY;
> +
> +	if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
> +	    !qcom_scm_is_pas_get_rsc_table_available())

Why SCM directly rather than qcom_pas_is_get_rsc_table_available()
from patch 1? If it's probe ordering, please add a comment.

> +		return IOMMU_DOMAIN_IDENTITY;
>   
> -	return match ? IOMMU_DOMAIN_IDENTITY : 0;
> +	return 0;
>   }
>   
>   static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
> 

-- 
Best Regards,
Yijie


