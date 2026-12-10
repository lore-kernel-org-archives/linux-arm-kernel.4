Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAB5606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O2AW+huF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGCmQmC6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V52QDB3K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=; b=O2AW+huFDDiGzk
	Xxi5VD8Fh9u9vxxNaJ3zKGkoV47ib2Cyxdfnw69Lo+rS+MJisjUgCVi3n5xfjVGK0S+sp+B0xW/2V
	wxQ95DzfLqquwkbzai9LRDTHHlcPus7kw5hj8aMQNJKG7Q3uUreE4//fR7HKckHzUEQspfDG19BpO
	NFlGVA/OeJMpUBZ29dCkgGGdqkb8tosHasLw3zwj6C6brU/z+356puxGO4LRQ+ju3wCA0PJ0tiEOl
	kIMq6WKBNWjMSRKhh2j+nIxkVqjG2pJbDkYzNrKf9WdlsC470ZwVymdPSujj9Ar+AiJSkvGD8RFXn
	DFZg0Vn9vIlorMmsbkBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbyK-0000000EeH1-1Lvy;
	Thu, 10 Dec 2026 11:06:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbyH-0000000EeE8-0wbS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:05:58 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9sGVX3562734
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:05:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=; b=eGCmQmC6Ta3FAbRS
	iuPNMotcepOCZOeO1e6Ct/v/hv9qVx/edLdF05JPzB33DEZzWe7v/n65AAVcisdW
	jcRy2KpjqSBMXtT2AuUQs7t0/RvL2pXeJT84a9f9MUrBMz/YO7ij24kqDOrpJoI4
	WOcPoJ4qtm7m8386VuRVsa36Ib5wSyw0qNnNw6Pi23vHFwFESuPk9CzXICPHNgH3
	L5PLjm/KNFBrEYJC1KhrFUBxkhOazwuqQ3pBvn8LcoYO88nMbiiXuipPp7QdJ8he
	0msqK41mn+O3LSnDVw+ASQNpIZKmi0GHZZ/HWdLY7aP3x8jNNX2RF3X2KGtE29tz
	DgHI3A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpu1v0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:05:56 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04053e460so18878675ad.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900756; x=1797505556; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=;
        b=V52QDB3KnEM6Ytf1f5LZRy3xXCT9zyuDRIJUrjL5mOSNwluUAVz/Id5I65W0r4yuvy
         7YJeRcF02Ce8oe30uKameevDPCaXtQc/5j2CpmTfswZgY407rQTIXhnyycfw3YTnYElI
         t/e9Sd46woTO6OVuq7RYbDlqgHyymdWquZ0lHTVNhoRhNXBI52W0Jr+K3eVD/7OaJM9O
         oce5taLesHex45vje8gYyxKqZwA7hMjpnfmyr97XXKSz/RCbdz+JQaAK/tlehjkTtcAO
         oJrJk2HTrHcCmSdZk3EpSAh4KjAuA/htwkoWu+vjidr7lWp6m4l1TEyeQa5Q7AFxCZ3h
         DdbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900756; x=1797505556;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=;
        b=gZOljtj5JrtlHvpatD+PWkMHVr+Em9dtKImLMUqUj24jES7EIAJY3lQnR1LwZYExOW
         knNBf3mJIJo2hGLHV+fcxRtFEPsLCdbLyJCgs7jH8wz84THS+n1D0Y0klS9n2fO6FONz
         ko/vObCuyoPMu3b06yl5PRCM4vXMTnSHBud9FLovXcC+Q+e4E8q/BAf9Ar6CwPC4iDkS
         wWhq3qvvF7xpPzvJTu4dUeCdIOIyCRjQvtoJIaPwA2rC/8Myslq5nMIjETvH0Je2rWvx
         h1vXh17acPuTL+5gtoFxhouhtBn9zfeThXCdxGpU/da4HnkW1WhoAsmPE/FQsbHsPr6c
         j7Cw==
