Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17651606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 22:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VegKaJra;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=KDSwQ13A;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=b+IY9K5v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2ypPuj8Ig9vYGbvSy4J7zDr3HwWJbJrKaS8NTyWgdd0=; b=VegKaJraZOG4kr
	nu3i+NIroToUe/4u9pGsp6jh8pJE3rLt2XpnDgx0WpaVzxdJ+dgg/57UgEeUgX7BTB7GQe5NhQ1LE
	+k1us0zFST+IOeRQnLkxvynBKe/wvNNfBRtHqe5YA8VzBk8V+yFXLN96neWGEazxfc2OB0bkJQCLi
	br31nbFk23PWuvFN9q+06iHUJU0eiH4WxPPrsZ8jZLtNO6c6gxGuhfL+9VhLgU9I5OaLfmjk5nr8K
	HOYLtmwUTqtinPqu0uTLB52aJsBJbqfOF4fe+oJn0/zhp2oEkqWl0YHDEr0XPEPbswLrFpO3xVBQ7
	q/jnONY1+bVAGfGRTbfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtCr-0000000CxLN-3qPE;
	Wed, 02 Dec 2026 22:53:45 +0000
Received: from fout-a2-smtp.messagingengine.com ([103.168.172.145])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtCq-0000000CxKT-0WGT
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 22:53:45 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 94E3BEC00A2
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 17:53:42 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 17:53:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796252013;
	 x=1796338413; bh=2ypPuj8Ig9vYGbvSy4J7zDr3HwWJbJrKaS8NTyWgdd0=; b=
	KDSwQ13AezWQ94YAlNi9RFOgZZ86YVza52HqGp74ohrgV+uqhgLpJCzab4XxGGyr
	4sXEr/v9NvhVLjXMheYd+yzu3xcc1IogRgoUHo/KMqDUvKN8PyfO8y8P5VGzpItu
	xP9/o+9p5DUKJWtWG7/VYIDO0SIGPdUmqCwYfX35Hf/zGW9haDNgDADBQ5E0Bpqw
	j1ghn7tLvt/7ZrDk2IuYO5zYTd3fDsUPENCma31kgGdiKvcv8sCmfDLViJHDtnyP
	iiMrdQ+tzKKGIs2tqmr2HLNRVNalcTsYQeLzzBiqevUKkwgyEUFbs5uv5uejm20c
	y5AqrNSuN67D+v3+RPLrrg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796252013; x=
	1796338413; bh=2ypPuj8Ig9vYGbvSy4J7zDr3HwWJbJrKaS8NTyWgdd0=; b=b
	+IY9K5vKa7QpLTuyT29bcgPF+8hFG8TISxrntnJMhlxcEIAZarCf2TbJsrRGzVbt
	Oqm5h4EKxenKMLiNBTuDNF0uzyh/wl7UDkUnsG5FATnPmnnfF7kXB/2gaSQyQ3vS
	rWbenk6I10IGJ4ykfZgmH4UV3SCnwjHd1PwayMwsD+Mck4cxKjr9Rigo5Grfj+Li
	9+3eDRXJoxPlyxq/U/2hNx/ldBEb3ZU0fuZIdG5vghp/etMNWs4c/j14g88nkfcO
	SetUIkr2xshh5MkNueGOqlj+ytK18vd5JFyiPfLTrnnKSZnWtY9TeYS1jSjysi4K
	73hqL7uKIJflAqO9adzog==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796252013; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:HxTqNHbQSNs6LUWjC8j94NHsC2nFt4h504uxmccfxZCIfbG
	gixXqiY5g2Q5kexJnOtd0+xysgV9RrsnwNcmTu3a+A/NSednGt+C28ynfariM7Kw
	iaKciqDBHfB/D59D3tT4BENgNzvjOHMnF1Qn07NUG/g/oysjHFi4FyhEYOK4x4Ty
	GNdecfv2843ZBcSYiM/zBD0gZcfYT161LZOMPX68dh0ykm0jH1IOXcyyLwbgmO4X
	NZ1v6+HEuUwU/XhrC1es/Dqqo5i2wsrl51L6rKAazBHFm6eWpnffHcdv3FeVAnTr
	PZp/rfgVXw4HAynCjJudaEj5VvNewJDuGDnl5bg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:QzpUfuIGouRwPYuJBcxDyqNU6AMRMgZ0HlXVAJOS9zI=:rfhirJi5Xn6XmuMqdNplDg0B0VObU8LEPicXSXCxpQA=;
