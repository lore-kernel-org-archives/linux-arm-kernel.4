Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9ADB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q1vNkhe0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=UYYV4S/y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fO4C5N1F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LfuSIgbSQduJPjtKuCUCUoH5eMFZWmL0SsuYwnl9Apw=; b=Q1vNkhe0gTPLsU
	KHc3pX/nrTxmwBfhi41mNqgT0szpr9LZmSDp0LdFM6BZJlCNDqPEd2Ybr6aGf8xv/qiBoEGNvOqkf
	PuBam0KIyYonzGKrNRdD9LP7m7XBTbsKqZ989LJWhJHp6/GwxLlDYShCc3AEFhsaq7pbhaz9Q0t/v
	0dQEM0wpemoIVLDKgZoby/IuXzWx/GKuPwmonBXwlSxu5vAjIPNbDr+STVClJ7HON+bcMOCXURC2c
	4P3Qi3OUzHXKNgQGFUBpjnHuWtzTm21ajLlpki2RBIG1lhRP5haDYqKS78FAxRQu3prWq+R3Uptd9
	ayfOdqrdZikkAeBtnntA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMTq-0000000DWIc-2Iud;
	Wed, 23 Dec 2026 13:34:11 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMTo-0000000DWIS-3zmg
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:34:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=LfuSIgbSQduJPjtKuCUCUoH5eMFZWmL0SsuYwnl9Apw=; b=UYYV4S/yOdPXxg8r6ynOPKApNX
	L50BegO9GLtKXCK3mOzGCRellm1x+8ztANOaEkGiLmwxuPAMgHkkKTqPwK3+tmHSTL5oUfP83uAC9
	ZROlIV1PoaVgy78tgCfkUuUW/4U1UV9WHvEFXoCaSnGfoq/q1zJNrhTXWMRMBes73qQ2s+JueFF8c
	zw5mFwUjectOvUy1hS9pMiN3KiCToSHXSBkHJqHfNECnxQtH4MFNdmp/LhIReMvUVkrGENf/l+UMa
	hyajVm9yPJv4JRQObd7M7baD1ZkcfPw4KcxDIthn+jxXWyGMbTaPWZF7wBfefbiXNIQioIz8OpfTK
	y4fF8XFg==;
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMTk-0000000CIV3-43eY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:34:07 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso846312a91.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 05:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032842; x=1798637642; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfuSIgbSQduJPjtKuCUCUoH5eMFZWmL0SsuYwnl9Apw=;
        b=fO4C5N1FazG1JYlasUSA0t6mP6aabkkHI6YRWUrlx1qm2i8vWTFwNAv0ncjMPVSc2o
         ThAi/l4OKd1KihfAimqxbafGEyDMitaLN82I3Rgoow0DpB4WrEN//a16jqes+9UwGmGX
         RBAwQHGFAGaBj+XZZxRpEYg0dJTAXmLgWMyhReScsFt90XWsRR2UfyFwAZLQ2trtPuoU
         DdC0ePptqtwnaV8Dn4Ll8ueqqfQJ7AyRyrPzYzqDNbOIeyGBg2Qp+YVJaQR2MAalYy/c
         T+4VEBK6x5pgASHYpTgUxEsE2LuARZ3A+fjS8suT0DsTHJ8fQRVO/K3SoE1hIXo/B2r5
         tygw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032842; x=1798637642;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LfuSIgbSQduJPjtKuCUCUoH5eMFZWmL0SsuYwnl9Apw=;
        b=x3WTk/joJ8qsEZ9VtCqSMOt/PX/yUvsCazQrK7r6H6gOBHHhbKUt7b+LpY5TIlpyjp
         pysNA4+uIkp1Ri4mNQwxVFFxLOvwyjsfJxWWLTTD84jxisg1vOm8/VQBTar+bQA/tO9H
         7h3XpMwC1ijGHEcpSFwPFWwcscjYNrC6peVlTyo1g3LqyrXOs4mJd7S59aSL4SqA/jy6
         c0OoJlIDmuGuAu4zTBa14W+TrYqRWqeglGFD6oW/ASP7e05MqGiQIjM09CQaCKxq7PRH
         RvBmJXBzyI7W7rIeMpefHTHVRuXXm/tlG7zvG2gAx1x4wWh7yXDu/hf2trtP0G6QDVKL
         Nhcg==
