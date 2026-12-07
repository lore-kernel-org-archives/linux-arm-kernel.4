Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A981606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xtklAUJT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATp8jvOZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1LYrOQX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eMhDRj82R3O8oMr11l9ffoSWnnv6jK29IU6Xshmsk+g=; b=xtklAUJTzuITOx
	0gu+181cO4GmRx3IfoIFOhFecKSq3wcr0387XrSPAdpN3I3lOyB4TQ6z/zmjpGgZcB1JWreWV2yl2
	eXhZML03BOWr5vzP1ZODNSdaFuT5t7ZzfSo2k3+V9lp3BM+vwbj+byWx4ISNP/EoqIhnvPVof67SX
	hD+isAwQJkmQN9uUIaGEoRktXJMBl5z98kpADH7A3FeRDQ9fvRTAqU5dpQpOizqr3Sus6cIAdzuFk
	XeLvV5049lY1nhH6GYXjSBiOAw/BuPNodTZ771NHkhqWd9+twMPCY1lzaWtXlyS2+mQZsVUzN5tr4
	cIYvm8WKZ/fdbdM4QJcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadbd-00000006vMy-32bF;
	Mon, 07 Dec 2026 18:38:33 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadbb-00000006vMH-1Mhw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:38:32 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVTfk062431
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 18:38:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eMhDRj82R3O8oMr11l9ffoSWnnv6jK29IU6Xshmsk+g=; b=ATp8jvOZQyZhpOvP
	1ouf8fhZbehzyZd+5vXynDpq6YnnnBl8lUrhhPi2R3cP+rZ8ZOvH9eWZtkUB+G66
	mq3acjXK8xMOj/8sNx5TQmOK6dYth2JYMVCJdJ278LgSZOlKCwWt6GxHP5UJX65x
	+9995BHIAW+8PdNyekEPul87c9DW1Ea6GRMxG833DRjNj9IWI2E//QysF/Tay+fA
	AJFUU0aH43fGUhM3aNn5guIfdGK/cTLS8ioEJqRheJHIBg+GKptqCPvU4eXgild5
	HuXi8GTl6qr9g9LyRhFWCLdIftMpv3b2sxnUgU2HqEIUw8wK8YNXvjnwBk9w8rJs
	1RPjHA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh235r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 18:38:29 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so901499a91.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796668709; x=1797273509; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eMhDRj82R3O8oMr11l9ffoSWnnv6jK29IU6Xshmsk+g=;
        b=c1LYrOQXFx1/6fqNHzPk11PH2wKrIkCjlUXcwgCh1pDqI899UNez6jB7r36rUEqWZb
         KrOUHNDEbSgkA16ji6xrne5zYtBfafL6LOY3wZ9n2wLX2D57KP9nsWNiFCjDeoMlzFJz
         NkcgkAXQcJoq/L/evLkEsCi+V0F/AKNI+0bnwkH3orv+IHf3hh1WXhFvsTQyBrrlVSYP
         DX3UAFi4+gxwE2ZtITGBj/JMglVm3gZWOP7yEgz4hXuwxXsHc0F9+YupKhjPe8tcSQH2
         C4Npi3t1cz2BnpcrrPh4/d05INQ/bg8zVV26afHzu3LgwTWwa+oR02dI+R1HI1i+ttS1
         7rVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668709; x=1797273509;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eMhDRj82R3O8oMr11l9ffoSWnnv6jK29IU6Xshmsk+g=;
        b=mDgkPBw2yfnz9P7W+uc9PV+j9nvWbrFo16C9ijvneDzjmKjpT3qB5qUEljITph0R8V
         N2gyh8MZyytCtroMSgVGSrbSb7vmFkhfWrbgHLxJX58tUeH4JCC0He6J687IATb28Hjx
         59961D77qi+kb2cpF/nArxqrzUvDoTf8g2N24mR7je1rC4C0V6NDhT8TwPPsRBuGFcMK
         kL9jcMD+YWLpmQ6Xr/CbXv9KKw3fPG35kTNqo3/Esb5XWVw3ERxAWa9SMu1NvWVB2Zy9
         RxI5+zhElj1L3KPbxBzd0g30qj9K8C7MsLPMTG726a5fXhh0me1xIzQWxWVsfIoOXmSD
         COiw==
