Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8C9606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 18:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3di+0crB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=gEly1TWp;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Mj0VgcWX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=08tLugU8cZNXrIOo8vDQXFdsThnaOR70yQcpmpohC9Y=; b=3di+0crB6ATbsz
	o6nV0ZP2aJgCbnZuvxbGxxBqwe/H1AhQTT0oEh4bskQnI8uoA6KxN5XhLf9UT2QxEry4pScvNLhck
	tN3/mnHv+GtmmJzfwqMLrxeM6P1sqtnNRFbljc2wy0wOJdvlFWPHVlmnPPJPPPx/JwkwsvVvmqB+g
	cSz49W3PkELkYqiSPN4IDZbbITHk0VAnR43GY2bz95kWv8J23Rqx+HlQXJiYV2RJsvJsHuRaDEHeP
	RQoQFVP6CbkGaijEcjEInrD3aDVkVJtqI4WbxYw3y5FM5G08qYVfGWbcgpC5++h2KnAj5h/BbIjRb
	umpBl/tRnq9R3V9jDJfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYEg-00000001CLf-17T0;
	Fri, 04 Dec 2026 18:42:23 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYDw-00000001CDJ-1Tdn
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 18:41:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=08tLugU8cZNXrIOo8vDQXFdsThnaOR70yQcpmpohC9Y=; b=gEly1TWpLnngXixYV6SH6biyVa
	CPMKAD9MSuArLMvV0ZS8KEAG2WhqTX4pqnfiUeiE9lF5W1/2vh3DLJMEc+yBBsMjbdW9OwPt0Lcxj
	9YLRydtC4dGmy0k70ikaGchvkkuQLocivZdDJ8FhazdLvmB9UU2Y2HUvjxUMGCfRGu2do6nXLW+2t
	qPBHqq/OgVZsBLgetLmhN4kRyPiALgYsovIpcXiatpPsWMM5BZ5ezl+nOYSkArLAY1FNjE3//DBPN
	tvdeqxFJrIyt83PJuTec514ch/SHKBv6vwW7J5QYNs4rx9VocZsb7vTKCHh7b6VGGL5blcOPgU04i
	MDQx/JNQ==;
Received: from foss.arm.com ([217.140.110.172])
	by desiato.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZY4l-0000000Eh1F-0hvc
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 18:32:08 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6D27614BF;
	Fri,  4 Dec 2026 10:32:02 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BC22E3F632;
	Fri,  4 Dec 2026 10:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796409125; bh=xhFvp/UNt/f+ks89rg1YeEbPZQAJoeiaguyRpjbEQXU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Mj0VgcWXYjmXqSV1KP/6HU7a2Qmlm122o9eGKXhYI8/xH76S0jK9vOZAGE1nIgzPh
	 hrFIGjhSr3h0nDKE5FYUR/vIId8yEP5EH3UxDGA0SB+eC0Z6oWpun8rZr/0qOl7DgT
	 V5b4fsOQdA0mMr0E3xFZmiByIxaMuDOtMblmnVZE=
Message-ID: <245820e7-1333-454f-9242-6b319f575e62@arm.com>
Date: Fri, 4 Dec 2026 18:31:54 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 9/9] perf/arm-smmuv3: Add IRQ mapping -EPROBE_DEFER
 handling
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Danilo Krummrich <dakr@kernel.org>, Hanjun Guo <guohanjun@huawei.com>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Leo Yan <leo.yan@arm.com>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-9-7e854fe7aecd@kernel.org>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-9-7e854fe7aecd@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_183207_253349_71181371 
X-CRM114-Status: GOOD (  16.67  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/2026 8:54 am, Lorenzo Pieralisi wrote:
> With the advent of GICv5, IRQs mapping can fail if the interrupt
> controller the wired SMMU PMCG interrupts are routed to has not probed
> yet when the SMMU PMCG driver probes.
> 
> Handle -EPROBE_DEFER gracefully for IRQ mappings failures.

Reviewed-by: Robin Murphy <robin.murphy@arm.com>

> Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> ---
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> ---
>   drivers/perf/arm_smmuv3_pmu.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/perf/arm_smmuv3_pmu.c b/drivers/perf/arm_smmuv3_pmu.c
> index 8ce34e6bb82b..d8d977c13ab9 100644
> --- a/drivers/perf/arm_smmuv3_pmu.c
> +++ b/drivers/perf/arm_smmuv3_pmu.c
> @@ -893,6 +893,9 @@ static int smmu_pmu_probe(struct platform_device *pdev)
>   	}
>   
>   	irq = platform_get_irq_optional(pdev, 0);
> +	if (irq == -EPROBE_DEFER)
> +		return dev_err_probe(dev, irq, "failed to get PMCG IRQ\n");
> +
>   	if (irq > 0)
>   		smmu_pmu->irq = irq;
>   
> 