X-ME-Sender: <xms:ZqEQa2oOMcui_0t7ZbdVpYHq52f3fCjxgcq6VY3Ye0Rk9ktI_5Akzw>
    <xme:ZqEQa_cyHahtOod5piieqQaMBQ4HSRGkCUpFFzNl2kqT1a68RlL0RztzdVapWk5AE
    1cencFm9hMzlhSgSxuIHRjFKr3AEEPR8d6F08iRNZx3aqOoZcQ1vwM>
X-ME-Proxy-Cause: dmFkZTFz76pZzhxp2vNF/gWStBIOUjMN/pXLUy74sJ6Q0oDU4Xw7fBJIWB5gb3IzAXFTbO
    hj/OmNELfd/2QK6xO2Ip7VasN7iTvwvDMZLNux1CB8E/O5vR6nWOwdNaxwFxqyLn7+mFnt
    D0if/rEWH2bt/ZnuBl3EWnR0t4q4F8BeKBpoALBv5hlsJp55xbuKEe1dH3It+tkkg7+lI2
    cBz3bXZcQk+tXNz2hOgygjtTAzAg6xkQWxS3wmPyrt9H1cYxa0B1M22AV20b8WjTPvOjky
    ZrCWpO4o2ZkJJNxpVVum66O5G+51ZXi52gTk7pxos5yNSjXqhIHElTCn9GLwz5YTVXJtLp
    M7Bl9y0MggzDfjny/29klM9WfgX/5C3jQ7r2i3Nbk5GQlH9sE7KrsW7uwOm75nlZT0QBjA
    YVCEvPXbpnmlqlceCKw0lXByFdUoEPsdghfkDQXkV+Q42GmLNp3bIF+PmnpTOpsQIhgh01
    bf4knDRtT8U9G2X+dP+MqJb76LfEFHeP24K6OtAzB0scKZrdVIBS0kFClxSbiXH1ot4z2e
    I23KQyBvRPNTygT7lMKEtzbviW2tvcW3biG7pT673vJQOeFe63jrsFaZ1Q/84Y4olksUkD
    N/9xJQpM3CasQUG4HvV4Xn8b2KUiUoG7Zp6luqaLa8y+ImVHXLyVK2efXXeQ
X-ME-Proxy: <xmx:aaEQaxwJjKILlm-2elxv5IaCSE8kuDPt3w7ad9M1L-6Jxsxf5q8foQ>
    <xmx:aaEQa8sa6LKfFrlyyyXA-caBU6LtPfJdPvQaB9y5qpDRnfPMJszE8w>
    <xmx:aaEQa6Dw-sGt5Bs40KNmmBmM9oAkPnF1icvN_GPKKE6cBqOrpd8nxA>
    <xmx:aaEQawpjKvisSFOLQ3Rew420OQX69cezEHKgBGG6q2UilA1MUzTfWQ>
    <xmx:baEQa8_hgPs2WGn79JnKLVuoY2X5UTXlRs_ZqOxHhZIHr54TpkByXI0n>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id DD8D232A009C; Wed,  2 Dec 2026 17:53:25 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ApAsq4-PLDFJ
Date: Wed, 02 Dec 2026 23:53:03 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Arnd Bergmann" <arnd@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, apais@microsoft.com,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>,
 "Fuad Tabba" <fuad.tabba@linux.dev>, hargar@linux.microsoft.com,
 "Joey Gouly" <joey.gouly@arm.com>, "Marc Zyngier" <maz@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>,
 "Navneet Singh" <navneetsingh@microsoft.com>,
 "Oliver Upton" <oupton@kernel.org>, rlmenge@gmail.com,
 "Siddharth Chintamaneni" <sidchintamaneni@gmail.com>,
 "Steffen Eiden" <seiden@linux.ibm.com>,
 "Suzuki K Poulose" <suzuki.poulose@arm.com>,
 "Sven Schnelle" <sven@linux.ibm.com>, "Will Deacon" <will@kernel.org>,
 "Zenghui Yu" <yuzenghui@huawei.com>, "Zhou Wang" <wangzhou1@hisilicon.com>,
 kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <0f482f23-53fc-4537-a11e-85ef20ce9859@app.fastmail.com>
In-Reply-To: <aw26TP1HH-oo1kjf@arm.com>
References: <20261126155339.1349218-1-arnd@kernel.org>
 <20261126155339.1349218-3-arnd@kernel.org> <aw26TP1HH-oo1kjf@arm.com>