X-Forwarded-Encrypted: i=1; AL+hErEk9ifwmU8oUYCtxj2P5rVTJPpUweZ9L/yJ9i6QV40WvJd1OYlH8UVZjnhRMe20O8wjIhSG4oyGePXqIXwFkNfn@lists.infradead.org
X-Gm-Message-State: AB4q+uFpaGcPd416esqgCCmF3OpK5mUwEzArqPkYR22fVQ6g+s+sjt09
	Sgs4o73V1Umg/LZNAXVgeJcvgjWt1VPCpEJxKspWo4Tgqk7m30vO3Br6tb+uOof8mvHOckiaZDs
	y1XGEet884sfZi/+gky4HN541z2Nr4T51SphXetOpfo5rjFv9bXUiFpiBYkDKu4EL9/18HdvlN9
	ijgg==
X-Gm-Gg: AZFdTZcv6lUV+sYANIm09AhSZBH8sw8o/6omS7D34CPIzBGeRh9F275pTxUL9SYkwwu
	rtj/hPiCDVV1Aw+mvjLqmKfqA1ISrMCeyga7jDJ+OjcB0mTKbWJzZ0kR5aYdNCVmlfh1bAr/HWY
	m4JivmeibI1TXd6aoe46OqI3XiOTb+j1nfvukpxhWMwCZSFEgdyeyJUlfQ7oMZu96oc0lZ64NtO
	rJBQaUO1shMI4TRDcs21isAvsN/mTWtxe/0yTwOZMRKB3jXg8kbUxFVVMA5TNQ8xXTaiapayXUG
	hlPDBfvLxSF8QfFPOEJKJdd5CCBFuWLO6NmUhqhpDV1o5cg8+cXCmtOL/LMEKabUbwAqUO/XPk6
	lZWNIXgCW3ZSzlW9MF8SK5BRwXVH0Sc/9kY+R7YnePeNpEp0D3koopTf0qQSIYgwMZGVrFr1Y
X-Received: by 2002:a17:90a:d607:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b5e064a30dmr9652434a91.58.1796668708430;
        Mon, 07 Dec 2026 10:38:28 -0800 (PST)
X-Received: by 2002:a17:90a:d607:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b5e064a30dmr9652399a91.58.1796668707790;
        Mon, 07 Dec 2026 10:38:27 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd044bbsm443316a91.1.2026.12.07.10.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:38:27 -0800 (PST)
Date: Mon, 7 Dec 2026 10:38:22 -0800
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
Subject: Re: [PATCH v6 05/11] KVM: arm64: CCA: Add Realm RTT mapping and
 invalidation helpers
Message-ID: <20261207103822.000047da@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-6-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-6-steven.price@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JqtdA9vqOGzyTLf-RLBOD1v-WJGsQrjM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX/VWonRcFFUjG
 UOz8QlEibzY7DKiSdXdXow47GUMConLqPhNt5sF7AiTK49M8BGDQyVM0ewXpZb25Ev6bR1LCtPB
 FZUYhj34eDOXdvEhdCC7t3hVk70suKE=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16fd26 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=MiJlxzab_nicHLfaxw8A:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX8FHhuhCNGFxa
 7ZDoJIsvPylIJVgOAJrn3nNWLLxKg9HPW4eBTJbi/dluEezf2N69xPSgaAzM6HySPftK3JUgvxi
 k2Pu2WbhXirqsPU/IsZUwdmD/4XIXp23DuIeOnD2mAMc4ftUReKK6M98FB/VJxZhjpe09heKlDu
 ygKlY3mRAd0xRRkfX3ITdL2AU1/sK3W6fBwksPe7mkRFTCUeDukXrGkdON44gerK7YyhLDt/Dx1
 mgnmyi+vlmDYrfWeSDQjIgEr7dHBSyMr6+9PyAW71R7oGerCQ4gXCGbapeJF9MG1+XjDE2k4BIH
 ibQPDGRb0rdwREaSjWuMmu11x/JnnYBRm92Gc26+hVg2fVIFw2OX5Y+WUmsqedAZKZeptSObQVU
 IfJznFf7SVi/QemT4TrzoJtdlvxXY00x3gCVZj7/E0SPMq78g/ss/BTk83aC8ZK+8AqBOFxw49W
 FusTD3+aTrhywJEbYhg==
X-Proofpoint-ORIG-GUID: JqtdA9vqOGzyTLf-RLBOD1v-WJGsQrjM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_103831_492161_AF6E3782 
X-CRM114-Status: GOOD (  40.30  )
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

