Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190A1606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mxuGdd8n;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfGgg0mV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JA5ZEq1V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gDlOrjHELMYtnw2kJfmZs5iR2qQQovmVl2uAHE0F6mU=; b=mxuGdd8nzMACB8
	4FEBjrHn03kW+1tPgvCgdYPHdL0xd6ozdcT/ub+3cJQM0+9mAdCHd1ldK7qvCXubABOOJujAxhzkt
	nj+h4L72qTmLUO5Y3GmdNC18eBBKxCMddp0x8C+xfkNhHf+9c3BIXSKY8aiTTkpegdO7VLMixxaKD
	nAa/rEtShE7cNvGJYSaKtWqYS0ZcBB7XjOaYEBhZJwXTz5CucVK2rzSPBYwIPXhALCnLLdHTjvueb
	M+w2ilkikhthSCpERxChq5CxvDgDPHwuRbp8BKb64ZigVx/buRcsPJX3Y1n0PAY/6MLRZEHBsSW3a
	6ZOQuUTn/hTC3vq+yj7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad5R-00000006pXn-3Ivy;
	Mon, 07 Dec 2026 18:05:17 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad5P-00000006pX5-38Xe
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:05:16 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVcIC3645701
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 18:05:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gDlOrjHELMYtnw2kJfmZs5iR2qQQovmVl2uAHE0F6mU=; b=YfGgg0mVu0AImZKF
	cuYkwmocV9PXGKEzrhoQlcdYUEJd3+lP0vHBl06ZMxNCdvqHZKhNigut7BueZjlo
	O2fdyR7qn/hzerHkxUeIStWVsJzs5nx1hupGQDh2JHG3eSnolpEdVJyGXWU6pxT5
	vBkPWt7N+GJEzvzYdTQf04JCHPRcwIOh14GxNnRON8H4v1M+iF08Vd16Xv8ChW+S
	bMMZOs04gN84nfpZqm8V2hnVYXBMJeqES2mfmWBrwk8u/nT8ohcoUwEUZxrrKnOU
	ru0j4fqNEx7mo7rsPww782asRffWtWXd0/NhL8xdcr17cSJtV7ay+LbFpLZMqVT7
	Q8hfDw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf41u42-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 18:05:14 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38751f8cc15so9739967eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666714; x=1797271514; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gDlOrjHELMYtnw2kJfmZs5iR2qQQovmVl2uAHE0F6mU=;
        b=JA5ZEq1VCZ+DZOS8YMHePV4uTONUtv9QCWkz5Ix9HQeErDk+hW8BmAeNV/bgSWGa0S
         QKmw8rFcg9jMvXIM+usDhvRGayvArrsItDt6MAvsm1cq/ig4iDtLg4t4cDYm2gQG62Is
         XmtaAJKXzwxrTeMHBydMfWsfkbT26lfsZRLfs4jKDUy9KW+UGxmgOeUvH9jz9HhNFOqE
         EVycWIWSBnj+C2V7FEpbzudPowOzRNClTkI18ywmRU/CIsnSFVxGihl4kxUXZSQaACak
         eJrzPp4fSDcMGhw8kbmHFSYshJAksOXYFoHTpuYm7b7j/AteD9uNMDQIMtHNAgnSVTD4
         UmXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666714; x=1797271514;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gDlOrjHELMYtnw2kJfmZs5iR2qQQovmVl2uAHE0F6mU=;
        b=JyCM60TQJL6F16FDE1NHeHTFDjsNNCkE9xtHfMgH3b56XlV6XJWMyTFeni0SsSSG08
         e4Bu7xu++OfWLMYlwtJLgEF5wbEy/Zc2tonjV+0IjCUbds1+RgKUe/afxyl1pJl5Q6Bh
         tG8CZLAItQIG9a1TnX7HqShnAzjbNkX8uOEmNRclPljihVXCRRnuZsRlQoKtEnlqkGoP
         RWkT2eBN8cMcW/uscapzfR+Xo36QtzKuwn9ZE28fNQ97vbzeS4ja4SB2pJ9bKWoPkM8i
         Me50nNeA5/nzZQQL4sTePucJEVFD6S4kZTE2ANXB9WwTul8LsLNqGiYrGFzvw2edZIzh
         yu4Q==
