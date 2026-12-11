Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C537F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vjsmnJl7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bjd/1y07;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Alv2Zfop
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AJinQEa+eFi3389qas+4kcYJzsn93iwBT9PlxlU09sc=; b=vjsmnJl7u0TBhq
	szv6dbvRMECMm3cgC5gW4xqey56bh4+UX7juwIIMX/OA3gbWhjUh/ahdzfUUCIwzGoE/bOGQd7vDo
	bX2iEO/qFnBZY/VM/YxpFLNhOT9S6L2YwTzEoUcvrEW5fMN+wMN2aLErLhQN4G2d2u1exWVIk6ME6
	JDjM5VKv5yRSHSfLVT8tVQGK/OvEJM+25NUmuKP9dm/uLw1kufi6/i+IlpSN40qc4Q/ZNz912tmWg
	RbwcTeT7paF4a4hUhLr4UaTu03UKaXMhmri1h38kHPf2VjL30aXN1vi3sh+FyadExDhcB+mctu3EQ
	mJzQttIn7WPxcepN3qSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4r6-00000001ZMl-1xzJ;
	Fri, 11 Dec 2026 17:56:28 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4r3-00000001ZMD-0Bf5
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:56:26 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuHY92553244
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:56:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AJinQEa+eFi3389qas+4kcYJzsn93iwBT9PlxlU09sc=; b=Bjd/1y07oG/o/yfR
	o0d8vnAkNrbgSR8EZtkigHtYqkweKBoPz+skqJG/zbZK8wbuy21XTN+MG8GGP017
	Ka0PgDFxo1Md1KC9juqpdG2DtAS4lQ5VgYCfOHHfSuFqE3eCPTtiwADUOxrKx7QB
	RH1kLK3bI45nLsu6df+Ud4q4n9cDLNVGvhsOzzNqU6T0wOIo87Ri7X9wni+GruhM
	owr9I/vqunwt8Ooohxc1zdI4xKkHW2LmjuEKLd69hPLcqWBTcY0olO5cdE5bi0CV
	/QVz+6rS2cosSwHqnn37gLhu3AwhfV8bvLZINu5wiLlk1Q9yy8TmjrT+4jQ/NEe1
	55596Q==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf2kf8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:56:24 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb86c39250so706533a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011784; x=1797616584; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AJinQEa+eFi3389qas+4kcYJzsn93iwBT9PlxlU09sc=;
        b=Alv2ZfopY0k2MeRKTfl3ba1tdmc+j8yPuIUVYLvmKLAjVdmFJfLuHwbHQ1DW3yxWOk
         KQfsvUTEkzOIr3om7CIdmxdc6h9vtXJdcct3kSsqc4ZQoqABtWfzkv6FOps6Y/ffadyW
         5u6LqzqTM7JDFX/XzOWILZS3FLhXwcg58vNz8Fr6Xm2x2Jyz3C2mkBuGN3S7VPAbl9Z+
         KunSyzDRsvnre6IX0eg3lehTH82tKRyxA6LHUygY8npD66BkWWwnSNohTd8Ag5tH9tWc
         Lv0a1BAYDUkjYKMQvqHEQCD1aG+atF8UcSU2qdA0HpixFJmfMGG40vOclkB3l9R+8V93
         j71Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011784; x=1797616584;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AJinQEa+eFi3389qas+4kcYJzsn93iwBT9PlxlU09sc=;
        b=VcO0JRbcGWuZnFsvW7AZQgRRPxtFH+iB2fRtAqufZXTb1mNjDSh8Uvp2+rwRj8Q64x
         xt4bPoOM/a0ISWtCelxReEpuy2ny/CbeeutqzQIYxErkx2ydcUZF0DmgTVCCpLoOrlmj
         Gr2uTccEcn/xK1rKLiZVsgbT3Ie+iXq9KjUjVktv6AIeLLVpcE8Drc7TWQ2lY7BftCiw
         XJwttHxEdKj381CY7SrVmKvBQ2Y5CIwr86jjK50nbdRfKlWQ/+s6UYDpqpQjPeLwJl1V
         fFNlN8EBug/qPY8GF4CNhqDteZCSPgrO87PFX5d3+snvrIlFrxq/HlkcvTR8KDbaHc2S
         aHaA==
X-Forwarded-Encrypted: i=1; AL+hErFVqkW3i9LOvM1x/wvysy0qMAnXSORPA/yw43I9qJhGZ9NjsEm9NaB3ztJ0BJsBnIpyKKrqo1xHaKLNtoKFlCgU@lists.infradead.org
X-Gm-Message-State: APuU4Z/2S3rkbaNUgJB4ReNrHh4EFn3/pgQbvy1/x8TlaSjKkVEzEIFp
	Phf4fSGN5a2FMtP4siwc0Yn3pZsjdsAjj6Zc3XrOtLRG5vwBdAIAwUuVRJEy9x6mQP9g+VEumSd
	JqmR5+e0F0Rchwmi/hddiGSY/TyJ+TG/qfVXLa7iaf/crYPMgg/1rzuBETFNZK7VUxJ9EK+Riru
	5WDg==
