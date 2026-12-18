Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EA9606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KLghkQYy;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMTSpl8t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CrZmVGvz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ow6Oe3Am7uX60iduwjg5Sq/Wy7z9GRypogUaFdhU9Fo=; b=KLghkQYyq23nQ7
	E517nSfouGLTxYJep8uKDnY+xun9mG4+Sy9M+efbJFG3/Rwe+Y6xY6sgXwzRmqgXqZqXecb/Uyx4K
	9/UQmpIK+nv3eNEcwCKuJRIGMukbw1A7hdqKEKYvh72a1Su4XmT1BS218XzUBVTEl0PdNaWK3eSoh
	w3ju4UkkEWrAtwRK1BFVtzOjzQkyqun5WJ0J9C+1o/seUPcYHp+ogF4EBEfoYQbZbcZ1GtCaY4xH+
	kk5NIP+krZcxSY60WMlSIhABKoz9Sr2+exk7qYAeahiRJx1FL3ZwjhmynHWeAuiDWmIKBGWhSDdH1
	jdsd4KKVxqiSJ414H4AA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTb6-00000001fgK-3q1U;
	Fri, 18 Dec 2026 08:45:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTaO-00000001fSE-1EJS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:45:11 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pos84064034
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:45:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ow6Oe3Am7uX60iduwjg5Sq/Wy7z9GRypogUaFdhU9Fo=; b=iMTSpl8th9TY00xh
	/esG/Y19LlTF66GnbaTTlYJfUCK3qWMRn0X0dmvaEVfU6mzupwa6unTzr5Ex0cH1
	UK/Tz4CtfI7eIpHtchwRp3K/AoY/dMyu0MhqwMTkEQ9N0IBxBzFVijt7f96a6hR8
	WhvSmsuVDjZxiTDBfXPgD82zhm2o+/0lwrU6+pcmxnh4Hi21nvwhT3Q27YJQgctb
	SBsbhJrNYdD81q/B7uhvUcvSB8oTkpdWEd3mFJ8gweRy9d51t0LfvKg79fH0PPpU
	eQkYnLQiupTtmO/+13ojhVp5deZHTqd9D5h81pp0a4SZLXi8oTkKKA54vHEQgVKz
	J+zIMg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp922x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:45:07 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so2437667a91.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 00:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583507; x=1798188307; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ow6Oe3Am7uX60iduwjg5Sq/Wy7z9GRypogUaFdhU9Fo=;
        b=CrZmVGvzOJ6NZWG2ZDQ/1Pxx8AOsaeqc4Dn4n6raMrcrTCKsfETP+CeTHs3cXewnMm
         d2zCHIse+n+hbx9BIIZUj9HZXsgnipA0nBtlmg9Bj7CuVnHJG5+fYadhlgWO5aEtLoie
         DkHxDBndK7nU/ahQj5FAty7XAw/P9/SOdOy9L0Wpnp02owtjXnemIj04ERv6VJhX1Z0G
         2s/seWIDhXpmyVSNG49U+cadn/Zx8HyQfe7dX2D3pEHBRjjTXJWw4KgYdje+ryX+vTSr
         F5fv+7O17sUYhUJk6N6Z30hpkj1DaA7WSMMC+D/4U9f+V0blsCRfyNK9Yv27swRmxGq3
         m4Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583507; x=1798188307;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ow6Oe3Am7uX60iduwjg5Sq/Wy7z9GRypogUaFdhU9Fo=;
        b=RV+5sGdxGy1bG/Cq8D5/gSOKXESOYu6rZHEmIxxO2wxRqwK0suqmsWlt+HB1+IEafr
         Hz/o8sjLW9FW0GF+6Ge53xJcwdEfAoH/nDUzzyrtWOtYbVi0uGFFUw7nAmng8VUSwu8Q
         gtHd5PQf0ARdiJliei5QI7mKniPOqskEorEzoZ8BVWIquq4LPJQk0SDrWpCAxiuFDeGL
         KJf6m3Inrmgkr22DfmpEdAwk4rPPCecBGxd4X5x7wvtHUvG2Lh2mhBZqq/erpNqSbYbA
         SsUPMr4+KbwIGd5AizcKmnxVMUL4PD8l4GlGB4XyJHB6VM0+73uciwyClnY3vLtp8+Fx
         QvkA==