X-Forwarded-Encrypted: i=1; AL+hErGlud3eY4KeHyKUnWtrATopXDdUP6jKXy1y6fk6NJo0pwjEwvKK7LhuQPvzEzyYrz6l08Agf0YEal8YjWA5R8zE@lists.infradead.org
X-Gm-Message-State: AB4q+uFUUhx46oC/bFVcdVR9it6gskbc+VdyF0Pk2ssn8fFg024YxOPG
	B2WkHwUwlNozCX8/tK8tjx67wf8BSbz5eHbqZPCJTNBJo1N1fy/qh46+bOX8CuxNQjFbdK3fcdR
	GNeagEKpGvRUZ5DcaoVzNAUMHccVi37F7ZOUW72xwOWhqQemScnJGBQtsmgVMtvmmwXAmRqbhTR
	0D5w==
X-Gm-Gg: AZFdTZfHwNMAI/zjWo+yqUwtLJOUO5fPEFJ7fYfRucG2AlrHXG3GOmeGoZoVIL56aF6
	NfUP0DRyX5JkSo+ZSjKa5qRw2NOYsgDL0p42yf/tH5xxkrsnrO4RhPCTC/Qlr02X8izTw9W4f+C
	eAUXOn7eykKC4Uut3lMa+kX8dPy35g6XInh028Hccf0FSWdMRfphDyCb1d/7rgI39A5Tz0WoGii
	baMNy+OartpiCkFj0cYOhhzgmXz12lHbBODJObVIMghGO82r643nPSQswdt6YMsCn+mvDYKs7q7
	wmaK4zSA/h14CzdUyIoBsL+N9SSROnawyQX8S8FayN6DwEnBkjs3TwqVV+WGZAeOly0eXi9rUcx
	k6oIcroNC/+BFXhlw3jfcc3v5amhJP/SxQs8ZGkwkW66aFrETd4CZbZgol0M2sUDEqLN2oqk8EJ
	GdmBsH+YY/ONWT9w14US2IarxDEWQZuwSXVbSiIQ+n/fXBN9df6k1j1txB8qDO48hZjQ==
X-Received: by 2002:a17:903:22c4:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f42c58c5b8mr60847045ad.35.1796900755478;
        Thu, 10 Dec 2026 03:05:55 -0800 (PST)
X-Received: by 2002:a17:903:22c4:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f42c58c5b8mr60846625ad.35.1796900754866;
        Thu, 10 Dec 2026 03:05:54 -0800 (PST)
Received: from [10.149.103.243] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b59eesm37780975ad.24.2026.12.10.03.05.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:05:54 -0800 (PST)
Message-ID: <dcf9220e-5893-4e15-bee2-74a5bfac63eb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:35:42 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 06/11] KVM: arm64: CCA: Destroy RTTs
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
        kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
        Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun <alpergun@google.com>,
        "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>,
        Emi Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju <enju.kohei@fujitsu.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-7-steven.price@arm.com>
Content-Language: en-US
From: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-7-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX+0IruBXDg9uO
 OR2n/wpwcFUmqexYI0QPjl95m85DJjbwAaS3Ia0SZY9+IiHl5I9VJY6GwFiXrvo9ANCcGTILXMj
 c+FkSzaH2GceOQ46eF4EH7rMawB0hxM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX8D/r2uLZVE1T
 +J8tKga1NstAcF5NO2NdkYRdRyALU1LflDiMyAp3lJ8FZxf46zRz8nM+EvW6s5X4l41eafI/zEb
 ev4ZfEhQgpjCvWZC8zJW1aQqa0EdZJ71xbop/1hInFprEMZMbnjo7eK1CDjhw8Pimc5Z/BRdDi3
 I+5nfnam4H4zT3HRwSpb6TFwcPouqk6cJf0yS6xNXWuXhNyEwjlbwyNL2Fsbh4Lm5CW7mG6ZqHQ
 aYLrQjKD/N0GZxIN8VHLA0jBaoM6C0I7Ne7W8sHr+xdKocVPZxWPofrhTdboaKbryN8YiczHUgz
 Bt24cTHZuY6yOaH5/CeE4R3MC6jOVa2O+kDBVzb8k7d6ucC5+k2mRRSe9v5Bt/YTt4iOlhwU+JN
 lnP3hUqGgvitj88d8MMCBRkbTSEZnwnTG6Ix4BzCOzqs1d8l2I+e00QvGZQYLWb6PwGllui+EU9
 KHkAakgOJMAZrnCQqnQ==
