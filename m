Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12046606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3bviBx42;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgUdczsR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cH7z5CEq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=; b=3bviBx42E8v8Fv
	aUJOlwaJnk0l57X55v0XvW6zR3REUtiQGQ6nrhvM28CJVqgHmBoDORKWhYDwQywt1oYSpmIFROSfs
	PxX4LNALAKaUDBBD0Za1NPhFQNoAoaLSOGPEYqWXoDZAEp2NO5A4V12F8x7XRhDyvKKp3AE/SMVeS
	nadkbcUE1kyo/NYAxKmV5YrXDQIiymw64Ktq9bdfDR1yu1B/lkFpYa+ua4uis+uZIoW/6Zav/dHh8
	FgAbbn6Dv5syW6JSNNzYgGjU9eLfhMn4edIy7XoBfJXtasdtV8vT+szcGfl3AsmzUVyopwIk1Xz8o
	2yQgBi8mhax5EpnYV2uQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xackH-00000006jzM-291v;
	Mon, 07 Dec 2026 17:43:26 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xackF-00000006jyc-0kWY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:43:24 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV4SH4165626
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 17:43:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=; b=KgUdczsRABA589fm
	UeP2OWr2LQep9aNTuEO/6lkxpOnnYt3d8bCYK2LVTdcxS6MjiVmYyPcXGZ1wlTN4
	/yOeyMukmoUpr1vcQ8REOdGVwG7PLr1y7ltDrOZiePEReHEC6Ut6UkqS3AsGk1Kk
	NLM0uLS1Wl0uPqZrW6grPKGSlNP5kOy7PKXWcYKT5J4VBO0ngjQN4+cqXOpcaOLy
	7FsxVO4Xp2FwgR921+6trNvCRULm6g9wM/NXGrPvvDUqovpIEILh9NZLq0xG9vI/
	NGRAvNCA6mgmo6WiiMf3qTIJqI8qcX48NlG/C6sTAZcwZ/2kXl33HTh5LWwE6kJ1
	DcGqNw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e9ce0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 17:43:22 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5fa8e99so10367579c88.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796665402; x=1797270202; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=;
        b=cH7z5CEqy7RhADBYa/Fulg01pBRipBsWt0BVYGyqARy/zz9c1BV0fs+ynpIGYPo8lc
         rn2lJRDdbzjr6xNTeX6uQ4LmBq0ewUj9vsEU5sN+iPfilnbas6K08jsICrPYCCd0P7zX
         DNuAwtkMi8Z3GfbtOMzWahhkDLXc+Fc3XHFONnNf+AEdQnN5vLAgE4Nd1HK8ECREziaP
         7UlQ4qjE85+DKzsvCamT887UvDbNf2vLDPYQpwPHWdmK2aL/kzOuVhQ62av6gO1WQ1t2
         LrsSAIITc7eSvD6k/zGPM1bZ56R/PCp4e53grprcwT6y9x8vSJH3X7S3huhZKOckltsK
         VqSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665402; x=1797270202;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=;
        b=dUIa2bW8QgsFYUKlkFpBg+lc0/p8g01MUvc/F945bWR6ryEFIWcF6LelAPMtse8O/y
         Oq8BNyl5HD8hi5ikY2rCFhXQ2it1LSw17Of2GwUYHtXzFRlPndGHJicBuezAT77pgSsi
         lW8XR4BplNSyZ/Ocn+28H1f9GCBBqMsad9J3Aoc9Dn5aagxrgbNauKv/FvtjjW7KMQkD
         gno+vueYjvIURoHN5mi+AGkdh9MZTHnrzGXG+OCQj6eLM+Cw2RaVaNlw7OsErSOb30q1
         q2Ef709tDaqoXHwdEVNd7/D49bjegrHKPzE3NAWhZV3aZD6vm7CEPUg3PzvOmunoOgHd
         cvIQ==
X-Forwarded-Encrypted: i=1; AL+hErEi3ThulbmMyyWnLfydNzlgA1DRUmEpp19iofwwioBGFDWC18hQJ+E/Jvg1U24TMiOSL91hc55TtMIhBanOTFhY@lists.infradead.org
X-Gm-Message-State: APuU4Z8IsBLe+PwL45iBND/QzOhzibyDDJQIlc9SelrzMojQtbteA600
	UeDQjrgB/KSrzUd9Q++DysozlXHJqPoWvi57+gYimiKH54n8OxO6FDX9FGqW/KG2m/9XFXdXsGm
	hjGGLPry7ctIFAAXNIrHexCr5EjSbhYqbhqiniZDgRusoth0bVwYLusUBXM16YOfZTent1mfPq3
	Dhqg==
