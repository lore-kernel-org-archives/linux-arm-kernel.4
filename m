Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26FC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pdswX8mU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bXM1AGdj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H+sU+jKh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KqA5t6u5MNjKcFhlzVD4VUrWiY0VACrojbmwNjiJZXs=; b=pdswX8mUbwSey6
	GbVhqH9xLpeu7nCkhgR0iecwG3vzTIeeL0zEwe+Ecq/NyA/A1yWNawOHOVRLR1zK6kADY8YXUD4DX
	BJbLoJ2xhH3GkfY/hJfRhhNE4mQoAVLiy+zgBhoDlm/kbXJ8cOhQUKGM2TF8qBcfM11pL8VC55uwp
	B2JqxyA9kog79GOX7dovWa1E+jruKIRZvUPmD7KbYAP4FPN8VXAu6GVKVTzaMJgqk9KXj9ycstqi4
	e9aqzUq2dyJNUKiUS1WkfCpSnLVa8btMWfd6PWKZY3BdMugbgFDqAjrEfipDsc59E6XkfvPUz32p1
	ETXAvrUq/csmWHr0FnnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe962-0000000GTLQ-0A4R;
	Thu, 17 Dec 2026 10:52:26 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe95z-0000000GTKm-3IX5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:52:25 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoqjP2294918
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:52:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KqA5t6u5MNjKcFhlzVD4VUrWiY0VACrojbmwNjiJZXs=; b=bXM1AGdjIpi+OJE7
	BGGs/rCghTLRx0RAYCqU145RE4tpz4m0PFU15oX04z1mj568Nco3/HKhGg2gLMSI
	SufkyHNmn2EWQb6pRplGy5MI5HKNyXyB2Mco3Vq03gsjK7lPk3s4hsirQA5cxSAJ
	bzuwWwjl6+w0cvDNfwNcALqIeOAWy1zmagTjFEGnqMr2wXYf+ALnfp5GPIfqLX4z
	etaRZeKb9oSDRMNZRznSBNj3IBhvwhswjo0ppV6N58Xw+3VPXIm1kKlw5suSDJyS
	vBsIk99PCbEGZyXU7dgvGOeZ1NZE4w1RfZrKl332oLk3FiTksvEJ2nxP+q0pIU8y
	0W+QaQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cj8j8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:52:23 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b08c7a969so18314685a.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504742; x=1798109542; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqA5t6u5MNjKcFhlzVD4VUrWiY0VACrojbmwNjiJZXs=;
        b=H+sU+jKhe/A4bzOZMbEC79+fqFRf+Vooa/U/4pKQiG+RhN9GC7nG2FafHWPeWh//DO
         TOq6HmTzVPxuKHCbdNHJaGoZZWU5tSX+BAX/fov5MQHc7ystVJ6S6rAyxK1+vCBxJiXk
         dNmG0XVxvsZn7xlWWKI4ShjJ81AJgpsxyFvi3pkPTYI722Q36pzfTLnHj2b8CBIgC1Hj
         CqOFi+JTzlI1iaiHscTHIKvq8R8KNiNKgolgtlesh8kK55BB3MUd3vxhbch5ENVdrUmo
         mfUUIKEnuHAV5/08L9o9/QqftYCqryx6WshDjmRSF0cv6hJtf1G57wnWSIlcfmsX8j61
         5d9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504742; x=1798109542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KqA5t6u5MNjKcFhlzVD4VUrWiY0VACrojbmwNjiJZXs=;
        b=ZmgPE14yBFnbdFV1+ppKC0Yn4wU86ffoauwFjnr2Ov3RQMVnZUOPzbFYiFQKqvjCnG
         2Yn6UdEmnj6KOibwnlysU/L9yTFlURHT/SzMtEv/YfA43zEA7PuHhvUB8GC7bb6q4xDh
         P1w1BSvHL90Un8pdqjzeYdvqxcxTaIck+1lGsnty90HkNtfeHnK1fPt9zl8cvc07DXLs
         inNouwIRxFaVv0vcqDClzlinAaa1UcpXPOPAOAmJJIONpZmKMx35zqtfzyN8fCb4IVrb
         gmDxTaK90Wm5Xf7NAlpWAiSSi5hMz/Wrq2HcDFbRV1QIQtkCQXg17m0iHe+DPOw/vAFf
         kp/g==
X-Forwarded-Encrypted: i=1; AL+hErFkLDh491h/VQLwEdWzYK4J+RswZE7DySxdvQN34PJWEgYf5ctsJuIdzkEm+rbPTIDUPvLUrtMiBxVtkAdHy14C@lists.infradead.org
X-Gm-Message-State: AB4q+uFi2Qkq4u0VuQeG0/fIHM2je6qcYnl/AeSAnVYN8aa5z1C1dM/f
	V/6jtDFMmxuIg9JFiB02lod5BMDuM3YuLqE0dZjt3cw1t6XvRH25glAaf84aFThkPkw6d2Nvory
	EBGJiKPSxpCy4Y4ZWgPU/fRfjL9jfOhfuMF1f6kFS9pKWaJiKFNkUJOw9pZhthmoWHSmWh6dMEg
	5Qdw==
