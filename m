Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FE3606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 21:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iPh1Z6oU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4eieYvg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ucEeIvCmyNj5dL7S6MdoDjGPBRyl0CqvoHW8+rrkRV0=; b=iPh1Z6oUmVHufXtKyu0s8i7DeH
	WZZxEnJO43TY6AEXRlKdr2kf1Q+fYsizHHGdsHWM1Ymugjfsjy3OdRREOQdPWLpb8tT2IYOH5XZ0G
	UrQvsHkKkYS3SOMHmOgD16chNIUnAYs23T8ctc/nzWsO5nWeIPub/7rzERJ7Ksk48xEzroE5In8dO
	28tekxW8dWprzyBdAUCQg38YmtALpS0QZ8vOqYU1OKbaMzGmqsBf7JLhDbtKGmNyamev11IJxcsnM
	wOlY0xsU8bAPSakOlq5mzb1G2GIhu82+csXlHo7fUbrtohm4l+qxjvE9APJ4e7a941/E+2NRtTDd3
	hg2EEovQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZg9-0000000Bczo-1zAm;
	Tue, 15 Dec 2026 21:03:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZg8-0000000Bczi-10GX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 21:03:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A96AC41724;
	Tue, 15 Dec 2026 21:03:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7AF91F01564;
	Tue, 15 Dec 2026 21:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368599;
	bh=ucEeIvCmyNj5dL7S6MdoDjGPBRyl0CqvoHW8+rrkRV0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=c4eieYvgRl8OvTfrNUCvIDADJOhuMdFD8RdJNQ+eq1gBcOaPwo9yTZIpE7eFyYOm7
	 TVWCch7ufGP+kaKIjrHEa2oi6EdwQsDplmiCoUdMrool1vdiUEgvdzMWRKmBV7EjpE
	 0IfiCYAeUzZgUUv8aGslbnUgwhBhGlVnK/VjeuesCJDazBt7oWL7/t8q0hmvWP/a9b
	 R6wbNTEAqmkTl5pTYrD5bTJTeYT1+ktYP2Hoy1mIA1hjsXyP1g5y89oCuDwHl6SwFw
	 laMYHwtANBQzTmFtFnj5hL8NA/JpynGvlQBLUAXBUVD/hFzVwaO4SZNKinUkCkwW3w
	 H8XsNk2Di7S1w==
From: Thomas Gleixner <tglx@kernel.org>
To: Vladimir Murzin <vladimir.murzin@arm.com>, Ashok Raj
 <ashok.raj@oss.qualcomm.com>, Linux ARM Kernel
 <linux-arm-kernel@lists.infradead.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Catalin
 Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Mark
 Rutland <mark.rutland@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Jinjie Ruan <ruanjinjie@huawei.com>, Liaochang <liaochang1@huawei.com>,
 Marc Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>, Jonathan
 Cameron <jonathan.cameron@oss.qualcomm.com>, Sathvika Vasireddy
 <sathvika.vasireddy@oss.qualcomm.com>
Subject: Re: [RFC PATCH v1 1/2] genirq: Add migratable NMI registration mode
In-Reply-To: <47108a8e-f5db-478a-bcaa-051485db7d3e@arm.com>
References: <20261114234946.818072-1-ashok.raj@oss.qualcomm.com>
 <20261114234946.818072-2-ashok.raj@oss.qualcomm.com> <87fqw8kaq2.ffs@fw13>
 <47108a8e-f5db-478a-bcaa-051485db7d3e@arm.com>
Date: Tue, 15 Dec 2026 22:03:15 +0100
Message-ID: <87sdzydzos.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14 2026 at 14:04, Vladimir Murzin wrote:
> On 12/7/26 22:05, Thomas Gleixner wrote:
>>> +#ifdef CONFIG_SMP
>>> +static bool irq_is_migratable_nmi(struct irq_desc *desc)
>>> +{
>>> +	return irq_is_nmi(desc) && desc->action &&
>>> +	       (desc->action->flags & IRQF_NMI_MIGRATABLE) &&
>>> +	       desc->irq_data.chip->irq_set_affinity;
>>> +}
>>> +#endif
>> Just distinguishing this via the existance of the set_affinity() callback is
>> as wrong as it gets. The underlying chip has to indicate that it can
>> support affinity changes of NMIs. The chip can have the SUPPORTS_NMI
>> flag set and provide a set_affinity() callback but relies on the core code
>> to prevent invoking it. You cannot assume that this just works because
>> it did not explode in your face right away.
>> 
>
> Do I understand correctly that an example would be an chip that
> defers an NMI affinity change until the next delivery, but would
> then need to run the migration code from NMI context?

The point is that we have interrupt chips which have an affinity
callback _and_ the SUPPORTS_NMI flag set.

But because NMIs are only supported as per CPU there is no way to modify
the affinity, e.g. via /proc/irq/$N/.... because per CPU interrupts are
excluded there.

So if you suddently lift the per CPU restriction for NMIs the interrupt's
affinity setter interface gets exposed.

What guarantees that the affinity setter of the IRQ chip is safe
vs. NMIs?

The delayed setting is just one (unrealistic) example, but there might
be other restrictions to that.

So blindly enabling this on any chip which advertises SUPPORT_NMI is
just asking for trouble down the road.

>> request_nmi() want's to be renamed to request_percpu_nmi() and then
>> request_nmi() can be used for these magic mushroom NMIs.
>> 
>
> request_percpu_nmi() already exists for per-CPU NMIs. AFAICS the Arm
> PMU driver appears to be the only request_nmi() caller that explicitly
> pins the NMI to a specific CPU. The other callers appear to be
> mushroom NMIs that pass IRQF_PERCPU to satisfy the request_nmi()
> check.

Indeed. What a mess....

>> That also requires to have a dedicated flow handler function. Just
>> because the GIC happens to work for you does not mean it's actually
>> bullet proof given the amount of broken GIC implementations out
>> there. Aside of that this just opens a door for other architectures to
>> provide "NMI" support that way.
>> 
>> The flow handler must provide some basic re-entrancy protection which
>> prevents that the thing is executed on two CPUs in parallel. If that's
>> detected it needs to warn and ignore the NMI. That might result in the
>> originating device becoming stale due to a non-handled NMI, but that's
>> better than dying from silent data corruption in a non-debuggable way.
>> 
>
> Do I understand correctly that flow handler would bail out as early as
> possible, without even issuing an (optional) EOI for that NMI?

It obviously has to EOI that NMI on the CPU it's running on.

That's all a massive pain in the ... and needs a lot of careful thought
how to handle all of this in a sane way.

Thanks,

        tglx

