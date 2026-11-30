Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4528606A337
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mbNS23So;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HvVVr9d+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xMSgv20iyGsPNWGnSYabuIyEUyZC0zLyTPulrDEPK5I=; b=mbNS23SoHrGtcnNpVVW7E11X1e
	w1t586H4c9hipxp34uKtL3v0RFvqni2JkHs8dS9QE8lNVFUBbPQOPjcGKmkmn1nCzg9siP872lXiB
	e8oSg9h0hQlsTfE9uiSJQHidYwHu9bMJ/pVeQY26tbiQIgDFhYt41ZRrW9lao16YUcQWng9aXJ0Ua
	nUQqLizZ0NpMkmbroAj8TrxNBAd7ikzr2DkQdcj4/fnyeHJkRw0IAUBlR2/GQKe1Ql8pRcWFcw9sJ
	/3be+R0h8AiVht6Vc3FuP2JCctCnGOOtErb5mdYX2pFx5guwt8yJrMbMgiycIky6SDYoY6aVPaxeO
	AiPo4cVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1ZV-00000004jjT-2oDF;
	Mon, 30 Nov 2026 13:37:33 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1ZS-00000004jiE-2bGx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:37:31 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUDYmKS2018973;
	Mon, 30 Nov 2026 13:36:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=xMSgv20iyGsPNWGnSYabuIyEUyZC0z
	LyTPulrDEPK5I=; b=HvVVr9d+zZEpWmpN+ua/Mb0wxZZ7oMa/zn2YWRaerp1wVm
	eZqUPp8+FsnW6gdlpQulqGNxvzMEms7iQGFcOLoKc85KlLaAT+o3oSZ8+9Z8uz6c
	CanMosJkZ5ymweSQMTukppyyw0UU5G2kOhsldKA4PZeKNNv2KfYfPidnbhw2uuow
	6t0BmzaoaI9Zi3N+WujsWJ3iYdrAF7W3Rp61Hpi4vuu17ydkShBLRn3HfNgslapU
	mY60LJOXXsyj6qBdVHwGu7kEm01hCrfHr71V0zLrOe0Aj6GW+fOcrLvf/prtmi1u
	bjwfesFXrblVeppAjIqqaS8lJq7auJzZf9RP/uxQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchfq5d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 13:36:56 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUDJXUh3530555;
	Mon, 30 Nov 2026 13:36:55 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j89nvd5ac-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 13:36:55 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUDareC45154596
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 13:36:53 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 489BF2004B;
	Mon, 30 Nov 2026 13:36:53 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8683A20040;
	Mon, 30 Nov 2026 13:36:52 +0000 (GMT)
Received: from osiris (unknown [9.111.45.38])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 30 Nov 2026 13:36:52 +0000 (GMT)
Date: Mon, 30 Nov 2026 14:36:51 +0100
From: Steffen Eiden <seiden@linux.ibm.com>
To: Dan Carpenter <dan@pereq.eu>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
        Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Rusty Russell <rusty@rustcorp.com.au>,
        Marcelo Tosatti <mtosatti@redhat.com>,
        James Morse <james.morse@arm.com>, Sebastian Ott <sebott@redhat.com>,
        Eric Auger <eric.auger@redhat.com>,
        Paolo Bonzini <pbonzini@redhat.com>,
        Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>,
        Karthik Bhargavan <karthik@pereq.eu>,
        =?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
        linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 3/9] KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1
 when resetting a vcpu
Message-ID: <20261130133651.20600-A-seiden@linux.ibm.com>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
 <20261130-double_exception_v3-v3-3-864856664b26@pereq.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-double_exception_v3-v3-3-864856664b26@pereq.eu>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NCBTYWx0ZWRfX80MUzUowDjHe
 LZ71+CEEcemlR9I3y/VjqHQpAIM1YGAdZncDArmQPWya2qpaXbTFaWJtcug05mAcYQCDv4QIYxh
 3BiFS9nz5/U31h0KnkAlRQMpkdtXPzXnO4Xk+RUHMg9mqEnbETww5x0lBMuS6Qp7Wpfv0Lvqs+b
 V1S606Gkjg+AMw0PrWY8QoPZZ5J0krYvujoNBJd98F4l6aSf6t7+rKar+s9Gz+zbolP1bNXq4XA
 rwKa0xIrDY2F+budK5yJARcWZk08+rW7m77S8wCndxzhCGlGNiqVw5HYnoeu0ZoxElqb48yZHjQ
 ZKDeaTZVJoJUZ4WI+stNwEAkxjYaYOCBWlFPNmqkWcTb20cKtmI7ic5n3BlfwJs96YWIMOo2CTs
 T50kfXmofWyJsWumhhCtCje3O7Wvn6p2M3y0tUbp7g+KF72h4v69S7D0AsKnLHA8f+PzdBCIBmz
 rVy3sqLDg+ECtetbbbg==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0d7bf8 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=9T-HPDOZAAAA:8 a=VnNF1IyMAAAA:8 a=Y_BKMlB-fZUQ_cezbhMA:9 a=CjuIK1q_8ugA:10
 a=PONNgiUjRR_v8ZwuZ4b9:22