X-Forwarded-Encrypted: i=1; AL+hErHq6SilIBROjNOARhc1Z6IjQat+vyG5wcH4/IwKBlnJstUurXmcOCRf46qBKHwZNfD+sbCxMHe3bN6JTQ0aRC5w@lists.infradead.org
X-Gm-Message-State: AB4q+uGM4Qj139ALvmqhklUsEehgaMtdO+cEPZxmaPZiHMPU5b/VI5Gu
	RliCfVsDN+d5QYZVk2ZRxLmU9Vqo8KxoPj3ixDrrblwSaDnMB6lsnsPMR/TpdgsTF0zdHGvtqzz
	HseFz9Ka/tDn98HenFU5tCEkatfLLxRbeCdKGbjk/SkC+f1gGDvtprfDGKD3iKaFL9ULM2hN4zw
	X2nA==
X-Gm-Gg: AZFdTZdCh3GhSAjbtvLSe5Qq5n/WQgUKg5fM/MxnUoEVQWx3a9o7JDiUXJI5RLKNdtk
	Swd7j2sdBy9B5Y+7zjBz/uu6qr/sv2yJ+HlB3KV3nIc3DUVHDjx0ytSsbx73cQ1JuMUmR13P2hO
	XtnNHNryzpTxFMlXzQyiiR82KS6Sr6kLiN6vp8yzq5GJRPMVlTSV5ttfZyzqZ8JFJhhY/uaGt7q
	F1iRztbqeApmYx9DrdCLRCxKYH1jRfLLzBNyCxBnrZLYrCVORb8KDRYtual2d5HYN/+oa7YH2Gi
	pYfCavGOXNageXmvAxD3wP0MBj5eTFm6px8CwEmsWVTGcdwp3VoJ1aA3kA8MzOU9Y2tSU0YFEU4
	7umzF7UGyaPBozkLYwgwPk7wBiJWO7FWkOBo9cakIQcYEF3qxHZc6q+zdNv2qJLT7a6WQnZJU
X-Received: by 2002:a05:7300:d0b0:b0:35d:4185:5395 with SMTP id 5a478bee46e88-387521988bdmr10900296eec.16.1796666713896;
        Mon, 07 Dec 2026 10:05:13 -0800 (PST)
X-Received: by 2002:a05:7300:d0b0:b0:35d:4185:5395 with SMTP id 5a478bee46e88-387521988bdmr10900246eec.16.1796666713037;
        Mon, 07 Dec 2026 10:05:13 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm45060307eec.5.2026.12.07.10.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:05:12 -0800 (PST)
Date: Mon, 7 Dec 2026 10:05:09 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon
 <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver Upton
 <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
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
 <enju.kohei@fujitsu.com>
Subject: Re: [PATCH v6 04/11] KVM: arm64: CCA: Add basic infrastructure for
 creating a realm
Message-ID: <20261207100509.00005286@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-5-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-5-steven.price@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: l6jau51qcnOmrYN8K9Aod6jsICglx87z
X-Proofpoint-GUID: l6jau51qcnOmrYN8K9Aod6jsICglx87z
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16f55b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=UJGvvl4IgURAWtrpaGgA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX7sunkgzwyMLP
 duw16qxn1p1VLNq66V9oEUW+BSSl0hI1OB3zuMGye2OTmV6PYPnmo7c6eaHIQ+d6y+ESnKSJmYc
 3J7xGYYeb+0fBsjhAyt5KAUCjqjUlQ4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX0BASqq3VLoC7
 lBcxh8iRhso/Vr/h8pfuT+pyTKCJMEiaEi0DbtCiim/E9ZrehACCBHyH6Z3XeFisv0xf+ivYlJT
 1Lev9MVvV/SUlcyQhgILCYy73Mza5U0a5kK6s5ufBDchhOu8hrRDPFwJa2jfOvE5sj1R+TvUje/
 RX1Xmg8wXYp2eDjHJtKnh6kwu9jr5R6johVia3axbGB3zDL+9YZ0ox+p5SCAPyVBUvbLR8eAAon
 2KxamPDKGreYVCrITQao3SkolQbm26jJWgFZ2vehtQQpug7iRWxF0lfN1Svwontw2NuJmBw4B8y
 IfvPn+jC+PCi9Dx9lsJSE17FWWKCKrrT6odm5/3/d9bzrDASXadSYVPg1cos4rRfGdk1HLU9Hv2
 uDFacZU0DJMKrre0u/HgATXIFlNSSo86dMCfP0HMLd6y0RwNR+6SGUxE5KW2VIqmiMUT+PLuUN7
 aBt7aiKngXO6QOFD47g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_100515_813558_B6585E5B 
X-CRM114-Status: GOOD (  35.11  )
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

On Fri,  4 Dec 2026 11:57:11 +0000
Steven Price <steven.price@arm.com> wrote:

