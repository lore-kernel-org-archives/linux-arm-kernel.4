Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E04606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zXtww7du;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hgpr83j9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nfxGgJOMFCMAODlOnYgMCtevgeAkmDQ50FPPjN7H4S0=; b=zXtww7du+O28WG
	U2lTrKQRtT4L+gdpCW3jdx0uKf5O+Syj/SEG5apqZ/R3iF8lFk2KIpGYop5WqK706TLS9XCYngfHN
	GcGdf2QW+TnemCiL1AFUvjXE07RdV0y+efZvEYC218J7AsdENFNtrvKut9XumVN/C3T9KbgPmfQKC
	kMCtyHkwNr/soJQW+cvfDGbVJO9HhT5RG0Y88xlZ6qhtNuvbGhgLTtF8cvB424vTKKG/hGBAbChMK
	rgFt5QYc3+9X3PVg6F3125jaSo5OSJ+fC2Soezwpf1HC4DztQRMhfCubknTs2OnTl3LUr375tmdR/
	3FEv/g9FnvHymQiRT6CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP4S-00000008PUr-48Oi;
	Tue, 01 Dec 2026 14:43:05 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP4Q-00000008PT7-0EyI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:43:03 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 32C0A152B;
	Tue,  1 Dec 2026 06:42:57 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id ABB1D3F86F;
	Tue,  1 Dec 2026 06:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796136180; bh=PAVbh4ju9O3mn/vDAk3WAxqjdFRCOGe5Xhs+fXQuv5k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=hgpr83j9zRVvvYG3+ln2FnN0tvz/c+1B5JNiBHSQz0n/e7x45V6QRuBVRSG2RvZYC
	 qGCzZ+xPr09yYvp70wtD0A7VBn4WfjcB0l7i2LLvz8z9GQfA0ciAk5TbANo38D2zGE
	 ovzQq7GoAM9qIzghmgXaQpZ3F7jhAEdAOBXC+DFY=
Message-ID: <afa809f9-d849-405e-9fd2-e017a82a374b@arm.com>
Date: Tue, 1 Dec 2026 15:42:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Linus Walleij <linusw@kernel.org>, Pablo Mazzini <pmazzini@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
References: <20261124215048.42074-1-pmazzini@gmail.com>
 <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
 <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
 <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_064302_140952_352AA79D 
X-CRM114-Status: GOOD (  12.57  )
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
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/1/26 14:25, Linus Walleij wrote:
> On Tue, Dec 1, 2026 at 11:48 AM Linus Walleij <linusw@kernel.org> wrote:
>> On Tue, Dec 1, 2026 at 11:47 AM Linus Walleij <linusw@kernel.org> wrote:
>>> On Tue, Nov 24, 2026 at 10:51 PM Pablo Mazzini <pmazzini@gmail.com> wrote:
>>>
>>>> The DT pinctrl helper numbers the IRQ banks from PA, even when PA has
>>>> none. The A523 got a DT interrupt for its unimplemented PA bank to work
>>>> around that, the A733 would need the same, and on both PK is written
>>>> past the end of irq_array.
>>>>
>>>> Number the IRQ banks like the static drivers do, with irq_bank_map for
>>>> the A523 and A733, and drop the PA interrupt from the binding and the
>>>> A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
>>>> made-up interrupt.
>>>
>>> Patches 1+2 applied for pinctrl fixes.
>>
>> Uh rather this goes for-next because it doesn't apply for fixes.
>> I guess depends on stuff merged for -next.
> 
> André tells me these need to go into fixes so I'm awaiting a series
> based on my "fixes" branch:
> https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git/log/?h=fixes

Ah yeah, that one irq_read_needs_mux patch trivially conflicts, I think.

Pablo, can you wait for a bit with the rebase? I have some comment on 
the IRQ banking patch, I will reply there shortly.

Cheers,
Andre