X-Proofpoint-ORIG-GUID: 3h3X5LR1m3OUsKLDLMO8y8pRlXFh7Qa1
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a8794 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=7CQSdrXTAAAA:8 a=cHH7yiFQxKbe7uhbWCgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: 3h3X5LR1m3OUsKLDLMO8y8pRlXFh7Qa1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1011 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_030557_289962_422B25CF 
X-CRM114-Status: GOOD (  36.97  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 04-12-2026 17:27, Steven Price wrote:
> The RMM owns the stage 2 page tables for a realm, and KVM must request
> that the RMM creates/destroys entries as necessary. The physical pages
> to store the page tables are delegated to the realm as required, and can
> be undelegated when no longer used.
> 
> Creating new RTTs is the easy part, destroying them is a little more
> tricky. The result of realm_rtt_destroy() can be used to effectively
> walk the tree and destroy the entries (undelegating pages that were
> given to the realm).
> 
> REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. Unmap
> the protected IPA half, then use REALM_TERMINATE to move the Realm to
> ZOMBIE. Destroy non-root RTTs before destroying the RD. Unprotected
> entries are not live and need no explicit unmap. Undelegate the root
> RTTs only after the RD has gone away.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> 
> ---
> Changes since v5:
> - Place RTT teardown after the mapping helpers it calls. Use the
>    Realm unmap helper directly during destruction.
> 
> Changes since v4:
> - Clarify Realm liveness and drop the stale start-level explanation.
> - Fold the RTT destroy wrapper, use a scoped mutex guard, and unmap
>    only private mappings during teardown.
> 
> Changes since v3:
> - Match VTCR's minimum of two stage-2 levels for Realm RTTs.
> - Use explicit config_lock cleanup in Realm destruction.
> 
> Changes since v2:
> - Use the actual stage-2 start level and correct the RTT skip
>    granularity. Free SRO state on final teardown errors.
> 
> Changes since v1:
> - Tear down created Realms in both NEW and ACTIVE states. Fix the
>    RTT start level, page accounting on failed undelegation, and
>    handling of RTT granules returned by RMI.
> ---
>   arch/arm64/include/asm/kvm_rmi.h |   3 +
>   arch/arm64/kvm/mmu.c             |  17 +++-
>   arch/arm64/kvm/rmi.c             | 164 +++++++++++++++++++++++++++++++
>   3 files changed, 183 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
> index 8d23d542bdd0..d23ec620195b 100644
> --- a/arch/arm64/include/asm/kvm_rmi.h
> +++ b/arch/arm64/include/asm/kvm_rmi.h
> @@ -58,6 +58,7 @@ enum realm_state {
>    * @state: The lifetime state machine for the realm
>    * @ia_bits: Number of valid Input Address bits in the IPA
>    * @start_level: Starting level of the Realm Translation Table
> + * @stage2_unmapped: The Realm's protected stage-2 mappings have been removed
>    */
>   struct realm {
>   	phys_addr_t rd_phys;
> @@ -72,12 +73,14 @@ struct realm {
>   	enum realm_state state;
>   	unsigned int ia_bits;
>   	int start_level;
> +	bool stage2_unmapped;
>   };
>   
>   u32 kvm_rmm_ipa_limit(void);
>   
>   int kvm_init_realm(struct kvm *kvm);
>   void kvm_destroy_realm(struct kvm *kvm);
> +void kvm_realm_unmap_stage2_all(struct kvm *kvm);
>   
>   enum kvm_gfn_range_filter;
>   
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 5e34555d4fa6..37adc20f0042 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1149,9 +1149,24 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
>   	return err;
>   }
>   
> +static void kvm_realm_uninit_stage2(struct kvm_s2_mmu *mmu)
> +{
> +	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
> +
> +	guard(mutex)(&kvm->arch.config_lock);
> +	if (kvm_realm_state(kvm) == REALM_STATE_NEW ||
> +	    kvm_realm_state(kvm) == REALM_STATE_ACTIVE) {
> +		kvm_set_realm_state(kvm, REALM_STATE_DYING);
> +		kvm_realm_unmap_stage2_all(kvm);
> +	}
> +}
> +

A question about the teardown flow here.

Could REALM_STATE_DEAD be handled in kvm_realm_uninit_stage2()?
If so, could the kvm_realm_unmap_stage2_all() call then be removed
from kvm_destroy_realm()?

Since kvm_destroy_realm() currently runs after kvm_uninit_stage2_mmu(),
I was wondering whether the additional unmap is needed for a specific
state.

>   void kvm_uninit_stage2_mmu(struct kvm *kvm)
>   {
> -	kvm_free_stage2_pgd(&kvm->arch.mmu);
> +	if (kvm_realm_is_created(kvm))
> +		kvm_realm_uninit_stage2(&kvm->arch.mmu);
> +	else
> +		kvm_free_stage2_pgd(&kvm->arch.mmu);
>   	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
>   }
>   
> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index ee16f5364b9a..f176ea9184d7 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c
> @@ -102,6 +102,30 @@ static long realm_rtt_create(struct realm *realm,
>   	return rmi_rtt_create(realm->rd_phys, phys, addr, level);
>   }
>   
> +/*
> + * realm_rtt_destroy - Destroy an RTT at @level for @addr.
> + *
> + * Returns - Result of the RMI_RTT_DESTROY call, and:
> + * @rtt_granule:	RTT granule, if the RTT was destroyed.
> + * @next_addr:		IPA corresponding to the next possible valid entry we
> + *			can target
> + */
> +static long realm_rtt_destroy(struct realm *realm, unsigned long addr,
> +			      int level, phys_addr_t *rtt_granule,
> +			      unsigned long *next_addr)
> +{
> +	unsigned long out_rtt;
> +	long ret;
> +
> +	ret = rmi_rtt_destroy(realm->rd_phys, addr, level,
> +			      &out_rtt, next_addr);
> +
> +	if (ret == RMI_SUCCESS)
> +		*rtt_granule = out_rtt;
> +
> +	return ret;
> +}
> +
>   static int realm_create_rtt_levels(struct realm *realm,
>   				   unsigned long ipa,
>   				   int level,
> @@ -143,6 +167,125 @@ static int realm_create_rtt_levels(struct realm *realm,
>   	return ret;
>   }
>   
> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> +				   unsigned long start, unsigned long end)
> +{
> +	ssize_t map_size;
> +	unsigned long addr, next_addr;
> +
> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> +		return -EINVAL;
> +
> +	map_size = kvm_granule_size(level - 1);
> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> +		return -EINVAL;
> +
> +	for (addr = start; addr < end; addr = next_addr) {
> +		phys_addr_t rtt_granule;
> +		long ret;
> +		unsigned long align_addr = ALIGN(addr, map_size);
> +
> +		next_addr = ALIGN(addr + 1, map_size);
> +
> +		if (next_addr > end || align_addr != addr) {
> +			/*
> +			 * The target range is smaller than what this level
> +			 * covers, recurse deeper.
> +			 */
> +			ret = realm_destroy_rtt_level(realm,
> +						      level + 1,
> +						      addr,
> +						      min(next_addr, end));
> +			if (ret)
> +				return ret;
> +			continue;
> +		}
> +
> +		ret = realm_rtt_destroy(realm, addr, level,
> +					&rtt_granule, &next_addr);
> +		if (ret < 0)
> +			return ret;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			free_rtt(rtt_granule);
> +			break;
> +		case RMI_ERROR_RTT:
> +			if (next_addr > addr) {
> +				/* Missing RTT, skip */
> +				break;
> +			}
> +			/*
> +			 * We destroy the RTT range for the full IPA
> +			 * space, after everything is unmapped. Also we
> +			 * descend down only if we cannot destroy a
> +			 * top level RTT. Thus RMM must be able to walk
> +			 * to the requested level. e.g., a block mapping
> +			 * exists at L1 or L2.
> +			 */
> +			if (WARN_ON(RMI_RESULT_DATA_LEVEL(ret) != level))
> +				return -EBUSY;
> +			if (WARN_ON(level == KVM_PGTABLE_LAST_LEVEL))
> +				return -EBUSY;
> +
> +			/*
> +			 * The table has active entries in it, recurse deeper
> +			 * and destroy the RTTs.
> +			 */
> +			next_addr = ALIGN(addr + 1, map_size);
> +			ret = realm_destroy_rtt_level(realm,
> +						      level + 1,
> +						      addr,
> +						      next_addr);
> +			if (ret)
> +				return ret;
> +			/*
> +			 * Now that the child RTTs are destroyed,
> +			 * retry at this level.
> +			 */
> +			next_addr = addr;
> +			break;
> +		default:
> +			WARN_ON(1);
> +			return -ENXIO;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +static int realm_destroy_rtts(struct kvm *kvm)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	unsigned int ia_bits = realm->ia_bits;
> +
> +	lockdep_assert_held(&kvm->arch.config_lock);
> +	if (WARN_ON_ONCE(!realm->stage2_unmapped))
> +		return -EINVAL;
> +
> +	/* Root RTTs remain until after the RD has been destroyed. */
> +	return realm_destroy_rtt_level(realm, realm->start_level + 1,
> +				       0, 1UL << ia_bits);
> +}
> +
> +void kvm_realm_unmap_stage2_all(struct kvm *kvm)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +
> +	lockdep_assert_held(&kvm->arch.config_lock);
> +
> +	if (realm->stage2_unmapped)
> +		return;
> +
> +	write_lock(&kvm->mmu_lock);
> +	kvm_realm_unmap_range_filter(kvm, 0,
> +				     BIT(realm->ia_bits - 1), true,
> +				     KVM_FILTER_PRIVATE);
> +	write_unlock(&kvm->mmu_lock);
> +
> +	realm->stage2_unmapped = true;
> +}
> +
>   static int realm_unmap_cache_topup(struct kvm *kvm,
>   				   struct kvm_mmu_memory_cache *mc,
>   				   unsigned int needed, bool *lock_dropped)
> @@ -352,14 +495,32 @@ void kvm_destroy_realm(struct kvm *kvm)
>   	struct realm *realm = &kvm->arch.realm;
>   	size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
>   
> +	/*
> +	 * Serialize final Realm destruction with Realm creation and stage-2 unmapping,
> +	 * which also access Realm state under config_lock.
> +	 */
> +	guard(mutex)(&kvm->arch.config_lock);
> +
>   	if (!kvm_realm_is_created(kvm))
>   		goto out_free_sro;
>   
>   	kvm_set_realm_state(kvm, REALM_STATE_DYING);
>   
> +	/*
> +	 * REALM_DESTROY requires the realm to be non-live: all RECs must have
> +	 * been destroyed and the root RTTs must be empty. Unmap protected IPAs
> +	 * and destroy any non-root RTTs before tearing down the RD. The root
> +	 * RTT pages are still owned by the RMM at this point, so keep the KVM
> +	 * pgtable alive until after REALM_DESTROY and undelegation.
> +	 */
> +	kvm_realm_unmap_stage2_all(kvm);
> +
>   	if (WARN_ON(rmi_realm_terminate(realm->rd_phys, realm->sro)))
>   		goto out_free_sro;
>   
> +	if (WARN_ON(realm_destroy_rtts(kvm)))
> +		goto out_free_sro;
> +
>   	if (WARN_ON(rmi_realm_destroy(realm->rd_phys, realm->sro)))
>   		goto out_free_sro;
>   	rmi_free_delegated_page(realm->rd_phys);
> @@ -370,6 +531,9 @@ void kvm_destroy_realm(struct kvm *kvm)
>   
>   	kvm_set_realm_state(kvm, REALM_STATE_DEAD);
>   
> +	/* Now that the realm is destroyed, free the entry-level RTTs. */
> +	kvm_free_stage2_pgd(&kvm->arch.mmu);
> +
>   out_free_sro:
>   	kfree(realm->sro);
>   	realm->sro = NULL;


Best Regards,
Lokanadha M R

