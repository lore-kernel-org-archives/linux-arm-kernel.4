Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62258606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uitC/EIc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=poOMaIVS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:Subject
	:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k9Jgrg0iV4YdHo3mRZfyHmDWCNvfl8NkJrXGXvYv4Ms=; b=uitC/EIcS/13S51rLcaOukHpKL
	S8qqXzd+w9HxCmQkWiMhpAuZNEngpU4IYU7nc5YM0D+0ch76+O6uKLX53zKGT7Mt9bDmNT0vTERHm
	WCSW6jwgXGVyshc4T/HsL9p6Lry2lZ8vspmTHC0PdG0xt36nKCrQGP6i6OujDuM6GVh6yOOCkx/Bt
	1h9TWsDtm30AHGiPvcP7+0LRyBDUMVfsFSJDSDJmgGe7Zx9DlQAhqbaynoVegAx5TyKI5jCXOGMpA
	IpswXoi+S0jJxsdmWhIevOYNtxa8qc5bqVm4vnNcy39LHgOSMLTOgcWgmCBxK78uKsmS9rB2Mc98p
	fa46QKEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad9m-00000006qIw-2xST;
	Mon, 07 Dec 2026 18:09:46 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad9j-00000006qIU-42Cf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:09:45 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6A1EB1476;
	Mon,  7 Dec 2026 10:09:40 -0800 (PST)
Received: from [10.57.32.51] (unknown [10.57.32.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 254583F632;
	Mon,  7 Dec 2026 10:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796666983; bh=k9Jgrg0iV4YdHo3mRZfyHmDWCNvfl8NkJrXGXvYv4Ms=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=poOMaIVSVbVMG6AbsL2x4swM7z5PXScAWSUKwdAyzsp3YXGMs9hHmQTaC8elFBM41
	 aa07Kb0H1l3vWYpfcz5gab0sZiJOCh4GeLI3rsWP3lqoQqiTcPGCo+8+c3M2B1TWCF
	 PMOfEYxQkrNWJu84TdinjCbsezZMzea4iqjj3m+A=
Message-ID: <f7bd80fb-dee6-4774-a730-2d40be072e56@arm.com>
Date: Mon, 7 Dec 2026 18:09:38 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] arm64: sysreg: generate TPIDR, SP and DAIF encodings
To: Mark Brown <broonie@kernel.org>
References: <20261016164648.251258-1-ada.coupriediaz@arm.com>
 <20261016164648.251258-2-ada.coupriediaz@arm.com>
 <df407060-cc8b-4a8a-88b5-1dc29f67fde7@sirena.org.uk>
From: Ada Couprie Diaz <ada.coupriediaz@arm.com>
Content-Language: en-US, en-GB, fr
Organization: Arm Ltd.
In-Reply-To: <df407060-cc8b-4a8a-88b5-1dc29f67fde7@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_100944_045299_70C52B0D 
X-CRM114-Status: UNSURE (   7.23  )
X-CRM114-Notice: Please train this message.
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
Cc: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, Barry Song <baohua@kernel.org>, Vladimir Murzin <vladimir.murzin@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Lucas Wei <lucaswei@google.com>, Andre Przywara <andre.przywara@arm.com>, Tejun Heo <tj@kernel.org>, Oliver Upton <oupton@kernel.org>, Will Deacon <will@kernel.org>, Sascha Bischoff <Sascha.Bischoff@arm.com>, linux-arm-kernel@lists.infradead.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

On 28/10/2026 18:50, Mark Brown wrote:
> On Fri, Oct 16, 2026 at 05:46:45PM +0100, Ada Couprie Diaz wrote:
>> Introduce missing SYS_DAIF and SYS_SP_EL0 encodings in preparation
>> for a future commit.
>> While we are here, replace SYS_SP_EL{1,2} manual encodings with
>> automatically generated ones.
> Cross checked with DDI0601 2026-06:
>
> Reviewed-by: Mark Brown <broonie@kernel.org>
Thanks for the cross-check, I appreciate it !
Kind regards
Ada