Subject: Re: [PATCH v2 2/3] arm64: add HWCAP3_LS64_ACCDATA
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_145344_251852_78A3810C 
X-CRM114-Status: GOOD (  26.67  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026, at 19:02, Catalin Marinas wrote:
> On Thu, Nov 26, 2026 at 04:53:38PM +0100, Arnd Bergmann wrote:
>> diff --git a/Documentation/arch/arm64/elf_hwcaps.rst b/Documentation/arch/arm64/elf_hwcaps.rst
>> index f60ca5612daa..f63035696654 100644
>> --- a/Documentation/arch/arm64/elf_hwcaps.rst
>> +++ b/Documentation/arch/arm64/elf_hwcaps.rst
>> @@ -478,6 +478,13 @@ HWCAP3_SVE_LUT6
>>      Functionality implied by ID_AA64PFR0_EL1.SVE == 0b0001 and
>>      ID_AA64ISAR2_EL1.LUT == 0b0010.
>>  
>> +HWCAP3_LS64_ACCDATA
>> +    Functionality implied by ID_AA64ISAR1_EL1.LS64 >= 0b0011. Note that
>> +    the function of instruction st64bv0 requires support by CPU, system
>> +    and target (device) memory location and HWCAP3_LS64_ACCDATA implies
>> +    the support of CPU. User should only use st64bv0 on supported target
>> +    (device) memory location, otherwise fallback to the non-atomic
>> +    alternatives.
>
> Not sure where to document it but without a device and PASID the
> instruction will trigger SIGBUS. I'm not even sure the fallback to
> non-atomic alternatives is appropriate since user has no knowledge of
> PASIDs.

My mistake, that reference was leftover from the original ls64
enablement patch.

> Something like (feel free to reword):
>
>     Functionality implied by ID_AA64ISAR1_EL1.LS64 >= 0b0011. Note that
>     the function of instruction st64bv0 requires support by CPU, system
>     and target (device) memory location and HWCAP3_LS64_ACCDATA implies
>     the support of CPU only.
>
>     The kernel uses ACCDATA_EL1 to supply the Process Address Space ID
>     (PASID) of the calling process. The CPU replaces bits [31:0] of the
>     64-byte store data with this value. st64bv0 can only be used after a
>     device driver has bound the process address space to a device that
>     takes the PASID from the store payload. Otherwise, the instruction
>     raises SIGBUS with si_code == BUS_OBJERR.
>
> But a bit more below before deciding what this HWCAP means:

Thanks, I've taken this with very minor changes

>> diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
>> index c88ea4b93138..dcbe024284e0 100644
>> --- a/arch/arm64/kernel/cpufeature.c
>> +++ b/arch/arm64/kernel/cpufeature.c
>> @@ -3223,6 +3223,7 @@ static const struct arm64_cpu_capabilities arm64_elf_hwcaps[] = {
>>  	HWCAP_CAP(ID_AA64ISAR1_EL1, DGH, IMP, CAP_HWCAP, KERNEL_HWCAP_DGH),
>>  	HWCAP_CAP(ID_AA64ISAR1_EL1, I8MM, IMP, CAP_HWCAP, KERNEL_HWCAP_I8MM),
>>  	HWCAP_CAP(ID_AA64ISAR1_EL1, LS64, LS64, CAP_HWCAP, KERNEL_HWCAP_LS64),
>> +	HWCAP_CAP(ID_AA64ISAR1_EL1, LS64, LS64_ACCDATA, CAP_HWCAP, KERNEL_HWCAP_LS64_ACCDATA),
>
> This HWCAP is advertised even with CONFIG_IOMMU_SVA=n but in such
> configuration we'll get a SIGILL rather than SIGBUS since
> system_supports_ls64_accdata() is false. It feels a bit inconsistent:
> HWCAP_CAP() above suggests it's a CPU only feature but the behaviour,
> SIGBUS etc. depends on the kernel configuration.
>
> We could make this a CPU feature only (irrespective of iommu) but then
> we'd need to inform the user somehow that PASIDs get passed to the
> device. The easiest is to add #ifdef around this with a dedicated
> CONFIG_ARM64_LS64_ACCDATA option which depends on IOMMU_SVA (same with
> system_supports_ls64_accdata()).

I've moved the check for CONFIG_ARM64_LS64_ACCDATA out of 
system_supports_ls64_accdata() into the callers now, which
makes the SIGBUS behavior consistent regardless of kernel
configuration.

      Arnd