On Fri,  4 Dec 2026 11:57:12 +0000
Steven Price <steven.price@arm.com> wrote:

> Add the RMI RTT creation and unmap helpers needed by CCA Realm stage-2
> memory operations. REC exit handling and guest requested RIPAS changes
> follow in the vCPU series.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>

A few code style suggestions inline.  It's in a pretty good state, but if
you are respinning anyway, then some of these would give ever so slightly
easier to read code.

With or without it is good enough I think.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


> 
> ---
> Changes since v5:
> - Move RTT destruction into the following patch so creation and
>   invalidation helpers precede teardown. Allow private unmap to top up
>   its cache after dropping mmu_lock, then retry the RTT walk.
> 
> Changes since v4:
> - Drop RTT folding during unmap.
> - Avoid cache topups during shared unmap; use atomic RTT splits and
>   fall back to unmapping the whole block if a split fails.
> 
> Changes since v3:
> - Use the VTCR-derived Realm start level for RTT operations.
> 
> Changes since v2:
> - Use a local MMU cache during notifier invalidation, handle
>   failed RTT splits, and validate RMI levels and cache state.
> 
> Changes since v1:
> - Rework RTT creation and folding around missing or existing RTTs.
>   Use a shared RMI block-size helper and handle alignment, partial
>   progress and errors in range operations.
> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index 6a8bff1d8d46..ee16f5364b9a 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c


> +
> +static int realm_create_rtt_levels(struct realm *realm,
> +				   unsigned long ipa,
> +				   int level,
> +				   int max_level,
> +				   struct kvm_mmu_memory_cache *mc)

This code is a little random on argument wrapping. Might be worth deciding
on a style and sticking to it a little more closely.
Trivial though so up to you whether to bother.