X-Forwarded-Encrypted: i=1; AL+hErEwhFAxf1KrpaU1RSNah6k6Yp2Rw1+X/Ja+PixyqONCERtO7edcujx74mWQ82y5V2Oq4s8Bvs6A1x8dozq1YgEN@lists.infradead.org
X-Gm-Message-State: AB4q+uECzv0yD0qJm9rlNXxcItKDuiOsgaoksPpjioO4tdJ4wcPW3LGR
	G/9OO48dNhAB3/rfpAh2uHc5J5UGVe2f1JxX2AdcNKxQTcqPjDitsWP1usTD4XNQJqH3elQLCG/
	D+xm6+Qda5JBs3EylwOBJmtHzwLr5OEAPLxFJTbPjkmTH5LmrBZJCAAJi30eGijS0mfh1Astke0
	oCtw==
X-Gm-Gg: AZFdTZcfvbMMEz8xfDDBpZecZyVGrxrF6uM8CGev8uh5HYoEvwS78FHT3CkRVc2q9Ns
	h4DuF32DSTsfO++zkhDPXqdE0KX6N2yo7AB8DoVIC3MxOT0XIVyrmwa3n7nmV/S/SvbVXwOH/Lh
	N1N5GerWvTRxeUqpMQkoSn5zjFsirPOEgZFvz/tVbsN1sTPkYAsXe6sfFPPjOf7QLO/IzfpD/7a
	VTOPce2u3Lr3BBcNtq73LKB5IE3zmmmDkAQPGC1/2czZ+8xWStR/AqXdAtRYv43iWBBDWoTiiqa
	s6LEwKwPo8/DmeqA80sLfPqen0SPJcq4sbzbBzQAv1zVsh4NIzfMaLFRnVi/kEQdon5FZ1QzR1q
	xyucLxVJoL0ASq2mdT/gIlzHB/bj2rJ5w/wXeLqKKjeehIh9SLUx/Eza64a7cVZANPHHe6L7WkK
	4lLI8eBWSsLSc0YztWZ7kKZIQiMvXTWl9SQ0BzY7zL
X-Received: by 2002:a17:90b:52c4:b0:3b8:a67d:9154 with SMTP id 98e67ed59e1d1-3b96ffa5d0amr4312756a91.41.1797583506526;
        Fri, 18 Dec 2026 00:45:06 -0800 (PST)
X-Received: by 2002:a17:90b:52c4:b0:3b8:a67d:9154 with SMTP id 98e67ed59e1d1-3b96ffa5d0amr4312716a91.41.1797583505886;
        Fri, 18 Dec 2026 00:45:05 -0800 (PST)
Received: from [10.133.33.157] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm21120782a91.11.2026.12.18.00.45.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 00:45:05 -0800 (PST)
Message-ID: <edbc4086-7c66-421d-a5a5-438eba8be77f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:45:01 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/3] iommu/io-pgtable-arm: Add support for contiguous
 hint bit
To: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
 <20261201-iommu_contig_hint-v6-1-674811c372d5@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <20261201-iommu_contig_hint-v6-1-674811c372d5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX9pogmmmg/B8w
 ilOuaWa8i6VhMIhZre51V9v6zrPB+sfwu6iFsMrc6A3LynUVMeZNxTzEWXRhRkqzlGlYMRiyUhD
 +A4Xa9+tKf9CH+eU3ZZu4yZUQyMApeI=
X-Proofpoint-GUID: U5mmmexPJzZIyNi_o0wR9V2z16UZGLXS
X-Proofpoint-ORIG-GUID: U5mmmexPJzZIyNi_o0wR9V2z16UZGLXS
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24f293 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=5FUyZtuFr3fXgL-TBx8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX5HOVb7+DVD/q
 95oju6Cr2a9p2pKT8W8OYD6avE17SM+mW96HBBCT+8fAsdPJC0nkUvIMlUbY9X/bAAerZWcOs3I
 S1wzDVXnwBuih5K3Rz5ndVDSJuB43Amb84IDOa35+Aty+dxqbANfxMwIXPl5lzXUk8KgI+AG4Wr
 62h9tEp+NmvN8zYYKjJAdcb9q3bg8rG0S5zYsduG0pHniFnu+eIQT6s+cojhe8v336NR45J6e6E
 nlCD5Idrq7eU+IIR/BW96zpnPoQRIn3/58T6ajv2yXlt4NU+0ih0eeeuCXcHsyYOq+G4eu+UYOJ
 wsxbpa+nUkQa270lP+s13nGoDFG2VNM5q7yyc8XKvnkVhZrHS9M7E8uRxO74qkmaji2TQ+ka6MF
 9INu+C4q6NrbW4dXhZJ1JuSoakGOotFFqhZYXLX8g4f0XjOEVnCChoEaPLMRcDBJ9V/soi8EiWZ
 Jmcnc0t2IuEsiSMrZEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_004508_405757_C269C94F 