X-Forwarded-Encrypted: i=1; AL+hErHB59aUcf899T4HiOnkK2y17V2YvTT3lXB6OfEn/VBBFvolVoNZ8gS9GvViQZTXKs5AcurFCD8RhaZ7SlyZyhif@lists.infradead.org
X-Gm-Message-State: AB4q+uE9MaKPcC548HoRFrf0j3vwwDFc2lVvYsnKHEd9TybHWEDwfgrI
	lsOvU1+BciFlaRmpHIbAl83k4a7YWnQLrx6PMw/Ng2D9HVcSbM+oHkjeqmZR5SP8dmc29A==
X-Gm-Gg: AZFdTZf0d+OGshHxutAVBdGQY3NLZxK4DxVcdYgZDr1YanTCFJ6/ebbIvhI+35IuLCi
	9JoLNj3PGMKlZCiRzlCrQPbuvkM6nuKf7QKtbGDWBrlCWqrTDboV3HhI18fDScnyqQSOYJjftrh
	0srdE9w8KSfBK2EY0FNM7Vup4wvIqlgBrEGpXMbN/fltbZ9z6Tw07AUW9n8XnB0kx5a8jpvsM67
	9K56FiK78s0OWfdWG1l5CXpL19saKmn6GYGcxgu8G5DklYcUkoWJN3DaD2w4cy7tVe2jFXjgOy+
	9tNC6LxSvFLIylEbqzi2hJ+afLVc5H+bkjtbjfgTTK7M0ojKVWKyhzIT5WIC7Ufdd4+7QPPhRc1
	88jdmsW2g5ROQ2YHM1iLIuOAX27p11bDVJREPSRIr+oXruitTl+GerImAeeRP0Pj35lnaXEEctA
	0wX1rK7bPEx/0EtyViB3ZOhijOjOfANQt9l7UXoPMV9s5Z/Jg81xlCwEYD1uLrNO1Yo8RSRSRF1
	sEGbrQPecFLf2Ky0P3ZjzylfqNmdYC6o2Ox50P7DZ7O/lGukSpq/2LzBhe+iuCrVid7SgmhjE5E
	SG7DBEQPymBDVIHI7V4AAyYuch/yrfEghxtZWUHEEB4GfodfiL5DKTnhE8Y/DtDEFudX2UoMymm
	/IakLqA==
X-Received: by 2002:a17:90b:3c83:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3bbbb8df971mr4158486a91.53.1798032841883;
        Wed, 23 Dec 2026 05:34:01 -0800 (PST)
Received: from [192.168.255.10] ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7d64c49dsm9256204a91.3.2026.12.23.05.33.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:34:01 -0800 (PST)
Message-ID: <61f10312-1d0e-47e8-bb50-816185659642@gmail.com>
Date: Wed, 23 Dec 2026 21:33:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] KVM: arm64: selftests: Don't test invalid values for NV's
 view of ID_AA64DFR0_EL1.DoubleLock
To: Marc Zyngier <maz@kernel.org>
Cc: Steffen Eiden <seiden@linux.ibm.com>, Joey Gouly <joey.gouly@arm.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Oliver Upton <oupton@kernel.org>,
 Zenghui Yu <yuzenghui@huawei.com>, Fuad Tabba <fuad.tabba@linux.dev>,
 kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261211131212.2774048-1-maz@kernel.org>