> +{
> +	long ret = 0;
> +	phys_addr_t rtt = PHYS_ADDR_MAX;
> +
> +	while (level++ < max_level) {
> +		if (rtt == PHYS_ADDR_MAX)
> +			rtt = alloc_rtt(mc);
> +		if (rtt == PHYS_ADDR_MAX)
> +			return -ENOMEM;
> +
> +		ret = realm_rtt_create(realm, ipa, level, rtt);
> +		if (ret < 0)
> +			break;
> +
> +		if (RMI_RESULT_STATUS(ret) == RMI_ERROR_RTT &&
> +		    RMI_RESULT_DATA_LEVEL(ret) == level - 1) {
> +			/* The RTT already exists, reuse the granule at the next level. */
> +			ret = 0;

I'd be tempted to do this slightly differently to avoid the 'I'm fine reset the error code'
that is going on here. With an extra return code variable for the one that is
a long rather than an int.

		result = realm_rtt_create(realm, ipa, level, rtt);
		if (result < 0) {
			ret = result;
			break;
		}

		if (RMI_RESULT_STATUS(ret) == RMI_ERROR_RTT &&
		    RMI_RESULT_DATA_LEVEL(ret) == level - 1) {
			/* The RTT already exists, reuse the granule at the next level. */
			continue;
		}

		

		
> +			continue;
> +		}
> +
> +		if (ret) {
> +			WARN(1, "Failed to create RTT at level %d: %ld\n",
> +			     level, ret);
> +			ret = -ENXIO;
> +			break;
> +		}
> +		rtt = PHYS_ADDR_MAX;
> +	}
> +
> +	if (rtt != PHYS_ADDR_MAX)
> +		free_rtt(rtt);
> +
> +	return ret;
> +}
> +
> +static int realm_unmap_cache_topup(struct kvm *kvm,
> +				   struct kvm_mmu_memory_cache *mc,
> +				   unsigned int needed, bool *lock_dropped)
> +{
> +	int ret;
> +
> +	*lock_dropped = false;

Why not set that in the if?   Maybe this code gets modified later and
this makes more sense, but right now it seems like confining it
to path where we return with it set to this would be cleaner.

> +	if (kvm_mmu_memory_cache_nr_free_objects(mc) >= needed)
> +		return 0;
> +
> +	lockdep_assert_held_write(&kvm->mmu_lock);
> +	write_unlock(&kvm->mmu_lock);
> +	ret = __kvm_mmu_topup_memory_cache(mc, KVM_PGTABLE_LAST_LEVEL, needed);
> +	write_lock(&kvm->mmu_lock);
> +
> +	*lock_dropped = true;
> +	return ret;
> +}
> +
> +static void realm_unmap_shared_range(struct kvm *kvm,
> +				     unsigned long start,
> +				     unsigned long end,
> +				     bool may_block,
> +				     struct kvm_mmu_memory_cache *mc)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	unsigned long rd = realm->rd_phys;
> +	unsigned long next_addr, addr;
> +	unsigned long shared_bit = BIT(realm->ia_bits - 1);
> +
> +	if (start >= end)
> +		return;
> +
> +	/*
> +	 * Callers may pass either an IPA range or its shared alias. Add the
> +	 * shared bit only for the former. Use addition so an exclusive end at
> +	 * shared_bit advances to the end of the IPA space.
> +	 */
> +	if (start < shared_bit) {
> +		start += shared_bit;
> +		end += shared_bit;
> +	}
> +
> +	for (addr = start; addr < end; addr = next_addr) {
> +		long ret;
> +
> +		ret = rmi_rtt_unprot_unmap(rd, addr, end, RMI_ADDR_TYPE_NONE,

Similar comment on rd not adding much to the one below.

> +					   0, &next_addr, NULL, NULL);
> +		if (WARN_ON(ret < 0))
> +			return;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			break;
> +		case RMI_ERROR_RTT: {
> +			int err_level = RMI_RESULT_DATA_LEVEL(ret);
> +			int level = find_map_level(realm, addr, end);
> +
> +			if (WARN_ON(err_level < realm->start_level ||
> +				    err_level > KVM_PGTABLE_LAST_LEVEL))
> +				return;
> +
> +			if (err_level >= level) {
> +				/* Nothing present, so skip */
> +				next_addr = ALIGN(addr + 1,
> +						  kvm_granule_size(err_level));
> +				break;
> +			}
> +
> +			ret = realm_create_rtt_levels(realm, addr, err_level,
> +						      level, mc);
> +			if (!ret) {

Possibly similar comment to below, though in this case what is good and what
is bad is less obvious. I'd still keep to handling the function call failed
out of line pattern though.

> +				/* Retry with the RTT levels in place. */
> +				next_addr = addr;
> +				break;
> +			}
> +			WARN_ON(ret != -ENOMEM);
> +
> +			/* Splitting failed; unmap the entire existing block. */
> +			next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
> +			end = max(end, next_addr + kvm_granule_size(err_level));
> +			break;
> +		}
> +		default:
> +			WARN_ON(1);
> +			return;
> +		}
> +
> +		if (may_block)
> +			cond_resched_rwlock_write(&kvm->mmu_lock);
> +	}
> +}
> +
> +static void realm_unmap_private_range(struct kvm *kvm,
> +				      unsigned long start,
> +				      unsigned long end,
> +				      bool may_block,
> +				      struct kvm_mmu_memory_cache *mc)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	unsigned long rd = realm->rd_phys;
> +	unsigned long next_addr, addr;
> +	bool try_topup = may_block;
> +	long ret;
> +
> +	for (addr = start; addr < end; addr = next_addr) {

Given kernel is starting to move with the times you could do

	for (unsigned long addr = start; addr < end; addr = next_addr) {

to make the loop variable scope explicit.
Doesn't buy you that much in this particular case so up to you.

> +		unsigned long out_range;
> +		unsigned long flags = RMI_ADDR_TYPE_SINGLE;
> +		/* TODO: Optimise using RMI_ADDR_TYPE_LIST */
> +
> +		ret = rmi_rtt_data_unmap(rd, addr, end, flags, 0,
> +					 &next_addr, &out_range, NULL);
Maybe it changes in later patches, but if not I'd do

		ret = rmi_rtt_data_unmap(realm->rd_phys, addr, end, flags, 0,

as the local variable rd isn't adding much.  Not important though.

> +		if (WARN_ON(ret < 0))
> +			return;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			ret = undelegate_range_desc(out_range);
> +			if (WARN_ON(ret))
> +				return;
> +			break;
> +		case RMI_ERROR_RTT: {
> +			int err_level = RMI_RESULT_DATA_LEVEL(ret);
> +			int level = find_map_level(realm, addr, end);
> +
> +			if (WARN_ON(err_level < realm->start_level ||
> +				    err_level > KVM_PGTABLE_LAST_LEVEL))
> +				return;
> +
> +			if (err_level >= level) {
> +				/* Nothing present, so skip this RTT entry. */
> +				next_addr = ALIGN(addr + 1,
> +						  kvm_granule_size(err_level));

It is new code, if the relevant maintainers aren't fussy I'd go a bit longer to
have code like this on one line.  Trivial though so up to you.

> +				break;
> +			}
> +
> +			if (try_topup) {
> +				bool lock_dropped;
> +
> +				if (realm_unmap_cache_topup(kvm, mc,
> +							    level - err_level,
> +							    &lock_dropped))
> +					try_topup = false;
> +				if (lock_dropped) {
> +					/* Retry the RTT walk with mmu_lock held. */
> +					next_addr = addr;
> +					break;
> +				}
> +			}
> +
> +			ret = realm_create_rtt_levels(realm, addr, err_level,
> +						      level, mc);
> +			if (!ret) {

Whilst I can see you did this for line length, I'd have just gone long and kept
the good path inline and bad path out of line. Mixing if (ret) and if (!ret)
adds some to the review complexity a tiny bit.

			if (ret) {
				/* A failed split cannot leave the backing pages mapped. */
				KVM_BUG_ON(1, kvm);
				next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
				end = max(end, next_addr + kvm_granule_size(err_level));
				break;
			}

			next_addr = addr;
			break;

> +				next_addr = addr;
> +				break;
> +			}
> +
> +			/* A failed split cannot leave the backing pages mapped. */
> +			KVM_BUG_ON(1, kvm);
> +			next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
> +			end = max(end, next_addr + kvm_granule_size(err_level));
> +			break;
> +		}
> +		default:
> +			WARN_ON(1);
> +			return;
> +		}
> +
> +		if (may_block)
> +			cond_resched_rwlock_write(&kvm->mmu_lock);
> +	}
> +}