X-Gm-Gg: AZFdTZcA1UgTeuPmvOCJ2TnPxoKpfrh9OY0HXezOJkMeytFI6JEMGQUdNauOHLEOcus
	ga8cFqknagyNI0vWKx9MvaHSADj9BJ2jSiTE6U5xwbhROcZtWtoF+ZmUAqUEsNiMm51MfVAaDHx
	z/SxzDzaHQP1EtfG6rZ2rlRhovz/qSTn7+S0RygPpsOeoH2H5asgCbrEZQp3Gkm47IK5i2K4ocj
	LcMWXRhAtdB0LQb7mytpQrWlG5TeRA+cV0xTumuP2QLVXh3B0lFM00Mu1clwDYmFknc2nxRcs2t
	8kJh7d5t86qJ3fOsiP0VwZVqQ6DNR8VJLThEVAmxjK2oZ2UBewNNixHm4zuxwwVlSjnyqdoHuig
	Z/c91K9XksUywH2zEzTyhTHnQH6XtaUF8iNInJRMsAhIHulgL1bc4jQyzBTH4KXfoRG7arXm6
X-Received: by 2002:a05:7022:6628:b0:14d:cb67:afc4 with SMTP id a92af1059eb24-1b5d71249d2mr19647563c88.41.1796665402042;
        Mon, 07 Dec 2026 09:43:22 -0800 (PST)
X-Received: by 2002:a05:7022:6628:b0:14d:cb67:afc4 with SMTP id a92af1059eb24-1b5d71249d2mr19647511c88.41.1796665401492;
        Mon, 07 Dec 2026 09:43:21 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm36399474c88.13.2026.12.07.09.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:43:21 -0800 (PST)
Date: Mon, 7 Dec 2026 09:43:17 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Suzuki K Poulose
 <suzuki.poulose@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Marc
 Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
        James Morse
 <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru
 Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall
 <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni
 <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun
 <alpergun@google.com>,
        "Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
        Emi
 Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>,
        Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 02/11] KVM: arm64: Pass range filter to
 stage2_unmap_range
Message-ID: <20261207094317.0000472c@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-3-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-3-steven.price@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: gia40vB3EJMjCfwjJYvcruKtbz5oxC4R
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16f03a cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=EVoZ0LkqcxtRmrcllzEA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfXzZewMZDOiXDO
 cKByCAc/WUYufI3H3jtjHM2VwSO+QYpPjWBRYO7kRC3lQoKQpsK0J6pfL8ZUc5YJl2m9npmTwsB
 ExD8yGlo+kJauIeLHVk8MM142WUAHwnbYTEAVR3mQvO7c0usyiiv+zJ5rzQu0QA37ERIWda/88I
 7EhS+mLOgfn0wYFGhF89Q+n5EkJC3XoGFdN0BF8N7iIhjZTWsE3vujIjgHxUMYHYQ3i6upIap61
 LOD5vfKGcYKYY/W04YFRJ8Fu1p3kya0BYcU5Li8FdJMlBQ6yvckSdJQrkbJXGBHs5pc8OVmrsyw
 ixNYveTJGCAu2Lqa0J4ZkExsKcTy7u0SpcbNFPnqcMLWkPU9V+Ex73tMvAEl/U21xCDCe2w/l99
 +nMFTe059CH2UPeN6n7I35bkg0DvfH8S+5J6/pd55JzdWkRYNlwaM9Rl1f3PdxgIHRA/kLP4ife
 3O33tZPbCSGU8wSQP+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfXxlqZ+SV8JxNh
 QM0YagYetkxSj9FR9WPmNl8+zc6QZfxcmFEhhjxNlDKnUiBYL2Tt2e18ma7xHjIi9x4NkRwiX3M
 J7mLwZkT1jLmIHy1byZpM/o8RzgS8Oo=
X-Proofpoint-GUID: gia40vB3EJMjCfwjJYvcruKtbz5oxC4R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_094323_278808_9C82719E 
X-CRM114-Status: GOOD (  29.32  )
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

On Fri,  4 Dec 2026 11:57:09 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> With the introduction of private memory support, we need to
> handle invalidation requests with filters for a given type.
> Pass the range filter down to the stage-2 unmap operation.

Very short commit message wrap. Convention is somewhere near 75 chars
(some go for 72, but not 60!)

Personally I always find the boolean operations on enum values passed
as parameters ugly but it is valid C and used a bit in the kernel so
I guess one more case isn't too bad.

