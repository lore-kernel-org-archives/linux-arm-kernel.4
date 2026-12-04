Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F21606A692
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nvTiXPrS;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GTUreTJv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SvY245d3SECscgS6GNlBwJGqVDqpb8JWNxnvfb3GMws=; b=nvTiXPrSV5Nmn0
	2msJ/0nuSPxKiy2I8D0ZNtCrMsvt/qQSlmPgcdPDDITXD67IJO256Fifw0rnGH6+8pIbcIe/NlQ1A
	BP1MUKd8JjG9E3Ws97B6NiHlIaixon7oOR1XC4DJQ/dSU4PL1p7E5ErPe/enBm4dj6VvBBUbZR6xh
	R05PyAN2aXKuWUPYSnwwz9yKybfaPYT9MEGaUa/cJxK/dc0hfQj7BodDhzwc6WsYQFZvLgThjeH5D
	+jH32VFMID1UUkDbFawsmvFy2hwiGP+NCT9p/EmLtcDgT1D2ysJ+x1WoK0npFeDlFO3afpMgYkIWK
	jdzyeEMKAQOLVMzbkiZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZBh-00000001KcL-2i8y;
	Fri, 04 Dec 2026 19:43:21 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZAD-00000001KO1-0OJ1
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:42:45 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 88B3714BF;
	Fri,  4 Dec 2026 11:41:44 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 18B503F9AB;
	Fri,  4 Dec 2026 11:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796413307; bh=nLK9o6fcXLLxTC3WRSp7JTzwcCmBeUrrPi5lIHQX7Sg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GTUreTJvUrzUzBkZ+i8+McaFlz9zYPCnR6WrR+wUjt8TFZg3IZZvisiDen6kJlXPQ
	 PrgpJlBwiodeDZgSdj80wYSQ36R2Ay0TzfiSUuiWxkuZvAa1nA2itLwIUVCtX67SRC
	 r5Wazwo/2UAsqT2A+d9n+lC+T85Pmm9jOMZaEszM=
Message-ID: <8ba07015-aa6b-4d68-a455-f4695f520c8b@arm.com>
Date: Fri, 4 Dec 2026 19:41:43 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 2/9] ACPI: Introduce IRQ methods for static fwnodes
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
 <20261130-acpi-static-table-irq-probe-defer-v2-2-7e854fe7aecd@kernel.org>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-2-7e854fe7aecd@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_114243_972784_CF19D632 