Content-Language: en-US
From: Like Xu <like.xu.linux@gmail.com>
In-Reply-To: <20261211131212.2774048-1-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_133405_615311_018CCC25 
X-CRM114-Status: GOOD (  26.04  )
X-Spam-Score: 3.4 (+++)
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 9:12 PM, Marc Zyngier wrote:
> Since 49da9872a6a6f ("KVM: arm64: nv: Don't erroneously claim
> FEAT_DoubleLock for NV VMs"), we accept userspace claiming that
> FEAT_DoubleLock is implemented even if we don't support it with NV
> (and blindly ignore the invalid value write).
> 
> As a result, set_id_regs fails at the very first hurdle, once more
> proving that *nobody* runs these tests for real.
> 
> Nonetheless, and in anticipation of even more brokenness, let's
> create differenciated check-lists for EL1 and EL2, and exclude
> ID_AA64DFR0_EL1.DoubleLock from the EL2 list.
> 
> Similarly, ID_DFR0_EL1 is dropped from the EL2 testing, as we are
> not in the parallel universe where AArch32 and NV actually coexist.
> 
> Signed-off-by: Marc Zyngier <maz@kernel.org>

Tested-by: Like Xu <likexu@tencent.com>

> ---
>   .../testing/selftests/kvm/arm64/set_id_regs.c | 49 ++++++++++++++++---
>   1 file changed, 43 insertions(+), 6 deletions(-)
> 
> diff --git a/tools/testing/selftests/kvm/arm64/set_id_regs.c b/tools/testing/selftests/kvm/arm64/set_id_regs.c
> index 1d2cc25cb3f4c..2d153c8e251ed 100644
> --- a/tools/testing/selftests/kvm/arm64/set_id_regs.c
> +++ b/tools/testing/selftests/kvm/arm64/set_id_regs.c
> @@ -84,6 +84,17 @@ static const struct reg_ftr_bits ftr_id_aa64dfr0_el1[] = {
>   	REG_FTR_END,
>   };
>   
> +/*
> + * The NV handling of this register accepts an invalid value for
> + * DoubleLock, as per 49da9872a6a6fa. Don't test this field.
> + */
> +static const struct reg_ftr_bits ftr_id_aa64dfr0_el1_nv[] = {
> +	REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64DFR0_EL1, WRPs, 0),
> +	S_REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64DFR0_EL1, PMUVer, 0),
> +	REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64DFR0_EL1, DebugVer, ID_AA64DFR0_EL1_DebugVer_IMP),
> +	REG_FTR_END,
> +};
> +
>   static const struct reg_ftr_bits ftr_id_dfr0_el1[] = {
>   	S_REG_FTR_BITS(FTR_LOWER_SAFE, ID_DFR0_EL1, PerfMon, ID_DFR0_EL1_PerfMon_PMUv3),
>   	REG_FTR_BITS(FTR_LOWER_SAFE, ID_DFR0_EL1, CopDbg, ID_DFR0_EL1_CopDbg_Armv8),
> @@ -232,7 +243,7 @@ static const struct reg_ftr_bits ftr_id_aa64zfr0_el1[] = {
>   		.ftr_bits = &((table)[0]),	\
>   	}
>   
> -static struct test_feature_reg test_regs[] = {
> +static struct test_feature_reg test_regs_el1[] = {
>   	TEST_REG(SYS_ID_AA64DFR0_EL1, ftr_id_aa64dfr0_el1),
>   	TEST_REG(SYS_ID_DFR0_EL1, ftr_id_dfr0_el1),
>   	TEST_REG(SYS_ID_AA64ISAR0_EL1, ftr_id_aa64isar0_el1),
> @@ -248,6 +259,24 @@ static struct test_feature_reg test_regs[] = {
>   	TEST_REG(SYS_ID_AA64ZFR0_EL1, ftr_id_aa64zfr0_el1),
>   };
>   
> +static struct test_feature_reg test_regs_el2[] = {
> +	TEST_REG(SYS_ID_AA64DFR0_EL1, ftr_id_aa64dfr0_el1_nv),
> +	TEST_REG(SYS_ID_AA64ISAR0_EL1, ftr_id_aa64isar0_el1),
> +	TEST_REG(SYS_ID_AA64ISAR1_EL1, ftr_id_aa64isar1_el1),
> +	TEST_REG(SYS_ID_AA64ISAR2_EL1, ftr_id_aa64isar2_el1),
> +	TEST_REG(SYS_ID_AA64ISAR3_EL1, ftr_id_aa64isar3_el1),
> +	TEST_REG(SYS_ID_AA64PFR0_EL1, ftr_id_aa64pfr0_el1),
> +	TEST_REG(SYS_ID_AA64PFR1_EL1, ftr_id_aa64pfr1_el1),
> +	TEST_REG(SYS_ID_AA64MMFR0_EL1, ftr_id_aa64mmfr0_el1),
> +	TEST_REG(SYS_ID_AA64MMFR1_EL1, ftr_id_aa64mmfr1_el1),
> +	TEST_REG(SYS_ID_AA64MMFR2_EL1, ftr_id_aa64mmfr2_el1),
> +	TEST_REG(SYS_ID_AA64MMFR3_EL1, ftr_id_aa64mmfr3_el1),
> +	TEST_REG(SYS_ID_AA64ZFR0_EL1, ftr_id_aa64zfr0_el1),
> +};
> +
> +static struct test_feature_reg *test_regs;
> +static int nregs;
> +
>   #define GUEST_REG_SYNC(id) GUEST_SYNC_ARGS(0, id, read_sysreg_s(id), 0, 0);
>   
>   static void guest_code(void)
> @@ -457,7 +486,7 @@ static void test_vm_ftr_id_regs(struct kvm_vcpu *vcpu, bool aarch64_only)
>   	memset(range.reserved, 0, sizeof(range.reserved));
>   	vm_ioctl(vcpu->vm, KVM_ARM_GET_REG_WRITABLE_MASKS, &range);
>   
> -	for (int i = 0; i < ARRAY_SIZE(test_regs); i++) {
> +	for (int i = 0; i < nregs; i++) {
>   		const struct reg_ftr_bits *ftr_bits = test_regs[i].ftr_bits;
>   		u32 reg_id = test_regs[i].reg;
>   		u64 reg = KVM_ARM64_SYS_REG(reg_id);
> @@ -649,7 +678,7 @@ static u64 reset_mutable_bits(u32 id, u64 val)
>   {
>   	struct test_feature_reg *reg = NULL;
>   
> -	for (int i = 0; i < ARRAY_SIZE(test_regs); i++) {
> +	for (int i = 0; i < nregs; i++) {
>   		if (test_regs[i].reg == id) {
>   			reg = &test_regs[i];
>   			break;
> @@ -791,7 +820,7 @@ static void test_reset_preserves_id_regs(struct kvm_vcpu *vcpu)
>   	 */
>   	aarch64_vcpu_setup(vcpu, NULL);
>   
> -	for (int i = 0; i < ARRAY_SIZE(test_regs); i++)
> +	for (int i = 0; i < nregs; i++)
>   		test_assert_id_reg_unchanged(vcpu, test_regs[i].reg);
>   
>   	test_assert_id_reg_unchanged(vcpu, SYS_MPIDR_EL1);
> @@ -855,7 +884,7 @@ static void test_idreg_frozen_after_failed_run(void)
>   	 * finalization, so that a rejection means the registers are final
>   	 * rather than the value being invalid.
>   	 */
> -	for (int i = 0; i < ARRAY_SIZE(test_regs); i++) {
> +	for (int i = 0; i < nregs; i++) {
>   		const struct reg_ftr_bits *ftr_bits = test_regs[i].ftr_bits;
>   		u32 reg_id = test_regs[i].reg;
>   		u64 reg = KVM_ARM64_SYS_REG(reg_id);
> @@ -934,6 +963,14 @@ int main(void)
>   	vcpu = vm_vcpu_add(vm, 0, guest_code);
>   	kvm_arch_vm_finalize_vcpus(vm);
>   
> +	if (vm_supports_el2(vm)) {
> +		test_regs = test_regs_el2;
> +		nregs = ARRAY_SIZE(test_regs_el2);
> +	} else {
> +		test_regs = test_regs_el1;
> +		nregs = ARRAY_SIZE(test_regs_el1);
> +	}
> +
>   	/* Check for AARCH64 only system */
>   	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ID_AA64PFR0_EL1));
>   	el0 = FIELD_GET(ID_AA64PFR0_EL1_EL0, val);
> @@ -942,7 +979,7 @@ int main(void)
>   	ksft_print_header();
>   
>   	test_cnt = 4 + MPAM_IDREG_TEST + MTE_IDREG_TEST;
> -	for (i = 0; i < ARRAY_SIZE(test_regs); i++)
> +	for (i = 0; i < nregs; i++)
>   		for (j = 0; test_regs[i].ftr_bits[j].type != FTR_END; j++)
>   			test_cnt++;
>   