X-Gm-Gg: AZFdTZeKMOtznQFqPfbUfdaymir9iPz8j0NZoW/1Be7qQHXwRfZVG0dqwE7ajR/m/38
	qP4Ownd+Y7z9FCLf74Nc84xHQVoQOD7EuJSK2KXmcGtiALCbNPCUBCCy2zhq984NfmvM2ytjtm5
	OTw9SgGuFO/6lw0deJ+v/9Re3cNByH+UM2SnnCWwcF6+T2BYfyfgj6HY3Gvu9Qcy/ZZyu8HUXnA
	eZJ8pyJ1Mmz8Say1WsC3JJXz8A8RKnl6ZQjynBp4ZiL0El4awJVQmA2MUbNVDoSonzSjP8ENIJg
	Nt1QwVZrawvS6K7HkhHwUsAhw9OHvtFNUuZruazz0L0RHbDRZGQToHwiOD0yMmauydSMo4sDnXy
	DJUVuKSWOaedXv13cytsYdyg7Yd+7HLs5zK7aAJO2kCIkpBrMcqYXKwEjLjxPHRMJk8Ht0gnBsJ
	BadTOnMg==
X-Received: by 2002:a05:620a:8fc6:b0:94b:7909:b201 with SMTP id af79cd13be357-94f123e2c95mr183113785a.4.1797504742143;
        Thu, 17 Dec 2026 02:52:22 -0800 (PST)
X-Received: by 2002:a05:620a:8fc6:b0:94b:7909:b201 with SMTP id af79cd13be357-94f123e2c95mr183111685a.4.1797504741719;
        Thu, 17 Dec 2026 02:52:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf205sm157514666b.55.2026.12.17.02.52.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:52:20 -0800 (PST)
Message-ID: <ab5d6e55-ddb6-4c30-8078-9e3275ace3d9@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:52:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/qcom: Undo the programmed contexts when domain init
 fails
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        robin.clark@oss.qualcomm.com, will@kernel.org
Cc: robin.murphy@arm.com, joro@8bytes.org, jroedel@suse.de,
        sibi.sankar@oss.qualcomm.com, rajendra.nayak@oss.qualcomm.com,
        iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
References: <20261217103757.3764736-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217103757.3764736-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX/ex4nRcVDZLj
 uNACuB4GUcMcB/aLtOLksxWGqQjb15hIdoUMOOpYX4ZRuiKSzoRpgDUSf9+Gen9HOB5FYhA4X1z
 NWMkJEc/qd2KKdKHlDHf0FJi6TTJjv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX1rDq2fySXGj0
 DyFi2QNisuyToe3hEMLG8D1ZlPC44umo9ZqfX9+L4VD9ZXohoGrwp1sV1NJLulWy9ykv33ML/zq
 S6SwG6WGq3HmNtHe5nrOI/jhA083WPXmO0g7P2DvgQeEUlEsucFIJMs7q1kfEXDcodDn0Oqpxq6
 I1ofCF0/xhRAwc+AIFsNWcooRTYVOSLPA/W32QSSfDlfiwvbO8Y0RAWIIW3/+dyXZpwA8vTLaP4
 Gn1RJmqtqmR+SGNr6UGE/SAQEZQE0KLhbJMzY/R5T7eShHOPTNBlWztde3r7SLP2d1LH2V5XOFj
 TfQ3oocMRD0I0VcN4q8YXiBCAA7k6CioYYk7IZ0RkrS0WSF2BgrrgIcEydhwsVCCZtLg1/Mxvqw
 KIYSwAZKLUwwWVb1EIKIzdQ0jaFyXvpjcyzMVveaJ+Cb9JpzxFpvSdETr1tohU/0qYh6rDRbXib
 l5a5TOpeE+LPWU4wSSQ==
X-Proofpoint-ORIG-GUID: GpMsLY8c4nNgQynhJmFVmhFhOF3CbhY8
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23bee7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=_2I056POfhFqIFb3TY8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: GpMsLY8c4nNgQynhJmFVmhFhOF3CbhY8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_025223_844529_A7A60B4A 
X-CRM114-Status: GOOD (  21.53  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 11:37 AM, Gopikrishna Garmidi wrote:
> qcom_iommu_init_domain() enables the domain's context banks one by one.
> If qcom_scm_restore_sec_cfg() fails for a later context, the error path
> frees the page tables and clears qcom_domain->iommu, but the earlier
> contexts are left enabled with TTBR0 pointing at the freed tables and
> with ctx->domain still set. The hardware can then walk freed memory,
> and a later attach sees a stale ctx->domain.
> 
> Disable the contexts that were already programmed and clear their
> domain pointer before freeing the page tables.
> 
> Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---
> Found by reading the code with the help of an LLM.
> 
>  drivers/iommu/arm/arm-smmu/qcom_iommu.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> index e5af6de4bda4..4652029e75a3 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> @@ -257,7 +257,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
>  			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
>  			if (ret) {
>  				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
> -				goto out_clear_iommu;
> +				goto out_unwind_ctx;
>  			}
>  			ctx->secure_init = true;
>  		}
> @@ -313,6 +313,15 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
>  	mutex_unlock(&qcom_domain->init_mutex);
>  
>  	return 0;
> +out_unwind_ctx:
> +	while (i--) {
> +		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
> +
> +		if (!ctx->secured_ctx)
> +			iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
> +		ctx->domain = NULL;
> +	}
> +	free_io_pgtable_ops(pgtbl_ops);

https://sashiko.dev/#/patchset/20261217103757.3764736-1-gopikrishna.garmidi%40oss.qualcomm.com

Konrad

