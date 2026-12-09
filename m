Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B15C606A330
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h/pBy3Vl;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qM+aTfAo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y50MyCXj+9wStwzuSji50l0PS7Wk3ph0bNLHUigE0NA=; b=h/pBy3Vl9SmLbH
	bWt76i1ccRa5bOoR/xCygc30Y4kv5OeV10Vw757QZtsYEWdSrTllEfMn4cp4wHGSQn2LFZAYdIKdI
	ZwXG0s7ZEHx2wXeX+8xrAjMGzwUOqR1mzmPoJB3T6y3Em5wBsZrp3ezhEjPGzSi4g4UoLlF98SDTC
	BiywHzc+x+kRYbNlcB38eZZuMyDdDmUYQ3U1/020aTIuOFY3T/7qsheaxxu2TBeBmv+YJP1xi6WpX
	YYxZIuimwwhSosujaASQ7idECsegVlw/m6DjhdHUSsFLdpf2q5rc7MAoWLo2o2RLoxGMaZNI2n3Em
	utrtVxcVcZSWxBhHFsRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKTy-0000000Ccbs-3DwE;
	Wed, 09 Dec 2026 16:25:33 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKTw-0000000Ccb9-1xNb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:25:29 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7BBDF143D;
	Wed,  9 Dec 2026 08:25:22 -0800 (PST)
Received: from [10.0.136.87] (M0PRX50XMG.cambridge.arm.com [10.0.136.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6E3383F7B4;
	Wed,  9 Dec 2026 08:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796833525; bh=Rd/Nv/N1TS9DVykOkpFTJng8sVwQ7x93EDAS1RgVy0Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=qM+aTfAo5XN8bmHff0ovdADxCv1Mg5OuoV1qZBu+D2xCQexAGY5DU+y9H3xvIP9qG
	 Uy1BpSwAHp5i4VNxdRBX8j+Q6TA44JHgYFNhwQLW0vjTbFFTZim96o4ipLjZb9fu9F
	 grWmDtwt3rrMnMCsF8iiyfH8fi4R9Ll51/Tz9U5c=
Message-ID: <b1fd3223-5a6c-43ef-9e90-4078ac506938@arm.com>
Date: Wed, 9 Dec 2026 16:25:21 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 09/13] irqchip/gic-v5: Clean the allocated linear
 device table size
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Timothy Hayes <timothy.hayes@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Jonathan Cameron <jic23@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com>
 <20261125-host_gicv5_fixes-v4-9-0469743c47d8@arm.com>
 <CA+EHjTxkGueq44XfaA4Fqxg4eXa01syukXgncy1gJQGXRGhYJw@mail.gmail.com>
Content-Language: en-GB
From: Sascha Bischoff <sascha.bischoff@arm.com>
In-Reply-To: <CA+EHjTxkGueq44XfaA4Fqxg4eXa01syukXgncy1gJQGXRGhYJw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_082528_620122_70DD94DF 
X-CRM114-Status: GOOD (  12.39  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02/12/2026 13:34, Fuad Tabba wrote:
> Hi Sascha,
> 
> On Wed, 25 Nov 2026 14:40:31 +0000, Sascha Bischoff
> <sascha.bischoff@arm.com> wrote:
>> When the linear device table exceeds the kmalloc limit, the driver
>> caps the DeviceID width before allocation but keeps the original size
>> for cache maintenance. On a noncoherent ITS, this cleans beyond the
>> allocated table.
>>
>> Recalculate the size after capping the DeviceID width.
>>
>> Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
>> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
>> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
>> Cc: stable@vger.kernel.org
> [...]
>> diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-its.c
> [...]
>> @@ -594,14 +594,14 @@ static int gicv5_its_alloc_devtab_linear(struct gicv5_its_chip_data *its,
>>           * kmalloc limits so that the system can chug along with a linear
>>           * device table.
>>           */
>> -        sz = BIT_ULL(device_id_bits) * sizeof(*devtab);
>> -        if (sz > KMALLOC_MAX_SIZE) {
>> -                u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE/sizeof(*devtab));
>> +        if (BIT_ULL(device_id_bits) * sizeof(*devtab) > KMALLOC_MAX_SIZE) {
>> +                u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE / sizeof(*devtab));
> 
> nit: the device_id_cap line only changes whitespace. Better left out
> of stable fix?

Done, thanks.

> 
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

And thank you for your reviews!

> 
> Cheers,
> /fuad

Sascha