X-Proofpoint-ORIG-GUID: zFp-XZuYBSfCNuuNdSlYbtMfeLuGdjZD
X-Proofpoint-GUID: Z3zduYZApmYDD_96lR0stCW29YHQgZaz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NCBTYWx0ZWRfX7oOkvGhNl6NW
 +kyqX5nJGgpJzBP7yGOXJT0xZGPJ3GaU0ioJfG4dYZtcZQ1npvzcvum6olLuPlA54RBOX1fjpvU
 zL45cTF8GhFAYGE9AcSYL07HLdE74ns=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1011
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300054
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_053730_778013_DA32983D 
X-CRM114-Status: GOOD (  28.66  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:48:15AM +0300, Dan Carpenter wrote:
> Resetting a vcpu keeps the old values of SP_EL1, ELR_EL1 and SPSR_EL1.
> Commit e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
> changed the reset to only clear the general purpose registers, SP, PC
> and PSTATE, and later commits moved these three registers to the system
> register array without a reset value.  Commit 85d703746154 ("KVM: arm64:
> Fully zero the vcpu state on reset") fixed the FP registers and the
> 32-bit SPSRs the same commit missed, but not these three.
> 
> The impact is that the guest that boots next can read the previous
> kernel's stack pointer and exception return address.  KVM_GET_ONE_REG
> also returns the old values to userspace, and a rebooted VM doesn't
> start in the same state as a new one.
> 
> Zero them in kvm_reset_vcpu_core(), which pkvm_reset_vcpu() also uses
> when a protected vcpu is turned on with PSCI CPU_ON.
> 
> Fixes: e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
> Fixes: 9d4ec80be2eb ("KVM: arm64: Handle PSCI calls for protected VMs at EL2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dan Carpenter <dan@pereq.eu>

Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
> ---
> v3: Suzuki K Poulose pointed out this should be done in
>     kvm_reset_vcpu_core() instead of kvm_reset_vcpu().
> v2: new patch
> ---
>  arch/arm64/include/asm/kvm_emulate.h | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
> index 2d7c82cfb8a4..a40f434b64f0 100644
> --- a/arch/arm64/include/asm/kvm_emulate.h
> +++ b/arch/arm64/include/asm/kvm_emulate.h
> @@ -777,6 +777,9 @@ static inline void kvm_reset_fpsimd(struct kvm_vcpu *vcpu)
>  /* Reset a vcpu's core registers. */
>  static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
>  {
> +	/* NULL on s390 */

You can drop this comment. This will be wrong in the near future.

> +	u64 *elr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, ELR_EL1);
> +	u64 *spsr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
>  	u32 pstate;
>  
>  	if (vcpu_el1_is_32bit(vcpu))
> @@ -790,6 +793,11 @@ static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
>  	memset(vcpu_gp_regs(vcpu), 0, sizeof(vcpu_gp_regs(vcpu)));
>  	*vcpu_pc(vcpu) = 0;
>  	*vcpu_sp_el0(vcpu) = 0;
> +	*vcpu_sp_el1(vcpu) = 0;
> +	if (elr_el1)
> +		*elr_el1 = 0;
> +	if (spsr_el1)
> +		*spsr_el1 = 0;
>  	kvm_reset_fpsimd(vcpu);
>  	vcpu->arch.ctxt.spsr_abt = 0;
>  	vcpu->arch.ctxt.spsr_und = 0;
> 
> -- 
> 2.53.0
>
	Steffen