Meh, not my code to maintain, so I'm not that fussed.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/include/asm/kvm_host.h |  4 +++-
>  arch/arm64/kvm/mmu.c              | 31 +++++++++++++++++++++++--------
>  2 files changed, 26 insertions(+), 9 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
> index 8438251e1d1b..9d6258b213d1 100644
> --- a/arch/arm64/include/asm/kvm_host.h
> +++ b/arch/arm64/include/asm/kvm_host.h
> @@ -233,6 +233,7 @@ struct kvm_vcpu_ops {
>  };
>  
>  struct kvm_gfn_range;
> +enum kvm_gfn_range_filter;
>  struct kvm_s2_fault_desc;
>  
>  struct kvm_vm_s2_ops {
> @@ -243,7 +244,8 @@ struct kvm_vm_s2_ops {
>  					  u64 nr_pages);
>  	void (*vm_stage2_unmap_range)(struct kvm_s2_mmu *mmu,
>  				      phys_addr_t start, u64 size,
> -				      bool may_block);
> +				      bool may_block,
> +				      enum kvm_gfn_range_filter filter);
>  	int (*vm_mem_abort)(const struct kvm_s2_fault_desc *s2fd);
>  };
>  
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 7ebc8959d6fd..1c72c7a622b3 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -324,7 +324,8 @@ static int kvm_pgtable_stage2_unmap_tracked(struct kvm_pgtable *pgt,
>  
>  static void kvm_vm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>  				      phys_addr_t start,
> -				      u64 size, bool may_block)
> +				      u64 size, bool may_block,
> +				      enum kvm_gfn_range_filter filter)
>  {
>  	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
>  	int (*fn)(struct kvm_pgtable *, u64, u64);
> @@ -339,14 +340,16 @@ static void kvm_vm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>  
>  static void pkvm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>  				    phys_addr_t start,
> -				    u64 size, bool may_block)
> +				    u64 size, bool may_block,
> +				    enum kvm_gfn_range_filter filter)
>  {
>  	WARN_ON(stage2_apply_range(mmu, start, start + size,
>  				   pkvm_pgtable_stage2_unmap, may_block));
>  }
>  
>  static void no_stage2_unmap_range(struct kvm_s2_mmu *mmu,
> -				  phys_addr_t start, u64 size, bool may_block)
> +				  phys_addr_t start, u64 size, bool may_block,
> +				  enum kvm_gfn_range_filter filter)
>  {
>  }
>  
> @@ -388,25 +391,36 @@ static int kvm_pgtable_stage2_unmap_tracked(struct kvm_pgtable *pgt, u64 addr, u
>  }
>  
>  /**
> - * kvm_stage2_unmap_range -- Clear stage2 page table entries to unmap a range
> + * kvm_stage2_unmap_range_filter -- Clear stage2 page table entries to unmap a
> + * range
>   * @mmu:   The KVM stage-2 MMU pointer
>   * @start: The intermediate physical base address of the range to unmap
>   * @size:  The size of the area to unmap
>   * @may_block: Whether or not we are permitted to block
> + * @filter: Filter for the ipa range (private and/or shared)
>   *
>   * Clear a range of stage-2 mappings, lowering the various ref-counts.  Must
>   * be called while holding mmu_lock otherwise another faulting VCPU may
>   * come in and mess with things behind our backs.
>   */
> -void kvm_stage2_unmap_range(struct kvm_s2_mmu *mmu, phys_addr_t start,
> -			    u64 size, bool may_block)
> +static void kvm_stage2_unmap_range_filter(struct kvm_s2_mmu *mmu, phys_addr_t start,
> +					  u64 size, bool may_block,
> +					  enum kvm_gfn_range_filter filter)
>  {
>  	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
>  
>  	lockdep_assert_held_write(&kvm->mmu_lock);
>  	WARN_ON(size & ~PAGE_MASK);
>  
> -	kvm->arch.vm_s2_ops->vm_stage2_unmap_range(mmu, start, size, may_block);
> +	kvm->arch.vm_s2_ops->vm_stage2_unmap_range(mmu, start, size,
> +						   may_block, filter);
> +}
> +
> +void kvm_stage2_unmap_range(struct kvm_s2_mmu *mmu, phys_addr_t start,
> +			    u64 size, bool may_block)
> +{
> +	kvm_stage2_unmap_range_filter(mmu, start, size, may_block,
> +				      KVM_FILTER_PRIVATE | KVM_FILTER_SHARED);
>  }
>  
>  void kvm_stage2_flush_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t end)
> @@ -2597,7 +2611,8 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
>  	if (!kvm->arch.mmu.pgt)
>  		return false;
>  
> -	kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, may_block);
> +	kvm_stage2_unmap_range_filter(&kvm->arch.mmu, gpa, size, may_block,
> +				      range->attr_filter);
>  	kvm_nested_unmap_cipa_range(kvm, gpa, size, may_block);
>  
>  	return false;