X-Gm-Gg: AZFdTZeb6mgtmU7QA8QSuz/MC26j0Q0tu01NIqVizh7zXPgC3XlqVd99n7ePT6kfh/s
	67QaTriRZAc+QaoU1IofZmaFreHQ1QDQBL2nFpdqvSW4plts2y/1wycP0NtPLbNklGbXJKQ6p8s
	btbuFL8JGwjV+eUsTIiewGBmHrPYENCAzMzNfHWAuxM/SmvKQ+LtF60kw+SjonkyVEjYj7S+f0d
	TOdzjDMfVjCD6G0JvsBkYJ/ZFo0QcIQR8wsPtcP8JW12bDuDkLm/jQVVWHLKgFdyIKYo4MjGOu5
	VA4Fdpp3/BXLf490swM8dWaUhAW0R9oROUWS5e+vpNNh+oA15k1LMM9GfoIfoeoE09Duw0mHOT0
	VIovoUjbfmxXAmB/pnhG2tASX3zPae07x1poJIoIZ+ZKAD6fZsktNKLfKNLoHA5EyVNA/6aXZQw
	==
X-Received: by 2002:a05:6a20:7348:b0:3e2:57b7:4d7e with SMTP id adf61e73a8af0-41f2ed7cdd5mr3415874637.10.1797011783614;
        Fri, 11 Dec 2026 09:56:23 -0800 (PST)
X-Received: by 2002:a05:6a20:7348:b0:3e2:57b7:4d7e with SMTP id adf61e73a8af0-41f2ed7cdd5mr3415843637.10.1797011783161;
        Fri, 11 Dec 2026 09:56:23 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c861c8sm1977782a12.18.2026.12.11.09.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:56:22 -0800 (PST)
Date: Fri, 11 Dec 2026 09:56:18 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>,
        Alexey
 Kardashevskiy <aik@amd.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Catalin
 Marinas <catalin.marinas@arm.com>,
        Jacob Pan
 <jacob.pan@linux.microsoft.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Joerg
 Roedel <joro@8bytes.org>,
        Jonathan Cameron <jic23@kernel.org>,
        Jonathan
 Hunter <jonathanh@nvidia.com>,
        Kevin Tian <kevin.tian@intel.com>, Krishna
 Reddy <vdumpa@nvidia.com>,
        Lukas Wunner <lukas@wunner.de>, Nicolin Chen
 <nicolinc@nvidia.com>,
        Robin Murphy <robin.murphy@arm.com>,
        Samuel Ortiz
 <sameo@rivosinc.com>,
        Shameer Kolothum
 <shameerali.kolothum.thodi@huawei.com>,
        Steven Price
 <steven.price@arm.com>,
        Suravee Suthikulpanit
 <suravee.suthikulpanit@amd.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Thierry Reding <thierry.reding@kernel.org>,
        Vasant Hegde
 <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
        Xu Yilun
 <yilun.xu@linux.intel.com>,
        Ashish Kalra <ashish.kalra@amd.com>,
        Herbert Xu
 <herbert@gondor.apana.org.au>,
        Jonathan Cameron
 <jonathan.cameron@huawei.com>,
        Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
        patches@lists.linux.dev
Subject: Re: [PATCH v10 15/18] iommufd/viommu: Allow PCI TSM backends to
 provide vIOMMU operations
Message-ID: <20261211095618.00004c54@oss.qualcomm.com>
In-Reply-To: <20261125081121.379481-16-aneesh.kumar@kernel.org>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
	<20261125081121.379481-16-aneesh.kumar@kernel.org>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MSBTYWx0ZWRfX+mhocznOPCYo
 +00g87iJo5N827GAWFkZC37AqQub9C6nAXHZ6a1BC6g7g31F/o2FtWm0eE9SfJX/5V1xxnxx5EJ
 OEnYbKK46azQK4ATF+Mjrgip8AaVV/E=
X-Proofpoint-ORIG-GUID: a_YUIiOAJ7G5VLF1vN_mcxkUF1hrn9pP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MSBTYWx0ZWRfX9LDzEoAHGwjB
 yULSO9ploKhOCTv1bzqwyyf3IoIQRWpcZDfec3NOJrapE6d6LQvDcyY4Ye26wkGXU+eUtOnLLhR
 4A8fc81+rDNrOENtlslhjAhWXv/Ni+XQNzY5ZFWCcsIAZ7icHgh0VjfbixCjbHj1RdeJoVZx+7p
 bT37bWpnodi4H43uXD0TuPhCetVn6FXGIiVfJf58jjCUWoqq7Vi58VmI0pR02q/6OVJFmT/kmIu
 YLtpwgP2i0VAYDKDFnoq+VwCeDG9wCIiOGtOXU1I5wBQQQhdqRBWPtiLlJpJp5Y9uAZVepc9n15
 07qBcgiaHPxYBl8FG/Hv3frALiol48p0fvIY8/ikbL1tyy/l+JVm0LJSz9zdg+G0qzGV9fMb7RP
 gl6lCG7PXundVPTe/P1h1XyD16aDndjJ3bjy9bzzXRPtLru5+Mq6yAuUmeW9GxoY4wyvAffV/gD
 +BN1Gd1eX+Y3KDzqeDg==
