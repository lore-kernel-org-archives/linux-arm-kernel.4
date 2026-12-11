Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4FD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kRClZUed;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Tzoyo7a8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r0puiSo5sBfPBxvA0jbfzTvWMRfQpF09jwphIc1PWhU=; b=kRClZUedO6fQD1
	zRBnD3nZF96ZJVLxx9vl0U2oRgXMsIzgNxgoiqiYNNjGbfec9AiPkt9NRTIP3lmKeAilGVGbEHnUL
	fSU6qt/m9AVgDZ82vFxvusjHwLqvnO5fWVLdjcV6RiXi6oV3L71KEELJduL9VLvfxwroqi8oabzHY
	JQH6qLSK5+k3CDZKi+Lt1jVmXEavprpoCIhb0RNqPk/HjYRd9lkCoPVq2D5mrV3uG6xjMO4qOy2o5
	587VnEAs8S3DrfBkBCaUrF/IiUOnzDKnHRX5AJkYsc1+5wAwJETatMEu3P3tzuvGcO2HedDTqNF0o
	TmimNXZoZqGI1tsoOm3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2tm-00000001DuK-3j2B;
	Fri, 11 Dec 2026 15:51:06 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2tl-00000001DtF-0JDa
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:51:06 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B7007143D;
	Fri, 11 Dec 2026 07:51:00 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A8F8D3F7B4;
	Fri, 11 Dec 2026 07:50:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797004263; bh=XaSlHBvu1K43fibq/xuazWB4wFCGuVM1eO5nHxOiZPA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Tzoyo7a8KZ0/ljya8QFujz4ttYbG2mb/E8XfT2RMNUUlJ3H9M3492k7P/cxOXq2rB
	 R3AZddKFyfKFMENDFE+4hAZsVYjJRT6oFWmr+BKb2DVKvBCpAY7uxNR1/CkbbQbuwE
	 5/ZXYsrYrBKBMSLArSGXtdZCrm2vvNr+49FSuhNY=
Message-ID: <21ace9d0-c23a-4a6f-95e3-aa2ba8d1965b@arm.com>
Date: Fri, 11 Dec 2026 15:50:47 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] iommu/arm-smmu-qcom: Program the GPU PRR again
 after a reset
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Will Deacon <will@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org
References: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
 <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-1-8926bd171780@oss.qualcomm.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-1-8926bd171780@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_075105_155690_74D26989 
X-CRM114-Status: GOOD (  10.28  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 3:30 pm, Abel Vesa wrote:
[...]
> +static void qcom_adreno_smmu_set_prr_bit(const void *cookie, bool set)
> +{
> +	struct arm_smmu_domain *smmu_domain = (void *)cookie;
> +	struct arm_smmu_device *smmu = smmu_domain->smmu;
> +	struct arm_smmu_cfg *cfg = &smmu_domain->cfg;
> +	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
> +	int ret;
> +
> +	ret = pm_runtime_resume_and_get(smmu->dev);

Oh, and I guess you could also change this to get_if_active, as there 
would now clearly be no need to wake the SMMU up just for some register 
writes that will be done by the next resume anyway.

Cheers,
Robin.

> +	if (ret < 0) {
> +		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
> +		return;
> +	}
> +
> +	qsmmu->prr_cbndx = set ? cfg->cbndx : -1;
> +	qcom_adreno_smmu_write_prr_bit(smmu, cfg->cbndx, set);
> +	pm_runtime_put_autosuspend(smmu->dev);
> +}

