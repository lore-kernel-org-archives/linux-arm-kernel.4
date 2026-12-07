Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4BC606A696
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SUxuMLtR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WIeDIvzC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:Subject
	:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4p1mSzDgvpfA7vwxTU4ymtA1ykcBgsRRb1tmjtNaFuc=; b=SUxuMLtRE1eVwD106LjtBRljh9
	p0sAZPrSP8sDDtmQ9jWeqBun1q1YTF3ZhOk9F49G21Ej/LOu5BxcoBjreVqm4G4SBOAaHmxlgzWlg
	lyczaQmLAZd4HOa0YL5fchwD+A+leKPKoqGboqpEYm7291OZKVfnh6BeYemQ/1JvBBpRIQBM0fWWC
	RcqtsJrZtSdSvXAD3/RLIkH6awJ7b5Cii0S/aE/mjC/RQz5MjeLpjuYgrnDkpI3TQcKAXgmAmCG4q
	ijbDo85AhEqQMq4Z5r7F0gKYzuindApdxjOjMfijzpeFGJ+3X5v3CQIfO59tKs+aBpUAwP28A97MB
	sI2jtnJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad8v-00000006qB3-2Kog;
	Mon, 07 Dec 2026 18:08:53 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad8s-00000006qAX-3OP6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:08:52 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F10151476;
	Mon,  7 Dec 2026 10:08:46 -0800 (PST)
Received: from [10.57.32.51] (unknown [10.57.32.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 924E13F632;
	Mon,  7 Dec 2026 10:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796666929; bh=DrchUrDghS1JEb8jFyEdADAItZVZPYh70eljq9GJI74=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WIeDIvzCjdlipSZ5VeUPtu7dDA/gD341EgUkafEmR0UPNxDwhS4m5eSRY7P0eYYDW
	 Rqc+Je5LlpvOU5uTOTPYJh4um1i2N8r6OFII9zJMePogsdhRTLmVKY31eKn6VRtcRx
	 QbGASaVAPKR/vG0hRBZn12Y7gyEcY+zjspqYL9Y8=
Message-ID: <4038c4b5-3bff-49b6-a109-76ad8e6304ac@arm.com>
Date: Mon, 7 Dec 2026 18:08:44 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] arm64: insn: fix system register inconsistencies
To: Vladimir Murzin <vladimir.murzin@arm.com>,
 linux-arm-kernel@lists.infradead.org
References: <20261016164648.251258-1-ada.coupriediaz@arm.com>
 <20261016164648.251258-3-ada.coupriediaz@arm.com>
 <afce24f3-b85a-49ff-b0e1-51d32ba2b960@arm.com>
From: Ada Couprie Diaz <ada.coupriediaz@arm.com>
Content-Language: en-US, en-GB, fr
Organization: Arm Ltd.
In-Reply-To: <afce24f3-b85a-49ff-b0e1-51d32ba2b960@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_100850_894384_CDB63872 
X-CRM114-Status: GOOD (  14.78  )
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
Cc: Mark Rutland <mark.rutland@arm.com>, Barry Song <baohua@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Lucas Wei <lucaswei@google.com>, Andre Przywara <andre.przywara@arm.com>, Mark Brown <broonie@kernel.org>, Marc Zyngier <maz@kernel.org>, Tejun Heo <tj@kernel.org>, Oliver Upton <oupton@kernel.org>, Will Deacon <will@kernel.org>, Sascha Bischoff <Sascha.Bischoff@arm.com>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vladimir,

On 20/10/2026 10:47, Vladimir Murzin wrote:
> On 10/16/26 17:46, Ada Couprie Diaz wrote:
>> Two registers in `enum aarch64_insn_special_register` are defined
>> incorrectly :
>>   - SPSR_IRQ is named SPSR_I*N*Q
>>   - SP_EL2's encoding is incorrect and does not correspond to ant register
> Nitpick: s/ant/any ?
Thanks for spotting that, fixed in v2.
>> Fix those issues and re-order the registers by value.
>> Update `enum aarch64_insn_system_register` values and order to be in line
>> with `enum aarch64_insn_special_register`, so that we can make
>> `aarch64_insn_gen_mrs()` use the same mask as
>> `aarch64_insn_extract_system_reg()` while we're here.
>>
>> This does not change the behaviour, as `aarch64_insn_encode_register()`
>> always masks the lower bits and the top bit of registers are always set.
>>
> I think aarch64_insn_encode_register() is not relevant here since
> before the change bit[20] was set via aarch64_insn_get_mrs_value()
> which returns 0xD5300000. With the change we'd do not rely on
> aarch64_insn_get_mrs_value() any more.
Mh, yeah I think this is a clearer and more correct explanation.
I have updated the commit message in v2 to reflect that bit 20 was
already set thanks to `aarch64_insn_get_mrs_value()`, even though
it is technically part of the system register encoding.
> [...]
> FWIW,
>
> Reviewed-by: Vladimir Murzin <vladimir.murzin@arm.com>
Thanks for the review !
Kind regards,
Ada