> diff --git a/drivers/firmware/arm_rmm/rmi.c b/drivers/firmware/arm_rmm/rmi.c
> index 77255a90e0a6..a9f42c9a4f79 100644
> --- a/drivers/firmware/arm_rmm/rmi.c
> +++ b/drivers/firmware/arm_rmm/rmi.c
> @@ -11,7 +11,6 @@
>  #include <linux/slab.h>
>  
>  #include <asm/memory.h>
> -#include <asm/pgtable-hwdef.h>
>  
>  /* RMM v2.0 defines RmiFeatureRegister0 to RmiFeatureRegister4. */
>  static unsigned long rmi_feat_reg_cache[5] __ro_after_init;
> @@ -183,15 +182,6 @@ int rmi_free_delegated_page(phys_addr_t phys)
>  }
>  EXPORT_SYMBOL_GPL(rmi_free_delegated_page);
>  
> -/*
> - * Convert the RmiAddrBlockSize to actual size. This is used in RmiDonateReq
> - * and RmiAddrRangeDesc*.
> - */
> -static unsigned long rmi_addr_block_size_to_bytes(unsigned long block_size_fld)
> -{
> -	return BIT(ARM64_HW_PGTABLE_LEVEL_SHIFT(3 - block_size_fld));
> -}

I suppose it doesn't matter that much as it's small but I'd have
preferred code move in a separate patch from more substantial changes.
I know not everyone agrees with that approach to splitting patches though
and its not my bit of the tree to be fussy about this!

> -
>  /*
>   * free_addr_range: Free memory described by the address range entry, which may
>   *		    be partially consumed by RMM.
> diff --git a/include/linux/arm-rmi-cmds.h b/include/linux/arm-rmi-cmds.h
> index a84e50ac851c..1a885f1017df 100644
> --- a/include/linux/arm-rmi-cmds.h
> +++ b/include/linux/arm-rmi-cmds.h
> @@ -13,8 +13,16 @@
>  #include <linux/string.h>
>  #include <linux/types.h>
>  
> +#include <asm/pgtable-hwdef.h>
> +
>  #define RMI_MAX_ADDR_LIST	256
>  
> +/* Convert the block size used by RmiDonateReq and RmiAddrRangeDesc. */
> +static inline unsigned long rmi_addr_block_size_to_bytes(unsigned long block_size)
> +{
> +	return BIT(ARM64_HW_PGTABLE_LEVEL_SHIFT(3 - block_size));
> +}
> +
>  struct rmi_sro_state {
>  	struct arm_smccc_1_2_regs regs;
>  	int addr_count;