X-CRM114-Status: GOOD (  26.75  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/2026 8:54 am, Lorenzo Pieralisi wrote:
> To describe and map GSIs for firmware nodes created out of ACPI static
> table entries in a uniform way later than at static tables parsing time,
> it is required to store GSI data (number, trigger/polarity and name) in
> the ACPI static fwnode for late retrieval.
> 
> Define an ACPI static fwnode structure and add to it data that can store
> GSI number/flag/names to describe GSIs and their trigger mode/polarity,
> and implement irq_get()/property_read_string_array() callbacks for static
> fwnodes so that core code can retrieve and map IRQs for ACPI static fwnodes
> in standard manner.
> 
> Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> ---
> Cc: Bartosz Golaszewski <brgl@kernel.org>
> Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> Cc: "Rafael J. Wysocki" <rafael@kernel.org>
> ---
>   drivers/acpi/property.c | 41 ++++++++++++++++++++++++++++-
>   include/linux/acpi.h    | 68 +++++++++++++++++++++++++++++++++++++++++++------
>   2 files changed, 100 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/acpi/property.c b/drivers/acpi/property.c
> index 8ee5a1f0eb48..4df29c725e44 100644
> --- a/drivers/acpi/property.c
> +++ b/drivers/acpi/property.c
> @@ -1766,7 +1766,46 @@ static int acpi_fwnode_irq_get(const struct fwnode_handle *fwnode,
>   
>   DECLARE_ACPI_FWNODE_OPS(acpi_device_fwnode_ops);
>   DECLARE_ACPI_FWNODE_OPS(acpi_data_fwnode_ops);
> -const struct fwnode_operations acpi_static_fwnode_ops;
> +
> +static int acpi_static_fwnode_read_string_array(const struct fwnode_handle *fwnode,
> +						const char *propname,
> +						const char **val, size_t nval)
> +{
> +	const struct acpi_static_fwnode *node = container_of(fwnode,
> +						struct acpi_static_fwnode, fwnode);

Perhaps a to_acpi_static_node() macro to save undue repetition?

> +	unsigned int i;
> +
> +	if (strcmp(propname, "interrupt-names") || !node->irq_count || !node->irqs[0].name)
> +		return -EINVAL;
> +
> +	if (!val)
> +		return node->irq_count;
> +
> +	nval = min_t(size_t, nval, node->irq_count);
> +
> +	for (i = 0; i < nval; i++)
> +		val[i] = node->irqs[i].name;
> +
> +	return nval;
> +}
> +
> +int acpi_static_fwnode_irq_get(const struct fwnode_handle *fwnode, unsigned int index)
> +{
> +	const struct acpi_static_fwnode *node = container_of(fwnode,
> +						struct acpi_static_fwnode, fwnode);
> +	const struct acpi_static_irq *irq;
> +
> +	if (index >= node->irq_count)
> +		return -ENXIO;
> +
> +	irq = &node->irqs[index];
> +	return acpi_register_gsi(NULL, irq->gsi, irq->trigger, irq->polarity);
> +}
> +
> +const struct fwnode_operations acpi_static_fwnode_ops = {
> +	.property_read_string_array = acpi_static_fwnode_read_string_array,
> +	.irq_get = acpi_static_fwnode_irq_get,
> +};
>   
>   bool is_acpi_device_node(const struct fwnode_handle *fwnode)
>   {
> diff --git a/include/linux/acpi.h b/include/linux/acpi.h
> index 9d3f039ebd94..8a4d218841c2 100644
> --- a/include/linux/acpi.h
> +++ b/include/linux/acpi.h
> @@ -64,17 +64,58 @@ static inline acpi_handle acpi_device_handle(struct acpi_device *adev)
>   #define ACPI_HANDLE_FWNODE(fwnode)	\
>   				acpi_device_handle(to_acpi_device_node(fwnode))
>   
> -static inline struct fwnode_handle *acpi_alloc_fwnode_static(void)
> -{
> -	struct fwnode_handle *fwnode;
>   
> -	fwnode = kzalloc_obj(struct fwnode_handle);
> -	if (!fwnode)
> +struct acpi_static_irq {
> +	u32 gsi;
> +	u8 trigger;
> +	u8 polarity;
> +	const char *name;
> +};
> +
> +struct acpi_static_fwnode {
> +	struct fwnode_handle fwnode;
> +	unsigned int irq_count;
> +	unsigned int nr_irqs;

It took me a while to grasp why both of these and how they're 
different... Might it be neater to just require callers to explicitly 
pass an index to acpi_static_fwnode_add_irq()? Given that the 
corresponding get_irq can equally look up by name or index, it's 
arguably a bit weird that one is based purely on the data passed by the 
provider, while the other is implicitly dependent on the order in which 
they did so.

In fact having a bit more determinism here could even be considered an 
improvement, since currently if an IORT consumer thought they could look 
up a particular SMMUv3 interrupt by index based on the clear order in 
the node structure, they may well get a surprise.

Thanks,
Robin.

> +	struct acpi_static_irq irqs[];
> +};
> +
> +int acpi_static_fwnode_irq_get(const struct fwnode_handle *fwnode,
> +			       unsigned int index);
> +
> +static inline struct fwnode_handle *acpi_alloc_fwnode_static_irqs(unsigned int nr_irqs)
> +{
> +	struct acpi_static_fwnode *node;
> +
> +	node = kzalloc(struct_size(node, irqs, nr_irqs), GFP_KERNEL);
> +	if (!node)
>   		return NULL;
>   
> -	fwnode_init(fwnode, &acpi_static_fwnode_ops);
> +	fwnode_init(&node->fwnode, &acpi_static_fwnode_ops);
> +	node->nr_irqs = nr_irqs;
>   
> -	return fwnode;
> +	return &node->fwnode;
> +}
> +
> +static inline struct fwnode_handle *acpi_alloc_fwnode_static(void)
> +{
> +	return acpi_alloc_fwnode_static_irqs(0);
> +}
> +
> +static inline void acpi_static_fwnode_add_irq(struct fwnode_handle *fwnode,
> +					      u32 gsi, u8 trigger, u8 polarity,
> +					      const char *name)
> +{
> +	struct acpi_static_fwnode *node = container_of(fwnode,
> +					  struct acpi_static_fwnode, fwnode);
> +	struct acpi_static_irq *irq;
> +
> +	if (WARN_ON(node->irq_count >= node->nr_irqs))
> +		return;
> +	irq = &node->irqs[node->irq_count++];
> +	irq->gsi = gsi;
> +	irq->trigger = trigger;
> +	irq->polarity = polarity;
> +	irq->name = name;
>   }
>   
>   static inline void acpi_free_fwnode_static(struct fwnode_handle *fwnode)
> @@ -82,7 +123,7 @@ static inline void acpi_free_fwnode_static(struct fwnode_handle *fwnode)
>   	if (WARN_ON(!is_acpi_static_node(fwnode)))
>   		return;
>   
> -	kfree(fwnode);
> +	kfree(container_of(fwnode, struct acpi_static_fwnode, fwnode));
>   }
>   
>   static inline bool has_acpi_companion(struct device *dev)
> @@ -890,6 +931,17 @@ static inline bool is_acpi_device_node(const struct fwnode_handle *fwnode)
>   	return false;
>   }
>   
> +static inline bool is_acpi_static_node(const struct fwnode_handle *fwnode)
> +{
> +	return false;
> +}
> +
> +static inline int acpi_static_fwnode_irq_get(const struct fwnode_handle *fwnode,
> +					     unsigned int index)
> +{
> +	return -ENXIO;
> +}
> +
>   static inline struct acpi_device *to_acpi_device_node(const struct fwnode_handle *fwnode)
>   {
>   	return NULL;
> 