X-Proofpoint-GUID: a_YUIiOAJ7G5VLF1vN_mcxkUF1hrn9pP
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c3948 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=9jRdOu3wAAAA:8 a=QyXUC8HyAAAA:8 a=tA7aZXjiAAAA:8
 a=7CQSdrXTAAAA:8 a=1XWaLZrsAAAA:8 a=zd2uoN0lAAAA:8 a=n0ght_q2_fD7uda0F_AA:9
 a=CjuIK1q_8ugA:10 a=_Vgx9l1VpLgwpw_dHYaR:22 a=ZE6KLimJVUuLrTuGpvhn:22
 a=kIIFJ0VLUOy1gFZzwZHL:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_095625_096632_286C7DD4 
X-CRM114-Status: GOOD (  24.76  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 13:41:18 +0530
"Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org> wrote:

> Allow VIOMMU_ALLOC to use the TSM lookup helpers and query its vIOMMU
> operations before falling back to the physical IOMMU driver.
> 
> Add the PCI TSM viommu_get_ops callback and tsm_viommu_get_ops() helper
> to query operations for a requested vIOMMU type.
> 
> Add a TSM backing tag and store iommu_dev and tsm_dev in a union.
> 
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Kevin Tian <kevin.tian@intel.com>
> Cc: Joerg Roedel <joro@8bytes.org>
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: Alexey Kardashevskiy <aik@amd.com>
> Cc: Lukas Wunner <lukas@wunner.de>
> Cc: Xu Yilun <yilun.xu@linux.intel.com>
> Cc: iommu@lists.linux.dev
> Cc: linux-pci@vger.kernel.org
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>  drivers/iommu/iommufd/viommu.c | 60 +++++++++++++++++++++++++---------
>  drivers/virt/coco/tsm-core.c   | 11 +++++++
>  include/linux/iommufd.h        |  8 ++++-
>  include/linux/pci-tsm.h        | 11 +++++++
>  include/linux/tsm.h            | 11 +++++++
>  5 files changed, 84 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/iommu/iommufd/viommu.c b/drivers/iommu/iommufd/viommu.c
> index dab499d24c45..909ef86f39a9 100644
> --- a/drivers/iommu/iommufd/viommu.c
> +++ b/drivers/iommu/iommufd/viommu.c
> @@ -15,6 +15,10 @@ void iommufd_viommu_destroy(struct iommufd_object *obj)
>  
>  	if (viommu->ops && viommu->ops->destroy)
>  		viommu->ops->destroy(viommu);
> +
> +	if (viommu->backing == IOMMUFD_VIOMMU_BACKING_TSM)
> +		tsm_put_device(viommu->tsm_dev);
> +
>  	refcount_dec(&viommu->hwpt->common.obj.users);
>  	if (viommu->kvm_file)
>  		fput(viommu->kvm_file);
> @@ -32,7 +36,7 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>  	struct iommufd_hwpt_paging *hwpt_paging;
>  	struct iommufd_viommu *viommu;
>  	struct iommufd_device *idev;
> -	struct iommu_device *iommu_dev;
> +	struct iommu_device *iommu_dev = NULL;
>  	const struct iommufd_viommu_ops *ops;
>  	size_t viommu_size;
>  	int rc;
> @@ -44,20 +48,38 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>  	if (IS_ERR(idev))
>  		return PTR_ERR(idev);
>  
> -	iommu_dev = iommufd_device_get_iommu_dev(idev);
> -	if (!iommu_dev) {
> -		rc = -EOPNOTSUPP;
> +	struct tsm_dev *tsm_dev __free(tsm_put_device) = tsm_get_device(idev->dev);
> +	if (IS_ERR(tsm_dev)) {
> +		rc = PTR_ERR(tsm_dev);
>  		goto out_put_idev;
>  	}
> -	if (!iommu_dev->ops->get_viommu_ops) {
> -		rc = -EOPNOTSUPP;
> +
> +	if (tsm_dev)
> +		ops = tsm_viommu_get_ops(tsm_dev, idev->dev, cmd->type);
> +	else
> +		ops = NULL;
> +
> +	if (IS_ERR(ops)) {

I haven't checked if this changes in later patches but if not, shift
this in to the if (tsm_ev) branch, and the else becomes the if (!ops)
path below.  Simpler code flow I think.

> +		rc = PTR_ERR(ops);
>  		goto out_put_idev;
>  	}
> -	ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
> +
>  	if (!ops) {
> -		rc = -EOPNOTSUPP;
> -		goto out_put_idev;
> +		tsm_put_device(no_free_ptr(tsm_dev));
> +
> +		iommu_dev = iommufd_device_get_iommu_dev(idev);
> +		if (!iommu_dev || !iommu_dev->ops->get_viommu_ops) {
> +			rc = -EOPNOTSUPP;
> +			goto out_put_idev;
> +		}
> +
> +		ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
> +		if (!ops) {
> +			rc = -EOPNOTSUPP;
> +			goto out_put_idev;
> +		}
>  	}
> +