> Introduce the skeleton functions for creating and destroying a realm.
> The requested IPA size is checked against both the KVM and RMM limits.
> 
> The actual work of constructing the realm will be added in future
> patches.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

I wondered a bit on whether it would be cleaner to move this
is_realm checks inside the calls and then call the create and destroy
unconditionally.  However I see that pkvm is done how you have it here
so for local consistency fair enough.


Another little wrapping comment to tidy up if you are doing another
spin.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> 
> ---
> Changes since v4:
> - Simplify RD teardown now that a created Realm always has an RD.
> 
> Changes since v3:
> - Use the preceding destruction dispatch instead of a temporary
>   Realm-specific check in kvm_stage2_destroy().
> 
> Changes since v2:
> - Move ARM_RMM_RMI selection and rmi.o build registration here.
>   Store the RD physical address from the outset and free SRO state
>   on Realm teardown errors.
> 
> Changes since v1:
> - Cap the Realm IPA size at the smaller KVM and RMM limit, and record
>   the selected IPA size when initializing Realm state.
> ---
>  arch/arm64/include/asm/kvm_rmi.h | 23 +++++++++++++
>  arch/arm64/kvm/Kconfig           |  1 +
>  arch/arm64/kvm/Makefile          |  2 +-
>  arch/arm64/kvm/arm.c             |  9 +++++
>  arch/arm64/kvm/mmu.c             |  7 +++-
>  arch/arm64/kvm/rmi.c             | 58 ++++++++++++++++++++++++++++++++
>  6 files changed, 98 insertions(+), 2 deletions(-)
>  create mode 100644 arch/arm64/kvm/rmi.c
> 
> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
> index 67f16793b4d0..4ac1af622872 100644
> --- a/arch/arm64/include/asm/kvm_rmi.h
> +++ b/arch/arm64/include/asm/kvm_rmi.h
> @@ -6,6 +6,9 @@
>  #ifndef __ASM_KVM_RMI_H
>  #define __ASM_KVM_RMI_H
>  
> +#include <linux/arm-smccc-rmi.h>
> +#include <linux/kvm.h>
> +
>  /**
>   * enum realm_state - State of a Realm
>   *
> @@ -50,10 +53,30 @@ enum realm_state {
>  /**
>   * struct realm - Additional per VM data for a Realm
>   *
> + * @rd_phys: Physical address of the RMM-managed Realm Descriptor (RD) granule
> + * @sro: Preallocated SRO state context for Realm MMU operations
>   * @state: The lifetime state machine for the realm
> + * @ia_bits: Number of valid Input Address bits in the IPA
> + * @start_level: Starting level of the Realm Translation Table
>   */
>  struct realm {
> +	phys_addr_t rd_phys;
> +	/*
> +	 * Reused by RTT map/unmap SRO commands. Those commands are only
> +	 * issued from Realm stage-2 map/unmap paths while kvm->mmu_lock is
> +	 * held for write, including Realm fault handling where
> +	 * kvm_fault_lock() takes the write side, so concurrent use is
> +	 * serialized.

Wrap comments all the way up to 80 chars.
	 * Reused by RTT map/unmap SRO commands. Those commands are only issued
	 * from Realm stage-2 map/unmap paths while kvm->mmu_lock is held for 
	 * write, including Realm fault handling where kvm_fault_lock() takes
	 * the write side, so concurrent use is serialized.

Unless you are doing something clever wrt to later changes in this patch set to
the same comments and churn reduction in which case this is fine.

> +	 */
> +	struct rmi_sro_state *sro;
>  	enum realm_state state;
> +	unsigned int ia_bits;
> +	int start_level;
>  };


> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index d79e5451923d..7c22d9474a38 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -300,6 +300,13 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
>  
>  	bitmap_zero(kvm->arch.vcpu_features, KVM_VCPU_MAX_FEATURES);
>  
> +	/* Initialise the realm bits after the generic bits are enabled */
> +	if (kvm_vm_is_realm(kvm)) {

Comment at top. Almost feels like it would be nicer to push the
check into init_realm, but that would be inconsistent with how
pkvm is done so fine as is.

> +		ret = kvm_init_realm(kvm);
> +		if (ret)
> +			goto err_uninit_mmu;
> +	}
> +
>  	return 0;
>  
>  err_uninit_mmu:
> @@ -364,6 +371,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
>  
>  	kvm_destroy_nested(kvm);
>  	kvm_arm_teardown_hypercalls(kvm);
> +	if (kvm_vm_is_realm(kvm))
> +		kvm_destroy_realm(kvm);
>  }