X-CRM114-Status: GOOD (  33.63  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/2026 5:37 PM, Vijayanand Jitta wrote:
> From: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
> 
> Add opt-in support for the contiguous hint (CONT) bit in ARM LPAE page
> tables. When a naturally aligned, contiguous range is mapped using a
> supported effective CONT size, set CONT on every constituent descriptor so
> the hardware can combine translations and improve TLB reach.
> 
> Advertise effective CONT sizes in pgsize_bitmap only if the caller selects
> IO_PGTABLE_QUIRK_ARM_CONT_HINT. The normal IOMMU page-size selection path
> can then select those sizes, while io-pgtable-arm expands each request into
> its native leaf or block descriptors. This keeps unaudited consumers opted
> out.
> 
> Dirty tracking updates individual descriptors, but a CONT group requires
> identical attributes. Therefore ARM_HD takes precedence and disables the
> CONT opt-in.
> 
> Suggested-by: Robin Murphy <robin.murphy@arm.com>
> Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
> Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
> ---
>   drivers/iommu/io-pgtable-arm.c | 120 ++++++++++++++++++++++++++++++++++++++---
>   include/linux/io-pgtable.h     |   6 +++
>   2 files changed, 119 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
> index 476c0e25631af..333343084d70b 100644
> --- a/drivers/iommu/io-pgtable-arm.c
> +++ b/drivers/iommu/io-pgtable-arm.c
> @@ -86,6 +86,9 @@
>   /* Software bit for solving coherency races */
>   #define ARM_LPAE_PTE_SW_SYNC		(((arm_lpae_iopte)1) << 55)
>   
> +/* PTE Contiguous Bit */
> +#define ARM_LPAE_PTE_CONT		(((arm_lpae_iopte)1) << 52)
> +
>   /* Stage-1 PTE */
>   #define ARM_LPAE_PTE_AP_UNPRIV		(((arm_lpae_iopte)1) << 6)
>   #define ARM_LPAE_PTE_AP_RDONLY_BIT	7
> @@ -453,6 +456,49 @@ static arm_lpae_iopte arm_lpae_install_table(arm_lpae_iopte *table,
>   	return old;
>   }
>   
> +static int arm_lpae_num_cont(size_t size)
> +{
> +	switch (size) {
> +	case SZ_4K:
> +	case SZ_2M:
> +		return 16;
> +	case SZ_1G:
> +		return sizeof(size_t) >= sizeof(u64) ? 16 : 1;
> +	case SZ_64K:
> +	case SZ_32M:
> +		return 32;
> +	case SZ_512M:
> +		return sizeof(size_t) >= sizeof(u64) ? 32 : 1;
> +	case SZ_16K:
> +		return 128;
> +	default:
> +		return 1;
> +	}
> +}
> +
> +static bool arm_lpae_cont_size(size_t block_size, int num_cont,
> +			       size_t *cont_size)
> +{
> +	if (num_cont <= 1)
> +		return false;
> +
> +	*cont_size = block_size * num_cont;
> +	return true;
> +}
> +
> +static bool arm_lpae_cont_enabled(const struct io_pgtable_cfg *cfg)
> +{
> +	return cfg->quirks & IO_PGTABLE_QUIRK_ARM_CONT_HINT;
> +}
> +
> +static bool arm_lpae_cont_size_supported(size_t cont_size,
> +					 const struct io_pgtable_cfg *cfg)
> +{
> +	unsigned int shift = ilog2(cont_size);
> +
> +	return shift < BITS_PER_LONG && shift <= cfg->ias && shift <= cfg->oas;
> +}
> +
>   static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
>   			  phys_addr_t paddr, size_t size, size_t pgcount,
>   			  arm_lpae_iopte prot, int lvl, arm_lpae_iopte *ptep,
> @@ -462,7 +508,15 @@ static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
>   	size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
>   	size_t tblsz = ARM_LPAE_GRANULE(data);
>   	struct io_pgtable_cfg *cfg = &data->iop.cfg;
> -	int ret = 0, num_entries, max_entries, map_idx_start;
> +	int ret = 0, num_cont, num_entries, max_entries, map_idx_start;
> +
> +	num_cont = arm_lpae_num_cont(block_size);
> +	if (arm_lpae_cont_enabled(cfg) && num_cont > 1 &&
> +	    size == block_size * num_cont) {
> +		size = block_size;
> +		pgcount *= num_cont;
> +		prot |= ARM_LPAE_PTE_CONT;
> +	}
>   
>   	/* Find our entry at the current level */
>   	map_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
> @@ -660,12 +714,23 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
>   {
>   	arm_lpae_iopte pte;
>   	struct io_pgtable *iop = &data->iop;
> +	size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
> +	int num_cont;
>   	int i = 0, num_entries, max_entries, unmap_idx_start;
> +	bool cont;
>   
>   	/* Something went horribly wrong and we ran out of page table */
>   	if (WARN_ON(lvl == ARM_LPAE_MAX_LEVELS))
>   		return 0;
>   
> +	num_cont = arm_lpae_num_cont(block_size);
> +	cont = arm_lpae_cont_enabled(&data->iop.cfg) && num_cont > 1 &&
> +	       size == block_size * num_cont;
> +	if (cont) {
> +		pgcount *= num_cont;
> +		size = block_size;
> +	}
> +
>   	unmap_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
>   	ptep += unmap_idx_start;
>   	pte = READ_ONCE(*ptep);
> @@ -681,12 +746,25 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
>   
>   		/* Find and handle non-leaf entries */
>   		for (i = 0; i < num_entries; i++) {
> +			int cont_start;
> +
>   			pte = READ_ONCE(ptep[i]);
>   			if (!pte) {
>   				WARN_ON(!(data->iop.cfg.quirks & IO_PGTABLE_QUIRK_NO_WARN));
>   				break;
>   			}
>   
> +			cont_start = (unmap_idx_start + i) % num_cont;
> +			if (!cont && (pte & ARM_LPAE_PTE_CONT) &&
> +			    (cont_start || i + num_cont > num_entries)) {
> +				WARN_ONCE(true,
> +					  "Unmap of a partial CONT IOPTE group is not allowed");
> +				break;
> +			}
This loop runs per PTE on every DMA unmap, so it would be nice to keep
the non-CONT case as cheap as before. Could this be nested under a
single check, so the alignment math is only done for CONT entries?
Something like:

         if (unlikely(!cont && (pte & ARM_LPAE_PTE_CONT))) {
                 if (!IS_ALIGNED(unmap_idx_start + i, num_cont) ||
                     i + num_cont > num_entries) {
                         WARN_ONCE(true,
                                   "Unmap of a partial CONT IOPTE group 
is not allowed");
                         break;
                 }
                 i += num_cont - 1;
         }

IS_ALIGNED() also avoids the '%' since num_cont is a power of two.
> +
> +			if (!cont && (pte & ARM_LPAE_PTE_CONT))
> +				i += num_cont - 1;
> +
>   			if (!iopte_leaf(pte, lvl, iop->fmt)) {
>   				__arm_lpae_clear_pte(&ptep[i], &iop->cfg, 1);
>   
> @@ -724,7 +802,8 @@ static size_t arm_lpae_unmap_pages(struct io_pgtable_ops *ops, unsigned long iov
>   	arm_lpae_iopte *ptep = data->pgd;
>   	long iaext = (s64)iova >> cfg->ias;
>   
> -	if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize || !pgcount))
> +	if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize ||
> +		    !pgcount || (iova & (pgsize - 1))))
>   		return 0;
>   
>   	if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_TTBR1)
> @@ -904,7 +983,7 @@ static int arm_lpae_read_and_clear_dirty(struct io_pgtable_ops *ops,
>   	return __arm_lpae_iopte_walk(data, &walk_data, ptep, lvl);
>   }
>   
> -static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
> +static void arm_lpae_adjust_pgsizes(struct io_pgtable_cfg *cfg)
>   {
>   	unsigned long granule, page_sizes;
>   	unsigned int max_addr_bits = 48;
> @@ -914,7 +993,8 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
>   	 * translation regime for a particular granule. Aim to match
>   	 * the CPU page size if possible, otherwise prefer smaller sizes.
>   	 * While we're at it, restrict the block sizes to match the
> -	 * chosen granule.
> +	 * chosen granule. CONT sizes are added below as effective
> +	 * mapping sizes, not as additional translation granules.
>   	 */
>   	if (cfg->pgsize_bitmap & PAGE_SIZE)
>   		granule = PAGE_SIZE;
> @@ -943,8 +1023,25 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
>   	}
>   
>   	cfg->pgsize_bitmap &= page_sizes;
> +
>   	cfg->ias = min(cfg->ias, max_addr_bits);
>   	cfg->oas = min(cfg->oas, max_addr_bits);
> +
> +	if (arm_lpae_cont_enabled(cfg)) {
> +		unsigned long sizes = cfg->pgsize_bitmap;
> +		unsigned int bit;
> +
> +		for_each_set_bit(bit, &sizes, BITS_PER_LONG) {
> +			size_t size = BIT(bit);
> +			int num_cont = arm_lpae_num_cont(size);
> +			size_t cont_size;
> +
> +			if (!arm_lpae_cont_size(size, num_cont, &cont_size))
> +				continue;
> +			if (arm_lpae_cont_size_supported(cont_size, cfg))
> +				cfg->pgsize_bitmap |= cont_size;
> +		}
> +	}
>   }
>   
>   static struct arm_lpae_io_pgtable *
> @@ -953,7 +1050,7 @@ arm_lpae_alloc_pgtable(struct io_pgtable_cfg *cfg)
>   	struct arm_lpae_io_pgtable *data;
>   	int levels, va_bits, pg_shift;
>   
> -	arm_lpae_restrict_pgsizes(cfg);
> +	arm_lpae_adjust_pgsizes(cfg);
>   
>   	if (!(cfg->pgsize_bitmap & (SZ_4K | SZ_16K | SZ_64K)))
>   		return NULL;
> @@ -1001,9 +1098,17 @@ arm_64_lpae_alloc_pgtable_s1(struct io_pgtable_cfg *cfg, void *cookie)
>   			    IO_PGTABLE_QUIRK_ARM_TTBR1 |
>   			    IO_PGTABLE_QUIRK_ARM_OUTER_WBWA |
>   			    IO_PGTABLE_QUIRK_ARM_HD |
> -			    IO_PGTABLE_QUIRK_NO_WARN))
> +			    IO_PGTABLE_QUIRK_NO_WARN |
> +			    IO_PGTABLE_QUIRK_ARM_CONT_HINT))
>   		return NULL;
>   
> +	/*
> +	 * Dirty tracking updates AP[2] one PTE at a time, which is incompatible
> +	 * with the uniform attributes required by CONT groups.
> +	 */
> +	if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_HD)
> +		cfg->quirks &= ~IO_PGTABLE_QUIRK_ARM_CONT_HINT;
> +
>   	data = arm_lpae_alloc_pgtable(cfg);
>   	if (!data)
>   		return NULL;
> @@ -1103,7 +1208,8 @@ arm_64_lpae_alloc_pgtable_s2(struct io_pgtable_cfg *cfg, void *cookie)
>   	typeof(&cfg->arm_lpae_s2_cfg.vtcr) vtcr = &cfg->arm_lpae_s2_cfg.vtcr;
>   
>   	if (cfg->quirks & ~(IO_PGTABLE_QUIRK_ARM_S2FWB |
> -			    IO_PGTABLE_QUIRK_NO_WARN))
> +			    IO_PGTABLE_QUIRK_NO_WARN |
> +			    IO_PGTABLE_QUIRK_ARM_CONT_HINT))
>   		return NULL;
>   
>   	data = arm_lpae_alloc_pgtable(cfg);
> diff --git a/include/linux/io-pgtable.h b/include/linux/io-pgtable.h
> index e19872e37e067..016fc1cf1de9f 100644
> --- a/include/linux/io-pgtable.h
> +++ b/include/linux/io-pgtable.h
> @@ -85,7 +85,12 @@ struct io_pgtable_cfg {
>   	 *	attributes set in the TCR for a non-coherent page-table walker.
>   	 *
>   	 * IO_PGTABLE_QUIRK_ARM_HD: Enables dirty tracking in stage 1 pagetable.
> +	 *	Contiguous hints are disabled when this quirk is enabled, since dirty
> +	 *	tracking updates individual descriptors while CONT groups require
> +	 *	identical attributes.
>   	 * IO_PGTABLE_QUIRK_ARM_S2FWB: Use the FWB format for the MemAttrs bits
> +	 * IO_PGTABLE_QUIRK_ARM_CONT_HINT: Enable use of the contiguous hint for
> +	 *	page-table consumers that have audited support for it.
>   	 *
>   	 * IO_PGTABLE_QUIRK_NO_WARN: Do not WARN_ON() on conflicting
>   	 *	mappings, but silently return -EEXISTS.  Normally an attempt
> @@ -103,6 +108,7 @@ struct io_pgtable_cfg {
>   	#define IO_PGTABLE_QUIRK_ARM_HD			BIT(7)
>   	#define IO_PGTABLE_QUIRK_ARM_S2FWB		BIT(8)
>   	#define IO_PGTABLE_QUIRK_NO_WARN		BIT(9)
> +	#define IO_PGTABLE_QUIRK_ARM_CONT_HINT		BIT(10)
>   	unsigned long			quirks;
>   	unsigned long			pgsize_bitmap;
>   	unsigned int			ias;
> 

-- 
Best Regards,
Yijie


